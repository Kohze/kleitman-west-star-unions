"""Direct exchange, projection and signed-segment tests for the star-union manuscript."""
from functools import cache
from itertools import combinations
from math import comb, factorial
from pathlib import Path
import json
import random

if not __debug__:
    raise SystemExit("Enable assertions.")
out=Path(__file__).resolve().parents[1]/'evidence'


def edges(F):
    return sum(len(x-y)==1 for x,y in combinations(F,2))


def signed(n,r,m):
    @cache
    def solve(n,r,m):
        if not m or not r or r==n:
            return 0
        best=0
        for bit in (0,1):
            t=r-bit
            cap=comb(n-1,t)
            value=solve(n-1,t,m) if m<=cap else (
                cap*t*(n-1-t)//2+(m-cap)*(r if bit else n-r)+solve(n-1,r-1+bit,m-cap))
            best=max(best,value)
        return best
    return solve(n,r,m)


def graphs():
    rng=random.Random(30122026)
    stars=projections=exchanges=groups=peels=0
    for n in range(4,11):
        for r in range(2,min(5,n//2+1)):
            V=comb(n,r)
            S=comb(n-1,r-1)
            words=list(map(frozenset,combinations(range(n),r)))
            for d in range(1,n-r+1):
                U={x for x in words if min(x)<d}
                old={x for x in words if min(x)<d-1}
                assert 2*(edges(U)-edges(old))==(len(U)-len(old))*((r-1)*(n-r-d+1)+2*r*(d-1))
                stars+=1
                for _ in range(12):
                    H={x for x in words if x in U and rng.randrange(3)==0}
                    Y={x for x in words if x not in U and rng.randrange(3)==0}
                    X=(U-H)|Y
                    t=min(len(H),len(Y))
                    H0=set(rng.sample(sorted(H,key=sorted),t))
                    Y0=set(rng.sample(sorted(Y,key=sorted),t))
                    gain=edges((X-Y0)|H0)-edges(X)
                    cost=edges(H)-edges(H-H0)+edges(Y)-edges(Y-Y0)
                    assert gain>=((r-1)*(n-r)-r*d)*t-cost
                    exchanges+=1
                    Z=set(rng.sample(words,rng.randint(1,V)))
                    occ=[sum(i in x for x in Z) for i in range(n)]
                    linear={x:(n-1)*sum(V*occ[i]-len(Z)*S for i in x) for x in words}
                    den=(n-r)*V*S
                    assert sum(linear.values())==0
                    assert all(sum(val for x,val in linear.items() if i in x)*V==
                               den*(V*occ[i]-len(Z)*S) for i in range(n))
                    assert sum(a*a for a in linear.values())==den*sum(linear[x] for x in Z)
                    projections+=1
                    k=rng.randint(1,r-1)
                    threshold=rng.randint(1,n-r+1)
                    lines={}
                    for x in Z:
                        for i in x:
                            lines.setdefault(x-{i},set()).add(x)
                    active=[row for row in lines.values() if len(row)>=threshold]
                    W={x for x in Z if sum(x in row for row in active)>=k}
                    if W:
                        # The actual active-line size and subfamily fraction give the cutoff.
                        R=set(W)
                        while True:
                            row=next((A&R for A in active if 0<2*r*len(Z)*len(A&R)<len(W)*threshold),None)
                            if row is None:break
                            R-=row
                        assert 2*len(R)>=len(W)
                        supp={tuple(c) for x in R for c in combinations(sorted(x),k)}
                        assert len(supp)*factorial(k)*(2*r*len(Z))**k>=(len(W)*threshold)**k
                        peels+=1
                    fixed=frozenset(rng.sample(sorted(next(iter(Z))),k))
                    F={x for x in Z if fixed<=x}
                    cut=sum(len(x-y)==1 for x in F for y in Z-F)
                    assert cut<=len(F)*k*n
                    assert 2*(edges(Z)-edges(Z-F))==2*edges(F)+2*cut
                    groups+=1
    return dict(stars=stars,exchanges=exchanges,projections=projections,groups=groups,peels=peels)


def application():
    rows=[]
    for n in range(12,21):
        b=n-4
        N=comb(n-2,4)
        m=N+2*b+1
        e0=2*N*(b-2)
        F=[frozenset(x) for x in combinations(range(n),4) if x[-1]<n-2 or x[:2]==(0,1)]
        assert len(F)==m
        # Count internal exchanges by flipping a larger letter down.
        lookup=set(F)
        score=sum((x-{i})|{j} in lookup for x in F for i in x for j in range(i) if j not in x)
        assert score==e0+2*b*(b-1)+b*b+2*b
        val=signed(n,4,m)
        rows.append(dict(n=n,m=m,construction=score,signed=val,difference=score-val))
        assert score-val==(b-7 if n!=14 else -38)
    return rows

if __name__=='__main__':
    data=dict(tests=graphs(),rank_four=application())
    (out/'star_nesting.json').write_text(json.dumps(data,indent=2)+'\n',encoding='utf-8')
    print(data)
