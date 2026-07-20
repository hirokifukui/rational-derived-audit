Ft.<T> = FunctionField(QQ)
# E1 Weierstrass (9): a1..a6
a1 = -2*(7*T+3); a3 = -36*(7*T+3); a2 = 2*(16*T^2-7); a4 = -324; a6 = -648*(16*T^2-7)
E1 = EllipticCurve(Ft, [a1,a2,a3,a4,a6])
D1 = E1.discriminant()
claim_D1 = 2^18 * 3^4 * (T-1)^2*(T+1)^2*(9*T+7)^2*(3*T+1)*(27*T-23)
print("E1 disc == claimed?", D1 == claim_D1)
print("D1 factor:", factor(D1))

# E2 Weierstrass (10)
b1=-2*(3*T+1); b3=-36*(3*T+1); b2=2*(36*T^2-3); b4=-324; b6=-648*(36*T^2-3)
E2 = EllipticCurve(Ft, [b1,b2,b3,b4,b6])
D2 = E2.discriminant()
claim_D2 = 2^14 * 3^6 * (3*T^2-1)^2*(3*T-1)*(27*T-1)*(8*T^2+42*T+25)
print("E2 disc == claimed?", D2 == claim_D2)
print("D2 factor:", factor(D2))

# torsion point (-18,0) on both cubics
def on_cubic(a1,a2,a3,a4,a6,X,Y):
    return Y^2 + a1*X*Y + a3*Y - (X^3 + a2*X^2 + a4*X + a6)
print("(-18,0) on E1?", on_cubic(a1,a2,a3,a4,a6,-18,0)==0)
print("(-18,0) on E2?", on_cubic(b1,b2,b3,b4,b6,-18,0)==0)
# P=(18,0) on both
print("(18,0) on E1?", on_cubic(a1,a2,a3,a4,a6,18,0)==0)
print("(18,0) on E2?", on_cubic(b1,b2,b3,b4,b6,18,0)==0)
# P1 on E1: (96T+78, -192T^2-576T-384)
P1x=96*T+78; P1y=-192*T^2-576*T-384
print("P1 on E1?", on_cubic(a1,a2,a3,a4,a6,P1x,P1y)==0)
