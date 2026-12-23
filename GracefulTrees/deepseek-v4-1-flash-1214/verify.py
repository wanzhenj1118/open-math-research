if not __debug__:
    raise SystemExit("Run without -O to enable verification")
from itertools import product
from collections import Counter
count=Counter()
def check(k,f,E,L=None):
    count[k]+=1
    m=len(E); D={abs(f[i]-f[j]) for i,j in E}
    assert len(f)==len(set(f))==m+1 and min(f)==0 and len(D)==m
    if L is None: assert max(f)==m and D==set(range(1,m+1))
    else: assert max(f)<=L
for n in range(1,10):
    for leaves in product(range(4),repeat=n):
        if n+sum(leaves)>9: continue
        f=[0]; E=[]; p=0
        for i,l in enumerate(leaves):
            for j in range(l+(i<n-1)):
                E.append((p,len(f)))
                if i%2: f=[x+1 for x in f]+[0]
                else: f.append(len(f))
            p=len(f)-1
        check('1b',f,E)
        if len(f)>6: continue
        # Lift each quotient edge with any of four endpoint choices.
        N=len(f)
        for bits in product(range(4),repeat=N-1):
            G=[(2*i,2*i+1) for i in range(N)]; color=[0,1]*N
            for (u,v),b in zip(E,bits):
                x,y=2*u+b//2,2*v+b%2; G.append((x,y))
                color[y]=color[x]; color[y^1]=1-color[y]
            check('2',[2*f[i//2] if not c else 2*N-1-2*f[i//2] for i,c in enumerate(color)],G)
for k in range(1,1001):
    check('3',[0,5,1,4,3,2]+list(range(6,6+k)),[(0,1),(1,2),(2,3),(1,4),(4,5)]+[(0,i) for i in range(6,6+k)])
for m in range(9):
    for P in product(*(range(i) for i in range(1,m+1))):
        E=list(enumerate(P,1)); f=[0]; D=set()
        for i,p in E:
            a=f[p]; B=set(f)|{a+s*d for d in D for s in (-1,1)}
            assert len(B)<=max(1,3*i-3)
            x=next(j for j in range(3*i+1) if j not in B)
            f.append(x); D.add(abs(x-a))
        check('4b',f,E,3*m); check('5b',f,E,max(m,3*m-3))
print(dict(count),'counterexamples=0')
