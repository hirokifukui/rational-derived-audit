Fl.<lam> = FunctionField(QQ)
Rl.<X> = PolynomialRing(Fl)
p = lam*(lam^2-9)/(3*(lam^2-1))
f = (X-p)*(X-p/3)*(X^2-3)
f1 = f.derivative(X); f2 = f1.derivative(X)
c = lam^2+3
# check f2 numeric at lam=2
def ev(expr,val):
    return expr.map_coefficients(lambda cc: cc.numerator()(val)/cc.denominator()(val) if hasattr(cc,'numerator') else cc)
print("f2 =", f2)
claim_f2 = 12*X*(X-(3+p^2)/(2*p))
print("claim_f2 =", claim_f2)
print("f2-claim_f2 =", f2-claim_f2)
print()
print("f1 =", f1)
claim_f1 = 4*(X-c/(4*lam))*(X-c/((lam+1)*(lam-3)))*(X+c/((lam-1)*(lam+3)))
print("claim_f1 =", claim_f1)
# compare roots: factor f1
print("f1 roots via solving each claimed root:")
for r,desc in [(c/(4*lam),"c/(4lam)"),(c/((lam+1)*(lam-3)),"c/((lam+1)(lam-3))"),(-c/((lam-1)*(lam+3)),"-c/((lam-1)(lam+3))")]:
    print("  f1(",desc,")==0:", f1(r)==0)
