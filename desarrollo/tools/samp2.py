import pickle,json,collections
import os,sys; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__))); from rutas import *
G=pickle.load(open(GUIAS,'rb'))
C=collections.Counter
L=[g for g in G if g['category']=='Leveling' or g.get('classes')]
onl=C(); via=[]; grp=C(); noq=C(); tx=C(); fr=C()
def walk(o): return json.dumps(o,sort_keys=True)
ncoord=C()
for g in L:
    for s in g['steps']:
        for o in [s]+s['goals']:
            if 'only' in o: onl[tuple(sorted(o['only']))]+=1; [onl.update([k+':'+str(x) for x in v]) if isinstance(v,list) else onl.update([k+'='+str(v)]) for k,v in o['only'].items()]
        if 'via' in s and len(via)<3: via.append(s['via'])
        for o in s['goals']:
            if 'group' in o: grp[walk({k:v for k,v in o['group'].items() if k!='lvl'})if isinstance(o['group'],dict) else str(o['group'])]+=1
            if o['t'] in('kill','collect','complete','use','interact','talk') and not o.get('quest'): noq[(o['t'],'item' in o)]+=1
            if 'x' not in o: ncoord[o['t']]+=1
            elif 'f' not in o: fr[o['map']]+=1
print(onl.most_common(60)); print(json.dumps(via)[:900]); print(grp.most_common(12)); print(noq); print(ncoord); print(fr.most_common())
print(sum(len(s.get('note','')) for g in L for s in g['steps']))
for g in L:
    if g['id'] in('forever/horde/02-the-barrens',):
        for s in g['steps'][:14]: print(json.dumps({k:v for k,v in s.items() if k!='goals'})[:400]); [print('    ',json.dumps({k:v for k,v in o.items() if k not in('spotsPacked','candidates','fromNpcs','preTitles')})[:330]) for o in s['goals']]
