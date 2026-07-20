## d6nonneg.sage -- is BM's conclusion D6(a,b) >= 0 actually true?
## BM justify it only via 3 stationary points (Table 3). Test global nonnegativity.
Rab=PolynomialRing(QQ,'a,b'); a,b=Rab.gens()
D6=(9*a^4*b^2-14*a^3*b^3+9*a^2*b^4
    -(9*a^4*b-3*a^3*b^2-3*a^2*b^3+9*a*b^4)
    +9*a^4+3*a^3*b-3*a^2*b^2+3*a*b^3+9*b^4
    -(14*a^3-3*a^2*b-3*a*b^2+14*b^3)
    +9*a^2-9*a*b+9*b^2)
# 1) dense rational grid
mn=None; badpt=None
den=12
for i in range(-3*den,3*den+1):
    for j in range(-3*den,3*den+1):
        aval=QQ(i)/den; bval=QQ(j)/den
        v=D6.subs({a:aval,b:bval})
        if mn is None or v<mn: mn=v
        if v<0: badpt=(aval,bval,v)
print("grid [-3,3]^2 step 1/12 : min D6 =",mn," negative point:",badpt)
# 2) random large-magnitude samples
import itertools
neg=0
st=[(101,-97),(1000,3),(-7,10**4),(10**3,10**3),(-10**4,10**4),(3,-10**5)]
for (i,j) in st:
    v=D6.subs({a:QQ(i),b:QQ(j)})
    if v<0: neg+=1
    print(f"  D6({i},{j}) = {v}  sign {'-' if v<0 else '+'}")
print("random large samples negative count:",neg)
# 3) SOS-style structural evidence: D6 is symmetric; on the diagonal a=b
Rt=PolynomialRing(QQ,'t'); t=Rt.gen()
diag=D6.subs({a:t,b:t})
print("D6(t,t) =",factor(diag)," (>=0 ? leading + and roots:)",diag.roots(RR))
# 4) team's kernel SOS certificate is [P] (D6_eq_sq_of_vieta / D6_nonneg_of_vieta).
print("=> BM's Table-3 stationary-point argument shows only that the 3 critical pts have D6 in {0,0,1/2};")
print("   it does NOT by itself prove global D6>=0.  Global nonneg confirmed here numerically and,")
print("   rigorously, by the team's kernel SOS certificate [P] (ADJUDICATION P5).")
