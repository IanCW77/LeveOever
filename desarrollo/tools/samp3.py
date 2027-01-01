import pickle,json,collections
import os,sys; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__))); from rutas import *
G=pickle.load(open(GUIAS,'rb'))
for g in G:
    if g['id'] in('forever/40-50/shendralas','forever/50-60/mount-hyjal','forever/horde/02-the-barrens'):
        print(json.dumps({k:v for k,v in g.items() if k not in('steps','names','written')},ensure_ascii=False)[:1500])
        print(json.dumps(g['written'],ensure_ascii=False)[:600])
n=sum('Polestar' in s.get('note','') for g in G if g['category']=='Leveling' or g.get('classes') for s in g['steps']); print('notas con Polestar',n)
ex=set()
for g in G:
    if g['category']=='Leveling' or g.get('classes'):
        for s in g['steps']:
            for x in [s.get('note',''),s.get('title','')]+[o.get('note','') for o in s['goals']]+[o.get('text','') for o in s['goals']]:
                for l in x.split('\n'):
                    if 'Polestar' in l or 'olestar' in l: ex.add(l)
for l in list(ex)[:20]: print('  -',l[:300])
