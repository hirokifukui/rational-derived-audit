# 段2 検算: (1.4) E^a, E^b rank; C1 Jacobian rank
print("="*60)
print("(1.4) E^a: Y^2=(z+15)(z+45)(z+135),  E^b: Y^2=(15z+1)(45z+1)(135z+1)")
print("="*60)
R.<z> = QQ[]
def ec_from_cubic(g):
    # y^2 = g(z), g cubic (not necessarily monic)
    c = g.list()  # [D,C,B,A]
    D,C,B,A = c[0],c[1],c[2],c[3]
    # scale: Y^2 = Z^3 + B Z^2 + A*C Z + A^2 D
    return EllipticCurve([0, B, 0, A*C, A^2*D])

ga = (z+15)*(z+45)*(z+135)
gb = (15*z+1)*(45*z+1)*(135*z+1)
Ea = ec_from_cubic(ga)
Eb = ec_from_cubic(gb)
print("g_a =", ga, "  -> E^a:", Ea)
print("  E^a: rank =", Ea.rank(), " analytic_rank =", Ea.analytic_rank(),
      " torsion =", Ea.torsion_subgroup().order())
print("  E^a gens =", Ea.gens())
print("g_b =", gb, "  -> E^b:", Eb)
print("  E^b: rank =", Eb.rank(), " analytic_rank =", Eb.analytic_rank(),
      " torsion =", Eb.torsion_subgroup().order())
print("  E^b gens =", Eb.gens())

print()
print("="*60)
print("C1: Y^2=(X^2+15)(X^2+45)(X^2+135) の Jacobian rank (主張: 2)")
print("="*60)
Rx.<X> = QQ[]
f = (X^2+15)*(X^2+45)*(X^2+135)
C1 = HyperellipticCurve(f)
J = C1.jacobian()
print("C1:", C1)
try:
    rb = J.rank_bounds()
    print("  Jacobian rank bounds =", rb)
except Exception as e:
    print("  rank_bounds 失敗:", repr(e))
print("  独立: rank(E^a)+rank(E^b) =", Ea.rank()+Eb.rank(), "(同種より J(Q) rank と一致すべき)")
