import pickle,json,re,collections,sys
import os,sys; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__))); from rutas import *
from luadata import unq,P
from titulos import TIT
A=POL+'addon/'
OUT=DATOS
G=pickle.load(open(GUIAS,'rb')); byid={g['id']:g for g in G}
era=P(open(A+'Polestar_Guides/MapFrames.lua').read(),(lambda s:s.index('era = ')+6)(open(A+'Polestar_Guides/MapFrames.lua').read())).tab()
NEC='''bear-form cat-form cure-poison taming-the-beast-alliance taming-the-beast-horde tome-of-divinity tyrs-watch paladin-warhorse warlock-felsteed
poisons-alliance poisons-horde call-of-earth-alliance call-of-earth-horde call-of-fire-alliance call-of-fire-horde call-of-water-alliance call-of-water-horde
call-of-air-alliance call-of-air-horde imp-alliance imp-horde voidwalker-alliance voidwalker-horde incubus-alliance incubus-horde felhunter-alliance felhunter-horde
haggards-weapons heirloom-weapon whirlwind-weapon confounding-flash-and-contingency-plan desperate-prayer-and-chastise divine-grace-and-feedback
starshards-and-elunes-grace hex-of-weakness-and-shadowguard touch-of-weakness-and-dark-sacrifice'''.split()
REC='aquatic-form teleports-alliance teleports-horde verigans-fist lumina-windsinger'.split()
SKIP='dungeon-set-2 atiesh benediction rhokdelar quelserrar polymorph-pig arcane-refreshment darkreaver tome-of-sacrifice paladin-charger warlock-dreadsteed lockpicking'.split()
lev=[g for g in G if g['category']=='Leveling']; cls=[]
for g in G:
    if g['category'] in('Class','Collectibles') and g.get('classes'):
        k=g['id'].split('/')[-1]
        if k in SKIP: continue
        g['rel']=1 if k in NEC else 2 if k in REC else 3; cls.append(g)
found={g['id'].split('/')[-1] for g in cls}
print('faltan en clase:',[k for k in NEC+REC if k not in found]); print(len(lev),len(cls))
TX=[];TXi={}
uso=collections.defaultdict(set)
used=collections.defaultdict(set)
def clean(s): return '\n'.join(l for l in s.split('\n') if 'olestar' not in l).strip()
def tok(s):
    for k,i in re.findall(r'\{(npc|object|quest|item|spell|area|zone):(\d+)\}',s): used[k].add(int(i))
def tx(s,u='n'):
    raw=s; s=clean(s)
    if not s: return None
    uso[s].add(u)
    if s not in TXi: TX.append((s,raw)); TXi[s]=len(TX); tok(s)
    return TXi[s]
def num(v):
    v=round(v,2); return str(int(v)) if v==int(v) else str(v)
def pos(m,x,y,f):
    if f=='e' and m in era:
        b=era[m]; return ('w',f"{b['c']},{num(round(b['top']+(b['bottom']-b['top'])*y/100,0))},{num(round(b['left']+(b['right']-b['left'])*x/100,0))}")
    return ('p',f'{num(x)},{num(y)}')
def only(o):
    r=[]
    for k,c in(('classes','c'),('races','r'),('factions','f')):
        if k in o: r.append(c+':'+','.join(o[k]))
    assert set(o)<={'classes','races','factions'},o
    return ';'.join(r)
WK=collections.Counter()
def when(ws):
    r=[]
    for w in ws:
        k=w['k']; WK[k]+=1; n='!' if w.get('neg') else ''
        q=w.get('q'); q=q if isinstance(q,list) else [q] if q else []
        a={'onquest':lambda:','.join(map(str,q)),'complete':lambda:str(q[0]),'turnedin':lambda:','.join(map(str,q)),'group':lambda:str(q[0]),
         'available':lambda:','.join(map(str,q))+'/'+str(w.get('minLevel',0))+'/'+','.join(map(str,w.get('pre',[]) )),
         'level':lambda:w['op']+str(w['n']+w.get('frac',0)),'money':lambda:w['op']+str(w['n']),
         'zone':lambda:str(w.get('area',0))+'/'+w['name'],'subzone':lambda:str(w.get('area',0))+'/'+w['name'],'bound':lambda:str(w.get('area',0))+'/'+w['name'],
         'skill':lambda:f"{w['skillLine']}/{w['n']}",'knows':lambda:str(w['spell']),'buff':lambda:str(w['spell']),'has':lambda:f"{w['item']}/{w['n']}",
         'equipped':lambda:str(w['item']),'taxi':lambda:str(w['node']),'rep':lambda:f"{w['faction']}/{w['standing']}",'done':lambda:w['label'],
         'dungeon':lambda:w['name'],'indoors':lambda:'1'}[k]()
        if k in('zone','subzone','bound') and w.get('area'): used['area'].add(w['area'])
        r.append(f'{n}{k}={a}')
    return '|'.join(r)
stat=collections.Counter()
def goal(o):
    t=o['t']
    if t in('note','money','rep','skill','auction','buff','cast','task') and t!='task':
        stat['drop '+t]+=1; return None
    if o.get('group') and isinstance(o['group'],dict) and o['group'].get('kind')=='dungeon': grp='d'
    elif isinstance(o.get('group'),dict): grp=('g'+str(o['group']['size'])) if o['group']['kind']=='group' else 'e'+str(o['group'].get('lvl','')) if not o['group'].get('near') else None
    else: grp=None
    f=[t]
    def a(k,v):
        if v is not None and v!='' : f.append(f'{k}={v}')
    a('q',o.get('quest'));  
    if o.get('quest'): used['quest'].add(o['quest'])
    n=o.get('npc') or None
    if n: a('n',n); used['npc'].add(n)
    if o.get('object'): a('b',o['object']); used['object'].add(o['object'])
    if o.get('item'): a('i',o['item']); used['item'].add(o['item'])
    if o.get('fromId') and o.get('fromKind') in('npc','object'):
        a('fk',o['fromKind'][0]+str(o['fromId'])); used[o['fromKind']].add(o['fromId'])
    a('c',o.get('count')); a('oi',o.get('oi')); a('lv',o.get('level') and str(o['level']+o.get('frac',0))); a('ql',o.get('qlvl') if t=='accept' else None)
    a('ml',o.get('minLevel') if t=='accept' else None); a('kl',o.get('lvl') if t in('kill','collect') else None)
    if t=='accept':
        if o.get('pre'): a('pr',','.join(map(str,o['pre'])))
        if o.get('preAll'): a('pa',','.join(map(str,o['preAll'])))
    if o.get('closedBy') and t in('accept','turnin'): a('cl',','.join(map(str,o['closedBy'])))
    if o.get('area'): a('a',o['area']); used['area'].add(o['area'])
    if t in('fly','getfp'): a('nd',o.get('node'))
    if t in('sethome','fly','getfp','enter','die'): a('lo',o.get('location'))
    a('s',o.get('spell')); a('r',o.get('r')); a('up',o.get('upto')); a('g',grp)
    if o.get('spell'): used['spell'].add(o['spell'])
    if o.get('optional'): f.append('op=1')
    if o.get('direct'): f.append('di=1')
    if o.get('escort'): f.append('es=1')
    if o.get('limit'): a('li',o['limit'])
    if 'only' in o: a('on',only(o['only']))
    if o.get('note'): a('t',tx(o['note'],'g'))
    if o.get('text'): a('tt',tx(o['text'],'gt'))
    if t=='train' and not o.get('class'): pass
    if o.get('class'): f.append('k=1')
    if 'x' in o:
        a('m',o['map']); used['zone'].add(o['map']); k,v=pos(o['map'],o['x'],o['y'],o.get('f')); a(k,v)
        if t in('kill','collect','interact','use') and o.get('spotsPacked'):
            sp=[x.split(',') for x in o['spotsPacked'].split(';') if x.count(',')>=1]
            if len(sp)>1:
                st=max(1,len(sp)/8); sel=[sp[int(i*st)] for i in range(min(8,len(sp)))]
                a('sp',k+';'.join(pos(o['map'],float(x[0]),float(x[1]),o.get('f'))[1] for x in sel))
    lines=['G'+'\t'.join(f)]
    for c in o.get('candidates') or []:
        if 'x' not in c: continue
        cl=[x for x in c.get('classes',[])]
        k,v=pos(c['map'],c['x'],c['y'],c.get('f')); used['npc'].add(c['npc'])
        lines.append(f"C{c['npc']}\t{','.join(cl)}\t{c.get('faction','')}\t{c['map']}\t{k}{v}")
    stat[t]+=1
    return '\n'.join(lines)
SKIPTO=0
def guide(g):
    L=[]
    for s in g['steps']:
        gs=[x for x in(goal(o) for o in s['goals']) if x]
        if not gs and 'label' not in s and 'skipto' not in s: stat['pasos vacios']+=1; continue
        f=['S']
        if s.get('title'): f.append('t=%s'%(tx(s['title'],'T') or ''))
        if s.get('note') and tx(s['note']): f.append('n=%d'%tx(s['note']))
        if 'only' in s: f.append('on='+only(s['only']))
        if 'when' in s: f.append('w='+when(s['when']))
        if s.get('via'): f.append('via=1')
        if s.get('label'): f.append('l='+s['label'])
        if s.get('along'): f.append('al='+s['along'])
        for k in s.get('skipto',[]):
            w=k['when']; f.append('sk='+k['to']+'@'+when(w if isinstance(w,list) else [w]))
        L.append('\t'.join(f)); L+=gs
    return '\n'.join(L)
def q(s): return '"'+s.replace('\\','\\\\').replace('"','\\"').replace('\n','\\n')+'"'
def arr(v): return '{'+','.join(q(x) for x in v)+'}'
head='-- Generado a partir de los datos de guías de Polestar 0.5.1 (GPL-3.0). Ver CREDITOS.txt.\nlocal _, LF = ...\n'
def write(fn,gs,cond):
    o=[head]
    for g in gs:
        body=guide(g); assert ']==]' not in body
        nx=g.get('nextChoices') or ([g['next']] if isinstance(g.get('next'),str) else [])
        meta=[f"id={q(g['id'].replace('forever/',''))}",f"t={tx(g['title'])}",f"min={g['minLevel']}",f"max={g['maxLevel']}"]
        if g.get('faction'): meta.append('f='+q(g['faction']))
        if g.get('races'): meta.append('r='+arr(g['races']))
        if g.get('classes'): meta.append('c='+arr(g['classes']))
        if nx: meta.append('nx='+arr([x.replace('forever/','') for x in nx]))
        if g.get('zone'): meta.append(f"z={g['zone']}"); used['zone'].add(g['zone'])
        if g.get('rel'): meta.append(f"rel={g['rel']}")
        if g.get('rel') and g.get('reward'):
            sp=[r['spell'] for r in g['reward'] if r.get('spell')]
            if sp: meta.append('rw={'+','.join(map(str,sp))+'}'); used['spell'].update(sp)
        if g.get('rel') and g.get('why'): meta.append(f"why={tx(g['why'])}")
        o.append('LF.Guia{'+','.join(meta)+',d=[==[\n'+body+'\n]==]}\n')
    open(OUT+fn,'w').write('\n'.join(o))
write('Rutas_Neutral.lua',[g for g in lev if not g.get('faction')],None)
write('Rutas_Alianza.lua',[g for g in lev if g.get('faction')=='Alliance'],None)
write('Rutas_Horda.lua',[g for g in lev if g.get('faction')=='Horde'],None)
write('Clases.lua',cls,None)
print(stat); print(WK)
# textos
def texts(l):
    d={}
    for m in re.finditer(r'\[("(?:\\.|[^"\\])*")\] = ("(?:\\.|[^"\\])*")',open(A+f'Polestar_{l}/Texts.lua').read()): d[unq(m[1])]=unq(m[2])
    return d
mx,es=texts('esMX'),texts('esES')
miss=[]; ES={}
for i,(s,raw) in enumerate(TX,1):
    if re.fullmatch(r'(\{\w+:\d+\}|[\s,:.;/()&+-])*',s): continue
    t=TIT.get(s) or mx.get(raw) or es.get(raw) or mx.get(s) or es.get(s)
    if t: ES[i]=clean(t)
    elif re.search('[a-z]{3}',re.sub(r'\{.*?\}','',s)): miss.append((i,s,sorted(uso[s])))
print('textos',len(TX),'traducidos',len(ES),'sin traducir',len(miss)); json.dump(miss,open(B+'/out/miss.json','w'),ensure_ascii=False,indent=0)
for i in ES: tok(ES[i])
open(OUT+'Textos_en.lua','w').write(head+'LF.TextosEN = {\n'+'\n'.join(q(s)+',' for s,_ in TX)+'\n}\n')
open(OUT+'Textos_es.lua','w').write(head+'LF.TextosES = {\n'+'\n'.join(f'[{i}]={q(t)},' for i,t in sorted(ES.items()))+'\n}\n')
json.dump(ES,open(B+'/out/es.json','w'),ensure_ascii=False)
# nombres
en=collections.defaultdict(dict)
for g in G:
    for k,v in (g.get('names') or {}).items():
        a,b=k.split(':'); en[a][int(b)]=v
    for s in g['steps']:
        for o in s.get('goals',[]):
            if o.get('npc') and o.get('npcName'): en['npc'].setdefault(o['npc'],o['npcName'])
            if o.get('npc') and o.get('target'): en['npc'].setdefault(o['npc'],o['target'])
            if o.get('object') and o.get('objName'): en['object'].setdefault(o['object'],o['objName'])
            if o.get('item') and o.get('itemName'): en['item'].setdefault(o['item'],o['itemName'])
            if o.get('quest') and o.get('title'): en['quest'].setdefault(o['quest'],o['title'])
            if o.get('fromId') and o.get('from'): en[o['fromKind']].setdefault(o['fromId'],o['from'])
            for c in o.get('candidates') or []:
                if c.get('npc') and c.get('npcName'): en['npc'].setdefault(c['npc'],c['npcName'])
def names(l):
    d=collections.defaultdict(dict); t=open(A+f'Polestar_{l}/Names.lua').read()
    for m in re.finditer(r'R\("(\w+)", \d+, \d+, \[\[(.*?)\]\]\)',t,re.S):
        for ln in m[2].split('\n'):
            p=ln.split('\t')
            if len(p)>=2 and p[0].isdigit(): d[m[1]][int(p[0])]=re.sub('%([0-9A-Fa-f]{2})',lambda x:chr(int(x[1],16)),p[1])
    return d
N={'enUS':en,'esMX':names('esMX'),'esES':names('esES')}
for l,d in N.items():
    o=[head,f'LF.Nombres = LF.Nombres or {{}}\nLF.Nombres["{l}"] = {{\n']
    for k in('npc','object','quest','item','spell','area','zone'):
        have=[(i,d[k].get(i)) for i in sorted(used[k])]; ok=[(i,v) for i,v in have if v]
        print(l,k,len(have),'con nombre',len(ok))
        body='\n'.join(f'{i}={v}' for i,v in ok); assert ']==]' not in body
        o.append(f'{k}=[==[\n{body}\n]==],\n')
    o.append('}\n'); open(OUT+f'Nombres_{l}.lua','w').write(''.join(o))
