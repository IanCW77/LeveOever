# python3 -I recursos/dibuja.py <flecha.tga> : hace cartel.png e icono.ico. Dibujo propio: la ruta numerada y la flecha del addon.
import sys, os, math, random
from PIL import Image, ImageDraw, ImageFont, ImageFilter
aqui = os.path.dirname(os.path.abspath(__file__))
E = 3; W, H = 190 * E, 440 * E
ORO, CLARO = (232, 184, 75), (237, 232, 219)
F = '/usr/share/fonts/truetype/liberation/LiberationSerif-Bold.ttf'
im = Image.new('RGB', (W, H), (27, 34, 28)); d = ImageDraw.Draw(im)
# Curvas de nivel de un mapa
def alto(x, y): return math.sin(x / 190 + 1.2) + math.cos(y / 230) + .7 * math.sin((x + y) / 260) + .5 * math.cos((x - 2 * y) / 310)
p = im.load()
for y in range(H):
    for x in range(W):
        v = (alto(x, y) * 3.2) % 1
        if v < .05: p[x, y] = (47, 58, 46)
im = im.filter(ImageFilter.GaussianBlur(.8)); d = ImageDraw.Draw(im)
R = [(38, 392), (92, 352), (56, 296), (128, 262), (146, 200), (88, 168)]
R = [(x * E, y * E) for x, y in R]
for a, b in zip(R, R[1:]):
    n = int(math.dist(a, b) / (7 * E))
    for i in range(2, n - 1):
        x, y = a[0] + (b[0] - a[0]) * i / n, a[1] + (b[1] - a[1]) * i / n
        d.ellipse([x - 1.3 * E, y - 1.3 * E, x + 1.3 * E, y + 1.3 * E], fill=(150, 124, 62))
f = ImageFont.truetype(F, 17 * E)
for i, (x, y) in enumerate(R[:-1]): d.text((x, y), str(i + 1), font=f, fill=ORO if i == 0 else CLARO, anchor='mm', stroke_width=2 * E, stroke_fill=(20, 25, 21))
fl = Image.open(sys.argv[1]).convert('RGBA'); a = fl.getchannel('A')
def flecha(t, g): m = a.resize((t, t), Image.LANCZOS).rotate(g, Image.BICUBIC); return m
x, y = R[-1]; m = flecha(58 * E, 20); im.paste(Image.new('RGB', m.size, ORO), (x - m.width // 2, y - m.height // 2), m)
d.text((W // 2, 50 * E), 'LeveOever', font=ImageFont.truetype(F, 33 * E), fill=ORO, anchor='mm')
d.text((W // 2, 78 * E), 'Ruta del 1 al 60', font=ImageFont.truetype(F.replace('-Bold', '-Regular'), 15 * E), fill=CLARO, anchor='mm')
im.save(aqui + '/cartel.png', optimize=True)
ic = Image.new('RGBA', (256, 256)); di = ImageDraw.Draw(ic); di.rounded_rectangle([4, 4, 251, 251], 44, fill=(27, 34, 28), outline=ORO, width=10)
m = flecha(190, 0); ic.paste(Image.new('RGB', m.size, ORO), (33, 33), m)
ic.save(aqui + '/icono.ico', sizes=[(s, s) for s in (16, 20, 24, 32, 48, 64, 256)]); ic.save('/tmp/claude-0/s/658243338030/scratchpad/icono.png') if 0 else None
