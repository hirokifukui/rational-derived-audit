print("="*60); print("V9: Sandwich (Section 4)"); print("="*60)
Rx.<x> = QQ[]
Rp.<p,q,r,v,w,s,t,u> = QQ[]
# f = x(x-p)(x-q)(x-r); compute f'' constant term
Rxx.<xx> = PolynomialRing(Rp)
f = xx*(xx-p)*(xx-q)*(xx-r)
f2 = f.derivative().derivative()
print("f'' =", f2)
print("  -> constant term of f'':", f2.constant_coefficient(), " (paper claims (pq+pr+qr) i.e. coefficient, check 12vw)")

# paper's (r,w):
r_p = (p*q-3*p*v-3*q*v+6*v^2)/(3*v-p-q)
w_p = (p^2+p*q+q^2-2*(p+q)*v)/(2*(p+q-3*v))
# equations the paper states: 2(v+w)=p+q+r ; 12vw=pq+pr+qr
eqA = 2*(v+w_p)-(p+q+r_p)
# for eqB use CORRECT f'' matching: f''=12x^2-12(v+w)x+12vw must equal 12x^2-6(p+q+r)x+2(pq+pr+qr)
# so 12vw = 2(pq+pr+qr) i.e. 6vw = pq+pr+qr
eqB_paper = 12*v*w_p-(p*q+p*r_p+q*r_p)      # paper's literal claim
eqB_correct = 6*v*w_p-(p*q+p*r_p+q*r_p)     # what matching f'' requires
FF=Rp.fraction_field()
print("\nCheck paper (r,w) against 2(v+w)=p+q+r:", (SR(eqA).simplify_full()==0))
print("Check paper (r,w) satisfies literal 12vw=pq+pr+qr:", (SR(eqB_paper).simplify_full()==0))
print("Check paper (r,w) satisfies 6vw=pq+pr+qr:", (SR(eqB_correct).simplify_full()==0))
