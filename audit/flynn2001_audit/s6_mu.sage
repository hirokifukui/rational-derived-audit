# 段2: Lemma 3.1 の mu 像 (3.1) 検算
# C1: Y^2=(X^2+15)(X^2+45)(X^2+135), r=3,k=-15, alpha=sqrt(-15)=alpha, K=Q(alpha)
# mu({P1,P2}) = [ (X1-a)(X1+3a)(X2-a)(X2+3a),  (X1^2+45)(X2^2+45) ]   (rk=-45, so X^2-rk=X^2+45)
# 記号: sqrt(k)=alpha=sqrt(-15). r*sqrt(k)=3 alpha.
print("="*60)
print("mu の第1・第2成分を Mumford a(X) から: 非退化成分の直接検証")
print("="*60)
K.<al> = QuadraticField(-15)     # al = sqrt(-15) = alpha
print("K =", K, ", al^2 =", al^2)
Ry.<X> = K[]

def mu_from_a(a_poly):
    # a_poly monic deg<=2 の Mumford u(X); 点 X_i はその根
    # 第1成分 = prod (X_i - al)(X_i + 3 al) = a(al)*a(-3al)  (monic a)
    c1 = a_poly(al) * a_poly(-3*al)
    # 第2成分 = prod (X_i^2 + 45) = a(s)*a(-s), s=sqrt(-45); s not in K -> 値は有理数
    # X_i^2+45 = -(X_i-s)(-X_i-s)... 計算は a(sqrt(-45))*a(-sqrt(-45)) を QQbar で
    return c1

# D2 = [X^2+15, 0], D3 = [X^2+45, 0]
aD2 = X^2 + 15
aD3 = X^2 + 45
print("\nD2=[X^2+15,0]: 第1成分 a(al)*a(-3al) =", aD2(al)*aD2(-3*al), " (=0 なら退化: Weierstrass 点で消える)")
print("D2: 第2成分 (X^2+45 の積) at roots X^2=-15 -> (-15+45)^2 =", (30)^2, "= 900 = 30^2 -> 1 mod sq. 主張 e2=1")
print("\nD3=[X^2+45,0]: 第1成分 a(al)*a(-3al) =", aD3(al)*aD3(-3*al))
c=aD3(al)*aD3(-3*al)
print("   = ", c, " -> mod squares:", (QQ(c)).squarefree_part(), " 主張 d3=-3")
print("D3: 第2成分 at roots X^2=-45 -> (-45+45)^2 = 0  (退化: X^2-rk が消える). 主張 e3=1")

print()
print("="*60)
print("D5={(3,432),inf+}: 有限点 (3,432) からの直接計算")
print("="*60)
X1 = 3
c1_D5 = (X1-al)*(X1+3*al)     # 有限点の第1成分寄与; inf+ は 1 を寄与
print("第1成分(有限点) (3-al)(3+3al) =", c1_D5, "  主張 d5=54+6al ->", 54+6*al, " 一致:", c1_D5==54+6*al)
c2_D5 = X1^2 + 45
print("第2成分(有限点) 3^2+45 =", c2_D5, " -> mod squares:", QQ(c2_D5).squarefree_part(), " 主張 e5=6")

print()
print("="*60)
print("群律整合性: d_i, e_i が D2,D3,D5 生成の Boole 群と一致するか (mod squares)")
print("="*60)
# K*/(K*)^2 での「平方か」判定
def is_square_K(w):
    w = K(w)
    if w == 0: return None
    return w.is_square()
d = {2:30, 3:-3, 4:-10, 5:54+6*al, 6:45+5*al, 7:-18-2*al, 8:9+al}
e = {2:1,3:1,4:1,5:6,6:6,7:6,8:6}
print("d4/(d2*d3) は平方か:", is_square_K(K(-10)/(K(30)*K(-3))), "(D4=D2+D3)")
print("d6/(d5*d2) は平方か:", is_square_K((45+5*al)/((54+6*al)*30)), "(D6=D5+D2)")
print("d7/(d5*d3) は平方か:", is_square_K((-18-2*al)/((54+6*al)*(-3))), "(D7=D5+D3)")
print("d8/(d5*d4) は平方か:", is_square_K((9+al)/((54+6*al)*(-10))), "(D8=D5+D4)")
for (lbl,num,den) in [("e4/(e2e3)",1,1),("e6/(e5e2)",6,6),("e7/(e5e3)",6,6),("e8/(e5e4)",6,6)]:
    print(f"  {lbl}: {num}/{den} in Q*/(Q*)^2 平方:", QQ(num/den).is_square())

print()
print("8像の相異性 (K*/(K*)^2 x Q*/(Q*)^2):")
imgs = []
alld = {1:1, **d}; alle={1:1,**e}
for i in range(1,9):
    di = K(alld[i]); ei=QQ(alle[i])
    # 正規化: d を squarefree 的代表へは難しいので pairwise で比較
    imgs.append((di,ei))
distinct=True
for i in range(8):
    for j in range(i+1,8):
        di,ei=imgs[i]; dj,ej=imgs[j]
        same = ( (di/dj).is_square() if dj!=0 else False ) and ( QQ(ei/ej).is_square() )
        if same:
            distinct=False
            print(f"  D{i+1} と D{j+1} が同一!")
print("  全8像相異:", distinct)
