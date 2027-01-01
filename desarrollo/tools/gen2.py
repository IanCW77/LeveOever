import re,json,sys
import os,sys; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__))); from rutas import *
from luadata import P
from builds import *; from replay import *
A=POL+'addon/'; OUT=DATOS
s=open(A+'Polestar/Nav/TravelData.lua').read()
T=P(s,s.index('N.RegisterTravelData(')+21).tab()
print({k:len(v) for k,v in T.items() if hasattr(v,'__len__')},T['taxi'][0],T['flights'][:3] if 'flights' in T else [k for k in T])
o=['-- Viajes: maestros de vuelo, barcos, zepelines y posadas. Datos de Polestar 0.5.1 (GPL-3.0). Ver CREDITOS.txt.\nlocal _, LF = ...\n']
o.append('-- id, continente, norte, oeste, mapa, facción (1 Alianza, 2 Horda, 3 ambas)\nLF.Vuelos = {')
for t in T['taxi']:
    t=[t[k] for k in sorted(t)] if isinstance(t,dict) else t
    if len(t)>9 and t[9]: continue
    o.append('{%d,%d,%s,%s,%d,%d},'%(t[0],t[1],t[2],t[3],t[4],t[7]))
o.append('}\n-- desde, hasta, yardas\nLF.Tramos = {')
leg=[k for k,v in T.items() if isinstance(v,list) and v and isinstance(v[0],int)][0]; L=T[leg]
o.append(','.join(map(str,L))); o.append('}\n-- a: continente, norte, oeste, mapa, área / b: igual / segundos a>b, b>a, espera, facción, tipo\nLF.Transportes = {')
def e(x):
    x=[x[k] for k in sorted(x)] if isinstance(x,dict) else x
    return '{%d,%s,%s,%d,%s}'%(x[1],x[2],x[3],x[4],x[8] if len(x)>8 and x[8] else 0)
for t in T['transports']: o.append('{a=%s,b=%s,ab=%s,ba=%s,e=%s,f=%d,k="%s"},'%(e(t['a']),e(t['b']),t['ab'],t['ba'],t['waitA']/2,t['faction'],t['kind']))
for p in T['portals']:
    if p.get('item') or p.get('npc'): continue
    o.append('{a=%s,b=%s,ab=%s,e=0,f=%d,k="portal"%s},'%(e(p['a']),e(p['b']),p['seconds'],p.get('faction',3),',r="%s"'%p['race'] if p.get('race') else ''))
o.append('}\n-- área (para reconocer el nombre en cualquier idioma), continente, norte, oeste, mapa, posadero, facción, nombres en inglés\nLF.Posadas = {')
for i in T['inns']: o.append('{a=%d,c=%d,n=%s,o=%s,m=%d,npc=%d,f=%d,t={%s}},'%(i['area'],i['c'],i['wx'],i['wy'],i['map'],i['npc'],i['faction'],','.join(json.dumps(x) for x in i['names'])))
o.append('}\n'); open(OUT+'Viajes.lua','w').write('\n'.join(o)); print(len(T['inns']),'posadas')
# talentos
old=json.load(open(ARBOL_VIEJO))
o=['-- Talentos por clase y rama. Comprobados punto por punto contra el árbol del cliente 1.60.1.71619 (22-23 dic 2026).\n-- Las ramas sin cambios siguen los planes de Polestar (GPL-3.0); el resto se rehízo para este addon. Ver CREDITOS.txt.\n-- n = {nodo, hechizo, rama, fila, columna, rangos, "nombre en inglés"}; p = {índice de n, veces, ...}\nlocal _, LF = ...\nLF.Talentos = {}\n']
import glob
for f in sorted(glob.glob(POL+'talents/forever/*.json')):
    d=json.load(open(f)); c=d['class'].lower(); TR=tree(c); specs=[t['n'] for t in D[c]['trees']]
    ol={(x['tree'],x['name']):x for x in old[c]['nodes']}
    names=list(TR); idx={k:i+1 for i,k in enumerate(names)}
    o.append(f'LF.Talentos.{d["class"]} = {{ arbol={old[c]["tree"]}, ramas={{{",".join(json.dumps(x) for x in specs)}}}, mejor="{MEJOR[c]}", n={{')
    for k in names:
        x=TR[k]; q=ol.get(k); same=q and q['max']==x['max']
        o.append('{%d,%d,%d,%d,%d,%d,%s},'%(q['id'] if q else 0,q['spell'] if q else 0,specs.index(k[0])+1,x['row']+1,x['col']+1,x['max'],json.dumps(k[1])))
    o.append('}, planes={')
    pl=[]
    for b in d['builds']:
        key=b['key']
        if (c,key) in B: v=B[(c,key)]; pl.append((key,v['spec'],picks(v['seq']),v['es'],v['en'],v['aoe']))
        else: 
            es,en=OTROS[(c,key)]; pl.append((key,b['spec'],[(p['tree'],p['talent'].replace('Binding Heal','Holy Binding')) for p in b['picks']],es,en,False))
    for (cc,key),v in B.items():
        if cc==c and key not in [p[0] for p in pl]: pl.append((key,v['spec'],picks(v['seq']),v['es'],v['en'],v['aoe']))
    for key,spec,pk,es,en,aoe in pl:
        err,_=check(c,pk); assert not err and len(pk)==51,(c,key,err,len(pk))
        rl=[]
        for p in pk:
            if rl and rl[-1][0]==idx[p]: rl[-1][1]+=1
            else: rl.append([idx[p],1])
        o.append('{k="%s",r=%d,%ses=%s,en=%s,p={%s}},'%(key,specs.index(spec)+1,'aoe=true,' if aoe else '',json.dumps(es,ensure_ascii=False),json.dumps(en),','.join(f'{a},{b}' for a,b in rl)))
    o.append('}}\n'); print(c,len(names),[p[0] for p in pl])
open(OUT+'Talentos.lua','w').write('\n'.join(o))
