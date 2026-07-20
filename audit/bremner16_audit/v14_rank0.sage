K.<i3> = NumberField(x^2+3)
# birational model: W^2 = (i3/324) eta^3 + 1/9  (derived from Remark 5.1 curve)
# verify this model is birational to the plane curve by checking the substitution chain numerically
# projective cubic: W^2 t - (i3/324) eta^3 - (1/9) t^3 = 0, rational pt (eta:W:t)=(0:1:3)
P2.<eta,Wc,tc> = ProjectiveSpace(K,2)
cubic = Wc^2*tc - (i3/324)*eta^3 - (1/9)*tc^3
try:
    E = EllipticCurve_from_cubic(cubic, point=[0,1,3], morphism=False)
    print("Weierstrass:", E)
    print("conductor norm / disc:", E.discriminant().norm())
    try:
        r = E.rank()
        print("rank over Q(sqrt-3):", r)
    except Exception as e:
        print("rank() failed:", repr(e)[:150])
        print("analytic/gens attempt:")
        print("gens:", E.gens())
    print("torsion:", E.torsion_subgroup().order())
except Exception as e:
    print("from_cubic err:", repr(e)[:300])
