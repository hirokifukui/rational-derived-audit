Rt.<t>=FunctionField(QQ)
Tt=(t^2+t+1)/(3*t)
# quartic (5) E1: V^2 = U^4 - (14/3 T+2)U^3+(9T^2+14/3 T-5/9)U^2-(14/3 T+2)U+1
def q5(U): return U^4-(QQ(14)/3*Tt+2)*U^3+(9*Tt^2+QQ(14)/3*Tt-QQ(5)/9)*U^2-(QQ(14)/3*Tt+2)*U+1
# quartic (6) E2
def q6(U): return U^4-2*(Tt+1)*U^3+(9*Tt^2+2*Tt+QQ(1)/3)*U^2-2*(Tt+1)*U+1
# P1 on q5: (U,V)=(-1, 3T+7/3)
print("P1 on q5? V^2==q5(-1):", (3*Tt+QQ(7)/3)^2==q5(-1))
# P2 on q5: (U,V)=(2+1/t, -2(t+1)(t-1)(3t+1)/(3t^2))
P2U=2+1/t; P2V=-2*(t+1)*(t-1)*(3*t+1)/(3*t^2)
print("P2 on q5? :", P2V^2==q5(P2U))

# Example 4.2: U=(5t+4)/(2t^2+2t-1); F2 identity
U42=(5*t+4)/(2*t^2+2*t-1)
W2=q6(U42)
F2=3*(67*t^8+228*t^7+306*t^6-92*t^5-63*t^4+276*t^3+214*t^2+24*t+12)
mult=(3*t*(2*t^2+2*t-1)^2/(2*(t+1)))^2
print("Ex4.2: F2==mult*W2?", F2==mult*W2)

# Example 5.1: U=t into q6 => W^2 = 4/3 (t^2+1)^2
print("Ex5.1: q6(t)==4/3(t^2+1)^2?", q6(t)==QQ(4)/3*(t^2+1)^2)

# Example 5.2: U-value of P0-P1+P2 = (2t^2+2t-1)/(5t+4)  [just record; verify later w/ group law]
