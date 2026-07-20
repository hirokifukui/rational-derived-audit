R.<a> = QQ[]
A = 9*a^4-68*a^3+132*a^2-128*a+64
B = -128*(a-1)^2*a^2*(a^2-6*a+6)
def E(x): return x^3+A*x^2+B*x
for name,Sx in [("S1=9a^2(a-2)^2", 9*a^2*(a-2)^2), ("S2=64(a-1)^2", 64*(a-1)^2)]:
    val = E(Sx)
    print(name, "-> E(x) =", val.factor())
    # is E(x)/3 a perfect square?
    print("   E(x)/3 square?:", (val/3).is_square() if (val/3 in R) else "not poly", " E(x) square?:", val.is_square())
