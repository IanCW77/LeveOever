# En Windows: python prueba_ventana.py <instalador viejo> <instalador nuevo> <carpeta de capturas>
# Abre el instalador de verdad, pulsa sus botones y comprueba lo que queda en el disco y en las tareas de Windows.
import ctypes as C, os, re, shutil, subprocess, sys, time
from ctypes import wintypes as W
from PIL import ImageGrab
u = C.WinDLL('user32', use_last_error=True); C.windll.shcore.SetProcessDpiAwareness(1)
for f in ('SendMessageW', 'PostMessageW'): getattr(u, f).argtypes = [W.HWND, W.UINT, W.WPARAM, C.c_void_p]
u.SendMessageW.restype = C.c_ssize_t
u.GetDlgItem.restype = W.HWND; u.GetDlgItem.argtypes = [W.HWND, C.c_int]; u.FindWindowW.restype = W.HWND
viejo, nuevo, fotos = map(os.path.abspath, sys.argv[1:4]); os.makedirs(fotos, exist_ok=True)
JUEGO = r'C:\Games\World of Warcraft'; AD = JUEGO + r'\_forever_\Interface\AddOns'; TOC = AD + r'\LeveOever\LeveOever.toc'
TAREA = 'LeveOever Actualizador'; CASA = os.environ['LOCALAPPDATA'] + r'\LeveOever'
def version(t=None): return re.search(r'^## Version: *([\d.]+)', t or open(TOC, encoding='utf-8').read(), re.M)[1]
def hay_tarea(): return subprocess.run(['schtasks', '/Query', '/TN', TAREA], capture_output=True).returncode == 0
def espera(f, s, que):
    fin = time.time() + s
    while time.time() < fin:
        r = f()
        if r: return r
        time.sleep(.1)
    foto(None, 'fallo'); raise SystemExit('no llegó: ' + que)
def foto(h, n):
    time.sleep(.4); r = W.RECT()
    if h: u.GetWindowRect(h, C.byref(r)); ImageGrab.grab((r.left, r.top, r.right, r.bottom)).save(f'{fotos}/{n}.png')
    else: ImageGrab.grab().save(f'{fotos}/{n}.png')
class Instalador:
    def __init__(s, exe, **env):
        s.p = subprocess.Popen([exe], env={**os.environ, **env})
        s.h = espera(lambda: u.FindWindowW('LeveOeverInstalador', None), 20, 'la ventana')
        espera(lambda: s.ve(1), 20, 'que se vea')
    def foto(s, n): # y comprueba que se ven el cartel y el título
        foto(s.h, n); assert s.ve(40), 'no se ve el título'; p = W.POINT(0, 0); u.ClientToScreen(s.h, C.byref(p)); e = 1.5 if n[1:5] == '-150' else 1
        im = ImageGrab.grab((p.x, p.y, p.x + int(640 * e), p.y + int(440 * e))).convert('L')
        assert im.getpixel((5, 5)) < 90, 'no se ve el cartel'; assert min(im.crop([int(v * e) for v in (214, 24, 500, 56)]).getdata()) < 150, 'título en blanco'
    def c(s, i): return u.GetDlgItem(s.h, i)
    def texto(s, i):
        b = C.create_unicode_buffer(4096); u.SendMessageW(s.c(i), 0x0D, 4096, C.cast(b, C.c_void_p)); return b.value
    def ve(s, i): return bool(u.IsWindowVisible(s.c(i)))
    def libre(s, i): return bool(u.IsWindowEnabled(s.c(i)))
    def marcado(s, i): return u.SendMessageW(s.c(i), 0xF0, 0, None) == 1
    def pulsa(s, i):
        assert s.ve(i) and s.libre(i), f'no se puede pulsar {i}'
        u.PostMessageW(s.c(i), 0xF5, 0, None); time.sleep(.3)
    def titulo(s, t, seg=60): espera(lambda: t in s.texto(40), seg, t + ' / ' + s.texto(40) + ' / ' + s.texto(41)); print('bien:', s.texto(40), '|', s.texto(1))
    def cierra(s): s.pulsa(1); assert s.p.wait(20) == 0
os.makedirs(AD + r'\OtroAddon'); open(AD + r'\OtroAddon\x.lua', 'w').write('mio'); os.makedirs(AD + r'\LeveoForever')
# 1. Primera vez, con un instalador viejo: debe acabar la última versión publicada.
i = Instalador(viejo); i.titulo('Bienvenido'); i.foto('1-bienvenida'); assert not i.ve(10)
i.pulsa(1); i.titulo('Términos'); assert not i.libre(1), 'deja seguir sin aceptar'; i.foto('2-terminos')
u.PostMessageW(i.h, 0x0111, 1, None); time.sleep(.3); i.titulo('Términos') # Intro tampoco lo salta
i.pulsa(20); assert i.libre(1); i.pulsa(1); i.titulo('Opciones')
assert i.texto(30).lower() == JUEGO.lower(), i.texto(30); assert not i.marcado(21) and not i.marcado(22) and i.ve(22)
i.pulsa(21); i.pulsa(22); i.foto('3-opciones'); i.pulsa(1); time.sleep(.2); i.foto('4-instalando')
i.titulo('está instalado', 120); i.foto('5-final'); print(i.texto(41)); assert 'activadas' in i.texto(41)
ultima = version(); print('instaló la', ultima); assert ultima != '0.9.0'
assert hay_tarea() and not os.path.exists(AD + r'\LeveoForever') and open(AD + r'\OtroAddon\x.lua').read() == 'mio'; i.cierra()
# 2. El actualizador sin ventana
t = open(TOC, encoding='utf-8', newline='').read(); open(TOC, 'w', encoding='utf-8', newline='').write(t.replace('## Version: ' + ultima, '## Version: 0.9.0')); assert version() == '0.9.0'
subprocess.run([CASA + r'\LeveOever-Actualizador.exe'], check=True, timeout=120); assert version() == ultima; print('el actualizador vuelve a la', ultima)
# 3. El instalador nuevo, a mano y con el juego abierto: bienvenida corta, avisa y actualiza.
falso = os.environ['TEMP'] + r'\Wow.exe'; shutil.copy(r'C:\Windows\System32\PING.EXE', falso)
wow = subprocess.Popen([falso, '-n', '300', '127.0.0.1'], stdout=subprocess.DEVNULL)
i = Instalador(nuevo); i.titulo('Bienvenido'); assert i.texto(1) == 'Actualizar' and i.marcado(21); i.foto('6-actualizar')
i.pulsa(1); m = espera(lambda: u.FindWindowW('#32770', 'LeveOever'), 10, 'el aviso del juego abierto'); foto(None, '7-juego-abierto')
assert version() == ultima; wow.kill(); wow.wait(); time.sleep(.5); u.PostMessageW(m, 0x0111, 4, None)
i.titulo('LeveOever está', 120); i.foto('8-final'); quedo = version(); print('queda la', quedo, '|', i.texto(41).splitlines()[0]); assert hay_tarea(); i.cierra()
# 4. Al día, y quitar las actualizaciones automáticas
i = Instalador(nuevo); i.pulsa(10); i.titulo('Opciones'); assert i.marcado(21) and not i.ve(22); i.pulsa(21); i.pulsa(1)
i.titulo('al día', 120); i.foto('9-al-dia'); assert 'desactivadas' in i.texto(41) and version() == quedo; i.cierra()
assert not hay_tarea() and not os.path.exists(CASA + r'\LeveOever-Actualizador.exe')
# 5. Pantalla al 150 % y sin carpeta del juego
shutil.move(JUEGO, JUEGO + ' no'); casa = os.environ['TEMP'] + r'\casa'; os.makedirs(casa)
i = Instalador(nuevo, LEVEO_DPI='144', LOCALAPPDATA=casa); i.foto('a-150-bienvenida'); i.pulsa(1); i.foto('b-150-terminos'); i.pulsa(20); i.pulsa(1)
i.foto('c-150-sin-carpeta'); assert not i.libre(1) and i.ve(11); i.pulsa(2); i.p.wait(20)
print('ventana bien')
