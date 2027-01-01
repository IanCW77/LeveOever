# Escribe Datos/Zona.lua: todas las misiones que se pueden tomar en el mundo, quién las da, qué piden y dónde aparece cada enemigo u objeto.
#   python3 -I zona.py <carpeta del repositorio polestar> [carpeta del addon]
# Todo sale de forever-db (GPL-3.0). Fuera quedan las que el addon no debe recomendar: repetibles, JcJ, bandas, mazmorras, eventos y profesiones.
import sys,os,re,json,math,collections
AQUI=os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0,AQUI); import base
POL=sys.argv[1].rstrip('/'); ADD=(sys.argv[2] if len(sys.argv)>2 else AQUI+'/../../addon/LeveOever').rstrip('/')
B=base.Base(POL+'/forever-db'); MUNDO=(0,1,2991,2997)
OFICIO={int(q) for q,d in json.load(open(POL+'/forever-db/corrections/quests.json')).items() if isinstance(d,dict) and 'skillLevel' in d.get('set',{})}
RAZA={0:'Human',1:'Orc',2:'Dwarf',3:'NightElf',4:'Scourge',5:'Tauren',6:'Gnome',7:'Troll',32:'ASkyborne',33:'HSkyborne'}
CLASE={0:'WARRIOR',1:'PALADIN',2:'HUNTER',3:'ROGUE',4:'PRIEST',6:'SHAMAN',7:'MAGE',8:'WARLOCK',10:'DRUID'}
LET={'Human':'H','Orc':'O','Dwarf':'D','NightElf':'N','Scourge':'U','Tauren':'T','Gnome':'G','Troll':'R','ASkyborne':'A','HSkyborne':'K'}
CLET={'WARRIOR':'w','PALADIN':'p','HUNTER':'h','ROGUE':'r','PRIEST':'s','SHAMAN':'c','MAGE':'m','WARLOCK':'b','DRUID':'d'}
# Lo que ya sabe la ruta: qué misiones toma, cuáles se excluyen entre sí y qué persigue.
ruta,cl,claves=set(),collections.defaultdict(set),set()
for f in('Rutas_Alianza','Rutas_Horda','Rutas_Neutral','Clases','Anadidos','Area'):
    for l in open(f'{ADD}/Datos/{f}.lua',encoding='utf-8'):
        if not re.match(r'G\w',l): continue
        F=l.rstrip('\n')[1:].split('\t'); k=dict(x.split('=',1) for x in F[1:] if '=' in x)
        if F[0]=='accept' and 'q' in k:
            ruta.add(int(k['q'])); cl[int(k['q'])]|={int(x) for x in re.findall(r'\d+',k.get('cl',''))}
        if 'fk' in k: claves.add(k['fk'])
        if F[0]=='kill' and 'n' in k: claves.add('n'+k['n'])
        if F[0]=='interact' and 'b' in k: claves.add('o'+k['b'])
K={'npc':'n','object':'o'}; DE={'n':'npc','o':'object'}
def sitios(c): return [p for p in B.sitios(DE[c[0]],int(c[1:])) if p[0] in MUNDO and B.en(*p)]
def fuentes(i):
    v=[x for x in B.src[i] if x['kind'] in K and sitios(K[x['kind']]+str(x['id']))]
    buenas=[x for x in v if x['kind']=='object' or (x.get('chance') or 0)>=5] or v
    buenas.sort(key=lambda x:-(x.get('chance') or 100)); return [K[x['kind']]+str(x['id']) for x in buenas[:10]]
def objetivos(q):
    r=[]
    for o in sorted(B.obj[q],key=lambda o:o['n']):
        t=o.get('target')
        c=fuentes(t) if o['kind']=='item' and t else ['n%d'%t] if o['kind'] in('kill','talk') and t else ['o%d'%t] if o['kind']=='object' and t else []
        r.append((o['n'],{'item':'i','kill':'k','object':'o','talk':'t','event':'e'}[o['kind']],t,c))
    return r
def bits(m,D): return None if not m else {v for b,v in D.items() if m>>b&1}
migas=collections.defaultdict(set)
for q,v in B.pre.items():
    for r in v:
        if r.get('breadcrumb'): migas[r['pre']].add(q)
filas=[]; nombres=collections.defaultdict(set); fuera=collections.Counter(); origen={}
for q,d in sorted(B.Q.items()):
    ob=objetivos(q)
    if q in ruta:
        for n,k,t,c in ob:
            claves|=set(c)
            if k=='i' and c: origen[t]=c
    tit=d.get('title') or ''
    if not tit or re.search(r'[<\[]|REUSE|NYI|UNUSED|DEPREC|Donation',tit): fuera['sin título o reservada']+=1; continue
    if d.get('repeatable'): fuera['repetible']+=1; continue
    if d.get('type') in(41,62,81,82,84): fuera['JcJ, banda o mazmorra']+=1; continue
    if q in OFICIO or not d.get('zone_area') and not d.get('classes') and q not in ruta: fuera['evento o profesión']+=1; continue
    if not d.get('level') or not d.get('min_level'): fuera['sin nivel']+=1; continue
    ini=[K[x['kind']]+str(x['id']) for x in B.ini[q] if x['kind'] in K]; ini=[c for c in ini if sitios(c)]
    fin=[K[x['kind']]+str(x['id']) for x in B.fin[q] if x['kind'] in K]; fin=[c for c in fin if sitios(c)]
    if not ini or not fin: fuera['sin posición']+=1; continue
    # ¿Se hace y se entrega en la misma zona donde se toma, o a menos de 1500 yardas? Solo entonces se recomienda fuera de la ruta.
    P=[p for c in ini for p in sitios(c)]
    zonas={B.en(*p)[0] for p in P}
    def cerca(cs,R=1500): return any(B.en(*a)[0] in zonas for c in cs for a in sitios(c)) or any(a[0]==b[0] and math.dist(a[1:],b[1:])<=R for c in cs for a in sitios(c) for b in P)
    local=cerca(fin) and all(cerca(c) for n,k,t,c in ob if k!='e')
    elite=d.get('type')==1 or any(k=='k' and (B.NPC.get(t) or {}).get('rank') in(1,2,3) for n,k,t,c in ob) or any(k=='i' and c and all(x[0]=='n' and (B.NPC.get(int(x[1:])) or {}).get('rank') in(1,2,3) for x in c) for n,k,t,c in ob)
    r=bits(d.get('races'),RAZA); lado={1:{'H','D','N','G','A'},2:{'O','U','T','R','K'}}.get(d.get('side'))
    rz=''.join(sorted(LET[x] for x in r)) if r is not None else ''.join(sorted(lado)) if lado else ''
    if r is not None and lado: rz=''.join(sorted(set(rz)&lado))
    if r is not None and not rz: fuera['sin raza jugable']+=1; continue
    c=bits(d.get('classes'),CLASE); cs='' if c is None else ''.join(sorted(CLET[x] for x in c))
    if c is not None and not cs: fuera['sin clase']+=1; continue
    pr=[x['pre'] for x in B.pre[q] if x['mode']=='any' and not x.get('breadcrumb')]; pa=[x['pre'] for x in B.pre[q] if x['mode']=='all' and not x.get('breadcrumb')]
    for x in ini+fin: nombres[DE[x[0]]].add(int(x[1:]))
    claves|=set(ini)|set(fin)
    for n,k,t,x in ob: claves|=set(x)
    J=lambda v:','.join(map(str,v))
    filas.append('\t'.join([str(q),str(d['level']),str(d['min_level']),('L' if local else '')+('E' if elite else ''),rz,cs,J(pr),J(pa),J(sorted(migas[q])),J(sorted(cl[q]-{q})),J(ini),J(fin),';'.join(f"{n}{k}{t or ''}:{J(x)}" for n,k,t,x in ob)]))
def puntos(c):
    d=collections.defaultdict(list)
    for m,n,o in sitios(c):
        if all((n-a)**2+(o-b)**2>144 for a,b in d[m]): d[m].append((round(n),round(o)))
    return '|'.join('%d:%s'%(m,';'.join('%d,%d'%p for p in v)) for m,v in sorted(d.items()))
S=['%s=%s'%(c,puntos(c)) for c in sorted(claves,key=lambda c:(c[0],int(c[1:]))) if sitios(c)]
# Nombres que el addon aún no tiene
def tabla(loc):
    d=collections.defaultdict(dict)
    if loc=='enUS':
        for k,T in(('npc',B.NPC),('object',B.OBJ)): d[k]={i:v.get('name') for i,v in T.items()}
        return d
    x=open(f'{POL}/addon/Polestar_{loc}/Names.lua',encoding='utf-8').read()
    for m in re.finditer(r'R\("(npc|object)", \d+, \d+, \[(=*)\[(.*?)\]\2\]\)',x,re.S):
        for l in re.finditer(r'(?m)^(\d+)\t(.*)$',m[3]): d[m[1]][int(l[1])]=re.sub(r'%([0-9A-Fa-f]{2})',lambda h:chr(int(h[1],16)),l[2])
    return d
N=[]; falta=0
for loc in('enUS','esES','esMX'):
    t=tabla(loc); tiene=''.join(open(f'{ADD}/Datos/{f}.lua',encoding='utf-8').read() for f in(f'Nombres_{loc}',))
    for k in('npc','object'):
        m=re.search(k+r'=\[==\[\n(.*?)\]==\]',tiene,re.S); ya={int(x) for x in re.findall(r'(?m)^(\d+)=',m[1])} if m else set()
        v=[(i,t[k].get(i)) for i in sorted(nombres[k]-ya)]; falta+=sum(1 for i,x in v if not x) if loc=='esMX' else 0
        N.append('nombres("%s", "%s", [==[\n%s\n]==])'%(loc,k,'\n'.join('%d=%s'%x for x in v if x[1])))
open(ADD+'/Datos/Zona.lua','w',encoding='utf-8',newline='\n').write('''-- Misiones de cada zona y puntos donde aparece lo que piden. Lo escribe desarrollo/tools/zona.py con datos de forever-db (GPL-3.0). Ver CREDITOS.txt.
local _, LF = ...
-- misión, nivel, nivel mínimo, L = se hace en la misma zona y E = élite, razas, clases, previas (una), previas (todas), a cuál lleva, excluyentes, quién la da, quién la recibe, objetivos
LF.Misiones = [==[
%s
]==]
-- n = personaje, o = objeto del mundo; continente:norte,oeste
LF.Sitios = [==[
%s
]==]
-- objeto de misión de la ruta = de dónde sale
LF.Origen = [==[
%s
]==]
local function nombres(idioma, tipo, texto)
	local n = LF.Nombres and LF.Nombres[idioma]
	if n then n[tipo] = (n[tipo] or "") .. "\\n" .. texto .. "\\n" end
end
%s
'''%('\n'.join(filas),'\n'.join(S),'\n'.join('%d=%s'%(i,','.join(c)) for i,c in sorted(origen.items())),'\n'.join(N)))
print(len(filas),'misiones;',sum('L' in f.split('\t')[3] for f in filas),'locales;',len(S),'claves;',sum(s.count(',') for s in S),'puntos; nombres sin español',falta,dict(fuera)); print(os.path.getsize(ADD+'/Datos/Zona.lua')//1024,'KB')
