import Mathlib

/-!
# Audit transcript skeleton — A. J. MacLeod, "'Nice' Rational Functions"
# (arXiv:1312.1793v1 [math.NT], 6 Dec 2013).

The paper is expository and contains NO numbered theorems; its mathematical
content is a sequence of explicit derivative/discriminant identities and
concrete parametric examples, culminating (Section 4, `R32`) in a
Rusin-style ELLIPTIC-CURVE construction producing rational functions with
4 rational critical points.  This file machine-checks that construction's
algebraic backbone plus representative example identities.

Design (per audit protocol):
* Every step below is an ALGEBRAIC IDENTITY proven BY `ring` (no assumptions,
  no external inputs are needed — all steps are self-contained polynomial
  identities over a commutative ring / field).
* The one place the printed paper contains a TYPO — the elliptic curve (4.9)
  is printed `V² = U(U + 3(Y-Z)³)(U + (3Y+Z)(Y+3Z))` but is consistent with
  its own stated 2-torsion `U = -3(Y-Z)²` and infinite-order points ONLY with
  exponent 2 — is corrected here to exponent 2, and the correctness of that
  choice is what the lemmas `curve_two_torsion_*` and `curve_pt*` certify.
* No `axiom`, no `sorry`.
-/

namespace AuditNiceRational

open Polynomial

/-! ## 1. Section 2 backbone derivative-numerator identities

For `R = P/Q`, the numerator of `R'` is `P'·Q - P·Q'`.  We verify the paper's
stated first/second-derivative numerators as `Polynomial` identities. -/

/-- (2.1) `R21 = (X-a)(X-b)/X` has `R' = (X²-ab)/X²`:
numerator identity `((X-a)(X-b))'·X - (X-a)(X-b)·X' = X² - ab`. -/
lemma R21a_deriv_num (a b : ℚ) :
    derivative ((X - C a) * (X - C b)) * X - ((X - C a) * (X - C b)) * derivative X
      = X ^ 2 - C (a * b) := by
  simp only [derivative_mul, derivative_sub, derivative_X, derivative_C,
    map_mul, mul_one, one_mul, sub_zero]
  ring

/-- (2.2) `R21 = (X²+cX+d)/X` has `R' = (X²-d)/X²`. -/
lemma R21b_deriv_num (c d : ℚ) :
    derivative (X ^ 2 + C c * X + C d) * X
        - (X ^ 2 + C c * X + C d) * derivative X
      = X ^ 2 - C d := by
  simp only [derivative_add, derivative_mul, derivative_X, derivative_C,
    derivative_pow, Nat.cast_ofNat, map_ofNat, mul_one, add_zero, zero_mul,
    zero_add]
  ring

/-! ## 2. Section 4 core: the `R32` critical-point quartic (4.7)

After the Rusin normalisation the function is `y = (X³ + bX + c)/(X² - 1)` and
the paper states its critical points satisfy `X⁴ - (b+3)X² - 2cX - b = 0`.
The numerator of `y'` is exactly this quartic. -/
lemma R32_crit_quartic (b c : ℚ) :
    derivative (X ^ 3 + C b * X + C c) * (X ^ 2 - 1)
        - (X ^ 3 + C b * X + C c) * derivative (X ^ 2 - 1)
      = X ^ 4 - (C b + 3) * X ^ 2 - 2 * C c * X - C b := by
  simp only [derivative_add, derivative_sub, derivative_mul, derivative_X,
    derivative_C, derivative_pow, derivative_one, Nat.cast_ofNat, map_ofNat,
    mul_one, add_zero, zero_mul, zero_add, sub_zero]
  ring

/-! ## 3. Section 4 main construction: the elliptic curve (4.9)

The paper reduces "4 rational critical points" to finding a non-torsion
rational point on
`V² = U·(U + 3(Y-Z)²)·(U + (3Y+Z)(Y+3Z))`   (exponent 2; see header note).
We certify: (a) the three stated 2-torsion points lie on the curve (`V = 0`),
and (b) the three stated infinite-order points lie on the curve. -/

/-- Right-hand side of the (corrected) elliptic curve (4.9). -/
def curveRHS {R : Type*} [CommRing R] (U Y Z : R) : R :=
  U * (U + 3 * (Y - Z) ^ 2) * (U + (3 * Y + Z) * (Y + 3 * Z))

/-- 2-torsion at `U = 0`. -/
lemma curve_two_torsion_0 {R : Type*} [CommRing R] (Y Z : R) :
    curveRHS 0 Y Z = 0 := by
  simp only [curveRHS]; ring

/-- 2-torsion at `U = -3(Y-Z)²`. -/
lemma curve_two_torsion_1 {R : Type*} [CommRing R] (Y Z : R) :
    curveRHS (-3 * (Y - Z) ^ 2) Y Z = 0 := by
  simp only [curveRHS]; ring

/-- 2-torsion at `U = -(3Y+Z)(Y+3Z)`. -/
lemma curve_two_torsion_2 {R : Type*} [CommRing R] (Y Z : R) :
    curveRHS (-((3 * Y + Z) * (Y + 3 * Z))) Y Z = 0 := by
  simp only [curveRHS]; ring

/-- Infinite-order point 1: `((Y-Z)², ±4(Y+Z)(Y-Z)²)` lies on the curve. -/
lemma curve_pt1 {R : Type*} [CommRing R] (Y Z : R) :
    curveRHS ((Y - Z) ^ 2) Y Z = (4 * (Y + Z) * (Y - Z) ^ 2) ^ 2 := by
  simp only [curveRHS]; ring

/-- Infinite-order point 2: `(-3(Y+Z)², ±12YZ(Y+Z))` lies on the curve. -/
lemma curve_pt2 {R : Type*} [CommRing R] (Y Z : R) :
    curveRHS (-3 * (Y + Z) ^ 2) Y Z = (12 * Y * Z * (Y + Z)) ^ 2 := by
  simp only [curveRHS]; ring

/-- Infinite-order point 3:
`(3(Y+3Z)(3Y+Z), ±12(Y+Z)(Y+3Z)(3Y+Z))` lies on the curve. -/
lemma curve_pt3 {R : Type*} [CommRing R] (Y Z : R) :
    curveRHS (3 * (Y + 3 * Z) * (3 * Y + Z)) Y Z
      = (12 * (Y + Z) * (Y + 3 * Z) * (3 * Y + Z)) ^ 2 := by
  simp only [curveRHS]; ring

/-! ## 4. The `(p,q)` parameterisation (Section 4, after point 3)

Solving the first quartic factor `W² = Y² + 3YZ + Z²` by the standard conic
method yields the polynomial parameterisation `X,Y,Z,W` in `p,q`.  We certify
the defining identity `W² = Y² + 3YZ + Z²` holds identically for it. -/

/-- Common factor and the four parameterising polynomials (Section 4). -/
noncomputable def pF (p q : ℚ) : ℚ := p ^ 2 - 2 * p * q + 2 * q ^ 2
noncomputable def pY (p q : ℚ) : ℚ := (3 * q ^ 2 - 2 * p * q) * pF p q
noncomputable def pZ (p q : ℚ) : ℚ := (p ^ 2 - q ^ 2) * pF p q
noncomputable def pW (p q : ℚ) : ℚ := (p ^ 2 - 3 * p * q + q ^ 2) * pF p q
noncomputable def pX (p q : ℚ) : ℚ :=
  p ^ 4 - 8 * p ^ 3 * q + 14 * p ^ 2 * q ^ 2 - 4 * p * q ^ 3 - 2 * q ^ 4

/-- The parameterisation satisfies the conic `W² = Y² + 3YZ + Z²` identically. -/
lemma param_conic (p q : ℚ) :
    pW p q ^ 2 = pY p q ^ 2 + 3 * pY p q * pZ p q + pZ p q ^ 2 := by
  simp only [pW, pY, pZ, pF]; ring

/-! ## 5. Representative example factorisations (parametric in `n : ℤ`)

Each numerator's claimed integer roots are certified as an exact factorisation
over `ℤ[X]`. -/

/-- (4.5) `R32` numerator factors with roots `n+2, n+3, n+8`. -/
lemma ex_4_5_factor (n : ℤ) :
    (X ^ 3 - C (3 * n + 13) * X ^ 2 + C (3 * n ^ 2 + 26 * n + 46) * X
        - C (n ^ 3 + 13 * n ^ 2 + 46 * n + 48) : ℤ[X])
      = (X - C (n + 2)) * (X - C (n + 3)) * (X - C (n + 8)) := by
  simp only [map_add, map_mul, map_ofNat, map_pow]
  ring

/-- (3.14) `R31` numerator factors with roots `n+10, n+15, n+24`. -/
lemma ex_3_14_factor (n : ℤ) :
    (X ^ 3 - C (3 * n + 49) * X ^ 2 + C (3 * n ^ 2 + 98 * n + 750) * X
        - C (n ^ 3 + 49 * n ^ 2 + 750 * n + 3600) : ℤ[X])
      = (X - C (n + 10)) * (X - C (n + 15)) * (X - C (n + 24)) := by
  simp only [map_add, map_mul, map_ofNat, map_pow]
  ring

/-- (2.1) `R21` numerator factors with roots `n+1, n+4`. -/
lemma ex_2_1_factor (n : ℤ) :
    (X ^ 2 - C (2 * n + 5) * X + C (n ^ 2 + 5 * n + 4) : ℤ[X])
      = (X - C (n + 1)) * (X - C (n + 4)) := by
  simp only [map_add, map_mul, map_ofNat, map_pow, C_1]
  ring

/-! ## 6. `c = 286, d = 7⁶` gives 3 INTEGER inflexion points (Section 2)

The inflexion cubic of `R12 = X/(X²+cX+d)` is `X³ - 3dX - cd = 0`; for
`(c,d) = (286, 117649)` it factors over `ℤ` with roots `-98, 637, -539`. -/
lemma ex_2_8b_inflexion :
    (X ^ 3 - 3 * C (117649 : ℤ) * X - C (286 * 117649) : ℤ[X])
      = (X - C (-98)) * (X - C 637) * (X - C (-539)) := by
  simp only [map_mul, map_neg, map_ofNat]
  ring

/-! ## 7. Axiom audit — every declaration must depend on NO extra axioms
(only Lean's standard `propext`, `Classical.choice`, `Quot.sound`). -/
#print axioms R21a_deriv_num
#print axioms R21b_deriv_num
#print axioms R32_crit_quartic
#print axioms curve_two_torsion_0
#print axioms curve_two_torsion_1
#print axioms curve_two_torsion_2
#print axioms curve_pt1
#print axioms curve_pt2
#print axioms curve_pt3
#print axioms param_conic
#print axioms ex_4_5_factor
#print axioms ex_3_14_factor
#print axioms ex_2_1_factor
#print axioms ex_2_8b_inflexion

end AuditNiceRational
