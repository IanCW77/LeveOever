// La ventana del instalador: bienvenida, términos, opciones, instalación y final. Win32 directo, sin dependencias.
package main

import (
	"bytes"
	_ "embed"
	"errors"
	"image/png"
	"os"
	"path/filepath"
	"runtime"
	"strconv"
	"strings"
	"syscall"
	"unsafe"
)

//go:embed recursos/cartel.png
var cartelPNG []byte

var (
	user32, gdi32      = syscall.NewLazyDLL("user32.dll"), syscall.NewLazyDLL("gdi32.dll")
	kernel32, comctl32 = syscall.NewLazyDLL("kernel32.dll"), syscall.NewLazyDLL("comctl32.dll")
	shell32, ole32     = syscall.NewLazyDLL("shell32.dll"), syscall.NewLazyDLL("ole32.dll")

	pSendMessage   = user32.NewProc("SendMessageW")
	pPostMessage   = user32.NewProc("PostMessageW")
	pDefWindowProc = user32.NewProc("DefWindowProcW")
	pCreateWindow  = user32.NewProc("CreateWindowExW")
	pShowWindow    = user32.NewProc("ShowWindow")
	pEnableWindow  = user32.NewProc("EnableWindow")
	pSetFocus      = user32.NewProc("SetFocus")
	pMessageBox    = user32.NewProc("MessageBoxW")
)

const (
	idSeguir, idCancelar, idAtras, idCambiar = 1, 2, 10, 11
	idTerminos, idAuto, idViejas             = 20, 21, 22
	idCarpeta, idTitulo, idTexto, idBarra    = 30, 40, 41, 50
	idPaso                                   = 42

	wmPaso, wmFin = 0x8001, 0x8002 // avisos del trabajo a la ventana

	ancho, alto, cartel = 640, 440, 190
)

// Páginas
const (
	pHola = iota
	pTerminos
	pOpciones
	pTrabajo
	pFin
)

type marco struct {
	h, seguir, cancelar, atras   uintptr
	titulo, texto                uintptr
	letra, letraTitulo           uintptr
	acepto, condiciones          uintptr
	carpeta, cambiar, auto, nota uintptr
	viejas, barra, paso          uintptr

	pagina   int
	paginas  map[int][]uintptr
	addons   string
	res      resultado
	err      error
	textos   chan string
	dpi      int
	blanco   uintptr
	cartel   []byte
	cw, ch   int
	repetido bool // ya aceptó los términos y lo tiene instalado: va directo a actualizar
}

var v marco

func manda(h uintptr, m, w, l uintptr) uintptr { r, _, _ := pSendMessage.Call(h, m, w, l); return r }
func px(n int) uintptr                         { return uintptr(n * v.dpi / 96) }
func pon(h uintptr, s string) {
	s = strings.ReplaceAll(strings.ReplaceAll(s, "\r\n", "\n"), "\n", "\r\n")
	p, err := syscall.UTF16PtrFromString(s)
	if err == nil {
		pSendMessage.Call(h, 0x000C, 0, uintptr(unsafe.Pointer(p))) // WM_SETTEXT
	}
}
func marcado(h uintptr) bool { return manda(h, 0x00F0, 0, 0) == 1 }
func marca(h uintptr, si bool) {
	var x uintptr
	if si {
		x = 1
	}
	manda(h, 0x00F1, x, 0)
}
func activa(h uintptr, si bool) {
	var x uintptr
	if si {
		x = 1
	}
	pEnableWindow.Call(h, x)
}
func muestra(h uintptr, si bool) {
	var x uintptr
	if si {
		x = 5
	}
	pShowWindow.Call(h, x)
}

const hijo, tabula = 0x40000000, 0x00010000

func pieza(clase, texto string, estilo, ex uintptr, x, y, w, h, id int) uintptr {
	c, _ := syscall.UTF16PtrFromString(clase)
	t, _ := syscall.UTF16PtrFromString(texto)
	r, _, _ := pCreateWindow.Call(ex, uintptr(unsafe.Pointer(c)), uintptr(unsafe.Pointer(t)), hijo|estilo, px(x), px(y), px(w), px(h), v.h, uintptr(id), 0, 0)
	manda(r, 0x0030, v.letra, 1) // WM_SETFONT
	return r
}
func letra(nombre string, puntos, peso int) uintptr {
	n, _ := syscall.UTF16PtrFromString(nombre)
	r, _, _ := gdi32.NewProc("CreateFontW").Call(uintptr(-puntos*v.dpi/72), 0, 0, 0, uintptr(peso), 0, 0, 0, 1, 0, 0, 5, 0, uintptr(unsafe.Pointer(n)))
	return r
}

func crea() {
	const x, w = cartel + 24, ancho - cartel - 48
	v.letra, v.letraTitulo = letra("Segoe UI", 10, 400), letra("Georgia", 17, 400)
	v.titulo = pieza("STATIC", "", 0x80, 0, x, 24, w, 32, idTitulo) // SS_NOPREFIX
	manda(v.titulo, 0x0030, v.letraTitulo, 1)
	muestra(v.titulo, true)
	v.texto = pieza("STATIC", "", 0x80, 0, x, 66, w, 290, idTexto)

	v.condiciones = pieza("EDIT", "", tabula|0x00200000|0x0004|0x0800, 0x200, x, 96, w, 226, 0) // con barra, varias líneas, solo lectura
	pon(v.condiciones, terminos)
	v.acepto = pieza("BUTTON", "He leído y &acepto los términos y condiciones", tabula|3, 0, x, 332, w, 24, idTerminos)

	v.carpeta = pieza("EDIT", "", tabula|0x0800|0x0080, 0x200, x, 90, w-100, 25, idCarpeta)
	v.cambiar = pieza("BUTTON", "Ca&mbiar…", tabula, 0, x+w-92, 89, 92, 27, idCambiar)
	v.auto = pieza("BUTTON", "Acepto que LeveOever se &actualice solo", tabula|3, 0, x, 142, w, 24, idAuto)
	v.nota = pieza("STATIC", "Windows mirará cada 2 horas si hay una versión nueva y la instalará cuando el juego esté cerrado. Para quitarlo, abre otra vez este instalador.", 0x80, 0, x+18, 167, w-18, 60, 0)
	v.viejas = pieza("BUTTON", "&Borrar las carpetas del nombre antiguo (LeveoForever)", tabula|3, 0, x, 236, w, 24, idViejas)

	v.barra = pieza("msctls_progress32", "", 0x08, 0, x, 110, w, 14, idBarra) // PBS_MARQUEE
	v.paso = pieza("STATIC", "", 0x80, 0, x, 134, w, 44, idPaso)

	v.atras = pieza("BUTTON", "A&trás", tabula, 0, x, 390, 100, 30, idAtras)
	v.cancelar = pieza("BUTTON", "Cancelar", tabula, 0, ancho-24-120-8-100, 390, 100, 30, idCancelar)
	v.seguir = pieza("BUTTON", "", tabula|1, 0, ancho-24-120, 390, 120, 30, idSeguir)
	v.paginas = map[int][]uintptr{
		pHola: {v.texto}, pTerminos: {v.texto, v.condiciones, v.acepto},
		pOpciones: {v.texto, v.carpeta, v.cambiar, v.auto, v.nota, v.viejas},
		pTrabajo:  {v.barra, v.paso}, pFin: {v.texto},
	}
}

// La carpeta del juego, que se entiende mejor que la de AddOns.
func carpetaJuego() string {
	if v.addons == "" {
		return "No la encontré: pulsa Cambiar"
	}
	return filepath.Dir(filepath.Dir(filepath.Dir(v.addons)))
}

func botones(seguir, cancelar, atras string) {
	for _, b := range []struct {
		h uintptr
		t string
	}{{v.seguir, seguir}, {v.cancelar, cancelar}, {v.atras, atras}} {
		pon(b.h, b.t)
		muestra(b.h, b.t != "")
	}
	activa(v.seguir, true)
}

func ve(p int) {
	v.pagina = p
	for _, l := range v.paginas {
		for _, h := range l {
			muestra(h, false)
		}
	}
	titulo, texto, foco := "", "", v.seguir
	switch p {
	case pHola:
		titulo = "Bienvenido a LeveOever"
		if v.repetido {
			texto = "Tienes instalada la versión " + instalada(v.addons) + ".\n\nAl continuar, este programa buscará la última versión y la instalará. Cierra World of Warcraft antes de seguir.\n\n¿Quieres continuar?"
			botones("Actualizar", "Cancelar", "&Opciones…")
		} else {
			texto = "LeveOever es una guía para subir del nivel 1 al 60 en World of Warcraft: Forever, con flecha, mapa y misiones.\n\nEste programa instalará el addon en la carpeta del juego. No toca tus otros addons.\n\nCierra World of Warcraft antes de seguir.\n\n¿Quieres continuar con la instalación?"
			botones("Continuar", "Cancelar", "")
		}
	case pTerminos:
		titulo, texto = "Términos y condiciones", "Léelos antes de instalar LeveOever."
		botones("Continuar", "Cancelar", "A&trás")
		activa(v.seguir, marcado(v.acepto))
		foco = v.acepto
	case pOpciones:
		titulo, texto = "Opciones", "Carpeta de World of Warcraft:"
		pon(v.carpeta, carpetaJuego())
		botones("Instalar", "Cancelar", "A&trás")
		activa(v.seguir, v.addons != "")
		if v.addons == "" {
			foco = v.cambiar
		}
	case pTrabajo:
		titulo = "Instalando"
		botones("", "", "")
		manda(v.barra, 0x040A, 1, 30) // PBM_SETMARQUEE
	case pFin:
		if v.err != nil {
			titulo = "No se pudo instalar"
			texto = mayuscula(v.err.Error()) + ".\n\nSi ya tenías LeveOever, tu versión sigue como estaba."
			botones("Reintentar", "Cerrar", "")
			break
		}
		r := v.res
		switch {
		case r.antes == "":
			titulo = "LeveOever está instalado"
			texto = "Versión " + r.ahora + "."
		case r.antes == r.ahora:
			titulo = "LeveOever está al día"
			texto = "Ya tenías la versión " + r.ahora + "."
		default:
			titulo = "LeveOever está actualizado"
			texto = "Has pasado de la versión " + r.antes + " a la " + r.ahora + "."
		}
		texto += "\n\nEn la pantalla de personajes, comprueba en Accesorios que LeveOever esté marcado. Dentro del juego, escribe /leveo para abrir la guía.\n\n"
		if marcado(v.auto) && len(r.avisos) == 0 {
			texto += "Las actualizaciones automáticas están activadas."
		} else if !marcado(v.auto) {
			texto += "Las actualizaciones automáticas están desactivadas. Para actualizar, abre otra vez este instalador."
		}
		for _, a := range r.avisos {
			texto += "\n\n" + mayuscula(a) + "."
		}
		botones("Finalizar", "", "")
	}
	// En las páginas con más cosas, el texto ocupa solo su línea para no taparlas.
	h := 290
	if p == pTerminos || p == pOpciones {
		h = 22
	}
	user32.NewProc("MoveWindow").Call(v.texto, px(cartel+24), px(66), px(ancho-cartel-48), px(h), 1)
	pon(v.titulo, titulo)
	pon(v.texto, texto)
	for _, h := range v.paginas[p] {
		muestra(h, h != v.viejas || len(viejas(v.addons)) > 0)
	}
	pSetFocus.Call(foco)
	user32.NewProc("InvalidateRect").Call(v.h, 0, 1)
}

func mayuscula(s string) string {
	r := []rune(strings.TrimRight(strings.TrimSpace(s), "."))
	if len(r) == 0 {
		return ""
	}
	return strings.ToUpper(string(r[0])) + string(r[1:])
}

func pregunta(t string, tipo uintptr) uintptr {
	p, _ := syscall.UTF16PtrFromString(t)
	n, _ := syscall.UTF16PtrFromString("LeveOever")
	r, _, _ := pMessageBox.Call(v.h, uintptr(unsafe.Pointer(p)), uintptr(unsafe.Pointer(n)), tipo)
	return r
}

func instalaYa() {
	for juegoAbierto() {
		if pregunta("World of Warcraft está abierto. Ciérralo y pulsa Reintentar.", 0x35) != 4 {
			return
		}
	}
	ve(pTrabajo)
	addons, auto, borra := v.addons, marcado(v.auto), marcado(v.viejas)
	go func() {
		v.res, v.err = trabaja(addons, auto, borra, func(t string) {
			v.textos <- t
			pPostMessage.Call(v.h, wmPaso, 0, 0)
		})
		if errors.Is(v.err, errAbierto) {
			v.err = errors.New("World of Warcraft se abrió durante la instalación. Ciérralo y pulsa Reintentar")
		}
		pPostMessage.Call(v.h, wmFin, 0, 0)
	}()
}

func eligeCarpeta() {
	type info struct {
		dueno, raiz     uintptr
		nombre, titulo  *uint16
		estilo          uint32
		funcion, lparam uintptr
		imagen          int32
	}
	var ruta [32768]uint16
	t, _ := syscall.UTF16PtrFromString("Elige la carpeta de World of Warcraft")
	i := info{dueno: v.h, nombre: &ruta[0], titulo: t, estilo: 0x0001 | 0x0040 | 0x0200}
	l, _, _ := shell32.NewProc("SHBrowseForFolderW").Call(uintptr(unsafe.Pointer(&i)))
	if l == 0 {
		return
	}
	ok, _, _ := shell32.NewProc("SHGetPathFromIDListW").Call(l, uintptr(unsafe.Pointer(&ruta[0])))
	ole32.NewProc("CoTaskMemFree").Call(l)
	a := ""
	if ok != 0 {
		a = addonsEn(syscall.UTF16ToString(ruta[:]))
	}
	if a == "" {
		pregunta("Ahí no está la carpeta _forever_ del juego. Para encontrarla, abre Battle.net, pulsa el engranaje junto a Jugar y elige «Mostrar en el Explorador».", 0x30)
		return
	}
	v.addons = a
	ve(pOpciones)
}

func cierra() { user32.NewProc("DestroyWindow").Call(v.h) }

func pulsa(id int) {
	switch id {
	case idSeguir:
		switch v.pagina {
		case pHola:
			if v.repetido {
				instalaYa()
			} else if aceptados() {
				ve(pOpciones)
			} else {
				ve(pTerminos)
			}
		case pTerminos:
			if !marcado(v.acepto) {
				return
			}
			if err := acepta(); err != nil {
				pregunta("No pude guardar que aceptas los términos: "+err.Error(), 0x10)
				return
			}
			ve(pOpciones)
		case pOpciones:
			if v.addons != "" {
				instalaYa()
			}
		case pFin:
			if v.err != nil {
				instalaYa()
			} else {
				cierra()
			}
		}
	case idCancelar:
		if v.pagina != pTrabajo {
			cierra()
		}
	case idAtras:
		switch v.pagina {
		case pHola:
			if v.repetido {
				ve(pOpciones)
			}
		case pTerminos, pOpciones:
			ve(pHola)
		}
	case idTerminos:
		if v.pagina == pTerminos {
			activa(v.seguir, marcado(v.acepto))
		}
	case idCambiar:
		eligeCarpeta()
	}
}

type rect struct{ izq, arr, der, aba int32 }
type pinta struct {
	dc      uintptr
	borra   int32
	zona    rect
	_, _    int32
	reserva [32]byte
}

func dibuja() {
	var p pinta
	dc, _, _ := user32.NewProc("BeginPaint").Call(v.h, uintptr(unsafe.Pointer(&p)))
	if len(v.cartel) > 0 {
		cab := struct {
			tam         uint32
			w, h        int32
			planos, bit uint16
			resto       [6]uint32
		}{tam: 40, w: int32(v.cw), h: int32(-v.ch), planos: 1, bit: 32}
		gdi32.NewProc("SetDIBitsToDevice").Call(dc, 0, 0, uintptr(v.cw), uintptr(v.ch), 0, 0, 0, uintptr(v.ch),
			uintptr(unsafe.Pointer(&v.cartel[0])), uintptr(unsafe.Pointer(&cab)), 0)
	}
	r := rect{int32(px(cartel)), int32(px(374)), int32(px(ancho)), int32(px(375))}
	b, _, _ := gdi32.NewProc("CreateSolidBrush").Call(0xDADADA)
	user32.NewProc("FillRect").Call(dc, uintptr(unsafe.Pointer(&r)), b)
	gdi32.NewProc("DeleteObject").Call(b)
	user32.NewProc("EndPaint").Call(v.h, uintptr(unsafe.Pointer(&p)))
}

func proceso(h, m, w, l uintptr) uintptr {
	switch m {
	case 0x000F: // WM_PAINT
		dibuja()
		return 0
	case 0x0111: // WM_COMMAND: pulsaciones de botones y casillas
		if w>>16 == 0 {
			pulsa(int(w & 0xFFFF))
		}
		return 0
	case 0x0138: // WM_CTLCOLORSTATIC
		gdi32.NewProc("SetBkColor").Call(w, 0xFFFFFF)
		if l == v.titulo {
			gdi32.NewProc("SetTextColor").Call(w, 0x0F4A6B) // marrón dorado, en BGR
		}
		return v.blanco
	case wmPaso:
		pon(v.paso, <-v.textos)
		return 0
	case wmFin:
		manda(v.barra, 0x040A, 0, 0)
		v.repetido = false
		ve(pFin)
		return 0
	case 0x0010: // WM_CLOSE: a medias no se cierra
		if v.pagina != pTrabajo {
			cierra()
		}
		return 0
	case 0x0002: // WM_DESTROY
		user32.NewProc("PostQuitMessage").Call(0)
		return 0
	}
	r, _, _ := pDefWindowProc.Call(h, m, w, l)
	return r
}

// Deja el cartel ya reducido a su tamaño en esta pantalla, promediando: así Windows solo tiene que copiarlo.
func cargaCartel() {
	im, err := png.Decode(bytes.NewReader(cartelPNG))
	if err != nil {
		return
	}
	b := im.Bounds()
	v.cw, v.ch = int(px(cartel)), int(px(alto))
	v.cartel = make([]byte, 0, v.cw*v.ch*4)
	for y := 0; y < v.ch; y++ {
		y0, y1 := y*b.Dy()/v.ch, (y+1)*b.Dy()/v.ch
		for x := 0; x < v.cw; x++ {
			x0, x1 := x*b.Dx()/v.cw, (x+1)*b.Dx()/v.cw
			var rojo, verde, azul, n uint32
			for j := y0; j < max(y1, y0+1); j++ {
				for i := x0; i < max(x1, x0+1); i++ {
					r, g, a, _ := im.At(b.Min.X+i, b.Min.Y+j).RGBA()
					rojo, verde, azul, n = rojo+r>>8, verde+g>>8, azul+a>>8, n+1
				}
			}
			v.cartel = append(v.cartel, byte(azul/n), byte(verde/n), byte(rojo/n), 0)
		}
	}
}

func ventana() {
	runtime.LockOSThread()
	ole32.NewProc("OleInitialize").Call(0)
	comctl32.NewProc("InitCommonControls").Call()
	v.textos = make(chan string, 8)
	v.dpi = 96
	dc, _, _ := user32.NewProc("GetDC").Call(0)
	if d, _, _ := gdi32.NewProc("GetDeviceCaps").Call(dc, 88); d >= 96 {
		v.dpi = int(d)
	}
	user32.NewProc("ReleaseDC").Call(0, dc)
	if d, err := strconv.Atoi(os.Getenv("LEVEO_DPI")); err == nil && d >= 96 && d <= 384 {
		v.dpi = d // para probar otras escalas
	}
	cargaCartel()
	v.blanco, _, _ = gdi32.NewProc("GetStockObject").Call(0)
	inst, _, _ := kernel32.NewProc("GetModuleHandleW").Call(0)
	nombre, _ := syscall.UTF16PtrFromString("LeveOeverInstalador")
	// El icono va en los recursos con el primer número de grupo que le tocó.
	var icono uintptr
	for i := uintptr(1); i < 16 && icono == 0; i++ {
		icono, _, _ = user32.NewProc("LoadIconW").Call(inst, i)
	}
	flecha, _, _ := user32.NewProc("LoadCursorW").Call(0, 32512)
	clase := struct {
		tam, estilo                uint32
		proc                       uintptr
		extra, extra2              int32
		inst, icono, cursor, fondo uintptr
		menu, nombre               *uint16
		pequeno                    uintptr
	}{proc: syscall.NewCallback(proceso), inst: inst, icono: icono, cursor: flecha, fondo: v.blanco, nombre: nombre, pequeno: icono}
	clase.tam = uint32(unsafe.Sizeof(clase))
	user32.NewProc("RegisterClassExW").Call(uintptr(unsafe.Pointer(&clase)))

	const estilo = 0x00CA0000 | 0x02000000 // título, menú del sistema, minimizar; no dibuja sobre los controles
	r := rect{0, 0, int32(px(ancho)), int32(px(alto))}
	user32.NewProc("AdjustWindowRect").Call(uintptr(unsafe.Pointer(&r)), estilo, 0)
	w, h := uintptr(r.der-r.izq), uintptr(r.aba-r.arr)
	sw, _, _ := user32.NewProc("GetSystemMetrics").Call(0)
	sh, _, _ := user32.NewProc("GetSystemMetrics").Call(1)
	_, trae, _ := revisa(addonZip)
	t, _ := syscall.UTF16PtrFromString("Instalador de LeveOever " + trae)
	v.h, _, _ = pCreateWindow.Call(0, uintptr(unsafe.Pointer(nombre)), uintptr(unsafe.Pointer(t)), estilo, (sw-w)/2, (sh-h)/2, w, h, 0, 0, inst, 0)
	if v.h == 0 {
		os.Exit(1)
	}
	v.addons = busca()
	v.repetido = v.addons != "" && instalada(v.addons) != "" && aceptados()
	crea()
	marca(v.auto, programado())
	ve(pHola)
	pShowWindow.Call(v.h, 5)
	user32.NewProc("SetForegroundWindow").Call(v.h)
	pSetFocus.Call(v.seguir)

	var m struct {
		h       uintptr
		msg     uint32
		w, l    uintptr
		hora    uint32
		x, y    int32
		reserva uint32
	}
	for {
		r, _, _ := user32.NewProc("GetMessageW").Call(uintptr(unsafe.Pointer(&m)), 0, 0, 0)
		if int32(r) <= 0 {
			return
		}
		if si, _, _ := user32.NewProc("IsDialogMessageW").Call(v.h, uintptr(unsafe.Pointer(&m))); si != 0 {
			continue
		}
		user32.NewProc("TranslateMessage").Call(uintptr(unsafe.Pointer(&m)))
		user32.NewProc("DispatchMessageW").Call(uintptr(unsafe.Pointer(&m)))
	}
}
