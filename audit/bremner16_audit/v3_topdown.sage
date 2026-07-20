print("="*60); print("V3: Top Down (Section 2) identities"); print("="*60)
R.<p,q,r,s,t,u> = QQ[]
# (2): from f'=4x^3-3(p+q+r)x^2+2(pq+qr+rp)x-pqr = 4(x-s)(x-t)(x-u)
e1 = 3*(p+q+r)-4*(s+t+u)
e2 = 2*(p*q+q*r+r*p)-4*(s*t+t*u+u*s)
e3 = p*q*r-4*s*t*u
# (3): solve e1=e2=0 for r,u
sol = solve([SR(e1)==0, SR(e2)==0],[SR(r),SR(u)])
print("solve (2)_1,(2)_2 for r,u:")
# paper's (3):
r_paper = (-2*p*q+3*p*s+3*q*s-4*s^2+3*p*t+3*q*t-4*s*t-4*t^2)/(2*p+2*q-3*s-3*t)
u_paper = (3*p^2+3*p*q+3*q^2-4*p*s-4*q*s-4*p*t-4*q*t+6*s*t)/(2*(2*p+2*q-3*s-3*t))
# verify by substitution into e1,e2 (over fraction field)
FF = R.fraction_field()
def sub_ru(expr):
    return SR(expr).subs(r=SR(r_paper), u=SR(u_paper))
print("  e1(r_paper,u_paper)==0:", (sub_ru(e1)).simplify_full()==0)
print("  e2(r_paper,u_paper)==0:", (sub_ru(e2)).simplify_full()==0)
# Surface V: substitute (3) into e3=pqr-4stu
V_sub = sub_ru(e3).simplify_full()
# clear denominator; paper's V:
Vpaper = (2*p^2*q^2 -3*p^2*q*s -3*p*q^2*s +4*p*q*s^2 -3*p^2*q*t -3*p*q^2*t
          +6*p^2*s*t +10*p*q*s*t +6*q^2*s*t -8*p*s^2*t -8*q*s^2*t +4*p*q*t^2
          -8*p*s*t^2 -8*q*s*t^2 +12*s^2*t^2)
# V_sub should be Vpaper / denominator
denom = (2*p+2*q-3*s-3*t)
print("  e3 after sub times (2p+2q-3s-3t) equals Vpaper (up to sign/const)?")
lhs = (SR(e3).subs(r=SR(r_paper),u=SR(u_paper)) * SR(denom)).simplify_full()
ratio = (lhs / SR(Vpaper)).simplify_full()
print("   ratio (e3*denom)/Vpaper =", ratio)
