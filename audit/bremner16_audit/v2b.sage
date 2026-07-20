R.<X> = QQ[]
H = (X-22)*(X+23)*(X+506)
E = EllipticCurve([0,H[2],0,H[1],H[0]])
P = E.point((598,19872))
g = E.gens()[0]
print("torsion:", E.torsion_subgroup().gens())
# express P in terms of generator + torsion
print("canonical height P:", P.height())
print("canonical height gen:", g.height())
print("P is generator (height ratio):", (P.height()/g.height()))
# check P - g and P + g reduce to torsion
for k in [1,-1]:
    D = P - k*g
    print(f"P - ({k})*g =", D, "order:", D.order())
