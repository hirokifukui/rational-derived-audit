## resolve.sage -- pin down T6 sign and DeltaF convention
def chk(name, cond): print(("PASS " if cond else "FAIL ")+name)

# ---- T6 forward: correct sign of p ----
Rab0 = PolynomialRing(QQ,'a0,b0'); a0,b0 = Rab0.gens()
c0 = -a0-b0
# cubic x^3 - p x + q = (x-a0)(x-b0)(x-c0), sum roots=0
# coeff of x = a0b0+a0c0+b0c0 = -p  ; const = -a0b0c0 = q
Rx = PolynomialRing(Rab0,'X'); X=Rx.gen()
cub = (X-a0)*(X-b0)*(X-c0)
coeffs = cub.list()  # [const, x, x^2, x^3]
q_true   = coeffs[0]                 # constant = q
neg_p    = coeffs[1]                 # coeff of x = -p
p_true   = -neg_p
print("p_true  =", p_true, "  (BM line 417 prints  p = -(a0^2+a0 b0+b0^2))")
print("q_true  =", q_true, "  (BM line 417 prints  q =  a0 b0 (a0+b0))")
chk("T6 p_true = +(a0^2+a0 b0+b0^2)  [BM's printed minus sign is a typo]",
    p_true == a0^2+a0*b0+b0^2)
chk("T6 q_true = a0 b0 (a0+b0)  [BM correct]", q_true == a0*b0*(a0+b0))
chk("T6 fwd identity with CORRECT p: 4p^3-27q^2 = [(a0-b0)(a0-c0)(b0-c0)]^2",
    4*p_true^3-27*q_true^2 == ((a0-b0)*(a0-c0)*(b0-c0))^2)
chk("T6 fwd identity with BM's PRINTED p (minus): FAILS",
    4*(-(a0^2+a0*b0+b0^2))^3-27*q_true^2 == ((a0-b0)*(a0-c0)*(b0-c0))^2)

# ---- DeltaF convention: BM's Delta = RESULTANT (not normalized disc) ----
Rabc = PolynomialRing(QQ,'a,b,c'); aC,bC,cC = Rabc.gens()
Rxc = PolynomialRing(Rabc,'X'); Xe=Rxc.gen()
Fc = Xe*(Xe-1)*(Xe-aC)*(Xe-bC)+cC
DF = Fc.resultant(Fc.derivative())         # DeltaF = Res(F,F') = cubic in c
DFc = DF.polynomial(cC)
# BM's Delta(Delta(F)) with resultant convention:
DDF_res = DFc.resultant(DFc.derivative())  # Res(cubic_in_c, its c-derivative)
# f' discriminant (resultant convention) = -16 D6
Rab2 = PolynomialRing(QQ,'a,b'); aA,bB=Rab2.gens()
Rx2=PolynomialRing(Rab2,'X'); Xd=Rx2.gen()
fp = (Xd*(Xd-1)*(Xd-aA)*(Xd-bB)).derivative()
disc_fp = fp.resultant(fp.derivative())
D6 = disc_fp/(-16)
sym = (aC-bC-1)^2*(aC-bC+1)^2*(aC+bC-1)^2
D6c = D6.subs({aA:aC,bB:bC}); disc_fp_c = disc_fp.subs({aA:aC,bB:bC})
# BM line 568: DDF = -2^12 sym D6^3
print("DDF_res / (sym*D6c^3) =", DDF_res/(sym*D6c^3))
chk("S9' BM line-568 form: Delta(DeltaF)[resultant] = -2^12 * sym * D6^3",
    DDF_res == -2^12*sym*D6c^3)
# BM line 611 prints 2^8 * sym * Delta(f')^3  -- test it and the corrected (prefactor 1)
chk("S9' line-611 AS PRINTED (2^8 * sym * Delta(f')^3): WRONG",
    DDF_res == 2^8*sym*disc_fp_c^3)
chk("S9' corrected line-611 (prefactor 1: sym * Delta(f')^3): CORRECT",
    DDF_res == sym*disc_fp_c^3)
print("Consistency: with Delta(f')=-16 D6, sym*Delta(f')^3 = sym*(-16 D6)^3 = -2^12 sym D6^3 = line 568. QED team P6.")
print("=== resolve done ===")
