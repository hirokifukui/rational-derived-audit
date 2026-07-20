# verify conic param gives square
Ru.<u>=FunctionField(QQ)
tval=(u^2-u-2)/(u^2+u-2)
val=(9*tval-7)^2+32
print("(9t-7)^2+32 under param is square?", val.numerator().is_square() and val.denominator().is_square(), " =", val.factor())

# x[2P]=-x[P] for P=(18,0) on E1, solve for T  => T=-2 or -5/8
FT.<T>=FunctionField(QQ)
a1=-2*(7*T+3); a3=-36*(7*T+3); a2=2*(16*T^2-7); a4=-324; a6=-648*(16*T^2-7)
E1=EllipticCurve(FT,[a1,a2,a3,a4,a6])
P=E1(18,0)
x2=(2*P)[0]
# set x2 = -18  => x2+18=0 ; numerator in T
expr=(x2+18)
RT.<w>=QQ[]
num=RT(list(expr.numerator()))
print("2P x-coord:", x2)
print("x[2P]+18 numerator roots:", num.roots(QQ), " poly:", num.factor())

# Example 4.1: U=1/(t+2) into E2 quartic (6): W^2 = U^4-2(T+1)U^3+(9T^2+2T+1/3)U^2-2(T+1)U+1
Rt.<t>=FunctionField(QQ)
Tt=(t^2+t+1)/(3*t)
def quartic6(U): return U^4-2*(Tt+1)*U^3+(9*Tt^2+2*Tt+QQ(1)/3)*U^2-2*(Tt+1)*U+1
U1=1/(t+2)
W2=quartic6(U1)
# claim F1(t)=3(t^4+4t^3+4t^2+3) = (3t(t+2)^2/(2(t+1)))^2 * W^2, and F1 = Z^2 form
F1=3*(t^4+4*t^3+4*t^2+3)
mult=(3*t*(t+2)^2/(2*(t+1)))^2
print("Ex4.1: F1 == mult*W2 ?", F1==mult*W2)
