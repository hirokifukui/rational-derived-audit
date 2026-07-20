print("--- Remark 2.1: ranks of specialized E (top-down curve) ---")
# E: y^2 = x^3 + A x^2 + B x
def Ecurve(a):
    A = 9*a^4-68*a^3+132*a^2-128*a+64
    B = -128*(a-1)^2*a^2*(a^2-6*a+6)
    return EllipticCurve(QQ,[0,A,0,B,0])
for aval,claim in [(-1/21,5),(1/22,5),(-21/13,5),(-26/69,6)]:
    E = Ecurve(QQ(aval))
    try:
        r = E.rank()
        print(f"a={aval}: rank={r} (claim {claim}) {'OK' if r==claim else 'MISMATCH'}")
    except Exception as e:
        lo,hi = E.rank_bounds()
        print(f"a={aval}: rank in [{lo},{hi}] (claim {claim})")

print("\n--- Remark 3.2: rank-4 examples for Ea (bottom-up curve) ---")
var('x')
def EaBU(a):
    c1=(2+2*a-a^2); c2=(1+4*a+a^2); c3=(1-2*a-2*a^2)
    # Y^2 = (c1*c3+X)(c2*(-1+2a+2a^2)+X)(c1*c2+X)
    R.<X> = QQ[]
    H = (c1*c3+X)*(c2*(-1+2*a+2*a^2)+X)*(c1*c2+X)
    return EllipticCurve(QQ,[0,H[2],0,H[1],H[0]])
for aval,claim in [(16/5,4),(26/11,4)]:
    E = EaBU(QQ(aval))
    try:
        r = E.rank()
        print(f"a={aval}: rank={r} (claim {claim}) {'OK' if r==claim else 'MISMATCH'}")
    except Exception as e:
        lo,hi = E.rank_bounds()
        print(f"a={aval}: rank in [{lo},{hi}] (claim {claim}) err={repr(e)[:60]}")
