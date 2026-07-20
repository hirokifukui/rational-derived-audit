var('p q r v t s u')
r_p = (p*q-3*p*v-3*q*v+6*v^2)/(3*v-p-q)
s_p = (3*p^2+3*p*q+3*q^2+4*p*t+4*q*t-12*t*v-18*v^2)/(4*(p+q-3*v))
u_p = (3*p^2*t+3*p*q*t+3*q^2*t+4*p*t^2+4*q*t^2+6*p^2*v+6*p*q*v+6*q^2*v-12*t^2*v-12*p*v^2-12*q*v^2-18*t*v^2)/(4*(p+q-3*v))
# relations: -3(p+q+r)=4(t-s) ; pq+pr+qr=2(u-st)
R1 = -3*(p+q+r_p) - 4*(t-s_p)
R2 = (p*q+p*r_p+q*r_p) - 2*(u_p-s_p*t)
print("s,u solve -3(p+q+r)=4(t-s):", R1.simplify_full()==0)
print("s,u solve pq+pr+qr=2(u-st):", R2.simplify_full()==0)
# degree-5 surface = pqr - 4 s u  (with r_p,s_p,u_p), times denominator
surf = (p*r_p*... ) if False else (p*q*r_p - 4*s_p*u_p)
surf = (p*q*r_p - 4*s_p*u_p).simplify_full()
# paper's degree-5 surface:
Rpoly.<P,Q,T,V> = QQ[]
G = (4*P^3*Q^2+4*P^2*Q^3+9*P^4*T+18*P^3*Q*T+27*P^2*Q^2*T+18*P*Q^3*T+9*Q^4*T
 +24*P^3*T^2+48*P^2*Q*T^2+48*P*Q^2*T^2+24*Q^3*T^2+16*P^2*T^3+32*P*Q*T^3+16*Q^2*T^3
 +18*P^4*V+24*P^3*Q*V+18*P^2*Q^2*V+24*P*Q^3*V+18*Q^4*V+24*P^3*T*V+48*P^2*Q*T*V
 +48*P*Q^2*T*V+24*Q^3*T*V-72*P^2*T^2*V-72*P*Q*T^2*V-72*Q^2*T^2*V-96*P*T^3*V-96*Q*T^3*V
 -36*P^3*V^2-12*P^2*Q*V^2-12*P*Q^2*V^2-36*Q^3*V^2-228*P^2*T*V^2-276*P*Q*T*V^2-228*Q^2*T*V^2
 -144*P*T^2*V^2-144*Q*T^2*V^2+144*T^3*V^2-108*P^2*V^3-180*P*Q*V^3-108*Q^2*V^3+144*P*T*V^3
 +144*Q*T*V^3+432*T^2*V^3+216*P*V^4+216*Q*V^4+324*T*V^4)
Gsr = G.subs(P=p,Q=q,T=t,V=v)
ratio = (surf/Gsr).simplify_full()
print("(pqr-4su)/G_paper =", ratio, " (expect const/denominator)")
