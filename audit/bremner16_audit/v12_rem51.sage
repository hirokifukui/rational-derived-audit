print("--- Remark 5.1: plane X=sqrt(-3) Z ---")
K.<i3> = NumberField(x^2+3)   # i3 = sqrt(-3)
R.<X,Y,Z,W> = K[]
surf = (4*Y^2*(3*W^2+Z^2)^3*(3*X^4-2*X^3*Y-3*X^2*Y^2+2*Y^4+18*X^2*Z^2+18*X*Y*Z^2-9*Y^2*Z^2+27*Z^4)
        - 27*W^2*(W^2-Z^2)^2*(X^2+2*Y^2+3*Z^2)^3)
sub = surf.subs(X=i3*Z)
print("factor of surface on plane X=sqrt(-3)Z:")
print(sub.factor())
# claimed elliptic curve Y^3(X^2+27W^2)^2 - 4X(X^2-9W^2)^3 with X=i3 Z:
Ecl = (Y^3*(X^2+27*W^2)^2 - 4*X*(X^2-9*W^2)^3).subs(X=i3*Z)
print("\nclaimed curve on plane, factor:")
print(Ecl.factor())
# check surface_sub is (unit)*Y^?*Z^?*Ecl
ratio = sub // Ecl if sub % Ecl==0 else None
print("\nsurface_sub divisible by claimed curve:", sub % Ecl == 0)
if sub % Ecl==0: print("quotient:", (sub//Ecl).factor())
