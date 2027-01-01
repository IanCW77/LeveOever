#!/usr/bin/env python3
"""El cliente en español llama «Cielonato» a la raza Skyborne (ChrRaces 95 y 96, compilación 1.60.1.71619).
Uso: python3 -I nombre_raza.py archivo..."""
import re, sys
R = [('los Skyborne', 'los Cielonatos'), ('Los Skyborne', 'Los Cielonatos'), ('los Celestes', 'los Cielonatos'), ('chamanes Skyborne', 'chamanes Cielonatos'),
     ('magos Skyborne', 'magos Cielonatos'), ('druidas Skyborne', 'druidas Cielonatos'), ('misión Skyborne', 'misión de los Cielonatos'),
     ('El portal Skyborne', 'El portal de los Cielonatos'), ('portal Skyborne', 'portal de los Cielonatos'), ('Skyborne', 'Cielonato')]
for f in sys.argv[1:]:
    s = open(f, encoding='utf-8').read(); n = s
    for a, b in R: n = n.replace(a, b)
    open(f, 'w', encoding='utf-8').write(n); print(f, sum(1 for x, y in zip(s.split('\n'), n.split('\n')) if x != y))
