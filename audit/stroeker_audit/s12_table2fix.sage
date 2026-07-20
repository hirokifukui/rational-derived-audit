Rx.<x>=QQ[]
def roots_from(U,t):
    return [-(U-1)/(U*(t+1)), QQ(1)/t, (U-1)/(t+1), QQ(1)]
def U52(t): return (2*t^2+2*t-1)/(5*t+4)     # Example 5.2 correct U
def sqfree(n):
    n=QQ(n); m=n.numerator()*n.denominator(); return m.squarefree_part() if m!=0 else 0
def field_of(t):
    U=U52(t); r=roots_from(U,t); f=prod(x-ri for ri in r)
    fp=f.derivative(); fpp=fp.derivative()
    A=fpp[2];B=fpp[1];C=fpp[0]; disc=B^2-4*A*C
    return dict(U=U, roots=r, f_rat=all(ri in QQ for ri in r),
               fp_rat=(len(fp.roots(QQ))==fp.degree()), Dsqfree=sqfree(disc))
print("=== Table 2 with CORRECT U=(2t^2+2t-1)/(5t+4) ===")
table={"3":[QQ(1)/7,QQ(2)/3], "3*31*37=3441":[QQ(-7)/17,QQ(4),QQ(1)/2,QQ(1)/4],
       "37*103=3811":[QQ(-7),QQ(2)/3], "9931":[QQ(-3)/7,QQ(10)]}
for D,ts in table.items():
    for t in ts:
        try:
            info=field_of(t)
            print(f"D_claim={D:14s} t={str(t):7s} Dsqfree={info['Dsqfree']:>10} f_rat={info['f_rat']} fp_rat={info['fp_rat']}")
        except Exception as e:
            print(f"D_claim={D} t={t} ERROR {e}")
print("factor 3441:",factor(3441)," 3811:",factor(3811)," 9931:",factor(9931))
