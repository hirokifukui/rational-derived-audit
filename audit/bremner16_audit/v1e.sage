Fl.<lam> = FunctionField(QQ)
Rl.<X> = PolynomialRing(Fl)
p = lam*(lam^2-9)/(3*(lam^2-1))
f = (X-p)*(X-3/p)*(X^2-3)   # roots p, 3/p, +-sqrt3
f1 = f.derivative(X); f2 = f1.derivative(X)
c = lam^2+3
claim_f1 = 4*(X-c/(4*lam))*(X-c/((lam+1)*(lam-3)))*(X+c/((lam-1)*(lam+3)))
claim_f2 = 12*X*(X-(3+p^2)/(2*p))
print("roots p, 3/p:")
print("f'  == claim_f1:", f1==claim_f1)
print("f'' == claim_f2:", f2==claim_f2)
# f factors over Q(sqrt3): roots p,3/p rational in lam; +-sqrt3 in Q(sqrt3). f' rational roots => splits over Q. proper?
print("p distinct from 3/p generically; disc f nonzero generically")
