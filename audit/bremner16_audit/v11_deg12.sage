print("="*60); print("V11: Section 5 degree-12 surface parametrization"); print("="*60)
R.<X,Y,Z,W> = QQ[]
FF = R.fraction_field()
r = (X+Z)/(X-Z)
s = -(X^2-2*X*Y-2*Y^2+3*Z^2)/(3*Y*(X-Z))
t = (3*(X^2+8*X*Y+6*Y^2+3*Z^2)*W^2+(-3*X^2+8*X*Y-2*Y^2)*Z^2-9*Z^4)/(12*Y*(X-Z)*(3*W^2+Z^2))
u = (3*(-X^2+4*X*Y-3*Z^2)*W^2-3*(X^2+2*Y^2+3*Z^2)*W*Z+2*(2*X+Y)*Y*Z^2)/(6*Y*(X-Z)*(3*W^2+Z^2))
v = (3*(-X^2+4*X*Y-3*Z^2)*W^2+3*(X^2+2*Y^2+3*Z^2)*W*Z+2*(2*X+Y)*Y*Z^2)/(6*Y*(X-Z)*(3*W^2+Z^2))
m = (2*X+Y)/(3*(X-Z))
n = (-X^2+4*X*Y-3*Z^2)/(6*Y*(X-Z))
# 5 defining equations
E1 = r*s-4*t*u*v
E2 = r+s+r*s-2*(t*u+t*v+u*v)
E3 = -3*(1+r+s)+4*(t+u+v)
E4 = 6*m*n-r-s-r*s
E5 = 2*(m+n)-1-r-s
surf = (4*Y^2*(3*W^2+Z^2)^3*(3*X^4-2*X^3*Y-3*X^2*Y^2+2*Y^4+18*X^2*Z^2+18*X*Y*Z^2-9*Y^2*Z^2+27*Z^4)
        - 27*W^2*(W^2-Z^2)^2*(X^2+2*Y^2+3*Z^2)^3)
for i,Ei in enumerate([E1,E2,E3,E4,E5],1):
    num = Ei.numerator()
    q,rem = num.quo_rem(surf)
    div = (rem==0)
    # some equations may vanish identically (E3,E4,E5 from solving) or be multiple of surf
    print(f"E{i}: identically zero? {num==0};  numerator divisible by surface? {div}")
