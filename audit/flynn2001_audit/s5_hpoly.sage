# 段2: Lemma 3.1 の h(X) 検算 ([6] FPS の {inf+,inf+} not in 2J 判定法)
# H(X)=F(X+1), F(X)=(X^2+15)(X^2+45)(X^2+135). theta_i = roots of H.
# h(X)=prod over 10 partitions of X - (prod triple1 + prod triple2)
print("="*60)
print("Lemma 3.1: h(X)=F(X+1) 由来の10次多項式の因数分解")
print("="*60)
Rx.<X> = QQ[]
F = (X^2+15)*(X^2+45)*(X^2+135)
H = F(X+1)
print("H(X)=F(X+1) =", H)
roots = H.roots(QQbar, multiplicities=False)
print("roots 個数:", len(roots))
from itertools import combinations
idx = list(range(6))
seen = set()
factors = []
for T1 in combinations(idx,3):
    T2 = tuple(sorted(set(idx)-set(T1)))
    key = frozenset([T1, T2])
    if key in seen:
        continue
    seen.add(key)
    p1 = prod(roots[i] for i in T1)
    p2 = prod(roots[i] for i in T2)
    factors.append(p1+p2)
print("partition 数:", len(factors))
# build h(X) = prod (X - s)
RQb.<Y> = QQbar[]
hQb = prod(Y - s for s in factors)
# 係数は有理数のはず。QQ へ変換
hZ = Rx([QQ(QQbar(cc)) for cc in hQb.list()])
print("h(X) =", hZ)
print("squarefree:", hZ.is_squarefree())
print("有理根:", hZ.roots(QQ, multiplicities=False))
print("因数分解:")
for fac,mult in hZ.factor():
    print("   ", fac, " ^", mult)
print()
claimed = [X^2-176*X-35456, X^2+184*X-2336, X^2+124*X+125344,
           X^2+364*X+154624, X^2+304*X+671104]
prodclaimed = prod(claimed)
print("主張5因子の積 - h(X) =", (prodclaimed - hZ))
