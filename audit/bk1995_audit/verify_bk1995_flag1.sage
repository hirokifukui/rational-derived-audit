# FLAG-1 adjudication: sign of the table point n=2 (and n=3,4 for pattern).
# Only NEW Sage permitted by the finish job. Determines whether the paper's
# printed table points equal +nQ or -nQ, and which point the listed a-value
# actually corresponds to.

E = EllipticCurve([0, -42, 0, -288, 0])   # y^2 = x(x-48)(x+6)
Q = E(75, 405)

def a_map(pt):
    x, y = pt.xy()
    return (5*x + y + 30) / (9*(x + 2))

# Paper's printed table (verbatim reconstruction from bk1995_layout.txt lines 500-520)
paper_pt = {
    1: (QQ(75), QQ(405)),
    2: (QQ(5329)/100, QQ(129283)/1000),
    3: (QQ(2447877675)/4713241, QQ(116043549439635)/10232446211),
    4: (QQ(978328360054081)/6685637635600, QQ(25593591021206391940079)/17286785808865496000),
}
paper_a = {
    1: QQ(90)/77,
    2: QQ(167167)/497610,
    3: QQ(128665027260)/69283212011,   # printed WITHOUT explicit sign in OCR
    4: QQ(7010366636418797651)/4173952380480465660,
}

print("="*70)
print("FLAG-1: sign adjudication of paper Table points")
print("="*70)
for n in range(1, 5):
    P  = n*Q
    Pn = -n*Q
    px, py = P.xy()
    pt = paper_pt[n]
    on_curve = E.is_on_curve(pt[0], pt[1])
    eq_pos = (pt == (px, py))
    eq_neg = (pt == Pn.xy())
    print("\n--- n=%d ---" % n)
    print("  computed  nQ  = (%s, %s)" % (px, py))
    print("  computed -nQ  = (%s, %s)" % Pn.xy())
    print("  paper table pt= (%s, %s)   on_curve=%s" % (pt[0], pt[1], on_curve))
    print("  paper pt == +nQ ? %s      paper pt == -nQ ? %s" % (eq_pos, eq_neg))
    a_pos = a_map(P)
    a_neg = a_map(Pn)
    print("  a(+nQ) = %s" % a_pos)
    print("  a(-nQ) = %s" % a_neg)
    print("  paper a = %s" % paper_a[n])
    print("  paper a == a(+nQ)? %s     paper a == a(-nQ)? %s"
          % (paper_a[n] == a_pos, paper_a[n] == a_neg))
    # RDQ check for both a-values (should agree: a and 1/a equivalent RDQ)
    def is_rdq(a):
        q1 = 9*a^2 - 14*a + 9
        q2 = 9*a^2 - 6*a + 9
        return bool(QQ(q1).is_square() and QQ(q2).is_square())
    print("  RDQ(a(+nQ))=%s  RDQ(a(-nQ))=%s" % (is_rdq(a_pos), is_rdq(a_neg)))

print("\n" + "="*70)
print("Reciprocity: a(-nQ) vs 1/a(+nQ)")
for n in range(1, 5):
    ap = a_map(n*Q); an = a_map(-n*Q)
    print("  n=%d: a(-nQ)=%s ; 1/a(+nQ)=%s ; equal? %s" % (n, an, 1/ap, an == 1/ap))
print("="*70)
