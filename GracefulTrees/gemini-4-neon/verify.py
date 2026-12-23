from itertools import product, permutations
if not __debug__:
    raise SystemExit("Run without -O: verification uses assert")
def check(f,E,N):
    assert len(f)==len(E)+1==len(set(f.values())) and min(f.values())>=0 and max(f.values())<=N
    assert len({abs(f[x]-f[y]) for x,y in E})==len(E)
count=0
for k in range(1,7):
 for d in product(range(4),repeat=k):
    m=sum(d)+k-1; sides=[[],[]]; E=[]
    for i,n in enumerate(d):
        sides[i%2].append(i)
        if i:E.append((i-1,i))
        for j in range(n):
            sides[1-i%2].append((i,j)); E.append((i,(i,j)))
    f={x:(m-j if b else j) for b,L in enumerate(sides) for j,x in enumerate(L)}
    check(f,E,m); count+=1
print('1 spine 1..6 leaves 0..3',count,'fail 0')
for n in range(1,501):
    assert sorted(abs(2*n-1-4*x) for x in range(n))==list(range(1,2*n,2))
print('2 matching differences n=1..500 fail 0')
count=special=0
for n in range(1,4):
 for D in product(list(product(range(3),repeat=3)),repeat=n):
    if any(y[2]>x[1]+1 for x,y in zip(D,D[1:])):continue
    N=sum(sum(t)+3 for t in D); P=Q=0; f={}; E=[]
    for i,(s,r,w) in enumerate(D):
        p=1+s+w; q=r+2; Q+=q
        for x in range(p):f[i,'A',x]=P+x
        for y in range(q):f[i,'B',y]=N-Q+y
        a=(i,'A',w)
        if i:E.append(((i-1,'B',w),a))
        E.extend((a,(i,'B',y)) for y in range(q))
        E.extend(((i,'A',x),(i,'B',q-1 if x<w else 0)) for x in range(p) if x!=w)
        P+=p
    check(f,E,N-1);count+=1
    special+=any(D[j][0]>=2 and D[j+1][2]>=1 for j in range(1,n-1))
print('3 blocks 1..3 parameters 0..2',count,'special',special,'fail 0')
# Three subdivided arms each ending in two leaves: low side has seven vertices.
hits=0
for a,*leaves in permutations(range(7)):
    diffs=[b-a for b in range(7,10)]+[7+i//2-x for i,x in enumerate(leaves)]
    hits+=len(set(diffs))==9
print('3 aside alpha hits',hits,'/5040')
count=0
for m in range(9):
 for parents in product(*(range(i) for i in range(1,m+1))):
    E=list(enumerate(parents,1)); adj=[[] for _ in range(m+1)]
    for x,y in E:adj[x].append(y);adj[y].append(x)
    def bfs(root):
        layers=[[root]];par={root:None}
        for L in layers:
            C=[]
            for x in L:
                for y in adj[x]:
                    if y not in par:par[y]=x;C.append(y)
            if C:layers.append(C)
        return layers,par
    layers,par=bfs(bfs(0)[0][-1][0]); h=len(layers)-1
    N=2*m-h-len(layers[-1])+1;S=0;f={layers[0][0]:0}
    for k,L in enumerate(layers[1:],1):
        S+=len(L);j=k//2
        L.sort(key=lambda x:f[par[x]],reverse=k%2==0)
        for t,x in enumerate(L):f[x]=N-S+j+len(L)-t if k%2 else S-j-len(L)+1+t
    check(f,E,N);count+=1
print('4 increasing parent trees m=0..8',count,'fail 0')
