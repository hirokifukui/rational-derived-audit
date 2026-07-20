import signal
from collections import Counter
class TO(Exception): pass
def h(s,f): raise TO()
signal.signal(signal.SIGALRM,h)
def cand():
    S=set()
    for q in range(1,21):
        for p in range(1,q+1):
            if gcd(p,q)==1 and QQ(p)/q<1: S.add(QQ(p)/q)
    return sorted(S)
setP=cand()
def E1c(t):
    T=(t^2+t+1)/(3*t)
    return EllipticCurve(QQ,[-2*(7*T+3),2*(16*T^2-7),-36*(7*T+3),-324,-648*(16*T^2-7)])
def E2c(t):
    T=(t^2+t+1)/(3*t)
    return EllipticCurve(QQ,[-2*(3*T+1),2*(36*T^2-3),-36*(3*T+1),-324,-648*(36*T^2-3)])
def rankdist(fam,name):
    c=Counter(); undet=[]
    for t in setP:
        E=fam(t)
        signal.alarm(25)
        try:
            lb,ub=E.rank_bounds()
            if lb==ub: c[lb]+=1
            else:
                ar=E.analytic_rank()
                if lb<=ar<=ub: c[ar]+=1; 
                else: undet.append((t,lb,ub,ar))
            signal.alarm(0)
        except TO:
            signal.alarm(0); undet.append((t,'TIMEOUT'))
        except Exception as e:
            signal.alarm(0); undet.append((t,'ERR',str(e)[:30]))
    print(name,"rank dist (0,1),",len(setP),"curves:",dict(sorted(c.items())),"undet:",undet)
rankdist(E1c,"E1")
rankdist(E2c,"E2")
