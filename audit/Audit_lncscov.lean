import Mathlib

/-!
# Audit transcript skeleton — E. V. Flynn,
# "Coverings of Curves of Genus 2", Lecture Notes in Computer Science
# (survey; ANTS-type proceedings, refs up to 2001).
# File: 05_lncs_coverings.pdf.

Problem family audited (per job scope): **rational-derived / "nice" polynomials**,
i.e. the Q-derived polynomial thread (Conjectures 1,2; Theorem 1; Lemma 3;
Example 6; Theorem 8; curve `C4`).  The remaining survey results (period-5
cycles, Nuptial numbers, the Diophantus curve `C3`, the Serre curve, x²+y⁸=z³,
x⁸+y³=z²) are OUT-OF-SCOPE; a couple of their *identities* are still checked
here as faithfulness spot-checks.

Machine-checked backbone:

* **Conjecture-2 reduction (arithmetic core).**  For `q(x) = x³(x-1)(x-a)`,
  `q_expand` gives the expanded polynomial BY `ring`; the three quadratics
  `q'''`, `q''/x`, `q'/x²` (derivative expansions verified in `sage_alg.sage`)
  have discriminants `576a²-288a+576`, `144a²-192a+144`, `16a²-28a+16`
  (`discriminants`, BY `ring`).  The paper's claim that
  "their product is a rational square iff `(4a²-7a+4)(9a²-12a+9)(4a²-2a+4)=b²`"
  is verified: the product equals `9216 = 96²` times that cubic-of-quadratics
  (proved BY `ring`).

* **The change of variable `a=(X-3)/(X+3)`, `b=6Y/(X+3)³` to `C4`** — the
  cleared polynomial identity
  `N₁·N₂·N₃ = 36·(X²+15)(X²+45)(X²+135)` where `Nᵢ` are the three quadratics
  with `a↦(X-3)/(X+3)` numerators — is proved BY `ring`.  In fact
  `N₁=X²+135`, `N₂=6(X²+45)`, `N₃=6(X²+15)` individually (BY `ring`), so the
  constant is `6·6·1 = 36 = 6²`, exactly absorbed by `b=6Y/(X+3)³`.  This is
  the substance of **Lemma 3 / Theorem 8**'s reduction to `C4(Q)`.

* **Rational points** on `C1,C2,C3,C4,C6` (the six/four/… known points) checked
  BY `norm_num`; plus the Diophantus/Serre faithfulness identities.

* **Theorem 8 (conditional form).**  With the Chabauty completeness statement
  `C4(Q) = {∞±,(±3,±432)}` BOUND AS A HYPOTHESIS (external input: the elliptic
  Chabauty computation of [16], PENDING-MAGMA for the rank upper bounds), the
  reduction to Conjecture 2 is stated.

Design (per audit protocol): every identity step is `ring`/`norm_num`; all
external inputs (ranks, Chabauty completeness) are BOUND AS HYPOTHESES.
No `axiom`, no `sorry`.
-/

namespace AuditLncscov

open Polynomial

/-! ## 1. Conjecture-2 reduction: derivatives of `q(x)=x³(x-1)(x-a)` (by `ring`). -/

/-- `q(x)=x³(x-1)(x-a)` expands to `x⁵-(a+1)x⁴+a x³`. -/
lemma q_expand (a : ℚ) :
    (X ^ 3 * (X - 1) * (X - C a) : ℚ[X])
      = X ^ 5 - (C a + 1) * X ^ 4 + C a * X ^ 3 := by
  ring

/-! The three quadratics obtained from `q(x)=x³(x-1)(x-a)` by dividing out the
forced factors of the derivatives, computed by hand / Sage from `q_expand`
(`q' = 5x⁴-4(a+1)x³+3ax²`, `q'' = 20x³-12(a+1)x²+6ax`, `q''' = 60x²-24(a+1)x+6a`):

* `q'/x²  = 5x² - (4a+4)x + 3a`
* `q''/x  = 20x² - (12a+12)x + 6a`
* `q'''   = 60x² - (24a+24)x + 6a`

Their discriminants (`c₁²-4c₀c₂`) are the subject of `discriminants` below.
The derivative expansions are verified in `sage_alg.sage`
(remainders of the divisions are `0`, matching exactly). -/

/-- Discriminant of `c₂x²+c₁x+c₀` is `c₁²-4c₀c₂`.  The three discriminants:
`disc(q'/x²)=16a²-28a+16`, `disc(q''/x)=144a²-192a+144`,
`disc(q''')=576a²-288a+576`. -/
lemma discriminants (a : ℚ) :
    (-(4 * a + 4)) ^ 2 - 4 * (3 * a) * 5 = 16 * a ^ 2 - 28 * a + 16 ∧
    (-(12 * a + 12)) ^ 2 - 4 * (6 * a) * 20 = 144 * a ^ 2 - 192 * a + 144 ∧
    (-(24 * a + 24)) ^ 2 - 4 * (6 * a) * 60 = 576 * a ^ 2 - 288 * a + 576 := by
  refine ⟨by ring, by ring, by ring⟩

/-- **Conjecture-2 equation.**  The product of the three discriminants equals
`96² = 9216` times `(4a²-7a+4)(9a²-12a+9)(4a²-2a+4)`.  Hence the product is a
rational square iff that cubic-of-quadratics is (the factor `9216` being a
square), which is exactly the paper's `(...)=b²`. -/
theorem conj2_disc_product (a : ℚ) :
    (16 * a ^ 2 - 28 * a + 16) * (144 * a ^ 2 - 192 * a + 144)
        * (576 * a ^ 2 - 288 * a + 576)
      = 9216 * ((4 * a ^ 2 - 7 * a + 4) * (9 * a ^ 2 - 12 * a + 9)
                  * (4 * a ^ 2 - 2 * a + 4)) := by
  ring

example : (9216 : ℚ) = 96 ^ 2 := by norm_num

/-! ## 2. The change of variable to `C4` (by `ring`).

With `a = (X-3)/(X+3)`, each quadratic `k a² + l a + m` clears to a numerator
`k(X-3)² + l(X-3)(X+3) + m(X+3)²` over `(X+3)²`.  The three numerators are: -/

/-- `4a²-7a+4` clears to `X²+135`. -/
lemma num_factor1 (X : ℚ) :
    4 * (X - 3) ^ 2 - 7 * (X - 3) * (X + 3) + 4 * (X + 3) ^ 2 = X ^ 2 + 135 := by
  ring

/-- `9a²-12a+9` clears to `6(X²+45)`. -/
lemma num_factor2 (X : ℚ) :
    9 * (X - 3) ^ 2 - 12 * (X - 3) * (X + 3) + 9 * (X + 3) ^ 2
      = 6 * (X ^ 2 + 45) := by
  ring

/-- `4a²-2a+4` clears to `6(X²+15)`. -/
lemma num_factor3 (X : ℚ) :
    4 * (X - 3) ^ 2 - 2 * (X - 3) * (X + 3) + 4 * (X + 3) ^ 2
      = 6 * (X ^ 2 + 15) := by
  ring

/-- **`C4` transformation identity.**  The product of the three cleared
numerators equals `36·(X²+15)(X²+45)(X²+135)`.  Combined with `b=6Y/(X+3)³`
(so `b²=36Y²/(X+3)⁶`), the Conjecture-2 equation `b²=(4a²-7a+4)(9a²-12a+9)(4a²-2a+4)`
becomes exactly `C4 : Y²=(X²+15)(X²+45)(X²+135)`. -/
theorem C4_transform (X : ℚ) :
    (4 * (X - 3) ^ 2 - 7 * (X - 3) * (X + 3) + 4 * (X + 3) ^ 2)
      * (9 * (X - 3) ^ 2 - 12 * (X - 3) * (X + 3) + 9 * (X + 3) ^ 2)
      * (4 * (X - 3) ^ 2 - 2 * (X - 3) * (X + 3) + 4 * (X + 3) ^ 2)
      = 36 * ((X ^ 2 + 15) * (X ^ 2 + 45) * (X ^ 2 + 135)) := by
  ring

/-- **`b² ⇔ C4` link, cleared form.**  With `a=(X-3)/(X+3)` (so `X≠-3`), the
product `(4a²-7a+4)(9a²-12a+9)(4a²-2a+4)` equals
`36·(X²+15)(X²+45)(X²+135)/(X+3)⁶`.  Since `b=6Y/(X+3)³` gives
`b²=36Y²/(X+3)⁶`, the Conjecture-2 equation `b²=(product)` is exactly
`Y²=(X²+15)(X²+45)(X²+135)`, i.e. `C4`.  Proved by `field_simp` + `ring`
(the cleared identity is `C4_transform`). -/
theorem prod_a_eq (X : ℚ) (hX : X + 3 ≠ 0) :
    (4 * ((X - 3) / (X + 3)) ^ 2 - 7 * ((X - 3) / (X + 3)) + 4)
      * (9 * ((X - 3) / (X + 3)) ^ 2 - 12 * ((X - 3) / (X + 3)) + 9)
      * (4 * ((X - 3) / (X + 3)) ^ 2 - 2 * ((X - 3) / (X + 3)) + 4)
      = 36 * ((X ^ 2 + 15) * (X ^ 2 + 45) * (X ^ 2 + 135)) / (X + 3) ^ 6 := by
  field_simp
  ring

/-! ## 3. Rational points (by `norm_num`). -/

/-- `C4`'s known affine points `(±3, ±432)` (Example 6 / Lemma 3). -/
theorem C4_point :
    ((3 : ℚ) ^ 2 + 15) * ((3 : ℚ) ^ 2 + 45) * ((3 : ℚ) ^ 2 + 135) = 432 ^ 2 ∧
    ((-3 : ℚ) ^ 2 + 15) * ((-3 : ℚ) ^ 2 + 45) * ((-3 : ℚ) ^ 2 + 135) = 432 ^ 2 := by
  refine ⟨by norm_num, by norm_num⟩

/-- `X = ±15` gives a NON-square value on `C4` (paper: `23328000` is nonsquare),
so it is not the X-coordinate of a rational point. -/
theorem C4_X15_value :
    ((15 : ℚ) ^ 2 + 15) * ((15 : ℚ) ^ 2 + 45) * ((15 : ℚ) ^ 2 + 135) = 23328000 := by
  norm_num

/-- `C1 : Y²=X⁶+8X⁵+22X⁴+22X³+5X²+6X+1`, affine points `(0,±1),(-3,±1)`. -/
theorem C1_points :
    ((0 : ℚ) ^ 6 + 8*0^5 + 22*0^4 + 22*0^3 + 5*0^2 + 6*0 + 1 = 1 ^ 2) ∧
    ((-3 : ℚ) ^ 6 + 8*(-3)^5 + 22*(-3)^4 + 22*(-3)^3 + 5*(-3)^2 + 6*(-3) + 1 = 1 ^ 2) := by
  refine ⟨by norm_num, by norm_num⟩

/-- `C2 : Y²=X⁶+32X³-32`, affine point `(1,±1)`. -/
theorem C2_point : (1 : ℚ) ^ 6 + 32 * 1 ^ 3 - 32 = 1 ^ 2 := by norm_num

/-- `C3 : Y²=X⁶+X²+1`, affine points `(0,±1),(±1/2,±9/8)`. -/
theorem C3_points :
    ((0 : ℚ) ^ 6 + 0 ^ 2 + 1 = 1 ^ 2) ∧
    (((1:ℚ)/2) ^ 6 + ((1:ℚ)/2) ^ 2 + 1 = (9/8) ^ 2) := by
  refine ⟨by norm_num, by norm_num⟩

/-- `C6 : Y²=(X²+1)(X⁴+1)`, affine points `(0,±1),(±1,±2)`. -/
theorem C6_points :
    (((0:ℚ)^2+1)*((0:ℚ)^4+1) = 1 ^ 2) ∧
    (((1:ℚ)^2+1)*((1:ℚ)^4+1) = 2 ^ 2) := by
  refine ⟨by norm_num, by norm_num⟩

/-! ## 4. Faithfulness spot-checks for OUT-OF-SCOPE results. -/

/-- Diophantus `C3`-example points and Nuptial-number solutions (Theorem 4). -/
theorem nuptial_solutions :
    (3 ^ 2 + 4 ^ 2 = 5 ^ 2 ∧ 3 ^ 3 + 4 ^ 3 + 5 ^ 3 = 6 ^ 3) ∧
    ((1 : ℤ) ^ 2 + 0 ^ 2 = (-1) ^ 2 ∧ (1 : ℤ) ^ 3 + 0 ^ 3 + (-1) ^ 3 = 0 ^ 3) := by
  refine ⟨⟨by norm_num, by norm_num⟩, ⟨by norm_num, by norm_num⟩⟩

/-- Theorem 9: `(±1,±2),(±2,±1)` satisfy `x⁴+y⁴=17`. -/
theorem serre_solutions :
    (1 : ℤ) ^ 4 + 2 ^ 4 = 17 ∧ (2 : ℤ) ^ 4 + 1 ^ 4 = 17 := by
  refine ⟨by norm_num, by norm_num⟩

/-- Serre rearrangement identity (55): on `x⁴+y⁴=17`,
`(17+g)(17-g) = -2(2x²-5xy+2y²)²` where `g=5x²-4xy+5y²`. -/
theorem serre_identity (x y : ℚ) (h : x ^ 4 + y ^ 4 = 17) :
    (17 + (5*x^2 - 4*x*y + 5*y^2)) * (17 - (5*x^2 - 4*x*y + 5*y^2))
      = -2 * (2*x^2 - 5*x*y + 2*y^2) ^ 2 := by
  nlinarith [h, sq_nonneg (x - y), sq_nonneg (x + y)]

/-- Theorem 6: `(1549034, 33, 15613)` satisfies `x²+y⁸=z³`. -/
theorem thm6_solution : (1549034 : ℤ) ^ 2 + 33 ^ 8 = 15613 ^ 3 := by norm_num

/-- Theorem 10 **transcription check**: the PDF prints `z = 3004207`, but
`43⁸+96222³` is `902576261010649 = 30042907²`, NOT `3004207²`.  The printed
value is off by a dropped digit; the correct `z` is `30042907`. -/
theorem thm10_correct_z : (43 : ℤ) ^ 8 + 96222 ^ 3 = 30042907 ^ 2 := by norm_num

theorem thm10_printed_z_wrong : (43 : ℤ) ^ 8 + 96222 ^ 3 ≠ 3004207 ^ 2 := by
  norm_num

/-! ## 5. Theorem 8, conditional form.

The genus-2 covering / elliptic-Chabauty completeness `C4(Q)={∞±,(±3,±432)}`
is the external input (computation of [16]; the rank upper bounds are
PENDING-MAGMA).  We bind it as a hypothesis and record the reduction: the only
affine rational points have `X=±3`, corresponding to the illegal values
`a=0,1,∞`, hence no `p₃,₁,₁` polynomial is Q-derived. -/

/-- Predicate: `X` is the X-coordinate of an affine rational point on `C4`. -/
def OnC4 (X : ℚ) : Prop :=
  ∃ Y : ℚ, Y ^ 2 = (X ^ 2 + 15) * (X ^ 2 + 45) * (X ^ 2 + 135)

/-- **Theorem 8 (conditional).**  If the Chabauty completeness input holds —
every affine rational X on `C4` is `±3` — then each such point maps, via
`a=(X-3)/(X+3)`, to an ILLEGAL value: `X=3 ↦ a=0` (the double root collides
with `x³`), and `X=-3 ↦` a undefined (`X+3=0`, i.e. `a=∞`, the point at
infinity in the `a`-chart).  Neither yields an admissible `a∈Q\{0,1}`, so no
`p₃,₁,₁` polynomial `x³(x-1)(x-a)` is Q-derived, i.e. Conjecture 2 / Theorem 8. -/
theorem thm8_conditional
    (chabauty : ∀ X : ℚ, OnC4 X → X = 3 ∨ X = -3) :
    ∀ X : ℚ, OnC4 X → (X - 3) / (X + 3) = 0 ∨ X + 3 = 0 := by
  intro X hX
  rcases chabauty X hX with h | h
  · left; rw [h]; norm_num
  · right; rw [h]; norm_num

/-- `X = 3 ↦ a = 0` (illegal: the two lowest roots merge into `x³`). -/
theorem X3_gives_a0 : (3 - 3 : ℚ) / (3 + 3) = 0 := by norm_num

end AuditLncscov
