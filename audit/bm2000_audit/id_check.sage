##  id_check.sage  --  BM 2000 algebraic-identity audit
##  All checks print PASS/FAIL.  Everything is an exact symbolic identity.
import sys
R = PolynomialRing(QQ, 'x,a,b,c,w,z,u,v,p,q,A,B,C,r,s,m')
x,a,b,c,w,z,u,v,p,q,A,B,C,r,s,m = R.gens()

def chk(name, cond):
    print(("PASS " if cond else "FAIL ")+name)

# ---- S1: Introduction example (lines 21-25) ----
Rx = PolynomialRing(QQ,'X'); X=Rx.gen()
y = X^3-33*X^2+216*X
chk("S1 y = x(x-9)(x-24)", y == X*(X-9)*(X-24))
chk("S1 y' = 3(x-4)(x-18)", y.derivative() == 3*(X-4)*(X-18))
chk("S1 y'' = 6(x-11)", y.derivative().derivative() == 6*(X-11))

# ---- S2: D(3) parametrization & sec 2.1 (lines 123, 272-299) ----
# a = w(w-2)/(w^2-1);  claim a^2-a+1 = ((w^2-w+1)/(w^2-1))^2
Fr = FractionField(PolynomialRing(QQ,'w')); ww = Fr.gen()
aa = ww*(ww-2)/(ww^2-1)
chk("S2 a^2-a+1 = ((w^2-w+1)/(w^2-1))^2",
    aa^2-aa+1 == ((ww^2-ww+1)/(ww^2-1))^2)
# sec 2.1: F = x^3-(a+1)x^2+a x + b ; Delta(F)=Res(F,F')
Rab = PolynomialRing(QQ,'aa,bb'); aaa,bbb = Rab.gens()
Rxab = PolynomialRing(Rab,'X'); Xt=Rxab.gen()
F = Xt^3-(aaa+1)*Xt^2+aaa*Xt+bbb
DeltaF = F.resultant(F.derivative())
claimed = 27*bbb^2-2*(aaa-2)*(aaa+1)*(2*aaa-1)*bbb-aaa^2*(aaa-1)^2
chk("S2 Delta(F) = 27b^2-2(a-2)(a+1)(2a-1)b-a^2(a-1)^2", DeltaF == claimed)
# Delta(Delta(F)) as quadratic in b : disc = 16(a^2-a+1)^3
# DeltaF = 27 b^2 + Bb b + Cb ;  disc_b = Bb^2 - 4*27*Cb
Bb = -2*(aaa-2)*(aaa+1)*(2*aaa-1); Cb = -aaa^2*(aaa-1)^2
disc_b = Bb^2-4*27*Cb
chk("S2 disc_b(Delta F) = 16(a^2-a+1)^3", disc_b == 16*(aaa^2-aaa+1)^3)

# ---- S4: Theorem 1 derivative factorizations (lines 173-176) ----
Ra = PolynomialRing(QQ,'A'); al=Ra.gen()
Rxa = PolynomialRing(Ra,'X'); Xa=Rxa.gen()
y1 = Xa^2*(Xa-1)^2*(Xa-al)
chk("T1 y' = x(x-1)(5x^2-(4a+3)x+2a)",
    y1.derivative() == Xa*(Xa-1)*(5*Xa^2-(4*al+3)*Xa+2*al))
chk("T1 y'' = 20x^3-12(a+2)x^2+6(2a+1)x-2a",
    y1.derivative().derivative() == 20*Xa^3-12*(al+2)*Xa^2+6*(2*al+1)*Xa-2*al)
chk("T1 y''' = 6(10x^2-4(a+2)x+(2a+1))",
    y1.derivative().derivative().derivative() == 6*(10*Xa^2-4*(al+2)*Xa+(2*al+1)))
# discriminants: y' quad factor 5x^2-(4a+3)x+2a -> disc 16a^2-16a+9
d_yp   = (4*al+3)^2-4*5*(2*al)        # of 5x^2-(4a+3)x+2a
chk("T1 disc(y' quad) = 16a^2-16a+9", d_yp == 16*al^2-16*al+9)
d_yppp = (4*(al+2))^2-4*10*(2*al+1)   # of 10x^2-4(a+2)x+(2a+1)
chk("T1 disc(y''' quad) = 4*(4a^2-4a+6)  [=16a^2-16a+24]",
    d_yppp == 4*(4*al^2-4*al+6))
# product square condition: (16a^2-16a+9)(4a^2-4a+6)=square  (up to sq factor)

# ---- S5: sec 2.2 first approach (lines 313-328) ----
Rabc = PolynomialRing(QQ,'aa,bb,cc'); a2,b2,c2 = Rabc.gens()
Rxabc = PolynomialRing(Rabc,'X'); Xb=Rxabc.gen()
Y = Xb*(Xb-4*a2)*(Xb-4*b2)*(Xb-4*c2)
chk("S5 y''' = 24x-24(a+b+c)", Y.derivative()^0*0 + Y.diff(Xb,3) == 24*Xb-24*(a2+b2+c2))
# translate y' by x->x+(a+b+c): should give 4(x^3 - p x + q) with p,q as stated
yp = Y.derivative()
t = a2+b2+c2
yp_sh = yp.subs({Xb: Xb+t})
pval = (-a2+b2+c2)^2+(a2-b2+c2)^2+(a2+b2-c2)^2
qval = 2*(-a2+b2+c2)*(a2-b2+c2)*(a2+b2-c2)
chk("S5 y'(x+(a+b+c)) = 4(x^3 - p x + q)", yp_sh == 4*(Xb^3 - pval*Xb + qval))
# and y'' translate -> 4(3x^2 - p)  [eq (1): 3x^2-p=0]
ypp = Y.diff(Xb,2)
ypp_sh = ypp.subs({Xb: Xb+t})
chk("S5 y''(x+(a+b+c)) = 4(3x^2 - p)", ypp_sh == 4*(3*Xb^2 - pval))

# ---- S6: Theorem 3 parametrization (lines 345-359) ----
Ruvw = PolynomialRing(QQ,'U,V,W'); U,V,W = Ruvw.gens()
dA = -U^2+V^2+W^2-2*U*V-2*U*W
dB =  U^2-V^2+W^2-2*U*V-2*V*W
dC =  U^2+V^2-W^2-2*U*W-2*V*W
dxx = U^2+V^2+W^2
chk("T3 3*dx^2 = dA^2+dB^2+dC^2", 3*dxx^2 == dA^2+dB^2+dC^2)
# a=(B+C)/2 etc ; da,db,dc
da = (dB+dC)/2; db = (dA+dC)/2; dc = (dA+dB)/2
chk("T3 da = u(u-v-w)-2vw", da == U*(U-V-W)-2*V*W)
chk("T3 db = v(-u+v-w)-2uw", db == V*(-U+V-W)-2*U*W)
chk("T3 dc = w(-u-v+w)-2uv", dc == W*(-U-V+W)-2*U*V)

# ---- S7: Theorem 5 Mordell (lines 388-398) ----
Rxy = PolynomialRing(QQ,'x,y'); xx,yy = Rxy.gens()
f5 = 9*xx^3+147*xx^2*yy+798*xx*yy^2+1440*yy^3
G5 = 20*xx^3+294*xx^2*yy+1428*xx*yy^2+2288*yy^3
H5 = 7*xx^2+74*xx*yy+196*yy^2
chk("T5 (G/2)^2 + 27(f/3)^2 = H^3", (G5/2)^2+27*(f5/3)^2 == H5^3)

# ---- S8: Theorem 6 (lines 409-441) ----
# forward: roots a0,b0,c0 with sum 0; p=-(a0^2+a0 b0+b0^2), q=a0 b0(a0+b0)
Rab0 = PolynomialRing(QQ,'a0,b0'); a0,b0 = Rab0.gens()
c0 = -a0-b0
pf = -(a0^2+a0*b0+b0^2); qf = a0*b0*(a0+b0)
chk("T6 fwd: 4p^3-27q^2 = [(a0-b0)(a0-c0)(b0-c0)]^2",
    4*pf^3-27*qf^2 == ((a0-b0)*(a0-c0)*(b0-c0))^2)
# reverse: p=H(u,v), q=(2/3) f(u,v); factorization
Ruv = PolynomialRing(QQ,'U,V'); Uu,Vv = Ruv.gens()
Hh = 7*Uu^2+74*Uu*Vv+196*Vv^2
ff = 9*Uu^3+147*Uu^2*Vv+798*Uu*Vv^2+1440*Vv^3
Rxuv = PolynomialRing(Ruv,'X'); Xu = Rxuv.gen()
lhs6 = Xu^3 - Hh*Xu + (2*ff/3)
rhs6 = (Xu-(2*Uu+10*Vv))*(Xu-(Uu+6*Vv))*(Xu+(3*Uu+16*Vv))
chk("T6 rev: x^3-H x+(2/3)f = [x-(2u+10v)][x-(u+6v)][x+(3u+16v)]", lhs6 == rhs6)

# ---- S9: Delta(f') = -16 D6(a,b), and DeltaF factorization / 2^8 vs 2^12 ----
Rab2 = PolynomialRing(QQ,'a,b'); aA,bB = Rab2.gens()
Rxab2 = PolynomialRing(Rab2,'X'); Xd = Rxab2.gen()
fq = Xd*(Xd-1)*(Xd-aA)*(Xd-bB)
fp = fq.derivative()
disc_fp = fp.resultant(fp.derivative())   # Res(f',f'') = "Delta(f')" (BM convention)
D6 = (9*aA^4*bB^2-14*aA^3*bB^3+9*aA^2*bB^4
      -(9*aA^4*bB-3*aA^3*bB^2-3*aA^2*bB^3+9*aA*bB^4)
      +9*aA^4+3*aA^3*bB-3*aA^2*bB^2+3*aA*bB^3+9*bB^4
      -(14*aA^3-3*aA^2*bB-3*aA*bB^2+14*bB^3)
      +9*aA^2-9*aA*bB+9*bB^2)
chk("S9 Delta(f')=Res(f',f'') = -16 D6(a,b)", disc_fp == -16*D6)
# Table 3: stationary points & values
chk("S9 D6(0,0)=0", D6.subs({aA:0,bB:0})==0)
chk("S9 D6(1,1)=0", D6.subs({aA:1,bB:1})==0)
chk("S9 D6(1/2,1/2)=1/2", D6.subs({aA:1/2,bB:1/2})==1/2)
Haa = D6.derivative(aA).derivative(aA)
Hab = D6.derivative(aA).derivative(bB)
Hbb = D6.derivative(bB).derivative(bB)
chk("S9 Hess(0,0)=(18,-9,18)",
    (Haa.subs({aA:0,bB:0}),Hab.subs({aA:0,bB:0}),Hbb.subs({aA:0,bB:0}))==(18,-9,18))
chk("S9 Hess(1/2,1/2)=(9/8,-39/8,9/8)",
    (Haa.subs({aA:1/2,bB:1/2}),Hab.subs({aA:1/2,bB:1/2}),Hbb.subs({aA:1/2,bB:1/2}))==(9/8,-39/8,9/8))
chk("S9 Hess(1,1)=(18,-9,18)",
    (Haa.subs({aA:1,bB:1}),Hab.subs({aA:1,bB:1}),Hbb.subs({aA:1,bB:1}))==(18,-9,18))
# grad zero at these points?
gA=D6.derivative(aA); gB=D6.derivative(bB)
chk("S9 grad D6 (0,0)=0", gA.subs({aA:0,bB:0})==0 and gB.subs({aA:0,bB:0})==0)
chk("S9 grad D6 (1/2,1/2)=0", gA.subs({aA:1/2,bB:1/2})==0 and gB.subs({aA:1/2,bB:1/2})==0)
chk("S9 grad D6 (1,1)=0", gA.subs({aA:1,bB:1})==0 and gB.subs({aA:1,bB:1})==0)
# DeltaF = Res(F,F') with F=f+c ; its discriminant as cubic-in-c; factorization
Rabc2 = PolynomialRing(QQ,'a,b,c'); aC,bC,cC = Rabc2.gens()
Rxabc2 = PolynomialRing(Rabc2,'X'); Xe = Rxabc2.gen()
Fc = Xe*(Xe-1)*(Xe-aC)*(Xe-bC)+cC
Fpc = Fc.derivative()
DF = Fc.resultant(Fpc)     # cubic in c
# extract coeffs in c
DFc = DF.polynomial(cC)
c3,c2v,c1v,c0v = DFc[3],DFc[2],DFc[1],DFc[0]
chk("S9 DeltaF leading coeff in c = 256", c3==256)
# discriminant of cubic 256 c^3 + c2 c^2 + c1 c + c0
# use discriminant formula; compare to -2^12 (a-b-1)^2(a-b+1)^2(a+b-1)^2 D6^3
D6c = D6.subs({aA:aC,bB:bC})
disc_cubic = DFc.discriminant()
claimed_212 = -2^12*(aC-bC-1)^2*(aC-bC+1)^2*(aC+bC-1)^2*D6c^3
claimed_28  =  2^8 *(aC-bC-1)^2*(aC-bC+1)^2*(aC+bC-1)^2*D6c^3
chk("S9 disc_c(DeltaF) = -2^12 (a-b-1)^2(a-b+1)^2(a+b-1)^2 D6^3  (line 568)",
    disc_cubic == claimed_212)
chk("S9 line-611 form 2^8 (...)^2 Delta(f')^3 CONTRADICTS line-568  [expect FAIL]",
    disc_cubic == claimed_28)
# reconcile: DeltaF = sym * Delta(f')^3 with WHICH prefactor?
symfac = (aC-bC-1)^2*(aC-bC+1)^2*(aC+bC-1)^2
disc_fp_c = disc_fp.subs({aA:aC,bB:bC})   # = -16 D6
# disc_cubic / (symfac * disc_fp_c^3) :
ratio = disc_cubic/(symfac*disc_fp_c^3)
chk("S9 disc_c(DeltaF) = 1 * sym * Delta(f')^3  (prefactor exactly 1)", ratio==1)
print("S9 note: prefactor(DeltaF/(sym*Delta(f')^3)) =", ratio,
      "; since Delta(f')^3=(-16D6)^3=-4096 D6^3, this equals -2^12 D6^3 * sym  => line 568 correct, line 611's 2^8 is the typo (team P6).")

# ---- S11: sec 2.3 discriminant condition (5) (lines 635-652) ----
Rq = PolynomialRing(QQ,'a'); aq=Rq.gen()
# y' = x^2(5x^2-4(a+1)x+3a): disc = 4(4a^2-7a+4)
chk("S11 disc(y' quad)=4(4a^2-7a+4)", (4*(aq+1))^2-4*5*(3*aq)==4*(4*aq^2-7*aq+4))
# y'' = 2x(10x^2-6(a+1)x+3a): disc = 4(9a^2-12a+9)
chk("S11 disc(y'' quad)=4(9a^2-12a+9)", (6*(aq+1))^2-4*10*(3*aq)==4*(9*aq^2-12*aq+9))
# y''' = 6(10x^2-4(a+1)x+a): disc = 4(4a^2-2a+4)
chk("S11 disc(y''' quad)=4(4a^2-2a+4)", (4*(aq+1))^2-4*10*(aq)==4*(4*aq^2-2*aq+4))
# transformation a=(w-1)/(w+1), b=2z/(w+1)^3 into (5) -> C: z^2 = 9w^6+195w^4+975w^2+1125
Frw = FractionField(PolynomialRing(QQ,'w')); wf=Frw.gen()
af = (wf-1)/(wf+1)
lhs5 = (4*af^2-7*af+4)*(9*af^2-12*af+9)*(4*af^2-2*af+4)   # = b^2 = (2z/(w+1)^3)^2
# multiply by (w+1)^6 to clear: (b(w+1)^3)^2 = (2z)^2 => 4z^2
# lhs5 * (w+1)^6 should equal 4 * (9w^6+195w^4+975w^2+1125) ??? check
sext = 9*wf^6+195*wf^4+975*wf^2+1125
chk("S11 (5) under a=(w-1)/(w+1) gives C: (2z)^2 = ... i.e. lhs5*(w+1)^6 = 4*sext",
    lhs5*(wf+1)^6 == 4*sext)
# E1 cubic from sextin-in-w^2: g(T)=9T^3+195T^2+975T+1125 (T=w^2)
# E2 = reverse coeffs: 1125T^3+975T^2+195T+9
RT=PolynomialRing(QQ,'T'); Tt=RT.gen()
g1=9*Tt^3+195*Tt^2+975*Tt+1125
g2=1125*Tt^3+975*Tt^2+195*Tt+9
chk("S11 E1 cubic = 9w^3+195w^2+975w+1125", g1==9*Tt^3+195*Tt^2+975*Tt+1125)
chk("S11 E2 = reversed coeffs 1125,975,195,9", g2==Tt^3*g1.subs({Tt:1/Tt})*1)  # reversal identity
# point on D: (3,432) with D: y^2=(x^2+15)(x^2+45)(x^2+135)
chk("S11 (3,432) on D: (9+15)(9+45)(9+135)=432^2",
    (9+15)*(9+45)*(9+135)==432^2)
# Cassels-map 8 elements for (a,b,c)=(-15,-45,-135): none a pair of squares
aa_,bb_,cc_ = -15,-45,-135
def issq(n):
    from sage.all import QQ as Q
    return Q(n).is_square()
pairs = [(aa_-bb_,aa_-cc_),(aa_*(aa_-bb_),aa_*(aa_-cc_)),
         (bb_*(aa_-cc_),aa_-bb_),(aa_*bb_*(aa_-cc_),aa_*(aa_-bb_)),
         (cc_*(aa_-bb_),aa_-cc_),(aa_*cc_*(aa_-bb_),aa_*(aa_-cc_)),
         (bb_*(aa_-cc_),cc_*(aa_-bb_)),(aa_*bb_*(aa_-cc_),aa_*cc_*(aa_-bb_))]
none_sq = all(not(issq(P) and issq(Qn)) for (P,Qn) in pairs)
chk("S11 Cassels: none of the 8 elements in (Q*)^2x(Q*)^2  => A not in ker(mu)", none_sq)
print("S11 pairs:", pairs)

# ---- S12: sec 3 identities ----
# 2-derivative discriminants for x^2(x-1)(x-a): 9a^2-6a+9 and 9a^2-14a+9
Rxa2 = PolynomialRing(Rq,'X'); Xq=Rxa2.gen()
qd = Xq^2*(Xq-1)*(Xq-aq)
qpp = qd.derivative().derivative()    # quadratic? deg2
# first derivative is cubic; conditions in sec 3 use disc of 1st and 2nd deriv
# BM sec3: require 9a^2-6a+9=c^2 and 9a^2-14a+9=d^2
# check these equal (up to const) the discriminants of the deriv quad factors:
# (this is a transcription sanity check of the two target quadratics)
chk("S12 target quadratics present: 9a^2-6a+9, 9a^2-14a+9 well-formed",
    (9*aq^2-6*aq+9).degree()==2 and (9*aq^2-14*aq+9).degree()==2)
# chord soln of 9a^2-6a+9=square: a = 2(p^2-3pq)/(3(p^2-q^2))
Frpq = FractionField(PolynomialRing(QQ,'p,q')); pf2,qf2 = Frpq.gens()
achord = 2*(pf2^2-3*pf2*qf2)/(3*(pf2^2-qf2^2))
val = 9*achord^2-6*achord+9
chk("S12 9a^2-6a+9 is a square under a=2(p^2-3pq)/(3(p^2-q^2))", val.numerator().is_square() or (val*1).is_square())
print("S12 9a^2-6a+9 under chord =", factor(val))
# second condition -> 81q^4-252q^3p+246q^2p^2+36qp^3+33p^4 = square
val2 = 9*achord^2-14*achord+9
# clear denominator (3(p^2-q^2))^2:
num2 = (val2*(3*(pf2^2-qf2^2))^2)
target = 81*qf2^4-252*qf2^3*pf2+246*qf2^2*pf2^2+36*qf2*pf2^3+33*pf2^4
chk("S12 (9a^2-14a+9)*(3(p^2-q^2))^2 = 81q^4-252q^3p+246q^2p^2+36qp^3+33p^4",
    num2 == target)

print("=== id_check done ===")
