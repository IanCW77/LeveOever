"""Lee tablas literales de Lua como datos, sin ejecutar nada."""
import re
TOK=re.compile(r'\s+|--\[\[.*?\]\]|--[^\n]*|(?P<s>"(?:\\.|[^"\\])*")|(?P<n>-?(?:0x[0-9a-fA-F]+|\d+\.?\d*(?:[eE][+-]?\d+)?|\.\d+))|(?P<id>[A-Za-z_]\w*)|(?P<p>[{}\[\]=,;])',re.S)
ESC={'n':'\n','t':'\t','"':'"',"'":"'",'\\':'\\','r':'\r'}
def unq(s):
    return re.sub(r'\\(\d{1,3}|.)',lambda m: chr(int(m[1])) if m[1].isdigit() else ESC.get(m[1],m[1]),s[1:-1],flags=re.S)
class P:
    def __init__(s,t,i,env=None): s.t=t; s.i=i; s.env=env or {}; s.adv()
    def adv(s):
        while True:
            m=TOK.match(s.t,s.i)
            if not m: s.k,s.v=None,s.t[s.i:s.i+40]; return
            s.i=m.end()
            if m.lastgroup: s.k,s.v=m.lastgroup,m[m.lastgroup]; return
    def eat(s,v):
        if s.v!=v: raise ValueError(f'esperaba {v}, hay {s.k} {s.v!r} en {s.i}')
        s.adv()
    def val(s):
        k,v=s.k,s.v
        if k=='s': s.adv(); return unq(v)
        if k=='n': s.adv(); return float(v) if '.' in v or 'e' in v.lower() else int(v,0)
        if k=='id' and v in('true','false','nil'): s.adv(); return {'true':True,'false':False,'nil':None}[v]
        if v=='{': return s.tab()
        if k=='id' and v in s.env:
            s.adv(); s.eat('['); n=s.val(); s.eat(']'); return s.env[v][n-1]
        raise ValueError(f'valor inesperado {k} {v!r} en {s.i}')
    def tab(s):
        s.eat('{'); arr=[]; d={}
        while s.v!='}':
            if s.v=='[' and s.k=='p':
                s.adv(); key=s.val(); s.eat(']'); s.eat('='); d[key]=s.val()
            elif s.k=='id' and s.v not in('true','false','nil') and s.v not in s.env:
                key=s.v; s.adv(); s.eat('='); d[key]=s.val()
            else: arr.append(s.val())
            if s.v in(',',';'): s.adv()
        # cierre sin avanzar mas alla de lo necesario
        s.adv()
        if d and arr:
            for n,x in enumerate(arr,1): d[n]=x
            return d
        return d if d else arr
LINE=re.compile(r'^\s*local (candidate\w+) = (?=\{)',re.M)
def envof(blk):
    env={}
    for m in LINE.finditer(blk): env[m[1]]=P(blk,m.end(),env).tab()
    return env
def calls(text,name):
    for blk in re.split(r'\n(?=-- Source: )',text):
        i=blk.find(name+'({')
        if i<0: continue
        g=P(blk,i+len(name)+1,envof(blk[:i])).tab()
        if 'stepsSrc' in g:
            src=g.pop('stepsSrc'); r=re.search(r'^return (?=\{)',src,re.M)
            g['steps']=P(src,r.end(),envof(src[:r.start()])).tab()
        yield g
