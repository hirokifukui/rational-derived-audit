## curves.sage -- BM 2000 curve-theoretic numeric audit
def chk(name, cond): print(("PASS " if cond else "FAIL ")+name)

print("==== S3 / a-map: E and the p(2,1,1) rational-derived conditions ====")
# E: z^2 = w(w-6)(w+18)  ==>  y^2 = x^3+12x^2-108x
E = EllipticCurve(QQ,[0,12,0,-108,0])
print("E: y^2=x^3+12x^2-108x  rank =", E.rank(), " torsion =", E.torsion_subgroup().invariants())
chk("S3 E rank = 1", E.rank()==1)
chk("S3 E torsion = (Z/2 x Z/2)", sorted(E.torsion_subgroup().invariants())==[2,2])
# a-map:  a = 9(2w+z-12)(w+2)/((z-w-18)(8w+z));  verify 9a^2-6a+9 & 9a^2-14a+9 are squares
# use a non-torsion point (w,z)  [w=x, z=y on E]
P = E.gens()[0]
mult_ok = True
for n in [1,2,3,-1,-2]:
    Q = n*P
    w0,z0 = Q.xy()
    den = (z0-w0-18)*(8*w0+z0)
    if den==0: continue
    a0 = 9*(2*w0+z0-12)*(w0+2)/den
    s1 = 9*a0^2-6*a0+9; s2 = 9*a0^2-14*a0+9
    ok = QQ(s1).is_square() and QQ(s2).is_square()
    mult_ok = mult_ok and ok
    print(f"  n={n}: a={a0}   9a^2-6a+9 sq? {QQ(s1).is_square()}  9a^2-14a+9 sq? {QQ(s2).is_square()}")
chk("S3 a-map: 9a^2-6a+9 and 9a^2-14a+9 both squares for all sampled n*P", mult_ok)

# sanity: for x^2(x-1)(x-a), the 1st & 2nd derivative split conditions really are these quadratics
Ra=PolynomialRing(QQ,'a'); aa=Ra.gen(); Rx=PolynomialRing(Ra,'X'); Xx=Rx.gen()
qd = Xx^2*(Xx-1)*(Xx-aa)
# y' cubic = x*(cubic?) -> factor; y'' quadratic
yp = qd.derivative(); ypp=qd.derivative().derivative()
print("  y'  =",yp); print("  y'' =",ypp)
print("  disc(y'') =",factor(ypp.discriminant()))

print("\n==== S11 sec 2.3 curves ====")
E1 = EllipticCurve(QQ,[0,150,0,3600,0])   # y^2=w(w+30)(w+120)=w^3+150w^2+3600w
E2 = EllipticCurve(QQ,[0,300,0,-67500,0]) # y^2=w(w-150)(w+450)=w^3+300w^2-67500w
print("E1: y^2=w(w+30)(w+120) rank",E1.rank(),"tors",E1.torsion_subgroup().invariants())
print("E2: y^2=w(w-150)(w+450) rank",E2.rank(),"tors",E2.torsion_subgroup().invariants())
chk("S11 E1 rank = 1", E1.rank()==1)
chk("S11 E2 rank = 1", E2.rank()==1)
chk("S11 E1 torsion Klein-4", sorted(E1.torsion_subgroup().invariants())==[2,2])
chk("S11 E2 torsion Klein-4", sorted(E2.torsion_subgroup().invariants())==[2,2])
# E1 rescaled from z^2=9w^3+195w^2+975w+1125 : check isomorphism class (j-invariant) after the
# monic/translate/rescale.  Build curve from 9w^3+... via y^2 = cubic (scale to monic).
# 9w^3+195w^2+975w+1125 : multiply by 9^2 and set W=9w -> W^3+195W^2+ (975*9)W + 1125*81
Efrom1 = EllipticCurve(QQ,[0,195,0,975*9,1125*81])
chk("S11 z^2=9w^3+195w^2+975w+1125 ~ E1 (isomorphic over Q)", Efrom1.is_isomorphic(E1))
Efrom2 = EllipticCurve(QQ,[0,975,0,195*1125,9*1125^2])
chk("S11 z^2=1125w^3+975w^2+195w+9 ~ E2 (isomorphic over Q)", Efrom2.is_isomorphic(E2))

# D: y^2=(x^2+15)(x^2+45)(x^2+135), genus 2
RxD=PolynomialRing(QQ,'x'); xD=RxD.gen()
fD=(xD^2+15)*(xD^2+45)*(xD^2+135)
CD=HyperellipticCurve(fD)
dd=fD.discriminant()
print("disc(f_D) =", factor(dd))
chk("S11 disc(f_D) = 2^26 * 3^22 * 5^15", dd.abs()==2^26*3^22*5^15)
# Jacobian point counts over F_7, F_41
for pnum,claim in [(7,64),(41,1296)]:
    Cp=HyperellipticCurve(fD.change_ring(GF(pnum)))
    chi=Cp.frobenius_polynomial()      # char poly of Frobenius, degree 4
    nJ=chi(1)                          # #J(F_p)=prod(1-alpha_i)=chi(1)
    print(f"  #J(F_{pnum}) = {nJ}  (BM claims {claim})")
    chk(f"S11 #J(F_{pnum}) = {claim}", nJ==claim)
chk("S11 gcd(64,1296) forces #Jtors | 16", gcd(64,1296)==16)
# (3,432) on D
chk("S11 (3,432) on D", CD.is_x_coord(3) and fD(3)==432^2)

print("\n==== S12 sec 3 ====")
# sqrt(3)-derived p(2,2): x^2(x-1)^2 first two derivs split over Q(sqrt 3)
K.<r3>=QuadraticField(3)
RxK=PolynomialRing(K,'X'); XK=RxK.gen()
p22=XK^2*(XK-1)^2
d1=p22.derivative(); d2=p22.derivative().derivative()
chk("S12 (x^2(x-1)^2)' splits over Q(sqrt3)", all(rt[0] in K for rt in d1.roots()) and sum(m for _,m in d1.roots())==d1.degree())
chk("S12 (x^2(x-1)^2)'' splits over Q(sqrt3)", sum(m for _,m in d2.roots())==d2.degree())
# 2-isogeny: E: y^2=x^3+12x^2-108x has 2-torsion (0,0); isogenous curve
Eiso=E.isogenies_prime_degree(2)
found=False
Etarget=EllipticCurve(QQ,[0,-24,0,576,0])   # Z^2=W(W^2-24W+576)=W^3-24W^2+576W
for iso in Eiso:
    if iso.codomain().is_isomorphic(Etarget): found=True
print("  2-isogenous codomains:",[iso.codomain().ainvs() for iso in Eiso])
chk("S12 E is 2-isogenous to Z^2=W(W^2-24W+576)", found)
# example point P=(18-12 r3, 144-72 r3) on E(K); a(P)=1; a(-P)=(37-20r3)/13
EK=E.change_ring(K)
w0=18-12*r3; z0=144-72*r3
chk("S12 P=(18-12sqrt3,144-72sqrt3) on E(K)", z0^2==w0*(w0-6)*(w0+18))
def amap(w0,z0):
    return 9*(2*w0+z0-12)*(w0+2)/((z0-w0-18)*(8*w0+z0))
chk("S12 a(P)=1 (degenerate)", amap(w0,z0)==1)
aP=amap(w0,-z0)
chk("S12 a(-P)=(37-20 sqrt3)/13", aP==(37-20*r3)/13)
# resulting quartic x^2(x-1)(x-a(-P)) is Q(sqrt3)-derived (1st & 2nd deriv split over K)
qK=XK^2*(XK-1)*(XK-aP)
q1=qK.derivative(); q2=qK.derivative().derivative()
chk("S12 x^2(x-1)(x-a(-P)): y' splits over K", sum(m for _,m in q1.roots())==q1.degree())
chk("S12 x^2(x-1)(x-a(-P)): y'' splits over K", sum(m for _,m in q2.roots())==q2.degree())

print("\n==== S12 Table 4/5 sample: rk[E/Q(sqrt m)] = rk[E_m/Q]+rk[E_1/Q], rk[E_1/Q]=1 ====")
# E_m: m z^2 = w(w-6)(w+18)  <=> quadratic twist of E by m
chk("S12 rk[E_1/Q]=rk[E/Q]=1", E.rank()==1)
for mval, claim in [(-1,1),(-2,1),(-3,1),(-7,1),(-11,3),(5,2),(2,1),(3,1),(13,2)]:
    Etw=E.quadratic_twist(mval)
    rtw=Etw.rank()
    pred=rtw+1
    print(f"  m={mval}: rk[E_m/Q]={rtw} -> pred rk[E/Q(sqrt m)]={pred}  (BM Table: {claim})")
    chk(f"S12 rk[E/Q(sqrt {mval})] pred {claim}", pred==claim)
print("=== curves done ===")
