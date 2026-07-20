Rx.<x>=QQ[]
def roots_from(U,t):
    a=-(U-1)/(U*(t+1)); b=QQ(1)/t; c=(U-1)/(t+1); return [a,b,c,QQ(1)]
def Ufun(t): return (5*t+4)/(2*t^2+2*t-1)   # example 5.2 U-value P0-P1+P2
def kderived_field(t,U):
    r=roots_from(U,t)
    f=prod(x-ri for ri in r)
    fp=f.derivative(); fpp=fp.derivative()
    # splitting field discriminants of quadratic factors
    def sqfree(n):
        n=QQ(n); num=n.numerator();den=n.denominator(); m=num*den
        return m.squarefree_part() if m!=0 else 0
    info={}
    info['roots_f_rational']=all(ri in QQ for ri in r)
    info['f_roots']=[QQ(ri) for ri in r]
    info["f'_rational"]= (len(fp.roots(QQ))==fp.degree())
    # f'' is quadratic: disc
    A=fpp[2];B=fpp[1];C=fpp[0]; disc=B^2-4*A*C
    info["f''_disc_sqfree"]=sqfree(disc)
    info["f'_roots_Q"]=fp.roots(QQ)
    return info

print("=== Example 4.2, t=-2 (expect U=-2, roots [3/2,-1/2,3,1], K=Q(sqrt3)) ===")
t=QQ(-2); U=Ufun(t)
print("U=",U," roots(7)=",roots_from(U,t))
print(kderived_field(t,U))

print("\n=== Example 5.1: U=t, roots(7), expect Q(sqrt3) ===")
for tv in [QQ(2),QQ(5),QQ(-3)]:
    r=roots_from(tv,tv)  # U=t
    f=prod(x-ri for ri in r); fpp=f.derivative().derivative()
    A=fpp[2];B=fpp[1];C=fpp[0];disc=B^2-4*A*C
    m=(disc.numerator()*disc.denominator())
    print("t=",tv," f''-disc sqfree=", m.squarefree_part() if m!=0 else 0, " f' rational?", len(f.derivative().roots(QQ))==3)

print("\n=== Table 2 (Example 5.2): D and t-values ===")
table={3:[QQ(1)/7,QQ(2)/3], 3*31*37:[QQ(-7)/17,QQ(4),QQ(1)/2,QQ(1)/4], 37*103:[QQ(-7),QQ(2)/3], 9931:[QQ(-3)/7,QQ(10)]}
for D,ts in table.items():
    for t in ts:
        U=Ufun(t); info=kderived_field(t,U)
        print("D_claim=",D," t=",t," f''-disc sqfree=",info["f''_disc_sqfree"]," f rational?",info['roots_f_rational']," f' rational?",info["f'_rational"])
