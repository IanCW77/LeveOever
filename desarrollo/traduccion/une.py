#!/usr/bin/env python3
"""Mete los consejos traducidos (consejos_es.txt) en Datos/Textos_es.lua y limpia
los códigos internos de guía de Datos/Textos_en.lua ("on 40-50/05" -> "in the Hinterlands guide").
Uso: python3 -I une.py [carpeta del addon]. Se puede ejecutar varias veces."""
import re, sys, os
AQUI = os.path.dirname(os.path.abspath(__file__))
ADDON = sys.argv[1] if len(sys.argv) > 1 else os.path.join(AQUI, '../../addon/LeveOever')
EN, ES = (os.path.join(ADDON, 'Datos', f) for f in ('Textos_en.lua', 'Textos_es.lua'))

# --- inglés
AL = {'30-40/04b': 'the next Stranglethorn Vale guide', '30-40/06': 'the Badlands guide', '40-50/02': 'the next Badlands guide',
      '40-50/04': 'the Tanaris guide', '40-50/05': 'the Hinterlands guide', '50-60/03': 'the Winterspring guide'}
HO = {'30-40/01': 'the Hillsbrad Foothills guide', '30-40/03': 'the first Stranglethorn Vale guide', '30-40/04': 'the Dustwallow Marsh guide',
      '30-40/05': 'the Arathi Highlands guide', '40-50/01b': 'the Riverglades guide', '40-50/02': 'the next Stranglethorn Vale stop',
      '40-50/03': 'the Dustwallow Marsh guide', '40-50/04': 'the Tanaris guide', '40-50/05': 'the Hinterlands guide', '40-50/06': 'the Azshara guide',
      '50-60/02': 'the Felwood guide', '50-60/03': 'the Winterspring guide', '50-60/04': 'the Azshara guide', '50-60/05': 'the Plaguelands guide'}
NOMBRE = {'01-burning-steppes': 'the Burning Steppes guide', '04-western-plaguelands': 'the Western Plaguelands guide'}
CODIGO = re.compile(r"(\b(?:on|in|for|of) )?(\d\d-\d\d/\d\d[a-z]?)(?:-[a-z]+(?:-[a-z]+)*)?('s)?")
PRIMERA_HORDA = 5400

def limpia(k, s):
    s = s.replace(' Collectibles, Mounts · Level 40 lists every colour.', '')
    s = s.replace(' (Collectibles, Mounts · Level 40, Horse)', '')
    s = s.replace(': Collectibles, Mounts · Level 40 has a guide for each.', '.')
    s = s.replace('right-click the follow-up quest in the guide and choose Skip this quest.', 'skip the follow-up quest in the guide.')
    def c(m):
        t = (AL if k < PRIMERA_HORDA else HO)[m[2]]
        return ({'on ': 'during ', 'in ': 'during '}.get(m[1], m[1] or '')) + t + (m[3] or '')
    s = CODIGO.sub(c, s)
    for a, b in NOMBRE.items():
        s = s.replace('on ' + a, 'during ' + b).replace('in ' + a, 'during ' + b).replace(a, b)
    return s

lineas = open(EN, encoding='utf-8').read().split('\n')
ini = next(i for i, l in enumerate(lineas) if l.startswith('LF.TextosEN')) + 1
en, cambiados = {}, 0
for i in range(ini, len(lineas)):
    m = re.fullmatch(r'"(.*)",?', lineas[i])
    if not m:
        break
    k = i - ini + 1
    n = limpia(k, m[1])
    if n != m[1]:
        cambiados += 1
        lineas[i] = lineas[i].replace(m[1], n)
    en[k] = n
open(EN, 'w', encoding='utf-8').write('\n'.join(lineas))

# --- español
FICHA = re.compile(r'\{[a-z]+:[^}]*\}')
nuevo = {}
for l in open(os.path.join(AQUI, 'consejos_es.txt'), encoding='utf-8'):
    l = l.rstrip('\n')
    if not l or l[0] == '#':
        continue
    k, v = l.split('|', 1)
    k = int(k)
    f = FICHA.findall(en[k])
    v = re.sub(r'\{(\d+)\}', lambda m: f[int(m[1]) - 1], v)
    v = re.sub(r'\\(?!n)', r'\\\\', v).replace('"', '\\"')
    nuevo[k] = v
t = open(ES, encoding='utf-8').read().split('\n')
ini = next(i for i, l in enumerate(t) if l.startswith('LF.TextosES')) + 1
fin = next(i for i in range(ini, len(t)) if t[i].startswith('}'))
viejo, fuera = {}, []
for l in t[ini:fin]:
    m = re.fullmatch(r'\[(\d+)\]=(".*"),?', l)
    if m: viejo[int(m[1])] = m[2]
    elif l.strip(): fuera.append(l)
assert not fuera, fuera[:3]
pisados = [k for k in nuevo if k in viejo and viejo[k] != f'"{nuevo[k]}"']
for k, v in nuevo.items():
    viejo[k] = f'"{v}"'
t[ini:fin] = [f'[{k}]={viejo[k]},' for k in sorted(viejo)]
open(ES, 'w', encoding='utf-8').write('\n'.join(t))
sin = [k for k in en if k not in viejo and re.search(r'[A-Za-z]{2}', FICHA.sub('', en[k]))]
print(f'inglés: {len(en)} textos, {cambiados} limpiados; español: {len(viejo)} textos, {len(nuevo)} de consejos_es.txt, {len(pisados)} cambiados; con palabras y sin español: {len(sin)}')
for k in sin[:20]: print(k, en[k][:120])
