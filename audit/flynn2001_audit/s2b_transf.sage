# (1.2) 変換の指数を精査 + 恒等式3 を k=s^2 で検証
print("="*60)
print("(1.2) bi=Yi/(X+3)^m の正しい指数 m を決定")
print("="*60)
Sx.<X> = QQ[]
a = (X-3)/(X+3)
for (label, quad, target) in [("b1^2=4a^2-2a+4", 4*a^2-2*a+4, 6*(X^2+15)),
                              ("b2^2=9a^2-12a+9", 9*a^2-12*a+9, 6*(X^2+45)),
                              ("b3^2=4a^2-7a+4", 4*a^2-7*a+4, (X^2+135))]:
    # quad*(X+3)^2 == target ?
    lhs = (quad*(X+3)^2)
    print(f"{label}:  quad*(X+3)^2 =", lhs, "  target(F1) =", target, "  一致:", lhs==target)
print()
print("=> bi^2*(X+3)^2 = (F1 の右辺). つまり Yi=bi*(X+3), すなわち bi=Yi/(X+3)^1")
print("   論文記載 bi=Yi/(X+3)^3 は指数の誤植(m=1 が正)。")
print()
print("検証: F1 の点 (X,Y1,Y2,Y3)=(3,12,18,12) を m=1,3 で (1.1) に戻す")
for m in [1,3]:
    Xp,Y1p,Y2p,Y3p = 3,12,18,12
    ap = (Xp-3)/(Xp+3)
    b1p = QQ(Y1p)/(Xp+3)^m; b2p=QQ(Y2p)/(Xp+3)^m; b3p=QQ(Y3p)/(Xp+3)^m
    print(f" m={m}: a={ap}, b1^2={b1p^2} vs 4a^2-2a+4={4*ap^2-2*ap+4}; ",
          f"b2^2={b2p^2} vs {9*ap^2-12*ap+9}; b3^2={b3p^2} vs {4*ap^2-7*ap+4}")

print()
print("="*60)
print("恒等式3 (2.9第3式) を k=s^2 で厳密検証")
print("="*60)
R.<Xv,r,s> = QQ[]         # s = sqrt(k), k=s^2
Fr = R.fraction_field()
Xv,r,s = Fr.gens()
k = s^2
x = 2*Xv/(Xv^2 - r*k)
id3_lhs = (r-1)*s*x/2 + 1
id3_rhs = x^2*(Xv^2-r*k)*(Xv-s)*(Xv+r*s)/(4*Xv^2)
print("恒等式3  [(r-1)sqrt(k)x/2+1] - x^2(X^2-rk)(X-sqrt k)(X+r sqrt k)/4X^2 =", (id3_lhs-id3_rhs))
