# Copia los mapas de caminos y el buscador de rutas de Polestar (GPL-3.0-or-later) como addons propios que se cargan solo cuando hacen falta.
#   python3 -I caminos.py <carpeta polestar> [carpeta donde está LeveOever]
# Cambios respecto al original: nombres de carpetas y de variables globales, para no chocar con Polestar si también está instalado. Nada más.
import sys,os,re,shutil
AQUI=os.path.dirname(os.path.abspath(__file__)); POL=sys.argv[1].rstrip('/')+'/addon/'; SAL=(sys.argv[2] if len(sys.argv)>2 else AQUI+'/../../addon').rstrip('/')+'/'
CARP={b'Polestar_Nav_Kalimdor':b'LeveOever_CaminosKalimdor',b'Polestar_Nav_EK':b'LeveOever_CaminosEste',b'Polestar_Nav':b'LeveOever_Caminos'}
GLOB={b'PolestarNavChokepoints':b'LeveOeverPasos',b'Polestar_NavCosts':b'LeveOeverCostes',b'Polestar_NavBackend':b'LeveOeverMotor',b'PolestarPathData':b'LeveOeverMapas',b'Polestar_NavEngine':b'LeveOeverCaminos'}
AVISO=b'-- Modified for LeveOever on 2026-12-31: only the names of the folders and of the global variables changed (GPL-3.0-or-later).\n'
def codigo(b,datos):
    for a,c in GLOB.items(): b=b.replace(a,c)
    if datos: return AVISO+b
    L=b.split(b'\n')
    for i,l in enumerate(L):
        if l.lstrip().startswith(b'--'): continue
        for a,c in CARP.items(): l=l.replace(b'"'+a+b'"',b'"'+c+b'"')
        L[i]=re.sub(rb'(?<![\w."\'])Polestar(?=\b(?!\'))',b'LeveOeverAnfitrion',l)
    return AVISO+b'\n'.join(L)
MIO=re.search(r'## Version: (\S+)',open(SAL+'LeveOever/LeveOever.toc',encoding='utf-8').read()).group(1)
TOC='''## Interface: 16001
## Title: LeveOever @V: %s
## Title-esES: LeveOever @V: %s
## Title-esMX: LeveOever @V: %s
## Group: LeveOever
## Notes: Walking maps for the LeveOever arrow. From Polestar (GPL-3.0). Loaded only when needed.
## Notes-esES: Mapas de caminos para la flecha de LeveOever. De Polestar (GPL-3.0). Se cargan solo cuando hacen falta.
## Notes-esMX: Mapas de caminos para la flecha de LeveOever. De Polestar (GPL-3.0). Se cargan solo cuando hacen falta.
## Author: Polestar; Sefu (Swiftpath); Cillian Berragan (Shortest Path Forever)
## Version: %s
## LoadOnDemand: 1
## Dependencies: %s
## X-License: GPL-3.0-or-later
## X-Website: https://github.com/fitzforge/polestar

%s
'''.replace('@V',MIO)
TIT={'Polestar_Nav':('paths','caminos','LeveOever'),'Polestar_Nav_EK':('Eastern Kingdoms paths','caminos de los Reinos del Este','LeveOever_Caminos'),'Polestar_Nav_Kalimdor':('Kalimdor paths','caminos de Kalimdor','LeveOever_Caminos')}
for a,(en,es,dep) in TIT.items():
    c=CARP[a.encode()].decode(); D=SAL+c
    if os.path.isdir(D): shutil.rmtree(D)
    orig=open(POL+a+'/'+a+'.toc',encoding='utf-8').read(); lista='\n'.join(l for l in orig.split('\n') if l and not l.startswith('#')); ver=re.search(r'## Version: (\S+)',orig).group(1)
    for r,_,F in os.walk(POL+a):
        for f in F:
            p=os.path.join(r,f); q=D+p[len(POL+a):]; os.makedirs(os.path.dirname(q),exist_ok=True)
            if f.endswith('.toc') or f=='PACK.json': continue
            b=open(p,'rb').read()
            if f.endswith('.lua'): b=codigo(b,bool(re.match(r'Nav\d+(_\d+)?\.lua|Trails\.lua|Chokepoints\.lua',f)))
            if re.match(r'Nav\d+\.lua',f): b=b.replace(b'part = "Polestar_Nav_EK"',b'part = "LeveOever_CaminosEste"').replace(b'part = "Polestar_Nav_Kalimdor"',b'part = "LeveOever_CaminosKalimdor"')
            open(q,'wb').write(b)
    if a!='Polestar_Nav': shutil.copy(POL+'Polestar_Nav/LICENSE',D+'/LICENSE')
    open(D+'/'+c+'.toc','w',encoding='utf-8').write(TOC%(en,es,es,ver,dep,lista))
    print(c,round(sum(os.path.getsize(os.path.join(r,f)) for r,_,F in os.walk(D) for f in F)/1e6,1),'MB')
