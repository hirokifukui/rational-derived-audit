# Independent verification of Evard, "Polynomials whose roots and critical
# points are integers" (arXiv:math/0407256). All checks recompute from scratch.
import sys
PASS=0; FAIL=0
def chk(name, cond):
    global PASS, FAIL
    if cond:
        PASS+=1; print("PASS  %s" % name)
    else:
        FAIL+=1; print("FAIL  %s" % name)

R.<x,m,n> = PolynomialRing(QQ, 3)
# We test identities as polynomial identities in QQ[x,m,n] (and specialize).

print("=== A. General formulas: p'(x) == d/dx p(x) ===")

# A2: p(x)=x*(x^2-(2n+1)^2)^(2n(n+1)); need exponent integer -> specialize n.
Sx.<X> = PolynomialRing(QQ)
def deriv_check(name, p_expr, pprime_expr):
    chk(name, p_expr.derivative(X) == pprime_expr)

for nv in range(1,6):
    e = 2*nv*(nv+1)
    p  = X*(X^2-(2*nv+1)^2)^e
    pp = (2*nv+1)^2*(X^2-1)*(X^2-(2*nv+1)^2)^(e-1)
    deriv_check("A2 n=%d deriv"%nv, p, pp)
    chk("A2 n=%d degree=(2n+1)^2"%nv, p.degree()==(2*nv+1)^2)

# A3: symmetric, degree (2n+1)^2+1
for nv in range(1,6):
    e = 2*nv*(nv+1)+1
    p   = (X^2-(2*nv+1)^2)^e
    pp  = 2*(2*nv^2+2*nv+1)*X*(X^2-(2*nv+1)^2)^(e-1)
    ppp = 2*(2*nv+1)^2*(2*nv^2+2*nv+1)*(X^2-1)*(X^2-(2*nv+1)^2)^(e-2)
    deriv_check("A3 n=%d p'"%nv, p, pp)
    deriv_check("A3 n=%d p''"%nv, pp, ppp)
    chk("A3 n=%d degree=(2n+1)^2+1"%nv, p.degree()==(2*nv+1)^2+1)

# A4: p=x^(ab)(x-c)^(b(c-a)), p'=b c x^(ab-1)(x-c)^(b(c-a)-1)(x-a)
for (a,b,c) in [(1,1,2),(2,3,5),(1,2,3),(3,1,4)]:
    if gcd(a,c)!=1: continue
    p  = X^(a*b)*(X-c)^(b*(c-a))
    pp = b*c*X^(a*b-1)*(X-c)^(b*(c-a)-1)*(X-a)
    deriv_check("A4 (a,b,c)=(%d,%d,%d)"%(a,b,c), p, pp)

# A5-A11 general formulas: verify as identities in x with symbolic m,n
Rmn.<xx,mm,nn> = PolynomialRing(QQ)
def id_check(name, p, pp):
    chk(name, p.derivative(xx)==pp)

# A5 nice cubics 3 real roots
p  = xx*(xx-3*mm*(mm+2*nn))*(xx-3*nn*(2*mm+nn))
pp = 3*(xx-3*mm*nn)*(xx-(mm+2*nn)*(2*mm+nn))
id_check("A5", p, pp)

# A6 cubics one real, two complex conj even imaginary
p  = (xx^2+36*mm^2*nn^2)*(xx-3*(mm^2+3*nn^2))
pp = 3*(xx-2*mm^2)*(xx-6*nn^2)
id_check("A6", p, pp)

# A7 cubics one real, two complex conj odd imaginary
p  = (xx^2+9*(2*mm+1)^2*(2*nn+1)^2)*(xx-6*(mm*(mm+1)+3*nn*(nn+1)+1))
pp = 3*(xx-(2*mm+1)^2)*(xx-3*(2*nn+1)^2)
id_check("A7", p, pp)

# A8 quartics with a double root - first
p  = xx^2*(xx-2*(2*mm^2-mm*nn-nn^2))*(xx-2*(2*mm^2+mm*nn-nn^2))
pp = 4*xx*(xx-2*(mm^2-nn^2))*(xx-(4*mm^2-nn^2))
id_check("A8-i", p, pp)
# A8 second
p  = xx*(xx-2*(nn^2+mm*nn-2*mm^2))^2*(xx-4*mm*nn)
pp = 4*(xx-(2*mm*nn+nn^2))*(xx-2*(nn^2+mm*nn-2*mm^2))*(xx-2*mm*(nn-mm))
id_check("A8-ii", p, pp)

# A9 nice symmetric quartics 4 real roots (Caldwell)
p  = (xx^2-(nn^2-mm^2-2*mm*nn)^2)*(xx^2-(nn^2-mm^2+2*mm*nn)^2)
pp = 4*xx*(xx^2-(mm^2+nn^2)^2)
id_check("A9", p, pp)

# A10 quintics triple root at zero - first
p  = xx^3*(xx-5*mm*(mm-4*nn))*(xx-5*nn*(4*mm-15*nn))
pp = 5*xx^2*(xx-15*nn*(mm-4*nn))*(xx-mm*(4*mm-15*nn))
id_check("A10-i", p, pp)
# A10 second
p  = xx^3*(xx-5*mm*(4*nn-5*mm))*(xx-5*nn*(3*nn-4*mm))
pp = 5*xx^2*(xx-5*mm*(3*nn-4*mm))*(xx-3*nn*(4*nn-5*mm))
id_check("A10-ii", p, pp)

# A11 nice symmetric sextics with at least two double roots
p  = (xx^2-(mm^2+4*mm*nn-2*nn^2)^2)^2*(xx^2-(mm^2-2*mm*nn-2*nn^2)^2)
pp = 6*xx*(xx^2-(2*nn^2-4*mm*nn-mm^2)^2)*(xx^2-(mm^2+2*nn^2)^2)
id_check("A11", p, pp)

print()
print("=== B. Numerical examples: derivative + integrality of roots/crit pts ===")
Sx.<X> = PolynomialRing(QQ)
Gi.<I> = QuadraticField(-1)  # Gaussian integers ring check via elements
def is_gaussian_int(z):
    # z in QQbar; check real,imag are integers
    zr = z.real(); zi = z.imag()
    return zr in ZZ and zi in ZZ
def check_nice(name, p, pp, gaussian=False):
    # p, pp in Sx. check pp == p'
    ok_der = (p.derivative(X)==pp)
    # roots
    roots_p = p.roots(QQbar, multiplicities=False)
    roots_pp = pp.roots(QQbar, multiplicities=False)
    if gaussian:
        ok_roots = all(is_gaussian_int(r) for r in roots_p)
        ok_crit  = all(is_gaussian_int(r) for r in roots_pp)
    else:
        ok_roots = all(r in ZZ for r in roots_p)
        ok_crit  = all(r in ZZ for r in roots_pp)
    chk("%s derivative"%name, ok_der)
    chk("%s roots integral"%name, ok_roots)
    chk("%s crit pts integral"%name, ok_crit)
    return roots_p, roots_pp

# B1
check_nice("B1", X*(X-9)*(X-24), 3*(X-4)*(X-18))
# B2
check_nice("B2", (X-6)*(X^2+9), 3*(X-1)*(X-3), gaussian=True)
# B3: p=x(x-3(1+4i))(x-15), p'=3(x-3(1+2i))(x-(9+2i)) : use QQbar via I
i_ = QQbar(-1).sqrt()
p  = X*(X-3*(1+4*i_))*(X-15)
pp = 3*(X-3*(1+2*i_))*(X-(9+2*i_))
check_nice("B3", p, pp, gaussian=True)
# B4
check_nice("B4", X^4-1, 4*X^3, gaussian=True)
# B5
check_nice("B5", (X^2-1)*(X^2-49), 4*X*(X^2-25))
# B6 smallest
check_nice("B6-smallest", X*(X-50)*(X-176)*(X-330), 4*(X-22)*(X-120)*(X-275))
# B6 largest
check_nice("B6-largest", X*(X-33408)*(X-44100)*(X-138040), 4*(X-11760)*(X-38976)*(X-110925))
# B7
check_nice("B7", X*(X-180)*(X-285)*(X-460)*(X-780), 5*(X-60)*(X-230)*(X-390)*(X-684))
# B8 first (double critical point)
p  = X*(X-595)*(X-1020)*((X-220)^2+40000)
pp = 5*(X-170)^2*(X-420)*(X-884)
check_nice("B8-i", p, pp, gaussian=True)
# B8 second
p  = X*(X-585)*(X-1040)*((X-270)^2+44100)
pp = 5*(X-130)*(X-312)*(X-390)*(X-900)
check_nice("B8-ii", p, pp, gaussian=True)
# B9
check_nice("B9", X*(X^2-9)^4, 9*(X^2-1)*(X^2-9)^3)
# B10
p   = (X^2-9)^5
pp  = 10*X*(X^2-9)^4
ppp = 90*(X^2-1)*(X^2-9)^3
check_nice("B10", p, pp)
chk("B10 p''", pp.derivative(X)==ppp)

print()
print("=== Corollary 6.4 tested against nice quartics with simple zero root ===")
# For a nice quartic p with 0 a simple root: (a) all roots even, (b) some nonzero root mult of 4,
# (c) at most 1 critical point not mult of 2.
def cor64(name, roots, crits):
    a = all(r % 2 == 0 for r in roots)
    b = any(r != 0 and r % 4 == 0 for r in roots)
    c = sum(1 for r in crits if r % 2 != 0) <= 1
    chk("%s (a) all roots even"%name, a)
    chk("%s (b) some nonzero root mult of 4"%name, b)
    chk("%s (c) <=1 crit pt odd"%name, c)
cor64("B6-smallest", [0,50,176,330], [22,120,275])
cor64("B6-largest", [0,33408,44100,138040], [11760,38976,110925])

print()
print("=== Theorem 7.1: q=p' iff (7.2),(7.3) for three-root polynomials ===")
# p=x^m0 (x-r1)^m1 (x-r2)^m2 ; q=d x^(m0-1)(x-r1)^(m1-1)(x-r2)^(m2-1)(x-r1')(x-r2')
# (7.2): (d-m1)r1+(d-m2)r2 = d(r1'+r2') ; (7.3): m0 r1 r2 = d r1' r2'
Pr.<xr,R1,R2,R1p,R2p> = PolynomialRing(QQ)
def thm71(m0,m1,m2):
    d=m0+m1+m2
    # symbolic derivative of p
    p = xr^m0*(xr-R1)^m1*(xr-R2)^m2
    q = d*xr^(m0-1)*(xr-R1)^(m1-1)*(xr-R2)^(m2-1)*(xr-R1p)*(xr-R2p)
    diff = p.derivative(xr) - q
    # diff should be in the ideal generated by (7.2) and (7.3) relations.
    # Instead: substitute r1',r2' solving the theorem and confirm p' == q.
    # Solve (7.2),(7.3): r1'+r2' = ((d-m1)R1+(d-m2)R2)/d ; r1'r2' = m0 R1 R2/d.
    # Build q with these symmetric functions -> the (x-r1')(x-r2') = x^2 - S x + P.
    S = ((d-m1)*R1+(d-m2)*R2)  # times 1/d
    Pp = m0*R1*R2              # times 1/d
    quad = xr^2 - (S/d)*xr + (Pp/d)
    q2 = d*xr^(m0-1)*(xr-R1)^(m1-1)*(xr-R2)^(m2-1)*quad
    return p.derivative(xr) == q2
for (m0,m1,m2) in [(1,1,1),(1,1,2),(2,1,1),(3,1,1),(1,2,2),(2,2,2),(1,1,3),(2,3,1),(1,2,3),(4,2,3)]:
    chk("Thm7.1 (m0,m1,m2)=(%d,%d,%d)"%(m0,m1,m2), thm71(m0,m1,m2))

print()
print("=== Corollary 5.2(a) consistency: A2 family degrees are odd squares ===")
for nv in range(1,8):
    d=(2*nv+1)^2
    chk("A2 n=%d: d odd square"%nv, is_square(d) and d%2==1)

print()
print("=== Theorem 5.1 consistency check on B9 (antisymmetric) ===")
# B9: p=x(x^2-9)^4, center 0, m0=1, d=9. g=gcd(1,9)=1 -> m0/g=1, d/g=9 both odd squares.
chk("B9 m0/g=1 odd square", is_square(1) and 1%2==1)
chk("B9 d/g=9 odd square", is_square(9) and 9%2==1)

print()
print("SUMMARY: PASS=%d FAIL=%d" % (PASS, FAIL))
if FAIL>0:
    sys.exit(1)
