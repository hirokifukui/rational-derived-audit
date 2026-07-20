# candidate set: Q cap [-1,1], height<=20, t not in {0,1,-1,-1/3} (closest reconstruction)
def cand(lo,hi):
    S=set()
    for q in range(1,21):
        for p in range(-q,q+1):
            if gcd(p,q)==1 and lo<=QQ(p)/q<=hi:
                S.add(QQ(p)/q)
    for x in [QQ(0),QQ(1),QQ(-1),QQ(-1)/3]:
        S.discard(x)
    return sorted(S)
setB=cand(QQ(-1),QQ(1))     # 253
setP=[t for t in setB if t>0]  # positive (0,1): 127
print("set[-1,1]=",len(setB)," set(0,1)=",len(setP))

# (a) count E1(t) with three 2-torsion  <=>  (9t-7)^2+32 is a rational square
def is_sq(x):
    x=QQ(x); 
    return x>=0 and x.numerator().is_square() and x.denominator().is_square()
full2_all=[t for t in setB if is_sq((9*t-7)^2+32)]
full2_pos=[t for t in setP if is_sq((9*t-7)^2+32)]
print("E1 full 2-torsion t in [-1,1]:",full2_all)
print("E1 full 2-torsion t in (0,1):",full2_pos)

# torsion distribution via actual curve, on (0,1) set (127)
def E1c(t):
    T=(t^2+t+1)/(3*t)
    return EllipticCurve(QQ,[-2*(7*T+3),2*(16*T^2-7),-36*(7*T+3),-324,-648*(16*T^2-7)])
def E2c(t):
    T=(t^2+t+1)/(3*t)
    return EllipticCurve(QQ,[-2*(3*T+1),2*(36*T^2-3),-36*(3*T+1),-324,-648*(36*T^2-3)])
from collections import Counter
c1=Counter(); c2=Counter()
for t in setP:
    c1[E1c(t).torsion_order()]+=1
    c2[E2c(t).torsion_order()]+=1
print("E1 torsion-order dist (0,1):",dict(c1))
print("E2 torsion-order dist (0,1):",dict(c2))
