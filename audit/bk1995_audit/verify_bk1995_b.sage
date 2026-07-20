R.<X> = QQ[]
E = EllipticCurve([0, -42, 0, -288, 0])
Q = E(75,405)
G = E.gens()[0]
print("Sage generator G =", G)
print("Q =", Q)

# Is Q a generator of the free part (mod torsion)? Test Q = +-G + torsion
tors = E.torsion_points()
found = None
for T in tors:
    if Q - T == G or Q - T == -G:
        found = ("Q = %sG + %s" % ("+" if (Q-T==G) else "-", T))
print("Q equals +-G + torsion?", found)

# more robust: express Q via canonical height / division
print("Q relation: is Q - G torsion?", (Q-G).order())
print("Q relation: is Q + G torsion?", (Q+G).order())
# height ratio
print("height(Q)=", Q.height(), " height(G)=", G.height(), " ratio=", (Q.height()/G.height()))
# Is Q divisible by 2?
print("Q divisible attempts (is Q = 2*R?):")
try:
    print("  Q.division_points(2) =", Q.division_points(2))
except Exception as e:
    print("  err", e)
print("  G.division_points(2) =", G.division_points(2))

# so is (75,405) a GENERATOR of free part? Check index: subgroup gen by Q,torsion vs full
# Compare regulators: if Q generates free part, height(Q) should equal regulator
print("regulator E =", E.regulator())
print("height(Q)/regulator =", Q.height()/E.regulator())

print("\n--- table points n=2,3 exact coords ---")
for n in [2,3,4]:
    P = n*Q
    print("n=%d : %s"%(n, P.xy()))

# paper n=2 point (5329/100,129283/1000); n=3 messy OCR
print("\npaper n=2 pt (5329/100,129283/1000): on curve & equals 2Q?")
P2p = E(QQ(5329)/100, QQ(129283)/1000)
print("  =2Q?", P2p == 2*Q)

# a-values sign for n=3
def a_map(pt):
    x,y = pt.xy(); return (5*x+y+30)/(9*(x+2))
for n in [2,3,4]:
    print("n=%d a=%s"%(n, a_map(n*Q)))
# paper a for n=3 printed as 128665027260/69283212011 (positive)
print("neg of 3Q a =", -a_map(3*Q))
# The equivalent RDQ uses a and 1/a; also -Q gives?
print("a(-3Q) =", a_map(-3*Q))
