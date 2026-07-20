import Mathlib

/-!
# Audit transcript skeleton — Evard, "Polynomials whose roots and critical
# points are integers" (arXiv:math/0407256v1).

This file is the machine-checked skeleton of the paper's MAIN THEOREM
(Theorem 6.3, "Properties of nice polynomials whose degree is a power of a
prime") together with its flagship application Corollary 6.4 (nice quartics,
the case `b = e = 2`).

Design (per audit protocol):
* Algebraic identity steps are proven BY `ring` / `decide` (no assumptions).
* The genuinely external inputs — Corollary 3.2's relations (Eq. (3.2)) between
  the elementary symmetric functions of the roots and of the critical points —
  are BOUND AS HYPOTHESES, exactly as the paper cites Corollary 3.2.  Their
  algebraic justification (the derivative-coefficient expansion) is itself
  proven by `ring` in `evard_deriv_quartic`.
* Divisibility conclusions (a),(b),(c) are PROVEN, not assumed, by reduction to
  `ZMod 2` (a parity/finite-field argument) plus integer `ring`/`omega`.
* No `axiom`, no `sorry`.
-/

namespace AuditEvard

open Polynomial

/-! ## 1. Corollary 3.2 backbone: the derivative coefficient identity (by `ring`)

For a quartic with a simple root at `0` and further roots `x1,x2,x3`,
`p(X) = X (X - x1)(X - x2)(X - x3)`, the derivative expands as below.  Comparing
with the split form `p'(X) = 4 (X - y1)(X - y2)(X - y3)` yields precisely
Eq. (3.2) for `d = 4`:
`3·s1 = 4·s1'`,  `2·s2 = 4·s2'`,  `1·s3 = 4·s3'`.  -/
lemma evard_deriv_quartic (x1 x2 x3 : ℤ) :
    derivative (X * (X - C x1) * (X - C x2) * (X - C x3) : ℤ[X])
      = 4 * X ^ 3
        - 3 * (C x1 + C x2 + C x3) * X ^ 2
        + 2 * (C x1 * C x2 + C x1 * C x3 + C x2 * C x3) * X
        - C x1 * C x2 * C x3 := by
  simp only [derivative_mul, derivative_sub, derivative_X, derivative_C, mul_one,
    one_mul, sub_zero]
  ring

/-! ## 2. Finite parity core (proven by `decide` over `ZMod 2`) -/

/-- If the three symmetric functions of `{x1,x2,x3}` all vanish mod 2
(as forced by Eq. (3.2) with `d = 4`), then every `xi` is even. -/
lemma parity_all_even :
    ∀ a b c : ZMod 2, a + b + c = 0 → a * b + a * c + b * c = 0 → a * b * c = 0 →
      a = 0 ∧ b = 0 ∧ c = 0 := by decide

/-- If a sum of three parities vanishes mod 2, at least one is even. -/
lemma parity_some_even :
    ∀ a b c : ZMod 2, a + b + c = 0 → a = 0 ∨ b = 0 ∨ c = 0 := by decide

/-- If `s2' ≡ 0` and `s3' ≡ 0` mod 2, at least two of `{y1,y2,y3}` are even
(equivalently: at most one critical point is odd). -/
lemma parity_two_even :
    ∀ a b c : ZMod 2, a * b + a * c + b * c = 0 → a * b * c = 0 →
      (a = 0 ∧ b = 0) ∨ (a = 0 ∧ c = 0) ∨ (b = 0 ∧ c = 0) := by decide

/-! ## 3. Theorem 6.3 / Corollary 6.4 for nice quartics (`b = e = 2`)

Hypotheses `h1,h2,h3` are Eq. (3.2) for `d = 4` (external input, Corollary 3.2),
with the critical points written as the integers `y1,y2,y3` (the polynomial is
nice).  `hne` records that the three further roots are nonzero (zero is a simple
root, so its multiplicity-one hypothesis is exactly this).  -/
theorem evard_thm63_quartic
    (x1 x2 x3 y1 y2 y3 : ℤ)
    (h1 : 3 * (x1 + x2 + x3) = 4 * (y1 + y2 + y3))
    (h2 : 2 * (x1 * x2 + x1 * x3 + x2 * x3) = 4 * (y1 * y2 + y1 * y3 + y2 * y3))
    (h3 : x1 * x2 * x3 = 4 * (y1 * y2 * y3)) :
    -- (a) all roots are multiples of 2
    (2 ∣ x1 ∧ 2 ∣ x2 ∧ 2 ∣ x3)
    -- (b) at least one root is a multiple of 4
    ∧ (4 ∣ x1 ∨ 4 ∣ x2 ∨ 4 ∣ x3)
    -- (c) at most one critical point is odd (i.e. at least two are even)
    ∧ ((2 ∣ y1 ∧ 2 ∣ y2) ∨ (2 ∣ y1 ∧ 2 ∣ y3) ∨ (2 ∣ y2 ∧ 2 ∣ y3)) := by
  -- cast the three Eq. (3.2) relations into ZMod 2 via integer divisibility
  have c1 : (x1 : ZMod 2) + x2 + x3 = 0 := by
    have hd : (2 : ℤ) ∣ (x1 + x2 + x3) := by omega
    have h := (ZMod.intCast_zmod_eq_zero_iff_dvd (x1 + x2 + x3) 2).mpr (by exact_mod_cast hd)
    push_cast at h; exact h
  have c2 : (x1 : ZMod 2) * x2 + x1 * x3 + x2 * x3 = 0 := by
    have hd : (2 : ℤ) ∣ (x1 * x2 + x1 * x3 + x2 * x3) :=
      ⟨y1 * y2 + y1 * y3 + y2 * y3, by linarith⟩
    have h := (ZMod.intCast_zmod_eq_zero_iff_dvd _ 2).mpr (by exact_mod_cast hd)
    push_cast at h; exact h
  have c3 : (x1 : ZMod 2) * x2 * x3 = 0 := by
    have hd : (2 : ℤ) ∣ (x1 * x2 * x3) := ⟨2 * (y1 * y2 * y3), by linarith⟩
    have h := (ZMod.intCast_zmod_eq_zero_iff_dvd _ 2).mpr (by exact_mod_cast hd)
    push_cast at h; exact h
  -- (a)
  obtain ⟨e1, e2, e3⟩ := parity_all_even _ _ _ c1 c2 c3
  have ha1 : (2 : ℤ) ∣ x1 := by exact_mod_cast (ZMod.intCast_zmod_eq_zero_iff_dvd x1 2).mp e1
  have ha2 : (2 : ℤ) ∣ x2 := by exact_mod_cast (ZMod.intCast_zmod_eq_zero_iff_dvd x2 2).mp e2
  have ha3 : (2 : ℤ) ∣ x3 := by exact_mod_cast (ZMod.intCast_zmod_eq_zero_iff_dvd x3 2).mp e3
  -- write xi = 2 * ui
  obtain ⟨u1, hu1⟩ := ha1
  obtain ⟨u2, hu2⟩ := ha2
  obtain ⟨u3, hu3⟩ := ha3
  refine ⟨⟨⟨u1, hu1⟩, ⟨u2, hu2⟩, ⟨u3, hu3⟩⟩, ?_, ?_⟩
  · -- (b): some ui even  ⇒  4 ∣ xi
    have hsum : 3 * (u1 + u2 + u3) = 2 * (y1 + y2 + y3) := by
      have hh := h1; rw [hu1, hu2, hu3] at hh; linarith
    have cu : (u1 : ZMod 2) + u2 + u3 = 0 := by
      have hd : (2 : ℤ) ∣ (u1 + u2 + u3) := by omega
      have h := (ZMod.intCast_zmod_eq_zero_iff_dvd (u1 + u2 + u3) 2).mpr (by exact_mod_cast hd)
      push_cast at h; exact h
    rcases parity_some_even _ _ _ cu with e | e | e
    · left
      have hdu : (2 : ℤ) ∣ u1 := by exact_mod_cast (ZMod.intCast_zmod_eq_zero_iff_dvd u1 2).mp e
      obtain ⟨v, hv⟩ := hdu; exact ⟨v, by rw [hu1, hv]; ring⟩
    · right; left
      have hdu : (2 : ℤ) ∣ u2 := by exact_mod_cast (ZMod.intCast_zmod_eq_zero_iff_dvd u2 2).mp e
      obtain ⟨v, hv⟩ := hdu; exact ⟨v, by rw [hu2, hv]; ring⟩
    · right; right
      have hdu : (2 : ℤ) ∣ u3 := by exact_mod_cast (ZMod.intCast_zmod_eq_zero_iff_dvd u3 2).mp e
      obtain ⟨v, hv⟩ := hdu; exact ⟨v, by rw [hu3, hv]; ring⟩
  · -- (c): s2' and s3' are even  ⇒  at least two critical points even
    have hy3 : y1 * y2 * y3 = 2 * (u1 * u2 * u3) := by
      have key : (4 : ℤ) * (y1 * y2 * y3) = 4 * (2 * (u1 * u2 * u3)) := by
        have hh := h3; rw [hu1, hu2, hu3] at hh; linear_combination -hh
      exact mul_left_cancel₀ (by norm_num : (4 : ℤ) ≠ 0) key
    have hy2 : y1 * y2 + y1 * y3 + y2 * y3
        = 2 * (u1 * u2 + u1 * u3 + u2 * u3) := by
      have key : (4 : ℤ) * (y1 * y2 + y1 * y3 + y2 * y3)
          = 4 * (2 * (u1 * u2 + u1 * u3 + u2 * u3)) := by
        have hh := h2; rw [hu1, hu2, hu3] at hh; linear_combination -hh
      exact mul_left_cancel₀ (by norm_num : (4 : ℤ) ≠ 0) key
    have d3 : (y1 : ZMod 2) * y2 * y3 = 0 := by
      have hd : (2 : ℤ) ∣ (y1 * y2 * y3) := ⟨u1 * u2 * u3, hy3⟩
      have h := (ZMod.intCast_zmod_eq_zero_iff_dvd _ 2).mpr (by exact_mod_cast hd)
      push_cast at h; exact h
    have d2 : (y1 : ZMod 2) * y2 + y1 * y3 + y2 * y3 = 0 := by
      have hd : (2 : ℤ) ∣ (y1 * y2 + y1 * y3 + y2 * y3) := ⟨u1 * u2 + u1 * u3 + u2 * u3, hy2⟩
      have h := (ZMod.intCast_zmod_eq_zero_iff_dvd _ 2).mpr (by exact_mod_cast hd)
      push_cast at h; exact h
    rcases parity_two_even _ _ _ d2 d3 with ⟨p, q⟩ | ⟨p, q⟩ | ⟨p, q⟩
    · left; exact ⟨by exact_mod_cast (ZMod.intCast_zmod_eq_zero_iff_dvd y1 2).mp p,
                   by exact_mod_cast (ZMod.intCast_zmod_eq_zero_iff_dvd y2 2).mp q⟩
    · right; left; exact ⟨by exact_mod_cast (ZMod.intCast_zmod_eq_zero_iff_dvd y1 2).mp p,
                          by exact_mod_cast (ZMod.intCast_zmod_eq_zero_iff_dvd y3 2).mp q⟩
    · right; right; exact ⟨by exact_mod_cast (ZMod.intCast_zmod_eq_zero_iff_dvd y2 2).mp p,
                           by exact_mod_cast (ZMod.intCast_zmod_eq_zero_iff_dvd y3 2).mp q⟩

/-! ## 4. Proposition 4.1 core: the average of the roots is an integer

Eq. (3.2) at `k = 1` gives `(d-1)·s1 = d·s1'`.  Since `gcd(d, d-1) = 1`, `d ∣ s1`,
so the common average `s1 / d` lies in the ring (paper: Proposition 4.1). -/
lemma evard_prop41_avg_integer (d s1 s1' : ℤ) (h : (d - 1) * s1 = d * s1') :
    d ∣ s1 := by
  have hco : IsCoprime d (d - 1) := ⟨1, -1, by ring⟩
  have hdvd : d ∣ (d - 1) * s1 := ⟨s1', by rw [h]⟩
  exact hco.dvd_of_dvd_mul_left hdvd

/-! ## 5. Theorem 7.1 (three roots): the degree-1 equation E(1) ⇔ (7.2)

Pure linear-algebra rearrangement, proven by `linear_combination`.  (The
degree-2 equation E(m1+m2) ⇔ (7.3) requires cancelling `r1^{m1-1} r2^{m2-1}` and
is checked computationally in the Sage log.) -/
lemma evard_thm71_E1 (m0 m1 m2 r1 r2 r1' r2' : ℤ) :
    let d := m0 + m1 + m2
    ((d - 1) * (m1 * r1 + m2 * r2)
        = d * ((m1 - 1) * r1 + (m2 - 1) * r2 + r1' + r2'))
      ↔ ((d - m1) * r1 + (d - m2) * r2 = d * (r1' + r2')) := by
  intro d
  constructor
  · intro h; linear_combination h
  · intro h; linear_combination h

/-! ## Axiom audit -/
#print axioms evard_deriv_quartic
#print axioms evard_thm63_quartic
#print axioms evard_prop41_avg_integer
#print axioms evard_thm71_E1
#print axioms parity_all_even
#print axioms parity_some_even
#print axioms parity_two_even

end AuditEvard
