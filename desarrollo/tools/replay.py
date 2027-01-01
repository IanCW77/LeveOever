import json
import os,sys; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__))); from rutas import *
D=json.load(open(ARBOL))
def tree(c): return {(t['n'],x[3]):dict(row=x[0],col=x[1],max=x[2],pre=x[8],desc=(x[9] or [''])[-1]) for t in D[c]['trees'] for x in t['t']}
def check(c,picks):
    T=tree(c); r={}; err=[]
    for lv,(t,n) in enumerate(picks,10):
        x=T.get((t,n))
        if not x: err.append(f'{lv} {t}/{n}: no existe'); continue
        have=r.get((t,n),0)
        if have+1>x['max']: err.append(f'{lv} {n}: rango {have+1}>{x["max"]}'); continue
        sp=sum(v for (a,m),v in r.items() if a==t and T[(a,m)]['row']<x['row'])
        if sp<5*x['row']: err.append(f'{lv} {n}: fila {x["row"]} pide {5*x["row"]}, hay {sp}'); continue
        if x['pre'] and r.get((t,x['pre'][0]),0)<x['pre'][1]: err.append(f'{lv} {n}: pide {x["pre"]}'); continue
        r[(t,n)]=have+1
    return err,r
