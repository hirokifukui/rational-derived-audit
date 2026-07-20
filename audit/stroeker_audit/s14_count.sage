def heightle(B, lo, hi, excl):
    S=[]
    for q in range(1,B+1):
        for p in range(-q,q+1):
            if gcd(p,q)!=1: continue
            t=QQ(p)/q
            if t<lo or t>hi: continue
            if max(abs(p),abs(q))>B: continue
            if t in excl: continue
            S.append(t)
    return sorted(set(S))
excl=[QQ(0),QQ(1),QQ(-1),QQ(-3),QQ(-1)/3]
A=heightle(20,QQ(-1),QQ(1),excl)
print("[-1,1] h<=20 excl:",len(A))
B=heightle(20,QQ(0),QQ(1),excl)
print("[0,1] h<=20 excl:",len(B))
C=heightle(20,QQ(0),QQ(1),excl+[QQ(1)])  # (0,1)
print("(0,1) h<=20 excl:",len(C))
# maybe half by symmetry t~1/t on [-1,1]; representatives with |t|<=1
# each pair {t,1/t}, |t|<1 unique; t=+-1 self. count distinct pairs among all rationals height<=20
allr=set()
for q in range(1,21):
    for p in range(-20,21):
        if gcd(p,q)==1 and max(abs(p),abs(q))<=20 and q>=1:
            allr.add(QQ(p)/q)
pairs=set()
for t in allr:
    if t==0: continue
    pairs.add(frozenset([t,1/t]))
print("distinct {t,1/t} pairs (all heights<=20):",len(pairs))
