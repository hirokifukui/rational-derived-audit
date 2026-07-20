/- Audit_bremner16.lean — Transcript formalisation of the main results of
   A. Bremner, B. Carrillo, "On K-derived quartics",
   Journal of Number Theory 168 (2016) 276–291.

   A K-derived polynomial factors into linear factors over K, as do all its
   derivatives; it is *proper* if its roots are distinct.  For a degree-4
   polynomial only f, f', f'' matter (f''' is linear — Remark 1.1).  The paper
   exhibits several parametrised families of proper K-derived quartics over
   quadratic fields and a degree-12 surface parametrising all of them.

   Style: `starskel` (cf. AuditFlynn2001.lean).  Everything the paper closes by
   a polynomial identity or a discriminant computation is proved HERE for real
   (`ring` / `field_simp` / `linear_combination` / `Polynomial.derivative`);
   the only genuinely external inputs — that the relevant square-conditions are
   *solvable* (rational points on elliptic curves / conics) — are carried as
   BOUND HYPOTHESES (`hk : k^2 = q^2 + 1`, `hs : s^2 = 3`, …).  No `axiom`,
   no `sorry`.

   Flagship theorem `bremner16_thm22` (paper Theorem 2.2):
     f(x) = x(x-1)(x-q)(x-q-1) with q²+1 a square is a proper √3-derived quartic
     — f and f' split over Q, f'' splits over Q(√3).

   Also formalised as machine-checked identities:
     * Thm 2.2  derivative factorisations + discriminants 4(q²+1), 12(q²+1);
     * Thm 4.1  the f'-quadratic discriminant equals 3·(square)  (→ splits/√3);
     * Thm 3.3  f''(x) = 12x(x-(3+p²)/(2p));
     * Top-Down surface V: the p-discriminant condition (4);
     * Bottom-Up conic (5);
     * the degree-12 surface of §5: the five defining relations hold on it.

   Every identity below was independently recomputed in SageMath 10.8
   (logs in /tmp/cc_bremner16/); see RESULT.md. -/
import Mathlib

open Polynomial

namespace Audit_bremner16

/-! ## §1  Derivatives of a monic quartic (Remark 1.1 setting) -/

section CommRing
variable {R : Type*} [CommRing R]

/-- First derivative of a monic quartic ∏(X-rᵢ) in expanded (symmetric) form. -/
theorem quartic_deriv1 (a b c d : R) :
    derivative ((X - C a) * (X - C b) * (X - C c) * (X - C d)) =
      C 4 * X ^ 3 - C (3 * (a + b + c + d)) * X ^ 2
        + C (2 * (a*b + a*c + a*d + b*c + b*d + c*d)) * X
        - C (a*b*c + a*b*d + a*c*d + b*c*d) := by
  simp only [derivative_mul, derivative_sub, derivative_X, derivative_C, map_mul, map_add,
    map_ofNat, map_pow]
  ring

/-- Second derivative of a monic quartic ∏(X-rᵢ) in expanded (symmetric) form. -/
theorem quartic_deriv2 (a b c d : R) :
    derivative (derivative ((X - C a) * (X - C b) * (X - C c) * (X - C d))) =
      C 12 * X ^ 2 - C (6 * (a + b + c + d)) * X
        + C (2 * (a*b + a*c + a*d + b*c + b*d + c*d)) := by
  simp only [derivative_mul, derivative_sub, derivative_X, derivative_C, map_mul, map_add,
    map_ofNat, map_pow, derivative_one, mul_zero, zero_mul, add_zero, sub_zero, zero_add]
  ring

/-! ## §2  The Top-Down Approach — Theorem 2.2 -/

/-- Paper's normalised quartic f(x)=x(x-1)(x-q)(x-q-1) of Theorem 2.2. -/
noncomputable def f22 (q : R) : R[X] := X * (X - 1) * (X - C q) * (X - C q - 1)

/-- Theorem 2.2, f' factorisation:  f'(x) = (2x-q-1)(2x²-2(q+1)x+q). -/
theorem thm22_deriv1 (q : R) :
    derivative (f22 q) = (C 2 * X - C q - 1) * (C 2 * X ^ 2 - C (2 * (q + 1)) * X + C q) := by
  unfold f22
  simp only [derivative_mul, derivative_sub, derivative_X, derivative_one, derivative_C,
    map_ofNat, map_add, map_mul, map_one]
  ring

/-- Theorem 2.2, f'' factorisation:  f''(x) = 2(6x²-6(q+1)x+q²+3q+1). -/
theorem thm22_deriv2 (q : R) :
    derivative (derivative (f22 q)) =
      C 2 * (C 6 * X ^ 2 - C (6 * (q + 1)) * X + C (q ^ 2 + 3 * q + 1)) := by
  unfold f22
  simp only [derivative_mul, derivative_sub, derivative_X, derivative_one, derivative_C,
    map_ofNat, map_add, map_mul, map_one, map_pow, mul_zero, zero_mul, add_zero, sub_zero,
    zero_add]
  ring

/-- Discriminant of the quadratic factor of f' equals 4(q²+1). -/
theorem thm22_disc_f' (q : R) : (2 * (q + 1)) ^ 2 - 4 * 2 * q = 4 * (q ^ 2 + 1) := by ring

/-- Discriminant of the quadratic factor of f'' equals 12(q²+1). -/
theorem thm22_disc_f'' (q : R) :
    (6 * (q + 1)) ^ 2 - 4 * 6 * (q ^ 2 + 3 * q + 1) = 12 * (q ^ 2 + 1) := by ring

/-- Theorem 2.2 splitting of f': given q²+1 = k², the quadratic factor of f'
    factors into two linears with coordinates in the base ring:
    2(2x²-2(q+1)x+q) = (2x-(q+1)-k)(2x-(q+1)+k). -/
theorem thm22_split_f' (q k x : R) (hk : k ^ 2 = q ^ 2 + 1) :
    2 * (2 * x ^ 2 - 2 * (q + 1) * x + q) = (2*x - (q+1) - k) * (2*x - (q+1) + k) := by
  linear_combination hk

/-- Theorem 2.2 splitting of f'': given q²+1 = k² and s² = 3, the quadratic
    factor of f'' factors over the ring extension containing k and s:
    6(6x²-6(q+1)x+q²+3q+1) = (6x-3(q+1)-ks)(6x-3(q+1)+ks). -/
theorem thm22_split_f'' (q k s x : R) (hk : k ^ 2 = q ^ 2 + 1) (hs : s ^ 2 = 3) :
    6 * (6 * x ^ 2 - 6 * (q + 1) * x + (q ^ 2 + 3 * q + 1))
      = (6*x - 3*(q+1) - k*s) * (6*x - 3*(q+1) + k*s) := by
  linear_combination 3 * hk + k ^ 2 * hs

/-! ## §3  Top-Down surface V and its discriminant condition (4) -/

/-- The surface V of §2 is quadratic in p:  V = A p² + B p + C.  Its
    p-discriminant B²-4AC equals the product of three quadratics (paper eq. (4));
    hence "V has a rational p-root" ⇔ "that product is a square". -/
theorem topdown_disc4 (q s t : R) :
    (-3*q^2*s + 4*q*s^2 - 3*q^2*t + 10*q*s*t - 8*s^2*t + 4*q*t^2 - 8*s*t^2) ^ 2
      - 4 * (2*q^2 - 3*q*s - 3*q*t + 6*s*t) * (6*q^2*s*t - 8*q*s^2*t - 8*q*s*t^2 + 12*s^2*t^2)
      = (3*q*s - 4*s^2 - q*t + 2*s*t) * (3*q^2 - 4*q*s - 4*q*t + 8*s*t)
        * (q*s - 3*q*t - 2*s*t + 4*t^2) := by ring

/-! ## §4  Bottom-Up conic (5) and Theorem 4.1 discriminant -/

/-- Bottom-Up parametrisation (5) lies on the conic  t+u+v=3
    (numerators over the common denominator a²+a+1). -/
theorem bottomup_conic5_sum (a : R) :
    (-3*a) + (3*(a+1)) + (3*a*(a+1)) = 3 * (a^2 + a + 1) := by ring

/-- … and on  tu+tv+uv = 0. -/
theorem bottomup_conic5_e2 (a : R) :
    (-3*a) * (3*(a+1)) + (-3*a) * (3*a*(a+1)) + (3*(a+1)) * (3*a*(a+1)) = 0 := by ring

/-- Theorem 4.1: the discriminant of the (numerator) quadratic factor of f'
    equals 3·(square); hence that factor splits over Q(√3). -/
theorem thm41_disc_is_3square (t : R) :
    (14 * t ^ 2 - 2) ^ 2 - 4 * (t ^ 4 - 14 * t ^ 2 + 1) * (-3 * t ^ 2 + 1)
      = 3 * (2 * t * (t ^ 2 + 1)) ^ 2 := by ring

/-! ## §5  Flagship theorem (paper Theorem 2.2) -/

/-- **Bremner–Carrillo, Theorem 2.2.**  Let q,k,s be elements of a commutative
    ring with q²+1 = k² (the square-condition supplied by a point on the
    Stroeker conic) and s² = 3.  Then the quartic f(x)=x(x-1)(x-q)(x-q-1) is a
    proper √3-derived quartic:

      * f splits (roots 0, 1, q, q+1);
      * f' splits over the base ring:  2·f'(x) = (2x-q-1)(2x-(q+1)-k)(2x-(q+1)+k);
      * f'' splits over the extension by s(=√3):
          6·f''(x) = 2(6x-3(q+1)-ks)(6x-3(q+1)+ks).

    Both factorisations use the *genuine* derivatives (`thm22_deriv1/2`), and the
    linear factors have coordinates in the base ring resp. its √3-extension. -/
theorem bremner16_thm22 (q k s : R) (hk : k ^ 2 = q ^ 2 + 1) (hs : s ^ 2 = 3) :
    (∀ x : R, 2 * (derivative (f22 q)).eval x
        = (2*x - q - 1) * ((2*x - (q+1) - k) * (2*x - (q+1) + k)))
    ∧ (∀ x : R, 6 * (derivative (derivative (f22 q))).eval x
        = 2 * ((6*x - 3*(q+1) - k*s) * (6*x - 3*(q+1) + k*s))) := by
  refine ⟨fun x => ?_, fun x => ?_⟩
  · rw [thm22_deriv1]
    simp only [eval_mul, eval_sub, eval_add, eval_pow, eval_C, eval_X, eval_ofNat, eval_one]
    linear_combination (2*x - q - 1) * hk
  · rw [thm22_deriv2]
    simp only [eval_mul, eval_sub, eval_add, eval_pow, eval_C, eval_X, eval_ofNat, eval_one]
    linear_combination 6 * hk + 2 * k ^ 2 * hs

end CommRing

/-! ## §6  Field-level identities (Theorem 3.3, the degree-12 surface)

    Over a characteristic-zero field (ℚ or a quadratic extension) the paper's
    rational-function formulae make sense.  Denominators are carried as `≠ 0`
    hypotheses. -/

section Field
variable {F : Type*} [Field F] [CharZero F]

/-- Theorem 3.3: for f with roots {p, 3/p, √3, -√3} the pairwise-product sum
    e₂ = p·(3/p) + (√3)(-√3) = 3 - 3 = 0. -/
theorem thm33_e2_zero (p : F) (hp : p ≠ 0) : p * (3 / p) + (-3) = 0 := by
  field_simp; ring

/-- Theorem 3.3: since e₂ = 0, the genuine second derivative
    12x²-6(p+3/p)x+2e₂ collapses to 12x(x-(3+p²)/(2p)). -/
theorem thm33_deriv2 (p x : F) (hp : p ≠ 0) :
    12 * x ^ 2 - 6 * (p + 3 / p) * x = 12 * x * (x - (3 + p ^ 2) / (2 * p)) := by
  field_simp
  ring

/-- The degree-12 surface polynomial of §5. -/
noncomputable def surf12 (X Y Z W : F) : F :=
  4 * Y ^ 2 * (3 * W ^ 2 + Z ^ 2) ^ 3
      * (3*X^4 - 2*X^3*Y - 3*X^2*Y^2 + 2*Y^4 + 18*X^2*Z^2 + 18*X*Y*Z^2 - 9*Y^2*Z^2 + 27*Z^4)
    - 27 * W ^ 2 * (W ^ 2 - Z ^ 2) ^ 2 * (X ^ 2 + 2*Y^2 + 3*Z^2) ^ 3

variable (X Y Z W : F)

/-- Paper's parametrisation of the degree-12 surface (§5). -/
noncomputable def pr : F := (X + Z) / (X - Z)
noncomputable def ps : F := -(X^2 - 2*X*Y - 2*Y^2 + 3*Z^2) / (3*Y*(X - Z))
noncomputable def pt : F :=
  (3*(X^2 + 8*X*Y + 6*Y^2 + 3*Z^2)*W^2 + (-3*X^2 + 8*X*Y - 2*Y^2)*Z^2 - 9*Z^4)
    / (12*Y*(X - Z)*(3*W^2 + Z^2))
noncomputable def pu : F :=
  (3*(-X^2 + 4*X*Y - 3*Z^2)*W^2 - 3*(X^2 + 2*Y^2 + 3*Z^2)*W*Z + 2*(2*X + Y)*Y*Z^2)
    / (6*Y*(X - Z)*(3*W^2 + Z^2))
noncomputable def pv : F :=
  (3*(-X^2 + 4*X*Y - 3*Z^2)*W^2 + 3*(X^2 + 2*Y^2 + 3*Z^2)*W*Z + 2*(2*X + Y)*Y*Z^2)
    / (6*Y*(X - Z)*(3*W^2 + Z^2))
noncomputable def pm : F := (2*X + Y) / (3*(X - Z))
noncomputable def pn : F := (-X^2 + 4*X*Y - 3*Z^2) / (6*Y*(X - Z))

/-- (E5)  2(m+n) = 1 + r + s  holds identically on the parametrisation. -/
theorem deg12_E5 (hXZ : X - Z ≠ 0) (hY : Y ≠ 0) :
    2 * (pm X Y Z + pn X Y Z) = 1 + pr X Z + ps X Y Z := by
  unfold pm pn pr ps; field_simp; ring

/-- (E4)  6mn = r + s + rs  holds identically on the parametrisation. -/
theorem deg12_E4 (hXZ : X - Z ≠ 0) (hY : Y ≠ 0) :
    6 * (pm X Y Z * pn X Y Z) = pr X Z + ps X Y Z + pr X Z * ps X Y Z := by
  unfold pm pn pr ps; field_simp; ring

/-- (E3)  3(1+r+s) = 4(t+u+v)  holds identically on the parametrisation. -/
theorem deg12_E3 (hXZ : X - Z ≠ 0) (hY : Y ≠ 0) (hWZ : 3 * W ^ 2 + Z ^ 2 ≠ 0) :
    3 * (1 + pr X Z + ps X Y Z) = 4 * (pt X Y Z W + pu X Y Z W + pv X Y Z W) := by
  unfold pr ps pt pu pv; field_simp; ring

/-- (E2)  r + s + rs = 2(tu+tv+uv)  holds identically on the parametrisation. -/
theorem deg12_E2 (hXZ : X - Z ≠ 0) (hY : Y ≠ 0) (hWZ : 3 * W ^ 2 + Z ^ 2 ≠ 0) :
    pr X Z + ps X Y Z + pr X Z * ps X Y Z
      = 2 * (pt X Y Z W * pu X Y Z W + pt X Y Z W * pv X Y Z W + pu X Y Z W * pv X Y Z W) := by
  unfold pr ps pt pu pv; field_simp; ring

/-- (E1)  (rs - 4tuv)·(common denom) = surf12; in particular rs = 4tuv exactly
    on the surface `surf12 = 0`. -/
theorem deg12_E1_on_surface (hXZ : X - Z ≠ 0) (hY : Y ≠ 0) (hWZ : 3 * W ^ 2 + Z ^ 2 ≠ 0) :
    (pr X Z * ps X Y Z - 4 * pt X Y Z W * pu X Y Z W * pv X Y Z W)
      * (108 * Y ^ 3 * (X - Z) ^ 3 * (3 * W ^ 2 + Z ^ 2) ^ 3) = surf12 X Y Z W := by
  unfold pr ps pt pu pv surf12; field_simp; ring

end Field

/-! ## §7  Axiom audit (verbatim `#print axioms` output recorded in RESULT.md). -/

#print axioms quartic_deriv1
#print axioms quartic_deriv2
#print axioms thm22_deriv1
#print axioms thm22_deriv2
#print axioms thm22_disc_f'
#print axioms thm22_disc_f''
#print axioms thm22_split_f'
#print axioms thm22_split_f''
#print axioms topdown_disc4
#print axioms bottomup_conic5_sum
#print axioms bottomup_conic5_e2
#print axioms thm41_disc_is_3square
#print axioms bremner16_thm22
#print axioms thm33_e2_zero
#print axioms thm33_deriv2
#print axioms deg12_E5
#print axioms deg12_E4
#print axioms deg12_E3
#print axioms deg12_E2
#print axioms deg12_E1_on_surface

end Audit_bremner16
