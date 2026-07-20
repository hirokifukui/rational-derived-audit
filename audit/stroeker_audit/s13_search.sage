Rx.<x>=QQ[]
def roots_from(U,t): return [-(U-1)/(U*(t+1)), QQ(1)/t, (U-1)/(t+1), QQ(1)]
def U52(t): return (2*t^2+2*t-1)/(5*t+4)
def sqfree(n):
    n=QQ(n); m=n.numerator()*n.denominator(); return m.squarefree_part() if m!=0 else 0
def Dof(t):
    U=U52(t); r=roots_from(U,t); f=prod(x-ri for ri in r); fpp=f.derivative().derivative()
    disc=fpp[1]^2-4*fpp[2]*fpp[0]; return sqfree(disc)
print("factor 7073553:", factor(7073553))
print("t=-7 ->",Dof(QQ(-7)), " t=3 ->",Dof(QQ(3)), " t=-3 ->",Dof(QQ(-3)))
# brute search small t for Dsqfree==3811
hits=[]
for p in range(-40,41):
  for q in range(1,13):
    if q==0: continue
    t=QQ(p)/q
    if t in (0,QQ(-4)/5): continue
    try:
        if Dof(t)==3811: hits.append(t)
    except: pass
print("t with Dsqfree=3811 (|num|<=40,den<=12):", sorted(set(hits)))
