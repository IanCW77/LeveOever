# Repasa Datos/Talentos.lua contra el árbol del cliente: nodo, hechizo, casilla, rangos, requisitos y puntos por fila.
#   python3 talentos_cliente.py extrae <carpeta con los CSV de wago.tools>  -> datos_cliente/talentos.json y prueba/arboles.lua
#   python3 talentos_cliente.py arregla                                      -> pone en Talentos.lua el nodo y el hechizo del cliente
#   python3 talentos_cliente.py revisa                                       -> comprueba cada plan punto por punto
import csv,re,sys,os,json,collections
B=os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
J=B+'/datos_cliente/talentos.json'; T=os.path.join(os.path.dirname(B),'addon/LeveOever/Datos/Talentos.lua')
def grupos(v,h):
    o=[]
    for x in sorted(set(v)):
        if o and x-o[-1][1]<=h: o[-1][1]=x
        else: o.append([x,x])
    return o
def cual(g,v): return next(i+1 for i,(a,b) in enumerate(g) if a<=v<=b)
def clases():
    t=open(T,encoding='utf-8').read()
    for m in re.finditer(r'LF\.Talentos\.(\w+) = \{ arbol=(\d+), .*?n=\{\n(.*?)\n\}, planes=\{\n(.*?)\n\}\}',t,re.S):
        N=[list(re.match(r'\{(\d+),(\d+),(\d+),(\d+),(\d+),(\d+),"(.*)"\}',l).groups()) for l in m[3].split('\n')]
        yield m[1],int(m[2]),N,m[4]
def extrae(D):
    R=lambda t:list(csv.DictReader(open(f'{D}/{t}.csv',encoding='utf-8')))
    sp={int(r['ID']):r['Name_lang'] for r in R('spell_enUS')}
    ent={int(r['ID']):r for r in R('TraitNodeEntry')}; de={int(r['ID']):r for r in R('TraitDefinition')}
    ne={int(r['TraitNodeID']):int(r['TraitNodeEntryID']) for r in R('TraitNodeXTraitNodeEntry')}
    cond={int(r['ID']):r for r in R('TraitCond')}; gc=collections.defaultdict(list); gn=collections.defaultdict(set)
    for r in R('TraitNodeGroupXTraitCond'): gc[int(r['TraitNodeGroupID'])].append(int(r['TraitCondID']))
    for r in R('TraitNodeGroupXTraitNode'): gn[int(r['TraitNodeID'])].add(int(r['TraitNodeGroupID']))
    nodos=R('TraitNode'); edge=R('TraitEdge'); out={}
    for c,ar,N,_ in clases():
        L=[]
        for r in nodos:
            if int(r['TraitTreeID'])!=ar: continue
            n=int(r['ID']); e=ent[ne[n]]; d=de[int(e['TraitDefinitionID'])]; s=int(d['SpellID'])
            L.append(dict(n=n,s=s,nom=d['OverrideName_lang'] or sp.get(s,''),x=int(r['PosX']),y=int(r['PosY']),max=int(e['MaxRanks'])))
        xs=[i['x'] for i in L]; rg=grupos(xs,1200); fg=grupos([i['y'] for i in L],100)
        for i in L:
            i['r']=cual(rg,i['x']); a,b=rg[i['r']-1]; i['f']=cual(fg,i['y']); i['c']=cual(grupos([x for x in xs if a<=x<=b],100),i['x'])
        ids={i['n']:i for i in L}
        for i in L: i['pre']=[]
        for r in edge:
            a,b=int(r['LeftTraitNodeID']),int(r['RightTraitNodeID'])
            if a in ids and b in ids and int(r['Type']) in (2,3): lo,hi=(a,b) if ids[a]['f']<=ids[b]['f'] else (b,a); ids[hi]['pre'].append(lo)
        out[c]=dict(arbol=ar,nodos=L)
    json.dump(out,open(J,'w',encoding='utf-8'),ensure_ascii=False,indent=0)
    o=['-- Árboles del cliente 1.60.1.71619 (wago.tools): {nodo, hechizo, nombre, x, y, rangos, rama, fila, {requisitos}}\nreturn {']
    for c,d in out.items():
        o.append(f'{c} = {{ arbol = {d["arbol"]},'+' '.join('{%d,%d,%s,%d,%d,%d,%d,%d,{%s}},'%(i['n'],i['s'],json.dumps(i['nom'],ensure_ascii=False),i['x'],i['y'],i['max'],i['r'],i['f'],','.join(map(str,i['pre']))) for i in d['nodos'])+'},')
    open(B+'/prueba/arboles.lua','w',encoding='utf-8').write('\n'.join(o)+'\n}\n')
def arregla():
    D=json.load(open(J,encoding='utf-8')); t=open(T,encoding='utf-8').read(); n=0
    for c,ar,N,_ in clases():
        por=collections.defaultdict(list)
        for i in D[c]['nodos']: por[i['nom']].append(i)
        for a in N:
            v=[i for i in por[a[6]] if [str(i['r']),str(i['f']),str(i['c'])]==a[2:5]] or por[a[6]]
            assert len(v)==1,(c,a,v)
            i=v[0]; assert i['max']==int(a[5]) and [str(i['r']),str(i['f']),str(i['c'])]==a[2:5],(c,a,i)
            vieja='{'+','.join(a[:6])+f',"{a[6]}"}}'; nueva='{%d,%d,'%(i['n'],i['s'])+','.join(a[2:6])+f',"{a[6]}"}}'
            if vieja!=nueva:
                ini=t.index('LF.Talentos.'+c); p=t.index(vieja,ini); t=t[:p]+nueva+t[p+len(vieja):]; n+=1; print(c,vieja,'->',nueva)
    open(T,'w',encoding='utf-8').write(t); print('cambiados',n)
def revisa():
    D=json.load(open(J,encoding='utf-8')); mal=0; planes=0
    for c,ar,N,pl in clases():
        ids={i['n']:i for i in D[c]['nodos']}
        if len({a[0] for a in N})!=len(ids): mal+=1; print(c,'nodos distintos')
        for a in N:
            i=ids.get(int(a[0]))
            if not i or i['nom']!=a[6] or i['s']!=int(a[1]) or i['max']!=int(a[5]): mal+=1; print(c,'no coincide',a,i)
        for m in re.finditer(r'\{k="(\w+)",r=(\d).*?p=\{([\d,]+)\}',pl):
            planes+=1; p=list(map(int,m[3].split(','))); rk=collections.Counter(); rama=collections.Counter(); tot=0
            for a,b in zip(p[::2],p[1::2]):
                i=ids[int(N[a-1][0])]
                for _ in range(b):
                    tot+=1
                    if rama[i['r']]<(i['f']-1)*5: mal+=1; print(c,m[1],tot,i['nom'],'pide',(i['f']-1)*5,'puntos en la rama y hay',rama[i['r']])
                    for q in i['pre']:
                        if rk[q]<ids[q]['max']: mal+=1; print(c,m[1],tot,i['nom'],'antes pide',ids[q]['nom'])
                    rk[i['n']]+=1; rama[i['r']]+=1
                    if rk[i['n']]>i['max']: mal+=1; print(c,m[1],tot,i['nom'],'pasa del máximo')
            if tot!=51: mal+=1; print(c,m[1],'suma',tot)
    print('planes',planes,'errores',mal); return mal
if __name__=='__main__':
    q=sys.argv[1]
    if q=='extrae': extrae(sys.argv[2])
    elif q=='arregla': arregla()
    else: sys.exit(1 if revisa() else 0)
