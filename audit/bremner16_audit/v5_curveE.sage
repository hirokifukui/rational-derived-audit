var('a p q s t h x y')
Vpaper = (2*p^2*q^2 -3*p^2*q*s -3*p*q^2*s +4*p*q*s^2 -3*p^2*q*t -3*p*q^2*t
          +6*p^2*s*t +10*p*q*s*t +6*q^2*s*t -8*p*s^2*t -8*q*s^2*t +4*p*q*t^2
          -8*p*s*t^2 -8*q*s*t^2 +12*s^2*t^2)
print("--- p=as residual ---")
Vas = Vpaper.subs(p=a*s)
res = (a*(2*a-3)*q^2*s - a*(3*a-4)*q*s^2 - 3*(a-2)*q^2*t - (a-2)*(3*a-4)*q*s*t
       + 2*a*(3*a-4)*s^2*t + 4*(a-2)*q*t^2 - 4*(2*a-3)*s*t^2)
print("V(p=as)/(s*res) =", (Vas/(s*res)).simplify_full())

print("\n--- Cubic model E (a=4 discriminant, P1,P2 on E) ---")
# E: y^2 = x^3 + A x^2 + B x, A=9a^4-68a^3+132a^2-128a+64, B=-128(a-1)^2 a^2 (a^2-6a+6)
A = 9*a^4-68*a^3+132*a^2-128*a+64
B = -128*(a-1)^2*a^2*(a^2-6*a+6)
Ecurve = x^3 + A*x^2 + B*x
# P1, P2:
P1x = -8*a*(a^2-6*a+6); P1y = 8*a*(a-2)*(3*a-4)*(a^2-6*a+6)
P2x = 16*(a-1)*(a-2)^2; P2y = 16*a*(a-1)*(a-2)*(a-4)*(3*a-4)
print("P1 on E:", (P1y^2 - Ecurve.subs(x=P1x)).simplify_full()==0)
print("P2 on E:", (P2y^2 - Ecurve.subs(x=P2x)).simplify_full()==0)
# Shioda points over Q(sqrt3):
s3 = sqrt(3)
S1x = 9*a^2*(a-2)^2; S1y = 18*s3*(a-4)*(a-2)*a^3*(3*a-4)
S2x = 64*(a-1)^2; S2y = 64*s3*(a-4)*(a-1)*(3*a-4)
print("Shioda1 on E:", (S1y^2 - Ecurve.subs(x=S1x)).simplify_full()==0)
print("Shioda2 on E:", (S2y^2 - Ecurve.subs(x=S2x)).simplify_full()==0)
# curve discriminant claim
disc_claim = 2^14*(a-4)^2*(a-2)^2*(a-1)^4*a^4*(3*a-4)^2*(a^2-6*a+6)^2*(9*a^2-4*a+4)
# discriminant of y^2 = x^3+Ax^2+Bx : Delta = 16 B^2 (A^2 - 4B)
Delta = 16*B^2*(A^2-4*B)
print("Delta(E)/disc_claim =", (Delta/disc_claim).simplify_full())

print("\n--- a=4 genus-0 parametrization & D(h) ---")
pv = 4*h*(3*h+4); qv = 2*h*(h+1)*(h+5); sv = h*(3*h+4); tv = 2*(h+1)*(5*h+3)
rv = 2*(h+3)*(3*h+4)*(5*h+3)/(4*h+9); uv = 2*h*(h+3)*(h+5)*(3*h+4)/(4*h+9)
# check these satisfy V (with p=pv etc) and lie on curve at a=4: p=a s -> 4 = pv/sv?
print("p/s at a=4:", (pv/sv).simplify_full(), "(should be 4)")
# D = s^2+t^2+u^2-st-su-tu with (s,t,u)=(sv,tv,uv)
D = (sv^2+tv^2+uv^2-sv*tv-sv*uv-tv*uv).simplify_full()
Dclaim = 3*(12*h^8+120*h^7+718*h^6+2736*h^5+6207*h^4+8208*h^3+6462*h^2+3240*h+972)
print("D - Dclaim =", (D-Dclaim).simplify_full())
# verify (p,q,r,s,t,u) satisfy the (2) relations
e1 = 3*(pv+qv+rv)-4*(sv+tv+uv)
e2 = 2*(pv*qv+qv*rv+rv*pv)-4*(sv*tv+tv*uv+uv*sv)
e3 = pv*qv*rv-4*sv*tv*uv
print("e1==0:",e1.simplify_full()==0," e2==0:",e2.simplify_full()==0," e3==0:",e3.simplify_full()==0)
