import sys,collections,pickle
import os,sys; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__))); from rutas import *
from luadata import calls
base=POL+'addon/'
G=[]
for f in ['Polestar_Guides/Guides.lua','Polestar_Guides_Alliance/Guides.lua','Polestar_Guides_Horde/Guides.lua']:
    n=len(G); G+=list(calls(open(base+f,encoding='utf-8').read(),'Polestar.RegisterGuide')); print(f,len(G)-n)
pickle.dump(G,open(GUIAS,'wb'))
C=collections.Counter
print(C(g['category'] for g in G))
for cat in('Leveling','Class'):
    gt,sk,gk,wk=C(),C(),C(),C(); ns=ng=0
    for g in G:
        if g['category']!=cat: continue
        print(g['id'],g.get('faction'),g.get('races'),g.get('classes'),g['minLevel'],g['maxLevel'],len(g['steps']) if isinstance(g.get('steps'),list) else type(g.get('steps')),g.get('next'))
        for s in g.get('steps') or []:
            ns+=1; sk.update(list(s))
            wk.update(w['k'] for w in s.get('when',[]))
            for o in s.get('goals',[]): ng+=1; gt[o['t']]+=1; gk.update(list(o))
    for x in(gt,sk,gk,wk): print(x.most_common())
    print(ns,ng)
