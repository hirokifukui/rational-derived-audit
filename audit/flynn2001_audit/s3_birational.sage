# 段2 検算: §2 双有理変換 (2.3)->(2.4), 楕円 E (2.5)
# C: Y^2=(X^2-k)(X^2-rk)(X^2-r^2k). t=sqrt(-rk), k=-t^2/r.
# U=(X+t)/(-X+t), V=8 t Y/(X-t)^3.  (t=sqrt(-rk))
# 主張(2.4): V^2 = -2k (U^2+1)((r+1)^2 U^4 -2(r^2-6r+1)U^2+(r+1)^2)
print("="*60)
print("(2.4) 双有理変換の検証")
print("="*60)
R.<X,r,t> = QQ[]
Fr = R.fraction_field()
X,r,t = Fr.gens()
k = -t^2/r                      # t^2=-rk
Fpoly = (X^2-k)*(X^2-r*k)*(X^2-r^2*k)    # = Y^2
U = (X+t)/(-X+t)
V2 = (8*t)^2 * Fpoly / (X-t)^6            # V^2 with Y^2=F(X); note (-rk)=t^2
RHS = -2*k*(U^2+1)*((r+1)^2*U^4 - 2*(r^2-6*r+1)*U^2 + (r+1)^2)
print("V^2 - RHS(2.4) =", (V2 - RHS))

print()
print("="*60)
print("(2.5) 楕円 E: v^2=-2k(u+1)((r+1)^2 u^2 -2(r^2-6r+1)u+(r+1)^2)")
print("  (2.4) で u=U^2, v=V とすれば (2.5) の u=U^2 上の像。整合のみ確認")
print("="*60)
# (2.4): V^2 = -2k(U^2+1)*P(U^2) where P(w)=(r+1)^2 w^2-2(r^2-6r+1)w+(r+1)^2
# (2.5): v^2 = -2k(u+1)*P(u).  u=U^2 で一致は自明。記号確認のみ。
Rw.<w,rr,kk> = QQ[]
P = (rr+1)^2*w^2 - 2*(rr^2-6*rr+1)*w + (rr+1)^2
print("P(w) =", P)
print("(2.5) 右辺 = -2k(u+1)P(u) の形。 (2.4) は u=U^2 の引き戻し。構造一致。")
