# Escribe Datos/Area.lua: la ruta de área para mago, desde el nivel 21, hecha con las rutas libres de Azeroth Pilot Reloaded (GPL-3.0).
#   python3 -I area.py <carpeta polestar> <carpeta de APR con Forever/MageAoE> [carpeta del addon]
# Quién da y recibe cada misión, los objetivos y los enemigos de cada campamento salen de forever-db (GPL-3.0).
import sys,os,re,json,glob,math,subprocess
AQUI=os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0,AQUI); import base; from area_notas import NOTAS,FUERA
POL,APR=sys.argv[1].rstrip('/'),sys.argv[2].rstrip('/'); ADD=(sys.argv[3] if len(sys.argv)>3 else AQUI+'/../../addon/LeveOever').rstrip('/')
B=base.Base(POL+'/forever-db')
RUTAS=json.loads(subprocess.run(['luajit',AQUI+'/area_vuelca.lua']+sorted(glob.glob(APR+'/Forever/MageAoE/*/*.lua')),capture_output=True,text=True,check=True).stdout)
A,H='Forever-MageAoE-Alliance-','Forever-MageAoE-Horde-'
# id, título, nivel de entrada, nivel de salida, ruta de APR, primer y último paso, mapa
PARTES=[
 ('alliance/1-duskwood','Alliance',21,23,A+'Duskwood-First-Visit',1,999,1431),('alliance/2-wetlands','Alliance',22,26,A+'Wetlands',1,999,1437),
 ('alliance/3-duskwood','Alliance',26,31,A+'Duskwood-Second-Visit',1,999,1431),('alliance/4-hillsbrad','Alliance',31,33,A+'Hillsbrad',1,999,1424),
 ('alliance/5-arathi','Alliance',33,37,A+'Leveling-Camps',1,38,1417),('alliance/6-dustwallow','Alliance',37,42,A+'Leveling-Camps',39,92,1445),
 ('alliance/7-tanaris','Alliance',42,52,A+'Leveling-Camps',93,148,1446),('alliance/8-western-plaguelands','Alliance',52,60,A+'Leveling-Camps',149,189,1422),
 ('horde/1-silverpine-hillsbrad','Horde',21,30,H+'Silverpine-Hillsbrad',1,999,1424),('horde/2-arathi-alterac','Horde',30,36,H+'Arathi-Alterac',1,999,1417),
 ('horde/3-dustwallow','Horde',36,42,H+'Leveling-Camps',1,50,1445),('horde/4-tanaris','Horde',42,52,H+'Leveling-Camps',51,116,1446),
 ('horde/5-western-plaguelands','Horde',52,58,H+'Leveling-Camps',117,197,1422),('horde/6-plaguelands','Horde',58,60,H+'Leveling-Camps',198,318,1423)]
T={}; USA={'npc':set(),'object':set(),'quest':set(),'item':set()}
def t(k,en,es): T[k]=(en,es); return k
def tit(tipo,i): USA[tipo].add(i); return t('ar%s%d'%(tipo[0],i),'{%s:%d}'%(tipo,i),'{%s:%d}'%(tipo,i))
def nota(p):
    v=[]
    for c in('Note','ExtraLineText'):
        x=p.get(c); v+=[x] if isinstance(x,str) else x or []
    v=[k for k in dict.fromkeys(v) if k not in FUERA]
    for k in v: assert k in NOTAS,k
    b=[i for i in (p.get('Button') or {}).values() if isinstance(i,int)]
    en,es=[NOTAS[k][0] for k in v],[NOTAS[k][1] for k in v]
    for i in dict.fromkeys(b): USA['item'].add(i); en.append('Use {item:%d}.'%i); es.append('Usa {item:%d}.'%i)
    if not en: return None
    return t('an'+'_'.join([str(list(NOTAS).index(k)) for k in v]+['i%d'%i for i in dict.fromkeys(b)]),' '.join(en),' '.join(es))
# Posiciones: APR da mapa (x, y en %) o mundo (x = oeste, y = norte)
MAPA=B.mapa
def mundo(m,x,y): r=MAPA[m]; return r['map'],r['top']-(r['top']-r['bottom'])*y/100,r['left']-(r['left']-r['right'])*x/100
def lugar(p,zona):
    c=p.get('Coord')
    if not c: return None
    if 'm' in c: return dict(m=c['m'],xy=(c['x'],c['y']),w=mundo(c['m'],c['x'],c['y']))
    z=zona if isinstance(zona,int) else (zona or [None])[0] if isinstance(zona,list) else None
    if z not in MAPA: return None
    w=(MAPA[z]['map'],c['y'],c['x']); return dict(m=z,xy=None,w=w)
def dist(a,b): return math.hypot(a[1]-b[1],a[2]-b[2]) if a[0]==b[0] else 1e9
def pos(l):
    if not l: return {}
    if l['xy']: return dict(m=l['m'],p='%g,%g'%l['xy'])
    return dict(m=l['m'],w='%d,%g,%g'%l['w'])
def g(tipo,**k): return ('G'+tipo,{a:v for a,v in k.items() if v is not None and v!=''})
def linea(m): return m[0]+''.join('\t%s=%s'%(a,v) for a,v in m[1].items())
# Lo que ya sabe el addon de cada misión: grupo, mazmorra, previas y cómo se hace cada objetivo
SABE={'accept':{},'turnin':{},'obj':{},'fp':{}}
for f in('Rutas_Alianza','Rutas_Horda','Clases'):
    for l in open(f'{ADD}/Datos/{f}.lua',encoding='utf-8'):
        if l[:1]!='G': continue
        c=l.rstrip('\n').split('\t'); k=dict(x.split('=',1) for x in c[1:] if '=' in x); ti=c[0][1:]
        if ti in('accept','turnin'): SABE[ti].setdefault(int(k['q']),k)
        elif ti=='getfp': SABE['fp'].setdefault(int(k['nd']),k)
        elif k.get('q') and k.get('oi'): SABE['obj'].setdefault((int(k['q']),int(k['oi'])),[]).append((ti,k))
def quien(lista,l):
    v=[(min([dist(l['w'],p) for p in B.sitios(r['kind'],r['id'])] or [1e8]) if l else 0,r['kind'],r['id']) for r in lista if r['kind'] in('npc','object')]
    return min(v)[1:] if v else (None,None)
def quienk(k,i): USA[k].add(i) if k else None; return {'n' if k=='npc' else 'b':i} if k else {}
def acepta(q,l,p):
    Q=B.Q.get(q)
    if not Q: AVISO.add('misión %d no está en forever-db'%q); return []
    USA['quest'].add(q); s=SABE['accept'].get(q,{}); it=[r['id'] for r in B.ini[q] if r['kind']=='item']; k,i=quien(B.ini[q],l)
    pr=s.get('pr') or ','.join(str(r['pre']) for r in B.pre[q] if r['mode']=='any' and not r.get('breadcrumb')); pa=s.get('pa') or ','.join(str(r['pre']) for r in B.pre[q] if r['mode']=='all' and not r.get('breadcrumb'))
    grupo=s.get('g') or ('g%d'%Q['group'] if (Q.get('group') or 0)>1 else None)
    if not k and it: USA['item'].add(it[0]); return [g('accept',q=q,i=it[0],g=grupo,ql=Q.get('level'),ml=Q.get('min_level'),pr=pr,pa=pa,**pos(l))]
    return [g('accept',q=q,**quienk(k,i),g=grupo,ql=Q.get('level'),ml=Q.get('min_level'),pr=pr,pa=pa,cl=s.get('cl'),**pos(l))]
def entrega(q,l): USA['quest'].add(q); k,i=quien(B.fin[q],l); return g('turnin',q=q,**quienk(k,i),g=SABE['turnin'].get(q,{}).get('g'),**pos(l))
def cerca(k,i,l,zona,n=8):
    v=B.sitios(k,i)
    if l: v=sorted((p for p in v if dist(p,l['w'])<450),key=lambda p:dist(p,l['w']))
    elif zona in MAPA:
        r=MAPA[zona]; v=[p for p in v if p[0]==r['map'] and r['bottom']<=p[1]<=r['top'] and r['right']<=p[2]<=r['left']]
    paso=max(1,len(v)//n); return v[::paso][:n]
def objetivo(q,oi,l,zona,op=None):
    USA['quest'].add(q); o=next((x for x in B.obj[q] if x['n']==oi),None); s=SABE['obj'].get((q,oi)); k={}
    if o and o['kind']=='kill': tipo='kill'; k=dict(n=o['target'],c=o.get('count')); de=('npc',o['target']); r=B.NPC.get(o['target'],{}); k['kl']=r.get('level_min'); k['g']='e%s'%r.get('level_max') if r.get('rank') in(1,2) else None
    elif o and o['kind']=='item':
        tipo='collect'; f=[x for x in sorted(B.src[o['target']],key=lambda x:-(x.get('chance') or 0)) if x['kind'] in('npc','object')]
        if l: f=[x for x in f if cerca(x['kind'],x['id'],l,None,1)] or f
        fk=(f[0]['kind'],f[0]['id']) if f else None; k=dict(i=o['target'],c=o.get('count'),fk=fk and ('n%d' if fk[0]=='npc' else 'o%d')%fk[1]); de=fk; USA['item'].add(o['target'])
    elif s: tipo,x=s[0]; k={a:x[a] for a in('n','i','b','c','fk','g') if a in x}; de=('npc',int(x['n'])) if x.get('n') else ('object',int(x['b'])) if x.get('b') else None
    else: tipo='complete'; de=None
    if de: USA[de[0]].add(de[1])
    for a,b in(('n','npc'),('b','object'),('i','item')):
        if k.get(a): USA[b].add(int(k[a]))
    P={}
    if not op:
        v=cerca(*de,l,zona) if de else []
        P=pos(l)
        if not P and v: m=B.en(*v[0]); P=dict(m=zona if zona in MAPA else m and m[0],w='%d,%g,%g'%v[0])
        if P and len(v)>1: P['sp']='w'+';'.join('%d,%g,%g'%x for x in v)
    gr=k.pop('g',None) or SABE['accept'].get(q,{}).get('g')
    return g(tipo,q=q,**k,oi=oi,op=op,g=gr,**P)
# Enemigos de un campamento: los más numerosos cerca del punto, de un nivel que se pueda matar en grupo y sin élites
OBJ_DE={}
def enemigos(l,nivel,radio=110):
    c={}
    for (k,i),v in B.sp.items():
        if k!='npc': continue
        r=B.NPC.get(i) or {}
        if r.get('rank') or r.get('subname') or not (nivel-9<=(r.get('level_min') or 0) and (r.get('level_max') or 99)<=nivel+3): continue
        n=sum(1 for p in v if 'x' in p and dist((p['map'],p['x'],p['y']),l['w'])<radio)
        if n>=3: c[i]=n
    if not c and radio<200: return enemigos(l,nivel,200)
    v=sorted(c,key=lambda i:-c[i])[:3]
    for i in v: USA['npc'].add(i)
    return v
POSADAS=[(int(a),(int(c),float(n),float(o)),int(npc),int(f)) for a,c,n,o,npc,f in re.findall(r'\{a=(\d+),c=(\d+),n=([-\d.]+),o=([-\d.]+),m=\d+,npc=(\d+),f=(\d)',open(ADD+'/Datos/Viajes.lua',encoding='utf-8').read())]
MAESTRO={c:[(i,p) for i,r in B.NPC.items() if r.get('subname')=='Mage Trainer' for p in B.sitios('npc',i) if (B.en(*p) or [0])[0]==c or (MAPA[c]['map']==p[0] and MAPA[c]['bottom']<=p[1]<=MAPA[c]['top'] and MAPA[c]['right']<=p[2]<=MAPA[c]['left'])] for c in(1453,1455,1454,1458,1456)}
TELE={3561:1453,3562:1455,3567:1454,3563:1458,3566:1456}
t('ar_tren','{spell:%d}','{spell:%d}')
for s,c in TELE.items(): t('artr%d'%s,'Train in {zone:%d}'%c,'Entrena en {zone:%d}'%c); t('artn%d'%s,'{spell:%d} takes you there. Buy the rune before you leave the city.'%s,'{spell:%d} te lleva hasta allí. Compra la runa antes de salir de la ciudad.'%s)
del T['ar_tren']
def cond(d,no=False):
    W=[]; N=lambda x:('!' if no else '')+x; I=lambda x:('' if no else '!')+x
    for k,v in d.items():
        v=v if isinstance(v,list) else [v]
        if k=='IsQuestUncompleted': W+=[I('turnedin=%d'%q) for q in v]
        elif k=='IsQuestCompleted': W+=[N('turnedin=%d'%q) for q in v]
        elif k=='IsQuestOnQuest': W+=[N('onquest=%d'%q) for q in v]
        elif k=='IsQuestNotOnQuest': W+=[I('onquest=%d'%q) for q in v]
        elif k=='IsQuestReadyForTurnIn': W+=[N('complete=%d'%q) for q in v]
        elif k=='MinLevel' and v[0]>1: W.append(N('level=>=%d'%v[0]))
        elif k=='SkipForLvl': W.append(N('level=<%d'%v[0]))
        elif k=='HasSpell': W+=[N('knows=%d'%q) for q in v]
        elif k=='ItemCount':
            for x in v: W.append((N if x['operator'] in('>=','>') else I)('has=%d/%d'%(x['itemID'],x['count'])))
        elif k=='Not': W+=[y for x in v for y in cond(x,not no)]
        elif k=='AllOf' and not no: W+=[y for x in v for y in cond(x)]
    return list(dict.fromkeys(W))
AVISO=set(); SAL=[]
# Un objetivo solo acompaña a un paso si se puede hacer en esa zona
def ayuda(q,oi,zona,zonasQ):
    o=next((x for x in B.obj[q] if x['n']==oi),None); de=[]
    if o and o['kind']=='kill': de=[('npc',o['target'])]
    elif o and o['kind']=='item': de=[(x['kind'],x['id']) for x in B.src[o['target']] if x['kind'] in('npc','object')]
    if de: return any(cerca(k,i,None,zona,1) for k,i in de)
    return zona in zonasQ.get(q,())
def montura(fac):
    f='Rutas_Alianza' if fac=='Alliance' else 'Rutas_Horda'; L=open(f'{ADD}/Datos/{f}.lua',encoding='utf-8').read().split('\n'); o=[]; dentro=False; vistos=set()
    ini=next(i for i,l in enumerate(L) if 'id="%s/40-50/01-stranglethorn-vale"'%fac.lower() in l); R={'Alliance':{97170:'Human',97188:'Gnome'},'Horde':{97194:'Orc',97200:'Troll',97203:'Scourge'}}[fac]
    for i in range(ini,len(L)):
        if L[i].startswith(']==]'): break
        if L[i].startswith('S'):
            b=[L[i]]; j=i+1
            while L[j][:1] in('G','C') and L[j]: b.append(L[j]); j+=1
            m=[q for q in R if re.search(r'q=%d\b'%q,'\n'.join(b))]
            if m and (m[0],b[1].split('\t')[0]) not in vistos:
                vistos.add((m[0],b[1].split('\t')[0])); b[0]=re.sub(r'\ton=[^\t]*','',b[0])+'\ton=r:'+R[m[0]]; o+=b
    return o
for num,(gid,fac,mn,mx,ruta,a,z,mapa) in enumerate(PARTES):
    P=RUTAS[ruta][a-1:z]; pasos=[]; zona=mapa; puesta=False; zonasQ={}
    for p in RUTAS[ruta]:
        for c in('PickUp','Done'):
            for q in p.get(c) or []: zonasQ.setdefault(q,set()).add(p.get('Zone') if isinstance(p.get('Zone'),int) else None)
    def mete(titulo,n,w,metas,on=None,via=None,l=None):
        ult=pasos[-1] if pasos else None
        junta=ult and not via and not ult['via'] and l and ult['l'] and dist(l['w'],ult['l']['w'])<12 and ult['w']==w and ult['on']==on and (ult['n']==n or not n or not ult['n']) and all(m[0] in('Gaccept','Gturnin') for m in metas+ult['metas'])
        if junta: ult['metas']+=[m for m in metas if m not in ult['metas']]; ult['n']=ult['n'] or n; return
        pasos.append(dict(t=titulo,n=n,w=w,metas=metas,on=on,via=via,l=l))
    for i,p in enumerate(P):
        if isinstance(p.get('Zone'),int): zona=p['Zone']
        l=lugar(p,p.get('Zone')); n=nota(p); r=p.get('Race'); r=[r] if isinstance(r,str) else r or []; r=[x for x in r if x in('Human','Gnome','Skyborne','Orc','Troll','Scourge')]; on='r:'+','.join(r) if r else None
        c={k:v for k,v in p.items() if k in('IsQuestUncompleted','IsQuestCompleted','IsQuestOnQuest','IsQuestNotOnQuest','IsQuestReadyForTurnIn','MinLevel','SkipForLvl','HasSpell','ItemCount','Not','AllOf')}
        w=cond(c); m=[]; ti=None
        rell=[objetivo(int(q),oi,None,None,1) for q,ois in (p.get('Fillers') or {}).items() for oi in (ois if isinstance(ois,list) else [ois]) if ayuda(int(q),oi,zona,zonasQ)] if isinstance(p.get('Fillers'),dict) else []
        if p.get('PickUp') or p.get('Done'):
            for q in p.get('Done') or []: m.append(entrega(q,l))
            for q in p.get('PickUp') or []: m+=acepta(q,l,p)
            w=[x for x in w if not x.endswith(tuple('turnedin=%d'%q for q in (p.get('PickUp') or [])+(p.get('Done') or [])))]
            x=next((y[1] for y in m if y[1].get('n') or y[1].get('b')),None)
            if m: ti=tit('npc',x['n']) if x and x.get('n') else tit('object',x['b']) if x else tit('quest',m[0][1]['q'])
        elif p.get('Qpart'):
            for q,ois in p['Qpart'].items():
                q=int(q); m+=[objetivo(q,oi,l,zona) for oi in (ois if isinstance(ois,list) else [ois])]; ti=ti or tit('quest',q)
            m+=[x for x in rell if x[1]['q'] not in {y[1]['q'] for y in m}]
        elif p.get('Grind'):
            G=p['Grind']; lv=G if isinstance(G,(int,float)) else G['level']; xp=None if isinstance(G,(int,float)) else G.get('xp') or None
            if not l:
                l=next((lugar(y,y.get('Zone')) for y in reversed(P[max(0,i-5):i]) if (y.get('Waypoint') or y.get('Qpart') or y.get('Grind')) and lugar(y,y.get('Zone'))),None)
                if not l: l=next((s['l'] for s in reversed(pasos) if s['l'] and (s['via'] or s['metas'][0][0] in('Gkill','Gcollect','Glevel'))),None)
            e=enemigos(l,lv) if l else []
            if 'AVOID_SCARLET_MOBS_BLIGHTED_ZOMBIES_SPREAD_VOLATILE' in str(p.get('Note')): e=[i for i in e if i!=4475]
            m=[g('level',lv=lv,xp=xp,farm=1,en=','.join(map(str,e)),**pos(l))]+rell
            ti=tit('npc',e[0]) if e else t('arfarm','AoE camp','Campamento de área')
        elif p.get('SetHS'):
            e=[(dist(l['w'],x[1]),x) for x in POSADAS]; d,x=min(e); assert d<80,(gid,i+a,d); USA['npc'].add(x[2])
            m=[g('sethome',a=x[0],n=x[2],**pos(l))]; ti=tit('npc',x[2]); w=[]
        elif p.get('GetFP'):
            s=SABE['fp'].get(p['GetFP'])
            if s: m=[g('getfp',n=s.get('n'),a=s.get('a'),nd=p['GetFP'],lo=s.get('lo'),**pos(l))]; ti=s.get('n') and tit('npc',int(s['n'])); w=[]
            else: AVISO.add('vuelo %s sin datos'%p['GetFP'])
        elif p.get('LearnSkill'):
            sp=p['LearnSkill'].get('spellID')
            if sp in(10907,824,10906,10861,10798):
                if not puesta: puesta=True; pasos.append(dict(cruda=montura(fac),l=None,via=None,w=None,on=None,n=None,metas=[('G',{})]))
                continue
            tel=next((x for x in w if x.startswith('knows=')),None) or next((('knows=%d'%y['UseSpell']['spellID']) for y in reversed(P[:i]) if y.get('UseSpell')),None)
            ciudad=TELE.get(int(tel.split('=')[1])) if tel else zona if zona in MAESTRO else None
            if ciudad and not sp:
                s=next(k for k,v in TELE.items() if v==ciudad); v=MAESTRO[ciudad]; assert v,ciudad
                w=[x for x in w if not x.startswith('knows=')]+(['knows=%d'%s] if tel else [])
                m=[g('train',k=1)]; m[0][1]['_C']=['C%d\t\t\t%d\tw%d,%g,%g'%(k,ciudad,*q) for k,q in v]; [USA['npc'].add(k) for k,_ in v]
                if tel: m.append(g('buy',i=17031,c=2,op=1)); USA['item'].add(17031)
                ti='artr%d'%s; n=n or ('artn%d'%s if tel else None)
        elif p.get('BuyMerchant') and l:
            for x in p['BuyMerchant']:
                if not x.get('isSupply') and not x.get('optional') and not x.get('conditions'): USA['item'].add(x['itemID']); m.append(g('buy',i=x['itemID'],c=x.get('quantity'),n=p.get('MerchantNPC'),**pos(l)))
            if m and p.get('MerchantNPC'): ti=tit('npc',p['MerchantNPC'])
        elif p.get('LootItems') and l:
            for x in p['LootItems']: USA['item'].add(x['itemID']); m.append(g('collect',i=x['itemID'],c=x.get('quantity'),**pos(l)))
            ti=tit('item',p['LootItems'][0]['itemID'])
        elif p.get('Waypoint') and l and not p.get('AnyOf') and (p.get('Range') or 9)>4:
            q=p['Waypoint']; sig=next((lugar(y,y.get('Zone')) for y in P[i+1:i+4] if lugar(y,y.get('Zone')) and not y.get('Waypoint')),None); ant=next((s['l'] for s in reversed(pasos) if s['l']),None)
            if (sig and dist(sig['w'],l['w'])<60) or (ant and dist(ant['w'],l['w'])<60): continue
            mete(t('arva','On the way','De camino'),n,[x for x in w if 'turnedin' not in x]+['!turnedin=%d'%q],[g('goto',r=max(20,p.get('Range') or 20),**pos(l))],on,1,l); continue
        for q in p.get('LeaveQuests') or []: m.append(g('abandon',q=q)); USA['quest'].add(q)
        if isinstance(p.get('DroppableQuest'),dict) and m: m+=[x for x in acepta(p['DroppableQuest']['Qid'],None,p) if x[1].get('i')]; [x[1].__setitem__('op',1) for x in m if x[0]=='Gaccept' and x[1].get('i')]
        if m: mete(ti,n,w,m,on,None,l)
    k='arz%d'%mapa; T[k]=('AoE: {zone:%d}'%mapa,'Área: {zone:%d}'%mapa)
    o=[]
    for s in pasos:
        if s.get('cruda') is not None: o+=s['cruda']; continue
        o.append('S'+''.join('\t%s=%s'%(a,v) for a,v in(('t',s['t']),('n',s['n']),('on',s['on']),('w','|'.join(s['w'] or [])),('via',s['via'])) if v))
        for m in s['metas']: C=m[1].pop('_C',[]) if '_C' in m[1] else []; o.append(linea(m)); o+=C
    SAL.append('LF.Guia{id="area/mage/%s",t="%s",min=%d,max=%d,f="%s",c={"MAGE"},area=%d,z=%d,d=[==[\n%s\n]==]}'%(gid,k,mn,mx,fac,num+1,mapa,'\n'.join(o)))
    print('%-34s %3d-%-3d pasos %4d metas %4d campamentos %d'%(gid,mn,mx,sum(x[0]=='S' for x in o),sum(x[0]=='G' for x in o),sum('farm=1' in x for x in o)))
# Nombres que faltan: los mismos ayudantes que anadidos.py
def polestar(loc):
    d={}; x=open(f'{POL}/addon/Polestar_{loc}/Names.lua',encoding='utf-8').read()
    for m in re.finditer(r'R\("(\w+)", \d+, \d+, \[\[\n(.*?)\]\]',x,re.S):
        for l in m.group(2).split('\n'):
            y=re.match(r'(\d+)\t(.*)$',l)
            if y: d.setdefault(m.group(1),{})[int(y.group(1))]=re.sub('%([0-9A-F]{2})',lambda z:chr(int(z.group(1),16)),y.group(2))
    return d
def tengo(loc,tipo):
    s=set()
    for f,patron in((f'Nombres_{loc}',tipo+r'=\[==\[\n(.*?)\]==\]'),('Anadidos',r'nombres\("%s", "%s", \[==\[\n(.*?)\n\]==\]\)'%(loc,tipo))):
        m=re.search(patron,open(f'{ADD}/Datos/{f}.lua',encoding='utf-8').read(),re.S); s|={int(i) for i in re.findall(r'^(\d+)=',m.group(1),re.M)} if m else set()
    return s
EN={'npc':B.NPC,'object':B.OBJ,'item':B.IT,'quest':{q:{'name':d.get('title')} for q,d in B.Q.items()}}; PS={l:polestar(l) for l in('esES','esMX')}
NOM={}
for loc in('enUS','esES','esMX'):
    for tipo in USA:
        ya=tengo(loc,tipo)
        for i in sorted(USA[tipo]-ya):
            n=(EN[tipo].get(i) or {}).get('name') if loc=='enUS' else PS[loc].get(tipo,{}).get(i)
            if n: NOM.setdefault((loc,tipo),[]).append('%d=%s'%(i,re.sub(r'\s*\(\d+\)aa$','',n)))
esc=lambda x:x.replace('\\','\\\\').replace('"','\\"').replace('\n','\\n')
o=['-- Ruta de área para mago, del nivel 21 al 60. Orden y posiciones: Azeroth Pilot Reloaded (GPL-3.0). Misiones, objetivos y enemigos: forever-db (GPL-3.0).','-- Lo escribe desarrollo/tools/area.py. Ver CREDITOS.txt.','local _, LF = ...','local function texto(k, en, es) LF.TextosEN[k], LF.TextosES[k] = en, es end','local function nombres(idioma, tipo, lista)','\tlocal n = LF.Nombres and LF.Nombres[idioma]','\tif n then n[tipo] = (n[tipo] or "") .. "\\n" .. lista end','end']
uso='\n'.join(SAL)
o+=['texto("%s", "%s", "%s")'%(k,esc(en),esc(es)) for k,(en,es) in T.items() if re.search(r'[=" ]%s[\t\n",]'%re.escape(k),uso)]
o+=['nombres("%s", "%s", [==[\n%s\n]==])'%(l,ti,'\n'.join(v)) for (l,ti),v in NOM.items()]+SAL+['']
open(ADD+'/Datos/Area.lua','w',encoding='utf-8').write('\n'.join(o))
print('avisos',AVISO,'| nombres',{k:len(v) for k,v in NOM.items()},'| KB',os.path.getsize(ADD+'/Datos/Area.lua')//1024)
