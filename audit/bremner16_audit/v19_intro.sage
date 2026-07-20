K.<r3> = QuadraticField(3)   # r3 = sqrt3
R.<X> = K[]
f = X*(X-1)*(X + (1+9*r3)/22)*(X - (1-2*r3)/9)
f1 = f.derivative(); f2 = f1.derivative()
claim_f1 = 4*(X - (14+5*r3)/33)*(X - (9-7*r3)/24)*(X + 1/r3)
claim_f2 = 12*(X - (5-r3)/9)*(X + (1+9*r3)/44)
print("Intro Q(sqrt3) example (degree-12 surface):")
print("f'  == claimed:", f1==claim_f1)
print("f'' == claimed:", f2==claim_f2)
# all split over Q(sqrt3): f by construction, f' 3 rational-in-r3 roots, f'' 2 roots. Check roots in K:
print("f' roots:", [rt[0] for rt in f1.roots()])
print("f'' roots:", [rt[0] for rt in f2.roots()])
print("=> f, f', f'' all split over Q(sqrt3): proper K-derived quartic")
