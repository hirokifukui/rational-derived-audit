print("="*60); print("V1: Numbered Theorems 2.2, 3.3, 4.1 identity checks"); print("="*60)

# ---------- Theorem 2.2 ----------
print("\n--- Theorem 2.2 ---")
R.<x,q> = QQ[]
f = x*(x-1)*(x-q)*(x-q-1)
f1 = f.derivative(x)
f2 = f1.derivative(x)
# claimed factorizations
claim_f1 = (2*x-q-1)*(2*x^2-2*(q+1)*x+q)
claim_f2 = 2*(6*x^2-6*(q+1)*x+q^2+3*q+1)
print("f'  matches (2x-q-1)(2x^2-2(q+1)x+q):", f1==claim_f1)
print("f'' matches 2(6x^2-6(q+1)x+q^2+3q+1):", f2==claim_f2)
# discriminants of quadratic factors (in x)
Sx.<X> = PolynomialRing(PolynomialRing(QQ,'q'))
qq = Sx.base_ring().gen()
quadf1 = 2*X^2-2*(qq+1)*X+qq
quadf2 = 6*X^2-6*(qq+1)*X+qq^2+3*qq+1
print("disc(quad in f') =", quadf1.discriminant(), " expect 4(q^2+1)=", 4*(qq^2+1))
print("disc(quad in f'')=", quadf2.discriminant(), " expect 12(q^2+1)=", 12*(qq^2+1))
print("disc f' factor == 4(q^2+1):", quadf1.discriminant()==4*(qq^2+1))
print("disc f'' factor == 12(q^2+1):", quadf2.discriminant()==12*(qq^2+1))

# ---------- Theorem 3.3 ----------
print("\n--- Theorem 3.3 ---")
F.<lam> = FunctionField(QQ)
Rl.<X> = PolynomialRing(F)
# work over Q(sqrt3) symbolically: represent sqrt3 as s with s^2=3 via a poly ring
# Use QQbar-free: build f over F adjoining sqrt3 symbolic
p = lam*(lam^2-9)/(3*(lam^2-1))
# f = (x-p)(x-p/3)(x-sqrt3)(x+sqrt3) = (x-p)(x-p/3)(x^2-3)
f = (X-p)*(X-p/3)*(X^2-3)
f1 = f.derivative(X)
f2 = f1.derivative(X)
# claimed f' = 4(x-(lam^2+3)/(4lam))(x-(lam^2+3)/((lam+1)(lam-3)))(x+(lam^2+3)/((lam-1)(lam+3)))
c = lam^2+3
claim_f1 = 4*(X-c/(4*lam))*(X-c/((lam+1)*(lam-3)))*(X+c/((lam-1)*(lam+3)))
print("f' matches claimed factored form:", f1==claim_f1)
# claimed f'' = 12 x (x-(3+p^2)/(2p))
claim_f2 = 12*X*(X-(3+p^2)/(2*p))
print("f'' matches 12x(x-(3+p^2)/(2p)):", f2==claim_f2)
print("f' roots all rational in lam (so f' splits over Q): checked by factored form above")

# ---------- Theorem 4.1 ----------
print("\n--- Theorem 4.1 ---")
Ft.<t> = FunctionField(QQ)
Rt.<X> = PolynomialRing(Ft)
p = (t+1)*(t^2-4*t+1)/(1-3*t^2)
# interpretation A: roots 0,1,1/p,2-p
fA = X*(X-1)*(X-1/p)*(X-(2-p))
# interpretation B: roots 0,1,1/p,(2-p)/1 same as A
f1A = fA.derivative(X)
f2A = f1A.derivative(X)
# claimed f'' = 12(x-1/2)(x+1/(p(p-2)))
claim_f2 = 12*(X-1/2)*(X+1/(p*(p-2)))
print("interpA f'' matches 12(x-1/2)(x+1/(p(p-2))):", f2A==claim_f2)
# claimed f' leading coeff 4, roots: (-1+3t^2)/(4(-1+t^2)) and two conj over sqrt3
r1 = (-1+3*t^2)/(4*(-1+t^2))
# check r1 is a root of f1A
print("interpA f'(r1)==0 (r1=(-1+3t^2)/(4(t^2-1))):", f1A(r1)==0)
# quadratic factor of f'/4/(X-r1): its discriminant should be 3*square
rem = f1A/(4*(X-r1))
print("f'/(4(X-r1)) =", rem)
