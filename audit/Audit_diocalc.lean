import Mathlib

/-!
# Audit transcript skeleton — A. Choudhry, "A diophantine problem from calculus",
# J. Number Theory 153 (2015) 354–363.

Machine-checked skeleton of the paper's three main constructions of *nice*
polynomials with distinct roots (all coefficients and all roots of both `f` and
`f'` are integers):

* §2  a parametrized family of nice **quartic** polynomials (Eqs. (1),(2),(10)),
      plus its flagship numerical instance `u = -1` (Eqs. lines 178–181).
* §3  the **quintic** reduction (Eqs. (16)–(27)) and its two numerical instances
      (Eqs. (33),(34)).
* §4  the **sextic** construction (Eqs. (35)–(37)) and its numerical instances
      arising from `2P`,`3P` on the curve (48) (Eqs. (49),(50),(51),(52)).

Design (per audit protocol):
* Every algebraic identity (derivative expansions, the split `f' = d·∏(X-yᵢ)`,
  the numerical factorisations) is proven BY `ring` — no assumptions, no `axiom`,
  no `sorry`.
* The genuinely EXTERNAL inputs — that the elliptic curves (31),(48) have the
  claimed rank and Mordell–Weil bases, and hence supply infinitely many rational
  points — are not identities; they are recorded as BOUND HYPOTHESES in
  `quintic_family_from_point` / `sextic_family_from_point` (a rational solution
  of the underlying diophantine system is *given*, exactly as the paper obtains
  it from a curve point), and the polynomial `f' = d·∏` consequence is proven.
* AUDIT NOTE (GAP): the paper's Eq. (24) prints `q = -p + 5(r+s)/6`.  The lemma
  `quintic_eq24_typo` proves the correct value is `q = -p + 6(r+s)/5`; with the
  printed value even the base relation `4ab = 5pq` (Eq. (22)) fails.  See RESULT.
-/

namespace AuditDiocalc

open Polynomial

/-! ## §2.1  Base derivative identity, Eq. (2)

For `f(X) = X(X-a)(X-b)(X-c)`,
`f'(X) = 4X³ - 3(a+b+c)X² + 2(ab+ac+bc)X - abc`.  -/
lemma deriv_quartic (a b c : ℤ) :
    derivative (X * (X - C a) * (X - C b) * (X - C c) : ℤ[X])
      = 4 * X ^ 3 - 3 * (C a + C b + C c) * X ^ 2
        + 2 * (C a * C b + C a * C c + C b * C c) * X - C a * C b * C c := by
  simp only [derivative_mul, derivative_sub, derivative_X, derivative_C, mul_one,
    one_mul, sub_zero]
  ring

/-! ## §2.2  The quartic family, Eq. (10)

With the parametrisation (10) in the parameter `u`,
`a = 2(4u-9)(u²-3)u,  b = 4(4u-9)(3u-4)u,  c = 6(3u-4)(u²-3)`,
`p = 2(4u-9)(u²-3),   q = 3(4u-9)(3u-4)u,  r = 2(3u-4)(u²-3)u`,
the derivative of `f(X)=X(X-a)(X-b)(X-c)` splits as `4(X-p)(X-q)(X-r)`, i.e.
all critical points are rational (Eqs. (4),(5),(6) hold).  Proven by `ring`. -/
lemma quartic_family (u : ℤ) :
    let a := 2*(4*u-9)*(u^2-3)*u
    let b := 4*(4*u-9)*(3*u-4)*u
    let c := 6*(3*u-4)*(u^2-3)
    let p := 2*(4*u-9)*(u^2-3)
    let q := 3*(4*u-9)*(3*u-4)*u
    let r := 2*(3*u-4)*(u^2-3)*u
    derivative (X * (X - C a) * (X - C b) * (X - C c) : ℤ[X])
      = 4 * (X - C p) * (X - C q) * (X - C r) := by
  intro a b c p q r
  simp only [derivative_mul, derivative_sub, derivative_X, derivative_C, mul_one,
    one_mul, sub_zero]
  simp only [a, b, c, p, q, r, map_mul, map_sub, map_ofNat, map_pow]
  ring

/-- The three diophantine relations (4),(5),(6) satisfied by the family (10). -/
lemma quartic_family_system (u : ℤ) :
    let a := 2*(4*u-9)*(u^2-3)*u
    let b := 4*(4*u-9)*(3*u-4)*u
    let c := 6*(3*u-4)*(u^2-3)
    let p := 2*(4*u-9)*(u^2-3)
    let q := 3*(4*u-9)*(3*u-4)*u
    let r := 2*(3*u-4)*(u^2-3)*u
    3*(a+b+c) = 4*(p+q+r) ∧
    2*(a*b+a*c+b*c) = 4*(p*q+p*r+q*r) ∧
    a*b*c = 4*p*q*r := by
  refine ⟨?_, ?_, ?_⟩ <;> ring

/-! ## §2.3  Numerical quartic, `u = -1` (lines 178–181)

`x⁴ - 57350x² + 5643000x - 120743171 = (x-31)(x-83)(x-167)(x+281)`, whose
derivative is `4(x-55)(x-135)(x+190)`.  Proven by `ring`. -/
lemma quartic_numeric_factor :
    (X^4 - 57350*X^2 + 5643000*X - 120743171 : ℤ[X])
      = (X - 31) * (X - 83) * (X - 167) * (X + 281) := by ring

lemma quartic_numeric_deriv :
    derivative (X^4 - 57350*X^2 + 5643000*X - 120743171 : ℤ[X])
      = 4 * (X - 55) * (X - 135) * (X + 190) := by
  simp only [derivative_sub, derivative_add, derivative_mul, derivative_pow,
    derivative_X, derivative_ofNat, Nat.cast_ofNat, map_ofNat, mul_one]
  ring

/-! ## §2.4  Second numerical quartic, family (15) at `u = -1` (lines 231–234) -/
lemma quartic_numeric2_factor :
    (X^4 - 14886134*X^2 - 1131126696*X + 12096252681037 : ℤ[X])
      = (X - 887) * (X + 973) * (X - 3787) * (X + 3701) := by ring

lemma quartic_numeric2_deriv :
    derivative (X^4 - 14886134*X^2 - 1131126696*X + 12096252681037 : ℤ[X])
      = 4 * (X - 2747) * (X + 2709) * (X + 38) := by
  simp only [derivative_sub, derivative_add, derivative_mul, derivative_pow,
    derivative_X, derivative_ofNat, Nat.cast_ofNat, map_ofNat, mul_one]
  ring

/-! ## §2.5  The symmetry criterion, Eq. (14)

`f(X)=X(X-a)(X-b)(X-c)` is symmetric about `C₀ = (a+b+c)/4` iff
`(a+b-c)(a-b-c)(a-b+c) = 0`.  We check the obstruction: `4·[f(C₀+X)-f(C₀-X)]`
has vanishing `X³` part always, and its `X¹` coefficient is
`-(a+b-c)(a-b+c)(a-b-c)`.  (Working `×4` to stay in `ℤ`.) -/
lemma quartic_symmetry_obstruction (a b c X : ℚ) :
    let C0 := (a+b+c)/4
    let f : ℚ → ℚ := fun x => x*(x-a)*(x-b)*(x-c)
    f (C0 + X) - f (C0 - X)
      = - (a+b-c)*(a-b+c)*(a-b-c)/4 * X := by
  intro C0 f
  simp only [f, C0]; ring

/-! ## §3.1  Quintic derivative backbone, Eqs. (17)–(20)

For `f(X)=X(X-a)(X-b)(X-c)(X-d)`, comparing `f'` with `5∏(X-·)` gives the
symmetric-function relations (17)–(20); here is the underlying derivative
identity, by `ring`. -/
lemma deriv_quintic (a b c d : ℤ) :
    derivative (X * (X - C a) * (X - C b) * (X - C c) * (X - C d) : ℤ[X])
      = 5 * X ^ 4
        - 4 * (C a + C b + C c + C d) * X ^ 3
        + 3 * (C a*C b + C a*C c + C a*C d + C b*C c + C b*C d + C c*C d) * X ^ 2
        - 2 * (C a*C b*C c + C a*C b*C d + C a*C c*C d + C b*C c*C d) * X
        + C a*C b*C c*C d := by
  simp only [derivative_mul, derivative_sub, derivative_X, derivative_C, mul_one,
    one_mul, sub_zero]
  ring

/-! ## §3.2  AUDIT NOTE — the Eq. (24) typo

The paper solves (17) & (23) for `b,q`.  Eq. (24) prints
`b = -a + 3(r+s)/4` (correct) and `q = -p + 5(r+s)/6` (**typo**).
The unique solution of the linear pair
`4a+4b+3r+3s = 5p+5q`  (Eq. (17) with `c=2r,d=2s`) and
`8a+8b = 5p+5q`         (Eq. (23))
forces `q = -p + 6(r+s)/5`.  With the printed value the base relation
`4ab = 5pq` (Eq. (22)) is violated, as the residual below shows. -/
lemma quintic_eq24_correct (a p r s : ℚ) :
    let b := -a + 3*(r+s)/4
    let q := -p + 6*(r+s)/5
    (4*a + 4*b + 3*r + 3*s = 5*p + 5*q) ∧ (8*a + 8*b = 5*p + 5*q) := by
  intro b q; constructor <;> (simp only [b, q]; ring)

/-- With the parametrisation `a = pu`, `b`, `c=2r`, `d=2s`, the CORRECTED
    `q = -p + 6(r+s)/5`, and `s` constrained by its defining relation (26)
    `(3u-6)·s = (4u²-5)p - (3u-6)r`, the base relation (22) `4ab = 5pq` holds.
    (This is the step the printed (24) breaks.)  Proven by `linear_combination`. -/
lemma quintic_eq22_holds (p r s u : ℚ)
    (hs : (3*u - 6) * s = (4*u^2 - 5)*p - (3*u-6)*r) :
    let a := p*u
    let b := -a + 3*(r+s)/4
    let q := -p + 6*(r+s)/5
    4*a*b = 5*p*q := by
  intro a b q
  simp only [a, b, q]
  linear_combination p * hs

/-- The printed Eq. (24) value `q = -p + 5(r+s)/6` FAILS the same base relation:
    the residual `4ab - 5pq` is a nonzero rational function, witnessed here at a
    concrete point `(p,r,u) = (1,0,0)` where it evaluates to a nonzero value. -/
lemma quintic_eq24_typo_fails :
    let p : ℚ := 1; let r : ℚ := 0; let u : ℚ := 0
    let a := p*u
    let s := ((4*u^2-5)*p - (3*u-6)*r)/(3*u-6)
    let b := -a + 3*(r+s)/4
    let q := -p + 5*(r+s)/6   -- the printed (typo) value
    4*a*b - 5*p*q ≠ 0 := by
  norm_num

/-! ## §3.3  Numerical quintics (33),(34) -/
lemma quintic_numeric1_deriv :
    derivative (X * (X - 285) * (X - 180) * (X - 780) * (X - 460) : ℤ[X])
      = 5 * (X - 60) * (X - 390) * (X - 684) * (X - 230) := by
  simp only [derivative_mul, derivative_sub, derivative_X, derivative_ofNat,
    mul_one, one_mul, sub_zero]
  ring

lemma quintic_numeric2_deriv :
    derivative (X * (X - 154380) * (X - 31635) * (X - 170580) * (X - 325460) : ℤ[X])
      = 5 * (X - 85290) * (X - 283860) * (X - 162730) * (X - 13764) := by
  simp only [derivative_mul, derivative_sub, derivative_X, derivative_ofNat,
    mul_one, one_mul, sub_zero]
  ring

/-! ## §3.4  Quintic family from a curve point (external input BOUND)

The paper produces infinitely many rational solutions of the system (17)–(20)
from the rank-2 curve (31).  We package one such solution as hypotheses: given
`a,b,c,d,p,q,r,s` satisfying the four symmetric-function relations, the
polynomial `f(X)=X∏(X-·)` has `f' = 5∏(X-·)`.  Proven by `ring` from the
hypotheses (the derivative identity of §3.1 plus the bound relations). -/
lemma quintic_family_from_point
    (a b c d p q r s : ℤ)
    (h1 : 4*(a+b+c+d) = 5*(p+q+r+s))
    (h2 : 3*(a*b+a*c+a*d+b*c+b*d+c*d) = 5*(p*q+p*r+p*s+q*r+q*s+r*s))
    (h3 : 2*(a*b*c+a*b*d+a*c*d+b*c*d) = 5*(p*q*r+p*q*s+p*r*s+q*r*s))
    (h4 : a*b*c*d = 5*p*q*r*s) :
    derivative (X * (X - C a) * (X - C b) * (X - C c) * (X - C d) : ℤ[X])
      = 5 * (X - C p) * (X - C q) * (X - C r) * (X - C s) := by
  simp only [derivative_mul, derivative_sub, derivative_X, derivative_C, mul_one,
    one_mul, sub_zero]
  have H1 := congrArg (C : ℤ →+* ℤ[X]) h1
  have H2 := congrArg (C : ℤ →+* ℤ[X]) h2
  have H3 := congrArg (C : ℤ →+* ℤ[X]) h3
  have H4 := congrArg (C : ℤ →+* ℤ[X]) h4
  simp only [map_mul, map_add, map_ofNat] at H1 H2 H3 H4
  linear_combination (-X^3)*H1 + X^2*H2 + (-X)*H3 + H4

/-! ## §4.1  Sextic derivative backbone, Eqs. (35)–(37)

For the symmetric `f(X)=(X²-a²)(X²-b²)(X²-c²)`, comparing `f'` with
`6X(X²-p²)(X²-q²)` gives Eqs. (36),(37).  Underlying identity by `ring`. -/
lemma deriv_sextic (a b c : ℤ) :
    derivative ((X^2 - C a^2) * (X^2 - C b^2) * (X^2 - C c^2) : ℤ[X])
      = 6 * X ^ 5
        - 4 * (C a^2 + C b^2 + C c^2) * X ^ 3
        + 2 * (C a^2*C b^2 + C a^2*C c^2 + C b^2*C c^2) * X := by
  simp only [derivative_mul, derivative_sub, derivative_pow, derivative_X,
    derivative_C, Nat.cast_ofNat, map_ofNat, mul_one]
  ring

/-- Given the two sextic relations (36),(37), `f' = 6X(X²-p²)(X²-q²)`. -/
lemma sextic_family_from_point (a b c p q : ℤ)
    (h36 : 2*(a^2+b^2+c^2) = 3*(p^2+q^2))
    (h37 : a^2*b^2 + a^2*c^2 + b^2*c^2 = 3*p^2*q^2) :
    derivative ((X^2 - C a^2) * (X^2 - C b^2) * (X^2 - C c^2) : ℤ[X])
      = 6 * X * (X^2 - C p^2) * (X^2 - C q^2) := by
  rw [deriv_sextic]
  have H36 := congrArg (C : ℤ →+* ℤ[X]) h36
  have H37 := congrArg (C : ℤ →+* ℤ[X]) h37
  simp only [map_mul, map_add, map_ofNat, map_pow] at H36 H37
  linear_combination (-2*X^3) * H36 + (2*X) * H37

/-! ## §4.2  Numerical sextics (49),(50) [from `2P`] and (51),(52) [from `3P`] -/
lemma sextic_numeric_2P_deriv :
    derivative ((X - 3130)*(X + 3130)*(X - 3590)*(X + 3590)*(X - 10322)*(X + 10322) : ℤ[X])
      = 6 * X * (X - 3366) * (X + 3366) * (X - 8650) * (X + 8650) := by
  simp only [derivative_mul, derivative_sub, derivative_add, derivative_X,
    derivative_ofNat, mul_one, one_mul, sub_zero, add_zero]
  ring

lemma sextic_numeric_3P_deriv :
    derivative ((X^2 - 1097909990^2)*(X^2 - 5123446810^2)*(X^2 - 1964335438^2) : ℤ[X])
      = 6 * X * (X - 1579555686) * (X + 1579555686)
          * (X - 4287286090) * (X + 4287286090) := by
  simp only [derivative_mul, derivative_sub, derivative_add, derivative_pow,
    derivative_X, derivative_ofNat, Nat.cast_ofNat, map_ofNat, mul_one]
  ring

/-! ## Axiom audit -/
#print axioms quartic_family
#print axioms quartic_family_system
#print axioms quartic_numeric_factor
#print axioms quartic_numeric_deriv
#print axioms quartic_numeric2_factor
#print axioms quartic_numeric2_deriv
#print axioms quartic_symmetry_obstruction
#print axioms quintic_eq24_correct
#print axioms quintic_eq22_holds
#print axioms quintic_eq24_typo_fails
#print axioms quintic_numeric1_deriv
#print axioms quintic_numeric2_deriv
#print axioms quintic_family_from_point
#print axioms sextic_family_from_point
#print axioms sextic_numeric_2P_deriv
#print axioms sextic_numeric_3P_deriv

end AuditDiocalc
