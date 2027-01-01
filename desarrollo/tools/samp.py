import pickle,json,collections
import os,sys; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__))); from rutas import *
G=pickle.load(open(GUIAS,'rb'))
seen=set(); 
def sh(x,n=700): print(json.dumps(x,ensure_ascii=False)[:n])
L=[g for g in G if g['category']=='Leveling']
print({k:(json.dumps(v)[:200]) for k,v in L[2].items() if k!='steps'})
c=collections.Counter()
for g in L:
    for s in g['steps']:
        for k in('via','skipto','label','keep','along'):
            if k in s and c[k]<3: c[k]+=1; print('STEP',k); sh({x:y for x,y in s.items() if x!='goals'},500)
        for w in s.get('when',[]):
            if c['w'+w['k']]<2: c['w'+w['k']]+=1; print('WHEN',end=' '); sh(w,300)
        for o in s['goals']:
            if c['g'+o['t']]<2: c['g'+o['t']]+=1; print('GOAL',end=' '); sh({k:v for k,v in o.items() if k not in('spotsPacked','candidates')},600)
            for k in('group','optional','only','closedBy','npcFaction','limit','direct','fromNpcsAt','preAll','parent','upto','crumbs','candidates'):
                if k in o and c['o'+k]<1: c['o'+k]+=1; print('  opt',k,end=' '); sh(o[k],300)
        if 'only' in s and c['only']<3: c['only']+=1; print('ONLY',end=' '); sh(s['only'])
