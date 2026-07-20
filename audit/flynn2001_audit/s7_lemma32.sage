# 段2: Lemma 3.2 検算 (case i=5, i=6,7 局所論法, 最終点)
K.<al> = QuadraticField(-15)     # al=sqrt(-15)=alpha
print("="*60)
print("i=1..4 の消去: e_i=1 vs F1 要件 e=6 の矛盾")
print("="*60)
print("F1 の点は Y2^2=6(X^2+45) => 6(X^2+45)=square => X^2+45 ≡ 6 (mod (Q*)^2) => e_i=6")
print("i=1,2,3,4 は e_i=1. 1 と 6 は Q*/(Q*)^2 で相異(6 は非平方):", not QQ(6).is_square())
print("=> i=1,2,3,4 は F1 の像と両立しない. 消去 妥当.")

print()
print("="*60)
print("case i=5:  E5,2: y^2 = 6(54+6al)(-45 x^2+1)(al x+1)")
print("="*60)
# 点 P1=(1/6+al/30, 24), 2-torsion (-1/al,0) が乗るか
R.<xx> = K[]
rhs5 = 6*(54+6*al)*(-45*xx^2+1)*(al*xx+1)
print("E5,2 RHS =", rhs5)
xP1 = QQ(1)/6 + al/30
print("P1 x=", xP1, " RHS(xP1)=", rhs5(xP1), " =24^2? ", rhs5(xP1)==24^2)
xT  = -1/al
print("2-torsion x=-1/al=", xT, " RHS=", rhs5(xT), " (0 なら 2-torsion 妥当):", rhs5(xT)==0)

print()
print("x-座標 -1/3, 1/9, inf から X を復元 (x=2X/(X^2+45))")
Sx.<X> = QQ[]
for xval,lbl in [(QQ(-1)/3,"-1/3"), (QQ(1)/9,"1/9")]:
    # 2X/(X^2+45)=xval -> xval*X^2 -2X +45*xval=0
    poly = xval*X^2 - 2*X + 45*xval
    print(f" x={lbl}: X の方程式 {poly}=0, 根:", poly.roots(QQbar,multiplicities=False))
print(" x=inf: X^2+45=0 -> X=±sqrt(-45)")

print()
print("X=3,15 で C1 の Y^2 を評価")
for Xv in [3,15]:
    Y2 = (Xv^2+15)*(Xv^2+45)*(Xv^2+135)
    print(f" X={Xv}: Y^2={Y2}, is_square={QQ(Y2).is_square()}, sqrt=", (QQ(Y2).sqrt() if QQ(Y2).is_square() else None))

print()
print("="*60)
print("最終: F1 の X=3 上のリフト (Y1,Y2,Y3)")
print("="*60)
for Xv in [3,-3]:
    Y1s=6*(Xv^2+15); Y2s=6*(Xv^2+45); Y3s=(Xv^2+135)
    print(f" X={Xv}: Y1^2={Y1s}(sqrt {QQ(Y1s).sqrt()}), Y2^2={Y2s}(sqrt {QQ(Y2s).sqrt()}), Y3^2={Y3s}(sqrt {QQ(Y3s).sqrt()})")
print("=> (X,Y1,Y2,Y3)=(±3,±12,±18,±12). Lemma 3.2 主張と一致.")

print()
print("="*60)
print("i=6,7 の 5-adic 論法の可検証部分")
print("="*60)
print("squares mod 5 = {0,1,4};  -3 mod 5 =", (-3)%5, " -> 非平方(消去妥当):", ((-3)%5) not in [0,1,4])
# |alpha|_5: alpha^2=-15, 5 は K で分岐
print("K での 5 の分解:", K.factor(5) if hasattr(K,'factor') else "n/a")
