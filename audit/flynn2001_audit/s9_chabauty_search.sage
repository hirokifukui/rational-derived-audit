# 段2: P1 の位数, 有理x点探索 (elliptic Chabauty 結論の傍証)
K.<al> = QuadraticField(-15)
R.<x> = K[]
g = 6*(54+6*al)*(-45*x^2+1)*(al*x+1)
c = g.list(); c0,c1,c2,c3 = c[0],c[1],c[2],c[3]
E = EllipticCurve(K, [0, c2, 0, c3*c1, c3^2*c0])
# 元モデル (x,y) -> Weierstrass: Z=c3*x, Y=c3*y
# P1=(1/6+al/30,24): Z=c3*(1/6+al/30), Y=c3*24
xP1 = QQ(1)/6+al/30
P1w = E(c3*xP1, c3*24)
print("P1 (Weierstrass):", P1w)
print("P1 は曲線上:", P1w in E)
# 位数(無限位数か)
print("P1 の位数:", P1w.order())
print("2*P1:", (2*P1w) != E(0), " -> 非自明")

print()
print("="*60)
print("有理 x 点探索: x=p/q, |p|,|q|<=BOUND で 6(54+6al)(-45x^2+1)(al x+1) が K で平方か")
print("="*60)
def is_sq_K(w):
    w=K(w)
    return w==0 or w.is_square()
BOUND=25
found_x=[]
for q in range(1,BOUND+1):
    for p in range(-BOUND*BOUND, BOUND*BOUND+1):
        if gcd(p,q)!=1: continue
        xv=QQ(p)/q
        val = 6*(54+6*al)*(-45*xv^2+1)*(al*xv+1)
        if is_sq_K(val):
            found_x.append(xv)
print(f"探索範囲 |p|<={BOUND*BOUND}, q<={BOUND} で K-点を持つ有理 x:")
print(sorted(set(found_x)))
print("主張(Chabauty): x in {inf, -1/3, 1/9} のみ (inf は別途)")
