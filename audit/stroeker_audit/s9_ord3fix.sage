FT.<T>=FunctionField(QQ)
a1=-2*(7*T+3); a3=-36*(7*T+3); a2=2*(16*T^2-7); a4=-324; a6=-648*(16*T^2-7)
E1=EllipticCurve(FT,[a1,a2,a3,a4,a6])
P=E1(18,0)
x2=(2*P)[0]
RT.<w>=QQ[]
# order 3 <=> x[2P] = x[P] = 18
num_eq  = RT(list((x2-18).numerator()))
print("x[2P]=x[P]=18: roots:", num_eq.roots(QQ), " factor:", num_eq.factor())
# also test x[2P]=-x[P]=-18 (paper's literal)
num_neg = RT(list((x2+18).numerator()))
print("x[2P]=-18 (literal): roots:", num_neg.roots(QQ), " factor:", num_neg.factor())
# Verify P is NOT 3-torsion: compute 3P
print("3P =", 3*P)
print("order of P (should be infinite):", "3P!=O" if (3*P)!=E1(0) else "3P=O")
