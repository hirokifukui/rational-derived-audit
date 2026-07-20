K.<i3> = NumberField(x^2+3)
P2.<eta,Wc,tc> = ProjectiveSpace(K,2)
cubic = Wc^2*tc - (i3/324)*eta^3 - (1/9)*tc^3
E = EllipticCurve_from_cubic(cubic, [0,1,3], morphism=False)
print("Weierstrass model:", E)
# simplify: compute a minimal / short model j-invariant
print("j-invariant:", E.j_invariant())
try:
    r = E.rank()
    print("rank over Q(sqrt-3):", r)
except Exception as e:
    print("rank() err:", repr(e)[:200])
try:
    print("gens:", E.gens())
except Exception as e:
    print("gens err:", repr(e)[:150])
print("torsion order:", E.torsion_subgroup().order())
# also: this E should be a twist of y^2=x^3-432 (j=0). Check CM/rank via analytic
