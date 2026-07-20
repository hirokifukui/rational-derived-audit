R.<X,Y,Z,W> = QQ[]
r = (X+Z)/(X-Z)
s = -(X^2-2*X*Y-2*Y^2+3*Z^2)/(3*Y*(X-Z))
t = (3*(X^2+8*X*Y+6*Y^2+3*Z^2)*W^2+(-3*X^2+8*X*Y-2*Y^2)*Z^2-9*Z^4)/(12*Y*(X-Z)*(3*W^2+Z^2))
u = (3*(-X^2+4*X*Y-3*Z^2)*W^2-3*(X^2+2*Y^2+3*Z^2)*W*Z+2*(2*X+Y)*Y*Z^2)/(6*Y*(X-Z)*(3*W^2+Z^2))
v = (3*(-X^2+4*X*Y-3*Z^2)*W^2+3*(X^2+2*Y^2+3*Z^2)*W*Z+2*(2*X+Y)*Y*Z^2)/(6*Y*(X-Z)*(3*W^2+Z^2))
m = (2*X+Y)/(3*(X-Z))
n = (-X^2+4*X*Y-3*Z^2)/(6*Y*(X-Z))
surf = (4*Y^2*(3*W^2+Z^2)^3*(3*X^4-2*X^3*Y-3*X^2*Y^2+2*Y^4+18*X^2*Z^2+18*X*Y*Z^2-9*Y^2*Z^2+27*Z^4)
        - 27*W^2*(W^2-Z^2)^2*(X^2+2*Y^2+3*Z^2)^3)
E1 = r*s-4*t*u*v
num = E1.numerator(); den = E1.denominator()
print("E1 denominator:", den.factor())
cof = num//surf
print("E1_num = surf * cofactor, cofactor =", cof.factor())
# E5 cleared: 2(m+n)-1-r-s times 6Y(X-Z):
E5 = (2*(m+n)-1-r-s)
print("E5 identically zero:", E5==0)
E4 = (6*m*n-r-s-r*s)
print("E4 identically zero:", E4==0)
# express E5 cleared numerator (should be 0)
print("E5 numerator:", E5.numerator())
