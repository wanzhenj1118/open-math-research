if not __debug__:
    raise SystemExit("Run without -O to enable verification")
from itertools import product
flash=False
def check(labels,diffs):
    n=len(labels)
    assert sorted(labels)==list(range(n)) and sorted(diffs)==list(range(1,n))
count=0
for s in range(1,7):
    for leaves in product(range(4),repeat=s):
        pool=list(range(s+sum(leaves))); labels=[]; diffs=[]
        for i,a in enumerate(leaves):
            x=pool.pop(-1 if i%2 else 0)
            if i: diffs.append(abs(prev-x))
            labels.append(x);prev=x
            for _ in range(a):
                y=pool.pop(0 if i%2 else -1);labels.append(y);diffs.append(abs(x-y))
        check(labels,diffs); count+=1
print('spine 1..6, leaves 0..3',count,'fail=0')
count=0
for n in range(1,101):
    m=2*n-1
    if flash:
        pairs=[(2*h,m-2*h) for h in range(n)]
    else:
        psi=[g//2 if g%2==0 else n-1-g//2 for g in range(n)]
        assert sorted(psi)==list(range(n))
        pairs=[(g,m-g) for g in map(psi.index,range(n))]
    assert sorted(x for pair in pairs for x in pair)==list(range(2*n))
    assert sorted(abs(x-y) for x,y in pairs)==list(range(1,2*n,2))
    for h,t in product(range(n),repeat=2):
        if h==t: continue
        for b in range(2):
            i,j=(b,b) if flash else (b^(pairs[h][0]%2),b^(pairs[t][0]%2))
            assert abs(pairs[h][i]-pairs[t][j])==2*abs(h-t); count+=1
print('matched pairs n=1..100 ordered edge/orientation checks',count,'fail=0')
if flash:
    for m in range(6,1001):
        arms=[(3,2),(5,1),(6,4)]; extra=list(range(7,m+1))
        check([0]+[x for p in arms for x in p]+extra,[d for a,b in arms for d in (a,abs(a-b))]+extra)
    print('three arms m=6..1000 995 fail=0')
else:
    for k in range(2,1001):
        a,v,x,y,bp,b,yp,xp,u=range(9)
        edges=[(x,u),(u,v),(v,y),(x,xp),(y,yp),(u,a),(v,b),(b,bp)]
        extra=list(range(9,k+9))
        check([a,v,x,y,bp,b,yp,xp,u]+extra,[abs(i-j) for i,j in edges]+extra)
    print('double branch k=2..1000 999 fail=0')
def bfs(code,n):
    edges=[[] for _ in range(n)]
    for i,x in enumerate(code+(n-1,)):
        if i==0: live=set(range(n))
        y=min(live-set(code[i:])) if i<len(code) else min(live)
        live.remove(y)
        edges[x].append(y);edges[y].append(x)
    q=[0]; parents=[]; depth=[0]
    for i,x in enumerate(q):
        for y in edges[x]:
            if y not in q:
                q.append(y); parents.append(i); depth.append(depth[i]+1)
    assert len(q)==n
    m=n-1
    if flash:
        f=[2*m-j if d%2 else j for j,d in enumerate(depth)]
        assert max(f)<=2*m-1
    else:
        f=[0];used=set()
        for i,p in enumerate(parents,1):
            w=next(j for j in range(1,2*i+1) if j not in used and f[p]+j not in f)
            used.add(w);f.append(f[p]+w)
        assert max(f)<=m*(m+1)
    diffs={abs(f[i]-f[p]) for i,p in enumerate(parents,1)}
    assert len(set(f))==n and len(diffs)==m and min(f)>=0 and max(diffs)<=2*m
    slots=set(range(3*m+1 if flash else 3*m-1)); slots.remove(0)
    labels=[0]; ds=set()
    for i,p in enumerate(parents,1):
        y=min(x for x in slots if abs(x-labels[p]) not in ds)
        slots.remove(y);labels.append(y);ds.add(abs(y-labels[p]))
    assert len(ds)==m and len(set(labels))==n
    if flash:
        children=[[] for _ in q]
        for i,p in enumerate(parents,1):children[p].append(i)
        post=[]
        def visit(i):
            for j in children[i]:visit(j)
            post.append(i)
        visit(0);paths=[[0]];ds=set()
        for i,p in enumerate(parents,1):
            z=paths[p][-1]+(-1)**(depth[i]+1)*(post.index(i)+1)
            assert 0<=z<=m and z not in paths[p]
            paths.append(paths[p]+[z]);ds.add(abs(z-paths[p][-1]))
        assert ds==set(range(1,m+1))
count=0
for n in range(2,8):
    for code in product(range(n),repeat=n-2):
        bfs(code,n);count+=1
print('rounds 4+5 (5: greedy; Flash postorder path only, not global injection) Prufer all labeled trees n=2..7 root=0',count,'fail=0')
