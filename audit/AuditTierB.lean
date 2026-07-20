/- AuditTierB.lean — Transcript formalisation of the main-theorem skeletons of the
   Tier-B "pioneer note" layer (5 concatenated + 2 pre-transcribed papers).

   Every claim below is either (a) a polynomial identity that the paper closes by
   algebra — proved HERE for real with `ring`; or (b) a concrete numeric fact —
   proved with `norm_num`/`decide`.  No `axiom`, no `sorry`.

   Independent Sage 10.8 recomputation logs live in /tmp/cc_tierB/*.log (see RESULT.md).

   Papers:
     BFM  Buddenhagen–Ford–May, "Nice Cubic Polynomials, Pythagorean Triples,
          and the Law of Cosines", Math. Mag. 65(4) (Oct 1992) 245–249.
     SCH  W. C. Schulz, "Cubics with a Rational Root", Math. Mag. 64(3) (June 1991) 172–175.
     GR   Graham–Roberts, "A Diophantine Equation from Calculus", Math. Mag. 62(2) (Apr 1989) 97–101.
     GUY  R. K. Guy, "Unsolved Problems Come of Age", Amer. Math. Monthly 96(10) (Dec 1989) 903–909.
     GH   Griffiths–Hirst, "Cubic Equations, or Where Did the Examination Question
          Come From?", Amer. Math. Monthly 101(2) (Feb 1994) 151–161.
     CAR  C. E. Carroll, "Polynomials All of Whose Derivatives Have Integer Roots",
          Amer. Math. Monthly 96(2) (Feb 1989) 129–130.   [p.130 MISSING]
     BG   Bruggeman–Gush, "Nice Cubic Polynomials for Curve Sketching",
          Math. Mag. 53(4) (Sept 1980) 233–234.           [Table 1 tail MISSING]
-/
import Mathlib

namespace AuditTierB

/-! ###########################################################################
    ##  BFM — Buddenhagen–Ford–May
    ########################################################################### -/

/-- Dickson's general parametrisation solves `a²+b²+g·ab=c²` (eq. (4)). -/
theorem bfm_dickson (u v g k : ℚ) :
    (k*(u^2-v^2))^2 + (k*(2*u*v+g*v^2))^2 + g*(k*(u^2-v^2))*(k*(2*u*v+g*v^2))
      = (k*(u^2+g*u*v+v^2))^2 := by ring

/-- BFM's preferred reparametrisation `u→i+j, v→j, d=2+g` (eq. (6)). -/
theorem bfm_reparam (i j d k : ℚ) :
    (k*(i^2+2*i*j))^2 + (k*(2*i*j+d*j^2))^2 + (d-2)*(k*(i^2+2*i*j))*(k*(2*i*j+d*j^2))
      = (k*(i^2+d*i*j+d*j^2))^2 := by ring

/-- Nice cubics, eq. (5): `d=3` (g=1) gives `a²+b²+ab=C²`. -/
theorem bfm_nicecubic (i j k : ℚ) :
    (k*(i^2+2*i*j))^2 + (k*(2*i*j+3*j^2))^2 + (k*(i^2+2*i*j))*(k*(2*i*j+3*j^2))
      = (k*(i^2+3*i*j+3*j^2))^2 := by ring

/-- Box problem: `d=1` (g=-1) gives `a²+b²-ab=C²`. -/
theorem bfm_box (i j k : ℚ) :
    (k*(i^2+2*i*j))^2 + (k*(2*i*j+j^2))^2 - (k*(i^2+2*i*j))*(k*(2*i*j+j^2))
      = (k*(i^2+i*j+j^2))^2 := by ring

/-- Intro cubic `y=2x³+5x²−4x−3` factors as `(x+3)(2x+1)(x−1)`. -/
theorem bfm_intro (x : ℚ) : 2*x^3+5*x^2-4*x-3 = (x+3)*(2*x+1)*(x-1) := by ring

/-- Its derivative factors as `2(x+2)(3x−1)`. -/
theorem bfm_intro_deriv (x : ℚ) : 6*x^2+10*x-4 = 2*(x+2)*(3*x-1) := by ring

/-- The alternative "central symmetric" form `(x²−r²)(x−s)`: its derivative
    `3x²−2sx−r²` has discriminant `4(3r²+s²)`, so niceness ⇔ `3r²+s²=C²`. -/
theorem bfm_rs_disc (r s : ℚ) :
    (2*s)^2 - 4*3*(-r^2) = 4*(3*r^2+s^2) := by ring

/-! ###########################################################################
    ##  SCH — Schulz  (BM 2000 Theorem 4 = Schulz Theorem 3)
    ########################################################################### -/

/-- Schulz's `Δ = (q/2)² + (p/3)³`. -/
def schDelta (p q : ℚ) : ℚ := (q/2)^2 + (p/3)^3

/-- Faithfulness of the BM-2000 Theorem-4 restatement of Schulz Theorem 3:
    `36·(−3Δ)` equals the standard discriminant `−4p³−27q²`.  Hence
    "`−3Δ` is a rational square" ⇔ "`−4p³−27q²` is a rational square". -/
theorem sch_bm_faithful (p q : ℚ) :
    36 * (-3 * schDelta p q) = -4*p^3 - 27*q^2 := by
  unfold schDelta; ring

/-- Worked example II `x³−7x−6=(x+1)(x+2)(x−3)` (three rational roots). -/
theorem sch_ex2 (x : ℚ) : x^3-7*x-6 = (x+1)*(x+2)*(x-3) := by ring

/-- For that example `−3Δ = (10/3)²`, a rational square (Theorem 3 satisfied). -/
theorem sch_ex2_disc : -3 * schDelta (-7) (-6) = (10/3)^2 := by
  unfold schDelta; norm_num

/-- Theorem-3 counterexample `x³−12x+8`: `−3Δ=144=12²` even though (as Sage
    confirms) the cubic is irreducible over ℚ — so the square condition alone,
    WITHOUT a rational root, does not force three rational roots. -/
theorem sch_ctrex_disc : -3 * schDelta (-12) 8 = 144 := by
  unfold schDelta; norm_num

/-- Worked example III `x³−6x−9=(x−3)(x²+3x+3)`: one rational root, `Δ=49/4`. -/
theorem sch_ex3 (x : ℚ) : x^3-6*x-9 = (x-3)*(x^2+3*x+3) := by ring

theorem sch_ex3_Delta : schDelta (-6) (-9) = 49/4 := by unfold schDelta; norm_num

/-! ###########################################################################
    ##  GR — Graham–Roberts
    ########################################################################### -/

/-- The reduction: the box volume `x(a−2x)(b−2x)` has critical polynomial
    `12x²−4(a+b)x+ab`, whose discriminant is `16(a²−ab+b²)`.  Thus the max
    is rational ⇔ `a²−ab+b²` is a square (eq. (1)). -/
theorem gr_crit_disc (a b : ℚ) :
    (4*(a+b))^2 - 4*12*(a*b) = 16*(a^2 - a*b + b^2) := by ring

/-- Symmetry of eq. (1): `(a,b,c) ↦ (b−a,b,c)` preserves `a²+b²−ab=c²`. -/
theorem gr_symmetry (a b : ℚ) :
    (b-a)^2 + b^2 - (b-a)*b = a^2 + b^2 - a*b := by ring

/-- Transformation `a=n−m, b=n+m` sends `a²+b²−ab` to `n²+3m²` (eq. (3)). -/
theorem gr_transform (m n : ℚ) :
    (n-m)^2 + (n+m)^2 - (n-m)*(n+m) = n^2 + 3*m^2 := by ring

/-- General symmetry (§5, eq. (10)): `(a,b,c) ↦ (qb−a,b,c)` preserves
    `a²+b²−q·ab=c²`. -/
theorem gr_general_symmetry (a b q : ℚ) :
    (q*b-a)^2 + b^2 - q*(q*b-a)*b = a^2 + b^2 - q*a*b := by ring

/-- General substitution (eq. (11)→(12)): `a=(q²−2)m+qn, b=qm+n` sends
    `a²+b²−q·ab` to `(4−q²)m²+n²`. -/
theorem gr_general_transform (m n q : ℚ) :
    ((q^2-2)*m+q*n)^2 + (q*m+n)^2 - q*((q^2-2)*m+q*n)*(q*m+n)
      = (4-q^2)*m^2 + n^2 := by ring

/-- Table 1 / Table 2 sample row (u,v,d)=(1,5,1): the primitive solution
    `(3,8,7)` and its symmetry image `(5,8,7)` both solve eq. (1). -/
theorem gr_row1_T1 : (3:ℚ)^2 + 8^2 - 3*8 = 7^2 := by norm_num
theorem gr_row1_T2 : (5:ℚ)^2 + 8^2 - 5*8 = 7^2 := by norm_num

/-! ###########################################################################
    ##  GUY / CARROLL — the P₄ elliptic curve
    ########################################################################### -/

/-- Guy's curve `E : y²=x(x+6)(x+24)` contains the base point `(−8,−16)`. -/
theorem guy_basepoint : (-16:ℚ)^2 = (-8)*((-8)+6)*((-8)+24) := by norm_num

/-- Guy's curve equals BM-2000's Table-4 curve `z²=w(w−6)(w+18)` under the
    translation `x=w−6`; hence they are isomorphic (Sage: same j=35152/9,
    both rank 1).  This is the coherence link between Carroll's *integer*-derived
    P₄ problem and BM's *rational*-derived quartic classification (Theorem 7). -/
theorem guy_eq_bm_curve (w : ℚ) :
    (w-6)*((w-6)+6)*((w-6)+24) = w*(w-6)*(w+18) := by ring

/-! ### Carroll p.129 skeleton: for `P(x)=x²(x−p)(x−q)` (roots `0,0,p,q`),
    `P‴(x)=24(x−(p+q)/4)`; its unique root is the average of the four roots,
    proving Carroll's "average of all roots is an integer" for this family. -/

/-- `P‴(x) = 24·(x − (0+0+p+q)/4)`.  The root is exactly the mean of the roots. -/
theorem carroll_third_deriv (p q x : ℚ) :
    24*x - 6*(p+q) = 24*(x - (0+0+p+q)/4) := by ring

/-- Concrete Carroll example `(p,q)=(308,360)` ∈ P₄:  `P′` factors with integer
    roots `0,165,336`. -/
theorem carroll308_Pp (x : ℚ) :
    4*x^3 - 3*668*x^2 + 2*(308*360)*x = 4*x*(x-165)*(x-336) := by ring

/-- … and `P″` factors with integer roots `70,264`. -/
theorem carroll308_Ppp (x : ℚ) :
    12*x^2 - 6*668*x + 2*(308*360) = 12*(x-70)*(x-264) := by ring

/-- … and the `P‴` root `(308+360)/4 = 167` is an integer. -/
theorem carroll308_avg : (308+360:ℚ)/4 = 167 := by norm_num

/-! ###########################################################################
    ##  GH — Griffiths–Hirst
    ########################################################################### -/

/-- The 1910 examination relation: writing `Q(x)=x²+2x−14`, the quantity
    `Q(α)` is again a root of `C(x)=x³−21x+35` for every root `α`.  Witnessed
    by the exact cofactor identity `C(Q(x)) = C(x)·(x³+6x²−9x−69)`. -/
theorem gh_exam_cofactor (x : ℚ) :
    (x^2+2*x-14)^3 - 21*(x^2+2*x-14) + 35
      = (x^3-21*x+35) * (x^3+6*x^2-9*x-69) := by ring

/-- Examiner's discriminant is a perfect square: `4p³−27q² = 63²` for `(p,q)=(21,35)`. -/
theorem gh_exam_disc : 4*(21:ℚ)^3 - 27*35^2 = 63^2 := by norm_num

/-- Type-1 family (a=1, eq. (3.1)) makes `Δ=4p³−27q²` a perfect square
    `(9n²+9n+2)²`. -/
theorem gh_type1_disc (n : ℚ) :
    4*(1+3*n+3*n^2)^3 - 27*(n+3*n^2+2*n^3)^2 = (9*n^2+9*n+2)^2 := by ring

/-- Type-2 family (a=1, eq. (3.2), the Examiner's `s=−3` family) makes `Δ` a
    perfect square `(9(n²+n+1))²`. -/
theorem gh_type2_disc (n : ℚ) :
    4*(3+3*n+3*n^2)^3 - 27*(1+3*n+3*n^2+2*n^3)^2 = (9*(n^2+n+1))^2 := by ring

/-- Type-2 solutions satisfy equation (2.3)(iii) `p+σq=c²` (a=1, σ=2n+1). -/
theorem gh_type2_eq3 (n : ℚ) :
    (3+3*n+3*n^2) + (2*n+1)*(1+3*n+3*n^2+2*n^3) = (-(2+2*n+2*n^2))^2 := by ring

/-- Oldknow's residual factors: `v(x,−1)=(9x−1)²`, `v(x,−3)=81(x+1)²`. -/
theorem gh_oldknow_m1 (x : ℚ) : 81*x^2 - 18*x + 1 = (9*x-1)^2 := by ring
theorem gh_oldknow_m3 (x : ℚ) : 81*x^2 + 162*x + 81 = 81*(x+1)^2 := by ring

/-! ###########################################################################
    ##  CAR — Carroll identity (2): q_n'(x)=n·q_{n-1}(x)
    ########################################################################### -/

/-- Carroll eq. (2)/(the P_n generator) for n=4: `q₄(x)=x³(x+4m)` has
    `q₄′(x)=4·q₃(x)` with `q₃(x)=x²(x+3m)`, so `q₄∈P₄`. -/
theorem carroll_qn_deriv (m x : ℚ) :
    4*x^3 + 3*(4*m)*x^2 = 4*(x^2*(x+3*m)) := by ring

/-! ###########################################################################
    ##  BG — Bruggeman–Gush Pythagorean construction
    ########################################################################### -/

/-- Bruggeman–Gush construction: with
    `a=3rt(2s+t), b=3rs(s+2t), c=3rst, d=r(2s+t)(s+2t)`, the two matching
    conditions `ab=3cd` and `2(a+b)=3(c+d)` (their eq. (3)) hold identically,
    so `f=x(x−a)(x−b)` has `f′=3(x−c)(x−d)`. -/
theorem bg_ab (r s t : ℚ) :
    (3*r*t*(2*s+t))*(3*r*s*(s+2*t)) = 3*(3*r*s*t)*(r*(2*s+t)*(s+2*t)) := by ring

theorem bg_sum (r s t : ℚ) :
    2*((3*r*t*(2*s+t)) + (3*r*s*(s+2*t))) = 3*((3*r*s*t) + (r*(2*s+t)*(s+2*t))) := by ring

/-- The root of `f″` is `(a+b)/3 = r(s²+4st+t²)` (their closing line). -/
theorem bg_fpp_root (r s t : ℚ) :
    ((3*r*t*(2*s+t)) + (3*r*s*(s+2*t))) = 3*(r*(s^2+4*s*t+t^2)) := by ring

/-- Bruggeman–Gush Table 1 rows (the two legible rows):
    `x³−3x²+4=(x+1)(x−2)²` (roots −1,2,2) and
    `x³−33x²+216x=x(x−9)(x−24)` (roots 0,9,24). -/
theorem bg_table_r1 (x : ℚ) : x^3-3*x^2+4 = (x+1)*(x-2)^2 := by ring
theorem bg_table_r2 (x : ℚ) : x^3-33*x^2+216*x = x*(x-9)*(x-24) := by ring

/-! ## Axiom audit — verbatim `#print axioms` output recorded in RESULT.md. -/

#print axioms bfm_dickson
#print axioms bfm_reparam
#print axioms bfm_nicecubic
#print axioms bfm_box
#print axioms bfm_intro
#print axioms bfm_intro_deriv
#print axioms bfm_rs_disc
#print axioms sch_bm_faithful
#print axioms sch_ex2
#print axioms sch_ex2_disc
#print axioms sch_ctrex_disc
#print axioms sch_ex3
#print axioms sch_ex3_Delta
#print axioms gr_crit_disc
#print axioms gr_symmetry
#print axioms gr_transform
#print axioms gr_general_symmetry
#print axioms gr_general_transform
#print axioms gr_row1_T1
#print axioms gr_row1_T2
#print axioms guy_basepoint
#print axioms guy_eq_bm_curve
#print axioms carroll_third_deriv
#print axioms carroll308_Pp
#print axioms carroll308_Ppp
#print axioms carroll308_avg
#print axioms gh_exam_cofactor
#print axioms gh_exam_disc
#print axioms gh_type1_disc
#print axioms gh_type2_disc
#print axioms gh_type2_eq3
#print axioms gh_oldknow_m1
#print axioms gh_oldknow_m3
#print axioms carroll_qn_deriv
#print axioms bg_ab
#print axioms bg_sum
#print axioms bg_fpp_root
#print axioms bg_table_r1
#print axioms bg_table_r2

end AuditTierB
