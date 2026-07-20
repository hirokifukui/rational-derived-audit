Ft.<T> = FunctionField(QQ)
b1=-2*(3*T+1); b3=-36*(3*T+1); b2=2*(36*T^2-3); b4=-324; b6=-648*(36*T^2-3)
E2 = EllipticCurve(Ft, [b1,b2,b3,b4,b6])
D2 = E2.discriminant()
paper   = 2^14 * 3^6 * (3*T^2-1)^2*(3*T-1)*(27*T-1)*(8*T^2+42*T+25)   # as printed in PDF
fixed81 = 2^14 * 3^6 * (3*T^2-1)^2*(3*T-1)*(27*T-1)*(81*T^2+42*T+25)  # 8 -> 81
print("D2 == paper (8T^2..)? ", D2 == paper)
print("D2 == fixed (81T^2..)?", D2 == fixed81)
print("ratio D2/paper (if const):", (D2/paper))
