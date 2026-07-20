# Reproduce Remark 3.2 rank distribution: a=n/d>1, gcd=1, 2<n+d<50
def EaBU(a):
    c1=(2+2*a-a^2); c2=(1+4*a+a^2); c3=(1-2*a-2*a^2)
    R.<X> = QQ[]
    H = (c1*c3+X)*(c2*(-1+2*a+2*a^2)+X)*(c1*c2+X)
    return EllipticCurve(QQ,[0,H[2],0,H[1],H[0]])
from collections import Counter
dist = Counter(); undet=[]
alist=[]
for d in range(1,50):
    for n in range(d+1,50):
        if n+d<50 and n+d>2 and gcd(n,d)==1:
            alist.append(QQ(n)/QQ(d))
alist=sorted(set(alist))
print("num curves (a>1, 2<num+den<50):", len(alist))
for a in alist:
    try:
        E=EaBU(a)
        r=E.rank(only_use_mwrank=False)
        dist[r]+=1
    except Exception as e:
        lo,hi=E.rank_bounds()
        if lo==hi: dist[lo]+=1
        else: undet.append((a,lo,hi))
print("distribution:", dict(sorted(dist.items())))
print("undetermined:", undet)
print("paper claim: rank0:107 rank1:158 rank2:105 rank3:13 rank4:2 (a=27/20 undetermined)")
