R.<x>=QQ[]
# Ex 4.1: Z^2 = F1(t) = 3(t^4+4t^3+4t^2+3). genus-1; rank claim = 2
F1=3*(x^4+4*x^3+4*x^2+3)
try:
    C=HyperellipticCurve(F1)
    J=C.jacobian(); E=J  # for genus1, use...
except Exception as e:
    print("hyp err",e)
# Direct: quartic model -> Weierstrass. Use EllipticCurve_from_cubic? Use the built-in:
# find a rational point: t=1 -> F1=3*(1+4+4+3)=36=6^2 -> Z=6. point (1,6)
print("F1(1)=",F1(1)," sqrt?", (F1(1)).is_square())
E1 = Jacobian(HyperellipticCurve(F1))
print("Ex4.1 Jacobian:",E1)
print("Ex4.1 rank =", E1.rank())
# Ex 4.2 finite points t=1,-1,-3,-5/4 : check F2 is a square (rational point) there
F2=3*(67*x^8+228*x^7+306*x^6-92*x^5-63*x^4+276*x^3+214*x^2+24*x+12)
for tv in [QQ(1),QQ(-1),QQ(-3),QQ(-5)/4]:
    v=F2(tv); print(f"Ex4.2 t={tv}: F2={v} square? {v.is_square()}")
# and U value at those t (Ex4.2 uses U=(5t+4)/(2t^2+2t-1)); -5/4 gives U=0?
def U(t): return (5*t+4)/(2*t^2+2*t-1)
for tv in [QQ(1),QQ(-1),QQ(-3),QQ(-5)/4]:
    print(f"  U({tv})={U(tv)}")
