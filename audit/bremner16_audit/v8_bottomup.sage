print("="*60); print("V8: Bottom Up (Section 3)"); print("="*60)
# (5): conic param
var('a')
w = a^2+a+1
t = -3*a/w; u = 3*(a+1)/w; v = 3*a*(a+1)/w
print("(5): t+u+v ==3:", (t+u+v).simplify_full()==3, " tu+tv+uv==0:", (t*u+t*v+u*v).simplify_full()==0)

# (11) via elimination of R,S from (6),(7),(8)
R6.<P,Q,Rr,aa> = QQ[]
ww = aa^2+aa+1
S = 2*ww/3 - P - Q - Rr   # from (6)
eq7 = P*Q+P*Rr+P*S+Q*Rr+Q*S+Rr*S           # =0
eq8 = P*Q*Rr+P*Q*S+P*Rr*S+Q*Rr*S + aa^2*(aa+1)^2/2  # =0
# eliminate R: resultant of eq7,eq8 wrt Rr should give multiple of (11)
elim = eq7.resultant(eq8, Rr)
eq11 = 3*aa^2*(aa+1)^2 - 4*ww*(P^2+P*Q+Q^2) + 6*(P+Q)*(P^2+Q^2)
print("\n(11): resultant(eq7,eq8; R) divisible by (11)?:", elim % eq11 == 0)
print("   quotient:", (elim/eq11).factor() if elim%eq11==0 else "N/A")

# Ea model via inverse map (12): substitute (P,Q)(X,Y) into (11), get Y^2=H(X)
var('X Y')
c1=(2+2*a-a^2); c2=(1+4*a+a^2); c3=(1-2*a-2*a^2)
Pm = (c1*c2*c3 + (1+a+a^2)*X + Y)/(6*X)
Qm = (c1*c2*c3 + (1+a+a^2)*X - Y)/(6*X)
E11 = 3*a^2*(a+1)^2 - 4*(a^2+a+1)*(Pm^2+Pm*Qm+Qm^2) + 6*(Pm+Qm)*(Pm^2+Qm^2)
E11 = E11.simplify_full()
# Ea: Y^2 = (c1*c3+X)(c2*(-1+2a+2a^2)+X)(c1*c2+X)
Hx = (c1*c3+X)*(c2*(-1+2*a+2*a^2)+X)*(c1*c2+X)
# E11 should be proportional to (Y^2 - Hx)/X^? ; check E11==0 <=> Y^2==Hx
diff = (E11 * (6*X)^2 ).simplify_full()  # clear denom (Pm,Qm have 6X denom, squared/cubed)
# Instead check: substitute Y^2 = Hx into E11 and see if zero
E11_sub = E11.subs(Y=sqrt(Hx))
print("\nEa model: (11) with (12) holds iff Y^2=H(X)?")
res = (E11.numerator()).simplify_full()
# test numerically at a=3, pick X and Y=sqrt(H(X))
aval=3
Hxn = Hx.subs(a=aval)
for Xv in [10, 25, -7]:
    Yv2 = Hxn.subs(X=Xv)
    val = E11.subs(a=aval, X=Xv, Y=sqrt(Yv2))
    print(f"  a=3,X={Xv}: E11 at (X,sqrt(H))=", val.simplify_full())
