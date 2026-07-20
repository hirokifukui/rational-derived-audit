# 段2: F1, C1 上の高さ限界つき有理点探索(主張リスト外の点がないか)
print("="*60)
print("F1: Y1^2=6(X^2+15), Y2^2=6(X^2+45), Y3^2=X^2+135  の有理点探索")
print("主張(Lemma 3.2): affine 点は (X,Y1,Y2,Y3)=(±3,±12,±18,±12) のみ")
print("="*60)
def is_rat_sq(v):
    return v>=0 and QQ(v).is_square()
BOUND=300
foundF1=[]
for q in range(1,31):
    for p in range(-BOUND, BOUND+1):
        if gcd(p,q)!=1: continue
        X=QQ(p)/q
        v1=6*(X^2+15); v2=6*(X^2+45); v3=(X^2+135)
        if is_rat_sq(v1) and is_rat_sq(v2) and is_rat_sq(v3):
            foundF1.append(X)
print("F1 上に affine 点を与える有理 X (|p|<=%d,q<=30):"%BOUND, sorted(set(foundF1)))

print()
print("="*60)
print("C1: Y^2=(X^2+15)(X^2+45)(X^2+135)  の有理点探索")
print("主張(postscript): C1(Q)={inf+,inf-,(±3,±432)}")
print("="*60)
foundC1=[]
for q in range(1,51):
    for p in range(-BOUND*2, BOUND*2+1):
        if gcd(p,q)!=1: continue
        X=QQ(p)/q
        Y2=(X^2+15)*(X^2+45)*(X^2+135)
        if is_rat_sq(Y2):
            foundC1.append((X, QQ(Y2).sqrt()))
print("C1 上に affine 点を与える (X,|Y|) (|p|<=%d,q<=50):"%(BOUND*2), sorted(set(foundC1)))
