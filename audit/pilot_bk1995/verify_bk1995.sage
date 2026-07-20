# Faithfulness gate for Buchholz-Kelly 1995 "On rational-derived quartics"
# Independent CAS verification of every checkable numeric claim.

print("="*70)
print("BK1995 SAGE VERIFICATION")
print("="*70)

R.<X> = QQ[]

# ---------------------------------------------------------------
# CLAIM A: central curve E : Y^2 = X(X-48)(X+6)
# paper claims rank 1, torsion = Klein 4-group, generator Q=(75,405)
# ---------------------------------------------------------------
print("\n--- CLAIM A: E : Y^2 = X(X-48)(X+6) ---")
E = EllipticCurve([0, (-48+6), 0, (-48*6), 0])  # from X(X-48)(X+6)=X^3-42X^2-288X
# X(X-48)(X+6) = X^3 +(-48+6)X^2 + (-48*6)X = X^3 -42 X^2 -288 X
print("E =", E)
print("a-invariants:", E.a_invariants())
# sanity: expand X(X-48)(X+6)
print("expand X(X-48)(X+6) =", expand(X*(X-48)*(X+6)))

print("\ndiscriminant of E =", E.discriminant())
print("factor(disc) =", factor(E.discriminant()))
# paper: Delta = 2^16 * 3^10 (OCR '2 1 6 3 1 0')
print("paper claims Delta = 2^16 * 3^10 =", 2^16 * 3^10)

print("\nrank =", E.rank())
print("torsion subgroup =", E.torsion_subgroup())
print("torsion order =", E.torsion_order())
print("torsion structure invariants =", E.torsion_subgroup().invariants())
print("torsion points =", E.torsion_points())

# generator Q = (75,405)
print("\n--- generator check ---")
print("Is (75,405) on E?", E.is_on_curve(75,405) if hasattr(E,'is_on_curve') else E([75,405]))
Q = E(75,405)
print("Q =", Q, " order:", Q.order())
gens = E.gens()
print("E.gens() =", gens)
# is Q a generator of free part (mod torsion)?
P0 = gens[0]
print("free generator from Sage:", P0, "order", P0.order())

# 2-torsion points
print("\n2-torsion x=coords should be -6,0,48")
for T in E.torsion_points():
    print("  ", T, "order", T.order())

# ---------------------------------------------------------------
# CLAIM B: the map a(x,y) = (5x+y+30)/(9(x+2))
# and the RDQ property for a = 90/77 (n=1, Carroll's IDQ)
# ---------------------------------------------------------------
print("\n--- CLAIM B: map a and RDQ property ---")
def a_map(pt):
    x,y = pt.xy()
    return (5*x + y + 30)/(9*(x+2))

a1 = a_map(Q)
print("a(75,405) =", a1, " (paper table n=1: 90/77)")

def is_RDQ(a):
    # quartic y = x^2 (x-1)(x-a); need f,f',f'',f''' all rational roots
    S.<x> = QQ[]
    f = x^2*(x-1)*(x-a)
    ok = True
    dfs = [f, f.derivative(), f.derivative(2), f.derivative(3)]
    roots_info = []
    for i,g in enumerate(dfs):
        rts = g.roots(QQ, multiplicities=True)
        deg = g.degree()
        nroots = sum(m for _,m in rts)
        allrat = (nroots == deg)
        roots_info.append((i, [ (r,m) for r,m in rts ], allrat))
        if not allrat:
            ok = False
    return ok, roots_info

ok, info = is_RDQ(a1)
print("a=90/77 is RDQ (all f,f',f'',f''' have rational roots)?", ok)
for i,rts,allrat in info:
    print("   f^(%d): rational roots %s  complete=%s" % (i, rts, allrat))

# also check the two-quadratics condition
def two_quad_squares(a):
    q1 = 9*a^2 - 14*a + 9
    q2 = 9*a^2 - 6*a + 9
    return q1, q2, (QQ(q1).is_square()), (QQ(q2).is_square())
print("9a^2-14a+9, 9a^2-6a+9 for a=90/77:", two_quad_squares(a1))

# ---------------------------------------------------------------
# CLAIM C: Table of first 4 multiples of Q, their a-values and IDQ roots
# ---------------------------------------------------------------
print("\n--- CLAIM C: table n*Q, a-values ---")
paper_a = {1: QQ(90)/77,
           2: QQ(167167)/497610,
           3: QQ(128665027260)/69283212011,
           4: QQ(7010366636418797651)/4173952380480465660}
paper_pts = {1: (75,405),
             2: (QQ(5329)/100, QQ(129283)/1000),
             3: (QQ(2447877675)/4713241, QQ(116043549439635)/10232446211),
             4: (QQ(978328360054081)/6685637635600, QQ(25593591021206391940079)/17286785808865496000)}
for n in range(1,5):
    P = n*Q
    x,y = P.xy()
    av = a_map(P)
    on = E.is_on_curve(x,y) if hasattr(E,'is_on_curve') else True
    match_pt = (P == E(paper_pts[n][0], paper_pts[n][1]))
    print("n=%d: %d*Q x-matches-paper=%s  a=%s  a-matches-paper=%s" % (
        n, n, (x==paper_pts[n][0] and y==paper_pts[n][1]), av, av==paper_a[n]))
    rdq_ok,_ = is_RDQ(av)
    print("      is RDQ? %s" % rdq_ok)

# ---------------------------------------------------------------
# CLAIM D: (0,0) and (48,0) are NOT RDPs (a=5/3 and 3/5)
# ---------------------------------------------------------------
print("\n--- CLAIM D: (0,0),(48,0) not RDPs ---")
for pt in [(0,0),(48,0)]:
    P = E(pt[0],pt[1])
    av = a_map(P)
    q1,q2,s1,s2 = two_quad_squares(av)
    print("  a(%s)=%s  9a^2-14a+9=%s square?%s" % (pt, av, q1, s1))

# ---------------------------------------------------------------
# CLAIM E: subgroup structure - RDPs = {m(-6,0)+n Q}
# test many combinations for RDP property
# ---------------------------------------------------------------
print("\n--- CLAIM E: E_S(Q) = {m(-6,0)+nQ}, m=0,1 tested ---")
P6 = E(-6,0)
print("a(-6,0) =", a_map(P6) if (-6+2)!=0 else "undef(x=-2? no, x=-6)")
allok = True
for m in [0,1]:
    for n in range(1,6):
        P = m*P6 + n*Q
        if P == E(0):  # identity
            continue
        try:
            av = a_map(P)
        except ZeroDivisionError:
            print("  m=%d n=%d: x=-2 pole"%(m,n)); continue
        rdq_ok,_ = is_RDQ(av)
        if not rdq_ok:
            allok=False
        print("  m=%d n=%d: RDP=%s" % (m,n,rdq_ok))
print("all m in{0,1}, n=1..5 give RDP:", allok)

# test that (0,0)+nQ and (48,0)+nQ are NOT RDPs (they'd be the other cosets)
print("\n  cross-check: (0,0)+nQ and (48,0)+nQ should NOT be RDP")
for base in [(0,0),(48,0)]:
    Pb = E(base[0],base[1])
    for n in range(1,4):
        P = Pb + n*Q
        try:
            av=a_map(P); rdq_ok,_=is_RDQ(av)
        except ZeroDivisionError:
            rdq_ok="pole"
        print("   %s + %d Q: RDP=%s"%(base,n,rdq_ok))

# ---------------------------------------------------------------
# CLAIM F: birational transformation chain (2)->(3)
# quartic curve (2): Y^2 = (9X^2-14X+9)(9X^2-6X+9)
# should ultimately map to E via the stated substitutions; check the
# intermediate quartic identities the paper writes.
# ---------------------------------------------------------------
print("\n--- CLAIM F: transformation identities ---")
Rr.<Xv> = QQ[]
lhs = expand((9*Xv^2-14*Xv+9)*(9*Xv^2-6*Xv+9))
print("(9X^2-14X+9)(9X^2-6X+9) =", lhs)
# rescale X=U/9,Y=V/9 -> V^2 = U^4 -20U^3+246U^2-1620U+6561
Ru.<U> = QQ[]
# substitute X=U/9 into lhs*81 (since Y=V/9 => V^2=81 Y^2 = 81*lhs(U/9))
sub = 81*lhs.subs(Xv=U/9)
print("81*lhs(U/9) =", expand(sub), " (paper: U^4-20U^3+246U^2-1620U+6561)")
# remove cubic: U=W+5 -> V^2=W^4+96W^2-160W+2736
Rw.<W> = QQ[]
sub2 = sub.subs(U=W+5)
print("after U=W+5 =", expand(sub2), " (paper: W^4+96W^2-160W+2736)")

print("\n"+"="*70)
print("VERIFICATION COMPLETE")
print("="*70)
