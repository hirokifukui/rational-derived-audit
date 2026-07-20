# 段2: E5,2 の K=Q(sqrt(-15)) 上の rank (主張: rank 1)
K.<al> = QuadraticField(-15)
R.<x> = K[]
# y^2 = 6(54+6al)(-45x^2+1)(al x+1)  -- cubic in x
g = 6*(54+6*al)*(-45*x^2+1)*(al*x+1)
print("g(x) =", g, " (次数", g.degree(), ")")
c = g.list()   # [c0,c1,c2,c3]
c0,c1,c2,c3 = c[0],c[1],c[2],c[3]
# y^2 = c3 x^3 + c2 x^2 + c1 x + c0 -> monic: Y^2=Z^3+c2 Z^2+c3 c1 Z + c3^2 c0
E = EllipticCurve(K, [0, c2, 0, c3*c1, c3^2*c0])
print("E5,2 (Weierstrass over K):", E)
print("判別式 0でない:", E.discriminant()!=0)
print("conductor norm:", E.conductor().norm() if hasattr(E,'conductor') else "n/a")

# rank を試みる (number field 上; 失敗しうる)
print("\n--- 2-descent / rank 試行 ---")
try:
    print("torsion:", E.torsion_subgroup())
except Exception as e:
    print("torsion 失敗:", repr(e))
try:
    lo, hi = E.rank_bounds()
    print("rank_bounds:", (lo,hi))
except Exception as e:
    print("rank_bounds 失敗:", repr(e))
try:
    print("gens (試行):", E.gens())
except Exception as e:
    print("gens 失敗:", repr(e))
try:
    print("rank (試行):", E.rank())
except Exception as e:
    print("rank 失敗:", repr(e))
# Selmer
try:
    print("2-Selmer rank:", E.selmer_rank())
except Exception as e:
    print("selmer 失敗:", repr(e))
