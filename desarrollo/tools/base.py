# Lee la base de misiones de Forever (forever-db, GPL-3.0, incluida en el repositorio de Polestar): inicio, objetivos, final, requisitos y posiciones.
#   python3 base.py <carpeta forever-db> 79939 79940 ...
import json,sys,collections,math
class Base:
    def __init__(s,D):
        s.D=D.rstrip('/')+'/data/'; R=lambda f:map(json.loads,open(s.D+f+'.jsonl',encoding='utf-8'))
        s.Q={r['id']:r for r in R('quest')}
        def por(f):
            d=collections.defaultdict(list)
            for r in R(f): d[r['quest']].append(r)
            return d
        s.ini,s.fin,s.obj,s.pre,s.rec,s.mec,s.pas=[por(f) for f in('quest_start','quest_end','quest_objective','quest_prereq','quest_reward','mechanic','step')]
        s.NPC={r['id']:r for r in R('npc')}; s.OBJ={r['id']:r for r in R('object')}; s.IT={r['id']:r for r in R('item')}
        s.src=collections.defaultdict(list)
        for r in R('item_source'): s.src[r['item']].append(r)
        s.sp=collections.defaultdict(list)
        for r in R('spawn'): s.sp[(r['kind'],r['id'])].append(r)
        s.M=[r for r in R('ui_map')]; s.mapa={r['ui_map']:r for r in s.M}
    def nombre(s,k,i): return ({'npc':s.NPC,'object':s.OBJ,'item':s.IT}[k].get(i) or {}).get('name','?')
    # El mapa de zona más pequeño que contiene el punto. x = norte, y = oeste.
    def en(s,c,n,o,quiere=None):
        v=[m for m in s.M if m['map']==c and m['bottom']<=n<=m['top'] and m['right']<=o<=m['left']]
        if quiere: v=[m for m in v if m['ui_map']==quiere] or v
        if not v: return None
        m=min(v,key=lambda m:(m['top']-m['bottom'])*(m['left']-m['right'])); return m['ui_map'],round((m['left']-o)/(m['left']-m['right'])*100,1),round((m['top']-n)/(m['top']-m['bottom'])*100,1)
    def sitios(s,k,i): return [(r['map'],r['x'],r['y']) for r in s.sp[(k,i)] if 'x' in r]
    def donde(s,k,i,n=3): return ' '.join('%s@%s'%(p,s.en(*p)) for p in s.sitios(k,i)[:n])+(' (%d)'%len(s.sitios(k,i)) if len(s.sitios(k,i))>n else '')
    def ficha(s,q):
        d=s.Q.get(q)
        if not d: return f'{q}: no está en la base'
        L=[f"## {q} {d['title']} | nivel {d.get('level')} mín {d.get('min_level')} lado {d.get('side')} razas {d.get('races')} clases {d.get('classes')} tipo {d.get('type')} XP {d.get('xp')} grupo {d.get('group')} | previas {[(r['mode'],r['pre']) for r in s.pre[q]]}"]
        for t,v in(('empieza',s.ini[q]),('termina',s.fin[q])):
            for r in v: L.append(f"  {t} {r['kind']} {r['id']} {s.nombre(r['kind'],r['id'])}: {s.donde(r['kind'],r['id'])}")
        for r in s.obj[q]:
            k=r['kind']; t=r.get('target'); L.append(f"  objetivo {r.get('n')} {k} {t} {s.nombre(k,t) if k in('npc','object','item') else ''} x{r.get('count')} {r.get('text','')}: "+(s.donde(k,t) if k in('npc','object') else ''))
            if k=='item':
                for x in sorted(s.src[t],key=lambda x:-(x.get('chance') or 0))[:4]:
                    if x['kind'] in('npc','object'): L.append(f"     sale de {x['kind']} {x['id']} {s.nombre(x['kind'],x['id'])} {x.get('chance')}%: {s.donde(x['kind'],x['id'],2)}")
        for r in s.mec[q]: L.append(f"  mecánica {r['kind']} {r.get('params')}")
        for r in s.pas[q]: L.append(f"  nota {r.get('action')}: {r.get('text')}")
        if s.rec[q]: L.append('  premio '+', '.join(f"{r['kind']} {r.get('id')} {s.nombre('item',r['id']) if r['kind']=='item' or r['kind']=='choice' else ''}x{r.get('count')}" for r in s.rec[q]))
        return '\n'.join(L)
if __name__=='__main__':
    B=Base(sys.argv[1])
    for q in sys.argv[2:]: print(B.ficha(int(q)))
