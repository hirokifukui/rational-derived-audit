R.<x>=QQ[]
F2=3*(67*x^8+228*x^7+306*x^6-92*x^5-63*x^4+276*x^3+214*x^2+24*x+12)
def U(t): return (5*t+4)/(2*t^2+2*t-1)
print("=== Ex4.2 corrected t-values 1,-1,-3,-4/5 ===")
for tv in [QQ(1),QQ(-1),QQ(-3),QQ(-4)/5]:
    v=F2(tv)
    print(f"t={tv}: F2={v} square?={v.is_square() if v>=0 else False}  U={U(tv)}")
# double-confirm Ex4.1 rank via second independent quartic->E route (point (0,3))
F1=3*(x^4+4*x^3+4*x^2+3)
# use magma-free: EllipticCurve from the quartic minimal - already (1,1). Reconfirm 2-descent selmer:
a,b,c,d,e=3,12,12,0,9
I=12*a*e-3*b*d+c^2; J=72*a*c*e-27*a*d^2-27*e*b^2+9*b*c*d-2*c^3
E=EllipticCurve([0,0,0,-27*I,-27*J]).minimal_model()
print("Ex4.1 Jacobian",E.label() if E.conductor()<500000 else E,"rank",E.rank(),"proven bounds",E.rank_bounds(),"Sha_an",E.sha().an_numerical())
