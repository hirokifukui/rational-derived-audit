S.<a,b,c,X> = QQ[]
F = (X-1)*(X-a)*(X-b)*(X-c)
Fp = F.derivative(X)
# f'(0)=0 => X divides f'. Write f' = X*q(X) + Fp(0); but under eq2, Fp(0)=0 as poly? no.
# Actually f'(0) = -(abc+ab+bc+ca). Under the CONSTRAINT abc+ab+bc+ca=0, X | f'.
# Compute quotient q = Fp // X and remainder
q, rem = Fp.quo_rem(X)
print("remainder of f'/X =", rem, "(equals f'(0))")
# q is quadratic in X: disc
c2=q.coefficient({X:2}); c1=q.coefficient({X:1}); c0=q.coefficient({X:0})
disc_q = (c1^2 - 4*c2*c0)
# paper eq(3): 9(a+b+c+1)^2 - 32(ab+bc+ca+a+b+c)
eq3 = 9*(a+b+c+1)^2 - 32*(a*b+b*c+c*a+a+b+c)
eq4 = 9*(a+b+c+1)^2 - 24*(a*b+b*c+c*a+a+b+c)
print("disc(q) factor:", disc_q.factor())
print("eq3 factor:", eq3.factor())
# Compare disc_q vs eq3 modulo the ideal (abc+ab+bc+ca) since constraint holds
I = S.ideal(a*b*c+a*b+b*c+c*a)
red_disc = disc_q.reduce(I.groebner_basis())
red_eq3  = eq3.reduce(I.groebner_basis())
print("disc(q) - eq3 reduces to 0 mod eq2?", (disc_q-eq3).reduce(I.groebner_basis())==0)
for k in [QQ(1),QQ(2),QQ(4),QQ(9),QQ(1/4)]:
    if (disc_q-k*eq3).reduce(I.groebner_basis())==0:
        print("disc(q) == ",k,"* eq3  (mod eq2)")
# f'' disc vs eq4 (from previous): ratio 4
Fpp=Fp.derivative(X)
c2p=Fpp.coefficient({X:2});c1p=Fpp.coefficient({X:1});c0p=Fpp.coefficient({X:0})
disc_fpp=c1p^2-4*c2p*c0p
print("disc(f'') == 4*eq4 ?", (disc_fpp-4*eq4)==0)
