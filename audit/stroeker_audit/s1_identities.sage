# --- Intro example: f = 4x^3-4x^2-15x ---
R.<x> = QQ[]
f = 4*x^3 - 4*x^2 - 15*x
print("intro f factor check:", f == x*(2*x+3)*(2*x-5))
df = f.derivative()
print("intro f':", df, " == (2x-3)(6x+5)?", df == (2*x-3)*(6*x+5))
ddf = df.derivative()
print("intro f'':", ddf, " == 24x-8?", ddf == 24*x-8)
print("roots f rational:", [r for r in f.roots(QQ)])
print("roots f' rational:", [r for r in df.roots(QQ)])

# --- Eq (2): f=(x-1)(x-a)(x-b)(x-c), f'(0)=0 => abc+ab+bc+ca=0 ---
S.<a,b,c,X> = QQ[]
F = (X-1)*(X-a)*(X-b)*(X-c)
Fp = F.derivative(X)
Fp0 = Fp.subs(X=0)
eq2 = a*b*c + a*b + b*c + c*a
print("eq(2) f'(0) == -(abc+ab+bc+ca)?", Fp0 == -eq2, " f'(0)=",Fp0)

# --- Eq (3),(4): discriminants of the quadratic parts of f' and f'' ---
# f'(x)=0 with f'(0)=0. f' is cubic; but paper says two quadratics.
# f''(x) is quadratic; f'(x) cubic with one factor? Actually since we reduce.
# Let's just compute f' and f'' as polynomials and their discriminants under eq2.
Fpp = Fp.derivative(X)   # f''
print("f'' =", Fpp)
# f'' is quadratic in X: coefficients
# discriminant of f'' (as quadratic in X)
c2 = Fpp.coefficient({X:2}); c1=Fpp.coefficient({X:1}); c0=Fpp.coefficient({X:0})
disc_fpp = c1^2 - 4*c2*c0
print("disc(f'') =", disc_fpp.factor() if disc_fpp!=0 else 0)
