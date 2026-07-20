print("--- (4) discriminant of V in p ---")
R.<p,q,s,t> = QQ[]
Vpaper = (2*p^2*q^2 -3*p^2*q*s -3*p*q^2*s +4*p*q*s^2 -3*p^2*q*t -3*p*q^2*t
          +6*p^2*s*t +10*p*q*s*t +6*q^2*s*t -8*p*s^2*t -8*q*s^2*t +4*p*q*t^2
          -8*p*s*t^2 -8*q*s*t^2 +12*s^2*t^2)
Vp = Vpaper.polynomial(p)
disc = Vp.discriminant()
print("disc_p(V) =", disc.factor())
f4 = (3*q*s-4*s^2-q*t+2*s*t)*(3*q^2-4*q*s-4*q*t+8*s*t)*(q*s-3*q*t-2*s*t+4*t^2)
print("paper (4) product =", f4.factor())
print("disc / (4*product) =", (disc/(4*f4)))
print()
print("--- p=as residual curve & cubic model E ---")
Ra.<a,q2,s2,t2> = QQ[]
# residual after p=as, remove line p=s=0:
res = (a*(2*a-3)*q2^2*s2 - a*(3*a-4)*q2*s2^2 - 3*(a-2)*q2^2*t2
       - (a-2)*(3*a-4)*q2*s2*t2 + 2*a*(3*a-4)*s2^2*t2 + 4*(a-2)*q2*t2^2
       - 4*(2*a-3)*s2*t2^2)
# verify: substitute p=a*s into Vpaper, divide by residual*(line factors)
Vas = Vpaper.subs(p=a*s)  # but Vpaper is in ring without a; use SR
Vas = SR(Vpaper).subs(p=SR('a')*SR(s))
# express with q->q2 etc not needed; check ratio Vas / res
resSR = SR('a*(2*a-3)*q^2*s - a*(3*a-4)*q*s^2 - 3*(a-2)*q^2*t - (a-2)*(3*a-4)*q*s*t + 2*a*(3*a-4)*s^2*t + 4*(a-2)*q*t^2 - 4*(2*a-3)*s*t^2')
ratio = (Vas/resSR).simplify_full()
print("V(p=as)/residual =", ratio, " (expect const * s, the removed line p=s=0 gives factor s)")
