# 段2 検算: (1.2) 変換, (1.3) covering, §2 恒等式(2.4),(2.9)
print("="*60)
print("(1.2) 変換 a=(X-3)/(X+3), bi=Yi/(X+3)^3 が (1.1)->F1 を与えるか")
print("="*60)
F = QQ['X,Y1,Y2,Y3'].fraction_field()
X,Y1,Y2,Y3 = F.gens()
a = (X-3)/(X+3)
b1 = Y1/(X+3)^3
b2 = Y2/(X+3)^3
b3 = Y3/(X+3)^3
# (1.1): b1^2 = 4a^2-2a+4 等。これを Yi^2 について解く
eq1 = (b1^2 - (4*a^2-2*a+4))
eq2 = (b2^2 - (9*a^2-12*a+9))
eq3 = (b3^2 - (4*a^2-7*a+4))
# 各 eqi=0 は Yi^2 = ... を意味。Yi^2 を求める
Y1sq = (4*a^2-2*a+4)*(X+3)^6
Y2sq = (9*a^2-12*a+9)*(X+3)^6
Y3sq = (4*a^2-7*a+4)*(X+3)^6
print("Y1^2 =", (Y1sq).factor())
print("  主張 F1: Y1^2 = 6(X^2+15).  差:", (Y1sq - 6*(X^2+15)))
print("Y2^2 =", (Y2sq).factor())
print("  主張 F1: Y2^2 = 6(X^2+45).  差:", (Y2sq - 6*(X^2+45)))
print("Y3^2 =", (Y3sq).factor())
print("  主張 F1: Y3^2 = (X^2+135). 差:", (Y3sq - (X^2+135)))

print()
print("="*60)
print("(1.3) covering: (Y1Y2Y3/6)^2 = (X^2+15)(X^2+45)(X^2+135)")
print("="*60)
# F1 上で Y1^2=6(X^2+15), Y2^2=6(X^2+45), Y3^2=(X^2+135)
lhs = (6*(X^2+15))*(6*(X^2+45))*((X^2+135)) / 36
rhs = (X^2+15)*(X^2+45)*(X^2+135)
print("(Y1Y2Y3/6)^2 - RHS =", (lhs-rhs).factor() if (lhs-rhs)!=0 else 0)

print()
print("="*60)
print("§2 恒等式 (2.9): x=2X/(X^2-rk) として3本")
print("="*60)
R.<Xv,r,k,kk> = QQ[]   # kk は sqrt(k) の代用(記号), sqrt(rk) は別途
Fr = R.fraction_field()
Xv,r,k,kk = Fr.gens()
x = 2*Xv/(Xv^2 - r*k)
# 恒等式1: r k x^2 + 1 = x^2 (X^2+rk)^2 / (4 X^2)
id1_lhs = r*k*x^2 + 1
id1_rhs = x^2*(Xv^2+r*k)^2/(4*Xv^2)
print("恒等式1  rkx^2+1 - x^2(X^2+rk)^2/4X^2 =", (id1_lhs-id1_rhs))
# 恒等式2 (di dbar_i 因子除く): -(r-1)^2 k x^2/4 + 1 = x^2 (X^2-k)(X^2-r^2 k)/(4 X^2)
id2_lhs = -(r-1)^2*k*x^2/4 + 1
id2_rhs = x^2*(Xv^2-k)*(Xv^2-r^2*k)/(4*Xv^2)
print("恒等式2  [-(r-1)^2 k x^2/4+1] - x^2(X^2-k)(X^2-r^2k)/4X^2 =", (id2_lhs-id2_rhs))
# 恒等式3 (di ei 因子除く): (r-1)sqrt(k) x/2 + 1 = x^2 (X^2-rk)(X-sqrt k)(X+r sqrt k)/(4X^2)
# sqrt(k)=kk として kk^2=k を代入検証
id3_lhs = (r-1)*kk*x/2 + 1
id3_rhs = x^2*(Xv^2-r*k)*(Xv-kk)*(Xv+r*kk)/(4*Xv^2)
diff3 = (id3_lhs-id3_rhs)
# kk^2 -> k 置換して 0 か
num = diff3.numerator()
den = diff3.denominator()
# num を kk^2=k で簡約
numR = num.reduce([kk^2 - k]) if hasattr(num,'reduce') else num
print("恒等式3 差の分子(生) =", num)
print("恒等式3 差の分子を kk^2=k で簡約 =", numR)
