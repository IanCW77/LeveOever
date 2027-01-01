import pickle,json,collections
import os,sys; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__))); from rutas import *
G=pickle.load(open(GUIAS,'rb'))
for g in G:
    if g.get('classes') and 'dungeon-set' not in g['id']:
        qs=[]; grp=0
        for s in g['steps']:
            for w in s.get('when',[]): grp+=w['k']=='group'
            for o in s['goals']:
                if o['t'] in('accept','turnin') and o['quest'] not in qs: qs.append(o['quest'])
        print(g['id'].replace('forever/',''),g['minLevel'],'|',g.get('why'),'| q',len(qs),'grp',grp,'|',json.dumps(g.get('reward')))
