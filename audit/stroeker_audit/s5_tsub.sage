Rt.<t> = FunctionField(QQ)
T = (t^2+t+1)/(3*t)
# E1 disc numerator zeros in t (excluded set should be {0,1,-1,-3,-1/3})
D1 = 2^18*3^4*(T-1)^2*(T+1)^2*(9*T+7)^2*(3*T+1)*(27*T-23)
num1 = D1.numerator(); den1=D1.denominator()
Rp.<u>=QQ[]
def rootsof(expr):
    e = Rt(expr)
    n = e.numerator()
    # convert to univariate poly in t
    p = Rp(n.list()) if hasattr(n,'list') else None
    return p
# get numerator poly of each factor in t
for name,fac in [("T-1",T-1),("T+1",T+1),("9T+7",9*T+7),("3T+1",3*T+1),("27T-23",27*T-23)]:
    n=fac.numerator()
    p=Rp(list(n))
    print(name," t-roots:", p.roots(QQ), " poly:",p)
print("---- E2 factors ----")
for name,fac in [("3T^2-1",3*T^2-1),("3T-1",3*T-1),("27T-1",27*T-1),("81T^2+42T+25",81*T^2+42*T+25)]:
    n=fac.numerator()
    p=Rp(list(n))
    print(name," t-roots:", p.roots(QQ), " poly:",p.factor() if p!=0 else 0)
