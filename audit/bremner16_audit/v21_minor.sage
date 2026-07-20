print("--- Top-Down denom-vanishing parenthetical ---")
R.<p,q,s,t> = QQ[]
# (2) first two eqs: e1=3(p+q+r)-4(s+t+u)=0, e2=2(pq+qr+rp)-4(st+tu+us)=0
# The paper: if 2p+2q-3s-3t=0 (denom of r,u), then (2) forces
#   p^2-7pq+q^2+12ps+12qs-18s^2=0.
# Set denom=0 => t=(2p+2q-3s)/3. Substitute into the numerators r,u eqns... 
# Actually verify: the resultant/consequence. Substitute t=(2p+2q-3s)/3 into V (surface).
Vpaper = (2*p^2*q^2 -3*p^2*q*s -3*p*q^2*s +4*p*q*s^2 -3*p^2*q*t -3*p*q^2*t
          +6*p^2*s*t +10*p*q*s*t +6*q^2*s*t -8*p*s^2*t -8*q*s^2*t +4*p*q*t^2
          -8*p*s*t^2 -8*q*s*t^2 +12*s^2*t^2)
tval = (2*p+2*q-3*s)/3
Vsub = SR(Vpaper).subs(t=tval).simplify_full()
form = p^2-7*p*q+q^2+12*p*s+12*q*s-18*s^2
print("V(t=(2p+2q-3s)/3) / (p^2-7pq+q^2+12ps+12qs-18s^2) =", (Vsub/SR(form)).simplify_full())

print("\n--- 3-adic isotropy of the ternary form ---")
Q3form = QuadraticForm(QQ, 3, [1, -7, 12, 1, 12, -18])  # p^2 -7pq +12ps +q^2 +12qs -18s^2
print("form:", Q3form)
print("isotropic over Q_3?:", Q3form.is_isotropic(3))
print("isotropic over Q (rationally)?:", Q3form.is_isotropic() if hasattr(Q3form,'is_isotropic') else '?')
