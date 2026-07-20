print("--- 4-to-1 map: degree-6 surface pulled back to degree-12 ---")
R.<X,Y,Z,W> = QQ[]
U = (X^2+3*Y^2+3*Z^2)/Y
V = 3*W^2*X/Z^2
# degree-6 surface S6(U,X,Y,V)=0:
def S6(U,X,Y,V):
    return (V*(3*X-V)^2*(-U^3-32*X^3+15*U^2*Y+24*U*X*Y-87*U*Y^2-72*X*Y^2+153*Y^3)
            - 4*X*(X-3*V)^2*(8*X^3-3*U^2*Y-6*U*X*Y+21*U*Y^2+18*X*Y^2-38*Y^3))
val = S6(U,X,Y,V)
num = val.numerator()
surf12 = (4*Y^2*(3*W^2+Z^2)^3*(3*X^4-2*X^3*Y-3*X^2*Y^2+2*Y^4+18*X^2*Z^2+18*X*Y*Z^2-9*Y^2*Z^2+27*Z^4)
        - 27*W^2*(W^2-Z^2)^2*(X^2+2*Y^2+3*Z^2)^3)
print("S6(U,V pulled back) numerator divisible by degree-12 surface:", num % surf12 == 0)
if num % surf12==0:
    print("  quotient factor:", (num//surf12).factor())

print("\n--- residual curve V=aX and cubic model ---")
Ra.<a,U2,X2,Y2> = QQ[]
S6a = (a*X2*(3*X2-a*X2)^2*(-U2^3-32*X2^3+15*U2^2*Y2+24*U2*X2*Y2-87*U2*Y2^2-72*X2*Y2^2+153*Y2^3)
       - 4*X2*(X2-3*a*X2)^2*(8*X2^3-3*U2^2*Y2-6*U2*X2*Y2+21*U2*Y2^2+18*X2*Y2^2-38*Y2^3))
residual = (-a*(3-a)^2*U2^3-32*(1+a)^3*X2^3+3*(1+5*a)*(4+a+a^2)*U2^2*Y2+24*(1+a)^3*U2*X2*Y2
            -3*(28+93*a+78*a^2+29*a^3)*U2*Y2^2-72*(1+a)^3*X2*Y2^2+(152+465*a+450*a^2+153*a^3)*Y2^3)
print("S6(V=aX)/residual =", (S6a/residual).factor() if S6a%residual==0 else "not divisible; ratio via SR")
if S6a % residual != 0:
    print("  S6a factor:", S6a.factor())
    print("  residual factor:", residual.factor())
