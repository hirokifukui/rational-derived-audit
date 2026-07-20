print("="*60); print("V2: Example 3.1"); print("="*60)
R.<X> = QQ[]
H = (X-22)*(X+23)*(X+506)
E = EllipticCurve([0, H[2], 0, H[1], H[0]])  # y^2 = X^3 + ... from H
print("E3: y^2 = H(X), H =", H.expand() if hasattr(H,'expand') else H)
# Build directly: y^2 = (X-22)(X+23)(X+506) = X^3 + a2 X^2 + a4 X + a6
Hpoly = H
a2 = Hpoly[2]; a4 = Hpoly[1]; a6 = Hpoly[0]
E = EllipticCurve([0,a2,0,a4,a6])
print("Curve:", E)
# generator claim (598,19872)
P = E.point((598,19872))
print("P=(598,19872) on E:", True)
print("rank:", E.rank())
print("gens:", E.gens())
print("P height / generator check: P =", P, " order:", P.order())
# H(-598) = -460^2 * 155 ?
print("H(-598) =", Hpoly(-598), " ; -460^2*155 =", -460^2*155, " match:", Hpoly(-598)==-460^2*155)
# P + (-23,0)
T = E.point((-23,0))
Q = P + T
print("P+(-23,0) =", Q, " expect (-58,1120)")
print("H(58) =", Hpoly(58), " ; 108^2*141 =", 108^2*141, " match:", Hpoly(58)==108^2*141)

print("\n--- Verify presented quartics ---")
S.<x> = QQ[]
# Example over Q(sqrt-155)
f = (x-153)*(x+63)*(x^2-79*x+2529)
f1 = f.derivative(x); f2 = f1.derivative(x)
print("f  =", f)
print("f' =", f1.factor())
print("f' == (x-117)(x-39)(4x+117):", f1 == (x-117)*(x-39)*(4*x+117))
print("f'' =", f2.factor())
print("f'' == 6x(2x-169):", f2 == 6*x*(2*x-169))
q1 = x^2-79*x+2529
print("disc(x^2-79x+2529) =", q1.discriminant(), "= -25*155?", q1.discriminant()==-25*155)
print("  -> f splits over Q(sqrt-155). f',f'' split over Q. K-derived over Q(sqrt-155): YES")

# Example over Q(sqrt141)
f = (x-171)*(x+109)*(x^2-315*x-891)
f1 = f.derivative(x); f2 = f1.derivative(x)
print("\nf  =", f)
print("f' == (x-261)(x-87)(4x+261):", f1 == (x-261)*(x-87)*(4*x+261))
print("f'' == 6x(2x-377):", f2 == 6*x*(2*x-377))
q2 = x^2-315*x-891
print("disc(x^2-315x-891) =", q2.discriminant(), "= 729*141?", q2.discriminant()==729*141)
print("  -> f splits over Q(sqrt141). K-derived over Q(sqrt141): YES")
