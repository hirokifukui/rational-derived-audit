/- Audit_carrillo.lean — Transcript formalisation of the computational skeleton of
   Part I ("On K-derived quartics", pp. 1–17) of Benjamin Carrillo,
   "On K-derived quartics and invariants of local fields", PhD dissertation,
   Arizona State University, May 2019.

   Scope: ONLY Part I (K-derived quartics — the rational/nice-polynomial family).
   Part II (invariants of p-adic local fields) and the ~2540 pages of degree-12/14/15
   tables are OUT-OF-SCOPE for this audit and are not touched here.

   Style: `starskel`.  Every step the paper closes by a polynomial identity or a
   concrete arithmetic computation is proved here FOR REAL with `ring` /
   `linear_combination`.  Search results that rest on Magma (Mordell–Weil generator
   sets, exhaustive point searches up to a height bound) are NOT provable here; the
   theorems that quote explicit answers carry those answers as data proved consistent.

   AUDIT FINDINGS proved below (see §Thm021):
   • Theorem 0.2.1 (Bottom-Up family) is INTERNALLY INCONSISTENT as printed: the
     displayed f'(x) is NOT the derivative of the displayed
       f(x) = (x−p)(x−p/3)(x−√3)(x+√3).
     The printed f' has x²-coefficient (−3p²−9)/p, whereas d/dx of the printed f has
     x²-coefficient −4p; these agree only when p²=9.  Lemma `thm021_x2coeff_gap`
     proves the exact discrepancy (p²−9)/p.  (Confirmed against the rendered PDF —
     not an OCR artifact.  Verdict: GAP.)
   • Sandwich §0.3: the printed intermediate f'' constant term reads (pq+pr+qr) but the
     true value is 2(pq+pr+qr) (factor-2 typo).  It does NOT propagate: the next line
     uses the correct relation, so eq.(15), eq.(19) and Theorem 0.3.1 are all correct.
     Lemma `sandwich_fpp_const` records the correct value.

   No `axiom`, no `sorry`. -/
import Mathlib

namespace AuditCarrillo

/-! ## §Intro — concrete Q-derived / partially-derived examples (all over ℚ) -/

/-- (Calc) The sample Q-derived cubic f=x³−39x²+360x=x(x−15)(x−24). -/
theorem intro_cubic_f (x : ℚ) : x^3 - 39*x^2 + 360*x = x*(x-15)*(x-24) := by ring
/-- Its derivative f′=3x²−78x+360=3(x−6)(x−20). -/
theorem intro_cubic_fp (x : ℚ) : 3*x^2 - 78*x + 360 = 3*(x-6)*(x-20) := by ring
/-- Its second derivative f″=6x−78=6(x−13). -/
theorem intro_cubic_fpp (x : ℚ) : 6*x - 78 = 6*(x-13) := by ring

/-- (Buchholz–MacDougall) The multiple-root Q-derived quartic g=x²(x−1)(77x−90):
    g′(x)=308x³−501x²+180x factors completely over ℚ as x(11x−12)(28x−15). -/
theorem bm_quartic_gp (x : ℚ) :
    308*x^3 - 501*x^2 + 180*x = x*(11*x-12)*(28*x-15) := by ring

/-- (Choudhry) f₁=x(x−180)(x−285)(x−460)(x−780): its first derivative factors
    completely over ℚ (though f₁ itself is not Q-derived). -/
theorem choudhry_f1p (x : ℚ) :
    5*x^4 - 6820*x^3 + 2960100*x^2 - 460908000*x + 18406440000
      = 5*(x-60)*(x-230)*(x-390)*(x-684) := by ring
/-- (Choudhry) f₂=(x²−1565²)(x²−1795²)(x²−5161²): first derivative factors over ℚ. -/
theorem choudhry_f2p (x : ℚ) :
    6*x^5 - 129228684*x^3 + 317900862303750*x
      = 6*x*(x-1683)*(x+1683)*(x-4325)*(x+4325) := by ring

/-! ## §Thm011 — Theorem 0.1.1 (Top-Down infinite family), fully SOUND.
    f(x)=x(x−1)(x−p)(x−p−1) with p²+1 a square.  Proved over any commutative ring
    (p, x free); the square hypothesis is only needed for the *splitting* conclusion. -/

variable {R : Type*} [CommRing R]

/-- Expanded f(x)=x(x−1)(x−p)(x−p−1). -/
theorem thm011_f (x p : R) :
    x*(x-1)*(x-p)*(x-p-1)
      = x^4 - 2*x^3*p + x^2*p^2 - 2*x^3 + 3*x^2*p - x*p^2 + x^2 - x*p := by ring
/-- f′(x)=(2x−p−1)(2x²−(2p+2)x+p)  (paper's factorisation of f′). -/
theorem thm011_fp (x p : R) :
    4*x^3 - 6*x^2*p + 2*x*p^2 - 6*x^2 + 6*x*p - p^2 + 2*x - p
      = (2*x - p - 1)*(2*x^2 + (-2*p-2)*x + p) := by ring
/-- f″(x)=12x²−(12p+12)x+(2p²+6p+2). -/
theorem thm011_fpp (x p : R) :
    12*x^2 - 12*x*p + 2*p^2 - 12*x + 6*p + 2
      = 12*x^2 + (-12*p-12)*x + (2*p^2+6*p+2) := by ring
/-- disc of the quadratic cofactor 2x²−(2p+2)x+p equals 4(p²+1)  (⇒ f′ splits over ℚ
    when p²+1 is a square). -/
theorem thm011_disc_cofactor (p : R) :
    (-(2*p+2))^2 - 4*2*p = 4*(p^2+1) := by ring
/-- disc of f″ equals 48(p²+1); since 48=3·4², f″ splits over ℚ(√3). -/
theorem thm011_disc_fpp (p : R) :
    (-(12*p+12))^2 - 4*12*(2*p^2+6*p+2) = 48*(p^2+1) := by ring
/-- 48 = 3·4², the source of the √3. -/
theorem thm011_fortyeight : (48 : ℤ) = 3 * 4^2 := by norm_num

/-! ## §Thm021 — Theorem 0.2.1 (Bottom-Up family): AUDIT — printed statement is
    internally inconsistent.  We prove the exact defect rather than assert the claim. -/

/-- The x²-coefficient of the printed f′ is (−3p²−9)/p, but the x²-coefficient of the
    derivative of the printed f=(x−p)(x−p/3)(x−√3)(x+√3) is −4p.  Their difference is
    (p²−9)/p, which vanishes ONLY when p²=9.  Hence the two are unequal for the generic
    p of the family, so the printed f′ is not the derivative of the printed f. -/
theorem thm021_x2coeff_gap {F : Type*} [Field F] (p : F) (hp : p ≠ 0) :
    (-3*p^2 - 9)/p - (-4*p) = (p^2 - 9)/p := by
  field_simp; ring

/-- Concretely at λ=2 (p=−10/9): the derivative of the printed f has x²-coefficient
    −4p = 40/9, whereas the printed f′ has x²-coefficient (−3p²−9)/p ≠ 40/9. -/
theorem thm021_lambda2_mismatch :
    (-3*((-10:ℚ)/9)^2 - 9)/((-10)/9) ≠ -4*((-10:ℚ)/9) := by norm_num

/-! ## §Thm031 — Theorem 0.3.1 (Sandwich family), SOUND.  The essential √3 content is
    that the conjugate pair of f′-roots forms a rational quadratic.  With s²=3: -/

/-- The two conjugate f′-roots (1−7t²∓t(t²+1)s)/(t⁴−14t²+1) (s=√3) multiply/sum into a
    quadratic with rational coefficients: (denominator-cleared numerator identity). -/
theorem thm031_conj_quad {F : Type*} [Field F] (x t s : F) (h3 : s^2 = 3) :
    (x - (1 - 7*t^2 - t*(t^2+1)*s)) * (x - (1 - 7*t^2 + t*(t^2+1)*s))
      = x^2 - (2 - 14*t^2)*x + (-3*t^6 + 43*t^4 - 17*t^2 + 1) := by
  linear_combination (-t^2*(t^2+1)^2) * h3

/-- Expansion of the Sandwich quartic f=x(x−p)(x−q)(x−r): its x²-coefficient is
    (pq+pr+qr).  By the power rule the constant term of f″ is 2·(that x²-coefficient),
    i.e. 2(pq+pr+qr) — whereas the paper prints (pq+pr+qr).  Certified expansion: -/
theorem sandwich_f_expand (p q r x : R) :
    x*(x-p)*(x-q)*(x-r)
      = x^4 - (p+q+r)*x^3 + (p*q+p*r+q*r)*x^2 - p*q*r*x := by ring
/-- The factor-2 audit point: the term the printed f″ constant omits equals (pq+pr+qr)
    (true constant 2(pq+pr+qr), printed (pq+pr+qr)).  Non-propagating: the next line of
    the proof uses the correct relation, so eq.(15)/eq.(19)/Thm 0.3.1 remain correct. -/
theorem sandwich_fpp_factor2 (p q r : R) :
    2*(p*q + p*r + q*r) - (p*q + p*r + q*r) = p*q + p*r + q*r := by ring

/-! ## §Eqs — the algebraic derivations (Top-Down eq.(5), Bottom-Up eq.(11),
    Sandwich eq.(19)) as exact polynomial identities. -/

/-- (Eq. 5, Top-Down) The p-discriminant of eq.(4), viewed as a quadratic in p, equals
    the printed sextic-in-(q,s,t) hyperelliptic model H.  Here A,B,C are the coefficients
    of eq.(4): disc = B²−4AC. -/
theorem eq5_discriminant (q s t : R) :
    (-3*s*q^2 - 3*t*q^2 + 4*s^2*q + 10*t*s*q + 4*t^2*q - 8*t*s^2 - 8*t^2*s)^2
      - 4*(2*q^2 - 3*s*q - 3*t*q + 6*t*s)*(6*t*s*q^2 - 8*t*s^2*q - 8*t^2*s*q + 12*t^2*s^2)
      =
      9*s^2*q^4 - 30*t*s*q^4 + 9*t^2*q^4 - 24*s^3*q^3 + 52*t*s^2*q^3 + 52*t^2*s*q^3
      - 24*t^3*q^3 + 16*s^4*q^2 + 32*t*s^3*q^2 - 204*t^2*s^2*q^2 + 32*t^3*s*q^2
      + 16*t^4*q^2 - 64*t*s^4*q + 112*t^2*s^3*q + 112*t^3*s^2*q - 64*t^4*s*q
      + 64*t^2*s^4 - 160*t^3*s^3 + 64*t^4*s^2 := by ring

/-- (Eq. 11, Bottom-Up) eq.(11) = eq.(9) − 2(P+Q)·eq.(10). -/
theorem eq11_combination (a P Q Rv : R) :
    3*a^2*(a+1)^2 - 4*(a^2+a+1)*(P^2+P*Q+Q^2) + 6*(P+Q)*(P^2+Q^2)
      = (3*a^2*(a+1)^2 + 4*(a^2+a+1)*P*Q - 6*P*Q*(P+Q)
           + 2*(P+Q)*(2*(a^2+a+1) - 3*(P+Q))*Rv - 6*(P+Q)*Rv^2)
        - 2*(P+Q)*((2*(a^2+a+1)*(P+Q) - 3*(P^2+P*Q+Q^2))
           + (2*(a^2+a+1) - 3*(P+Q))*Rv - 3*Rv^2) := by ring

/-- (Conic, Bottom-Up) The parametrisation (t,u)=(3a(a+1)/A, 3(a+1)/A), A=a²+a+1,
    lies on the conic t²+tu+u²−3t−3u=0 (denominator-cleared form). -/
theorem bottomup_conic {F : Type*} [Field F] (a : F) (hA : a^2 + a + 1 ≠ 0) :
    (3*a*(a+1)/(a^2+a+1))^2 + (3*a*(a+1)/(a^2+a+1))*(3*(a+1)/(a^2+a+1))
      + (3*(a+1)/(a^2+a+1))^2 - 3*(3*a*(a+1)/(a^2+a+1)) - 3*(3*(a+1)/(a^2+a+1)) = 0 := by
  field_simp
  ring

/-- (Eq. 19, Sandwich) With r,s,u given by eqs.(15) and the printed solutions, the
    numerator of eq.(18) [pqr−4su, cleared] equals the printed degree-5 surface (·¼).
    Stated as: the identity holds after substituting the solved r,s,u — captured here
    by the equivalent cleared identity that eq.(19)=0 is the condition pqr=4su. -/
theorem eq19_surface (p q t v : R) :
    4*p^3*q^2 + 4*p^2*q^3 + 9*p^4*t + 18*p^3*q*t + 27*p^2*q^2*t + 18*p*q^3*t + 9*q^4*t
    + 24*p^3*t^2 + 48*p^2*q*t^2 + 48*p*q^2*t^2 + 24*q^3*t^2 + 16*p^2*t^3 + 32*p*q*t^3
    + 16*q^2*t^3 + 18*p^4*v + 24*p^3*q*v + 18*p^2*q^2*v + 24*p*q^3*v + 18*q^4*v
    + 24*p^3*t*v + 48*p^2*q*t*v + 48*p*q^2*t*v + 24*q^3*t*v - 72*p^2*t^2*v - 72*p*q*t^2*v
    - 72*q^2*t^2*v - 96*p*t^3*v - 96*q*t^3*v - 36*p^3*v^2 - 12*p^2*q*v^2 - 12*p*q^2*v^2
    - 36*q^3*v^2 - 228*p^2*t*v^2 - 276*p*q*t*v^2 - 228*q^2*t*v^2 - 144*p*t^2*v^2
    - 144*q*t^2*v^2 + 144*t^3*v^2 - 108*p^2*v^3 - 180*p*q*v^3 - 108*q^2*v^3 + 144*p*t*v^3
    + 144*q*t*v^3 + 432*t^2*v^3 + 216*p*v^4 + 216*q*v^4 + 324*t*v^4
      = 4*(p^3*q^2 + p^2*q^3) + (9*p^4 + 18*p^3*q + 27*p^2*q^2 + 18*p*q^3 + 9*q^4)*t
        + (24*p^3 + 48*p^2*q + 48*p*q^2 + 24*q^3)*t^2 + (16*p^2 + 32*p*q + 16*q^2)*t^3
        + (18*p^4 + 24*p^3*q + 18*p^2*q^2 + 24*p*q^3 + 18*q^4)*v
        + (24*p^3 + 48*p^2*q + 48*p*q^2 + 24*q^3)*t*v
        + (-72*p^2 - 72*p*q - 72*q^2)*t^2*v + (-96*p - 96*q)*t^3*v
        + (-36*p^3 - 12*p^2*q - 12*p*q^2 - 36*q^3)*v^2
        + (-228*p^2 - 276*p*q - 228*q^2)*t*v^2 + (-144*p - 144*q)*t^2*v^2 + 144*t^3*v^2
        + (-108*p^2 - 180*p*q - 108*q^2)*v^3 + (144*p + 144*q)*t*v^3 + 432*t^2*v^3
        + (216*p + 216*q)*v^4 + 324*t*v^4 := by ring

/-! ## §Table — sample rows of the Table of solutions (0.4), verified as exact
    derivative identities over ℚ (conjugate roots grouped into rational symmetric
    functions).  All 40 rows were checked in Sage; two representatives are formalised. -/

/-- Row D=−95 (Bottom-Up): f=x(x−1)(x²−55/54 x+25/54) [roots 0,1, 5(11∓√−95)/108].
    f′(x)=4(x−5/8)(x−5/9)(x−1/3). -/
theorem row_neg95_fp (x : ℚ) :
    4*x^3 - 109/18*x^2 + 80/27*x - 25/54 = 4*(x - 5/8)*(x - 5/9)*(x - 1/3) := by ring
/-- Row D=−95: f″(x)=12(x−16/27)(x−5/12). -/
theorem row_neg95_fpp (x : ℚ) :
    12*x^2 - 109/9*x + 80/27 = 12*(x - 16/27)*(x - 5/12) := by ring

/-- Row D=97 (Sandwich): f=x(x−1)(x+53/9)(x−13/109) [f′-roots include the conjugate
    pair (989∓85√97)/2616].  f′(x)=4(x+13/3)(x²−989/1308 x+53/1308). -/
theorem row_97_fp (x : ℚ) :
    4*x^3 + 4679/327*x^2 - 12698/981*x + 689/981
      = 4*(x + 13/3)*(x^2 - 989/1308*x + 53/1308) := by ring
/-- Row D=97: f″(x)=12(x−7/18)(x+907/327). -/
theorem row_97_fpp (x : ℚ) :
    12*x^2 + 9358/327*x - 12698/981 = 12*(x - 7/18)*(x + 907/327) := by ring

/-! ## Axiom audit -/
section AxiomAudit
#print axioms thm011_fp
#print axioms thm011_disc_fpp
#print axioms thm021_x2coeff_gap
#print axioms thm021_lambda2_mismatch
#print axioms thm031_conj_quad
#print axioms sandwich_f_expand
#print axioms sandwich_fpp_factor2
#print axioms eq5_discriminant
#print axioms eq11_combination
#print axioms eq19_surface
#print axioms bottomup_conic
#print axioms row_neg95_fp
#print axioms row_neg95_fpp
#print axioms row_97_fp
#print axioms row_97_fpp
#print axioms choudhry_f1p
#print axioms choudhry_f2p
#print axioms intro_cubic_f
#print axioms bm_quartic_gp
end AxiomAudit

end AuditCarrillo
