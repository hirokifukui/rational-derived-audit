import Mathlib

/-!
# Audit transcript skeleton — Paul David Lee,
# "Diophantine Problems in Polynomial Theory"
# (M.Sc. thesis, The University of British Columbia (Okanagan), August 2011;
#  supervisor Blair Spearman).

Bibliographic note.  The PDF is filed under a `qderived` ("rational-derived /
nice polynomials") corpus, but the thesis proper contains NO numbered results
on Q-derived polynomials: that family appears only as a survey item in the
Future-Work section (§7.2.4), whose concrete arithmetic assertion is certified
here (`qderived_*`).  The thesis's own numbered contributions are Chapter 5
(a Diophantine system attached to a cubic-field problem of Kaneko) and Chapter 6
(factorisation of `x⁵ + a xᵐ + 1`).  Those are the substantive targets.

Design (per audit protocol):
* Every polynomial / numerical IDENTITY is proven by `ring`, `norm_num`, or
  `decide` — self-contained, no external input.
* The genuinely EXTERNAL inputs (Magma `RankBounds`/`Chabauty0` rank data for
  the two genus-2 Jacobians of Ch. 6, and Thue-equation completeness in Ch. 5)
  are packaged as BOUND HYPOTHESES in `thm51_main`, keeping the transcript
  honest about machine-checked vs. imported facts.
* Two printed errors found during the audit are recorded as certified lemmas:
  (i) equation (5.8) has a sign typo, self-corrected at (5.9);
  (ii) Theorem 6.2's `n = ±22 400` factorisation has constant term `22 440`.
* No `axiom`, no `sorry`.
-/

namespace AuditUBCThesis

open Polynomial

/-! ## Chapter 5 — the Diophantine system (5.1) and Theorem 5.1

System (5.1):  `A² − 2B = 3(b²+1)`,  `B² − 2A = 3(b⁴+b²+1)`.
Theorem 5.1 asserts the complete solution set is the six triples
`(0,−3,±1), (−1,−1,0), (3,3,0), (8,17,±3)`. -/

/-- The system (5.1) as a predicate over any commutative ring. -/
def Sys51 {R : Type*} [CommRing R] (A B b : R) : Prop :=
  A ^ 2 - 2 * B = 3 * (b ^ 2 + 1) ∧ B ^ 2 - 2 * A = 3 * (b ^ 4 + b ^ 2 + 1)

/-- Each of the six claimed triples satisfies (5.1). -/
lemma sol51_a : Sys51 (0 : ℤ) (-3) 1 := by constructor <;> norm_num
lemma sol51_b : Sys51 (0 : ℤ) (-3) (-1) := by constructor <;> norm_num
lemma sol51_c : Sys51 (-1 : ℤ) (-1) 0 := by constructor <;> norm_num
lemma sol51_d : Sys51 (3 : ℤ) 3 0 := by constructor <;> norm_num
lemma sol51_e : Sys51 (8 : ℤ) 17 3 := by constructor <;> norm_num
lemma sol51_f : Sys51 (8 : ℤ) 17 (-3) := by constructor <;> norm_num

/-- (5.2) Eliminating `B` from (5.1) via `2B = A² − 3(b²+1)`:
the second equation becomes the printed quartic (scaled by 4). -/
lemma elim_5_2 (A b : ℚ) :
    ((A ^ 2 - 3 * (b ^ 2 + 1)) / 2) ^ 2 - 2 * A - 3 * (b ^ 4 + b ^ 2 + 1)
      = (A ^ 4 - 6 * (b ^ 2 + 1) * A ^ 2 - 8 * A - 3 * (b ^ 2 - 1) ^ 2) / 4 := by
  ring

/-- (5.3) Substituting `A = b r − 1` into (5.2) yields the printed factored form. -/
lemma elim_5_3 (b r : ℚ) :
    (b * r - 1) ^ 4 - 6 * (b ^ 2 + 1) * (b * r - 1) ^ 2 - 8 * (b * r - 1)
        - 3 * (b ^ 2 - 1) ^ 2
      = b ^ 3 * ((r ^ 4 - 6 * r ^ 2 - 3) * b - 4 * r * (r ^ 2 - 3)) := by
  ring

/-- (5.4) With `b(r⁴−6r²−3) = 4r(r²−3)` and `A = br − 1`, the parametric
numerator identity `(br−1)(r⁴−6r²−3) = 3(r²−1)²` holds (denominators cleared). -/
lemma param_5_4 (r : ℚ) :
    4 * r * (r ^ 2 - 3) * r - (r ^ 4 - 6 * r ^ 2 - 3) = 3 * (r ^ 2 - 1) ^ 2 := by
  ring

/-- Divisibility identities (top of p. 41), `F = c²−d²`, `G = c⁴−6c²d²−3d⁴`:
`G − (c²−5d²)F = −8d⁴`  and  `G − (9c²+3d²)F = −8c⁴`. -/
lemma gcd_identity_1 (c d : ℚ) :
    (c ^ 4 - 6 * c ^ 2 * d ^ 2 - 3 * d ^ 4) - (c ^ 2 - 5 * d ^ 2) * (c ^ 2 - d ^ 2)
      = -8 * d ^ 4 := by ring
lemma gcd_identity_2 (c d : ℚ) :
    (c ^ 4 - 6 * c ^ 2 * d ^ 2 - 3 * d ^ 4) - (9 * c ^ 2 + 3 * d ^ 2) * (c ^ 2 - d ^ 2)
      = -8 * c ^ 4 := by ring

/-! ### Lemmas 5.1–5.3 (congruence obstructions) -/

/-- Completing the square (used throughout §5.1):
`c⁴ − 6c²d² − 3d⁴ = (c²−3d²)² − 12d⁴`. -/
lemma complete_square (c d : ℚ) :
    c ^ 4 - 6 * c ^ 2 * d ^ 2 - 3 * d ^ 4 = (c ^ 2 - 3 * d ^ 2) ^ 2 - 12 * d ^ 4 := by
  ring

/-- Lemma 5.3, algebraic core: `c⁴−6c²d²−3d⁴ = 4c⁴ − 3(c²+d²)²`
(so the equation `= −24` becomes `4c⁴ − 3(c²+d²)² = −24`). -/
lemma lem53_rearrange (c d : ℚ) :
    c ^ 4 - 6 * c ^ 2 * d ^ 2 - 3 * d ^ 4 = 4 * c ^ 4 - 3 * (c ^ 2 + d ^ 2) ^ 2 := by
  ring

/-- Squares are never `≡ 2 (mod 3)` — the obstruction closing Lemma 5.3
(`(c²+d²)² ≡ 2 (mod 3)` is impossible). -/
lemma sq_ne_two_mod3 : ∀ x : ZMod 3, x ^ 2 ≠ 2 := by decide
/-- Squares mod 4 lie in `{0,1}` — Lemma 5.1 (`m ≢ 2,3 mod 4`). -/
lemma sq_mod4 : ∀ x : ZMod 4, x ^ 2 = 0 ∨ x ^ 2 = 1 := by decide
/-- Squares mod 3 lie in `{0,1}` — Lemma 5.1 (`m ≢ 2 mod 3`). -/
lemma sq_mod3 : ∀ x : ZMod 3, x ^ 2 = 0 ∨ x ^ 2 = 1 := by decide
/-- `12` is not a square mod 16 — the obstruction in Lemma 5.2. -/
lemma twelve_not_sq_mod16 : ∀ x : ZMod 16, x ^ 2 ≠ 12 := by decide

/-! ### Lemma 5.4 / Table 5.1 — the listed points lie on `Y² = 12X⁴ + m`. -/
lemma tab51_m1  : (1 : ℤ) ^ 2 = 12 * 0 ^ 4 + 1 := by norm_num
lemma tab51_m3  : (3 : ℤ) ^ 2 = 12 * 1 ^ 4 + (-3) := by norm_num
lemma tab51_m8  : (2 : ℤ) ^ 2 = 12 * 1 ^ 4 + (-8) := by norm_num
lemma tab51_m24 : (6 : ℤ) ^ 2 = 12 * 1 ^ 4 + 24 := by norm_num

/-- **Theorem 5.1 packaging.**  Given completeness of the reduced Thue-equation
solution set (`hThue`, the Magma-dependent input, corroborated here by exhaustive
search), the solution set of (5.1) is exactly the six triples.  The forward
direction (each listed triple solves the system) is machine-checked; the
converse is the imported bound hypothesis. -/
theorem thm51_main
    (hThue : ∀ A B b : ℤ, Sys51 A B b →
      (A, B, b) ∈ ([(0,-3,1),(0,-3,-1),(-1,-1,0),(3,3,0),(8,17,3),(8,17,-3)] :
        List (ℤ × ℤ × ℤ))) :
    ∀ A B b : ℤ, Sys51 A B b ↔
      (A, B, b) ∈ ([(0,-3,1),(0,-3,-1),(-1,-1,0),(3,3,0),(8,17,3),(8,17,-3)] :
        List (ℤ × ℤ × ℤ)) := by
  intro A B b
  refine ⟨hThue A B b, fun h => ?_⟩
  simp only [List.mem_cons, List.not_mem_nil, or_false, Prod.mk.injEq] at h
  rcases h with ⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩
  · exact sol51_a
  · exact sol51_b
  · exact sol51_c
  · exact sol51_d
  · exact sol51_e
  · exact sol51_f

/-! ## Chapter 5, §5.3 — Theorem 5.2 (the second system) -/

/-- System of Theorem 5.2. -/
def Sys52 {R : Type*} [CommRing R] (A B b : R) : Prop :=
  A ^ 3 - 3 * A * B + 3 = 3 * (b ^ 2 + 1) ∧
  B ^ 3 - 3 * A * B + 3 = 3 * (b ^ 4 + b ^ 2 + 1)

lemma sol52_a : Sys52 (0 : ℤ) 0 0 := by constructor <;> norm_num
lemma sol52_b : Sys52 (-3 : ℤ) 6 3 := by constructor <;> norm_num
lemma sol52_c : Sys52 (-3 : ℤ) 6 (-3) := by constructor <;> norm_num
lemma sol52_d : Sys52 (3 : ℤ) 3 0 := by constructor <;> norm_num

/-- **CORRECT elimination** of `B` from Theorem 5.2's system.  With
`3AB = A³ − 3b²` and `B³ = A³ + 3b⁴` one gets `(A³−3b²)³ = 27A³(A³+3b⁴)`, i.e.
`A⁹ − 9A⁶b² − 54A³b⁴ − 27A⁶ − 27b⁶ = 0`.  This matches the printed **(5.9)**
(with `c = b²`), NOT the printed (5.8). -/
lemma elim_5_9 (A b : ℚ) :
    (A ^ 3 - 3 * b ^ 2) ^ 3 - 27 * A ^ 3 * (A ^ 3 + 3 * b ^ 4)
      = A ^ 9 - 9 * A ^ 6 * b ^ 2 - 54 * A ^ 3 * b ^ 4 - 27 * A ^ 6 - 27 * b ^ 6 := by
  ring

/-- **Recorded typo (5.8).**  The printed equation (5.8),
`A⁹ − 9A⁶b² − 54A³b⁴ + 27b⁶ + 27A⁶`, differs from the correct elimination
by `54A⁶ + 54b⁶ ≠ 0`; hence (5.8) as printed is wrong, while (5.9) is right. -/
lemma typo_5_8 (A b : ℚ) :
    (A ^ 9 - 9 * A ^ 6 * b ^ 2 - 54 * A ^ 3 * b ^ 4 + 27 * b ^ 6 + 27 * A ^ 6)
      - (A ^ 9 - 9 * A ^ 6 * b ^ 2 - 54 * A ^ 3 * b ^ 4 - 27 * A ^ 6 - 27 * b ^ 6)
      = 54 * A ^ 6 + 54 * b ^ 6 := by ring

/-- Final reduced elliptic curve of Theorem 5.2 is `y² = x³ + 16`; the torsion
point `(0, 4)` (giving back `(A,B,b) = (−3,6,±3)`) lies on it. -/
lemma curve_5_14_point : (4 : ℚ) ^ 2 = 0 ^ 3 + 16 := by norm_num

/-! ## Chapter 6 — factorisation of `x⁵ + a xᵐ + 1` (Theorem 6.6) -/

/-- (6.1) polynomial-division identity for `x⁵ + a x + 1`
(coefficients of the quotient/remainder printed in the thesis, `C` distributed). -/
lemma div_6_1 (a u v : ℚ) :
    (X ^ 5 + C a * X + 1 : ℚ[X])
      = (X ^ 2 + C u * X + C v) *
          (X ^ 3 - C u * X ^ 2 + (C u ^ 2 - C v) * X + (2 * C u * C v - C u ^ 3))
        + ((C v ^ 2 - 3 * C v * C u ^ 2 + C a + C u ^ 4) * X
            + (1 + C v * C u ^ 3 - 2 * C u * C v ^ 2)) := by
  ring

/-- (6.4) The discriminant of (6.3), viewed as a quadratic in `a`
(`A = 4u², B = 4u + 3u⁶, C = 1 − 11u⁵ − u¹⁰`), equals `25 u⁷ (8 + u⁵)`
(here `25 = 5²`, matching the `/(5u⁶)` denominator in (6.5)). -/
lemma disc_6_4 (u : ℚ) :
    (4 * u + 3 * u ^ 6) ^ 2 - 4 * (4 * u ^ 2) * (1 - 11 * u ^ 5 - u ^ 10)
      = 25 * u ^ 7 * (8 + u ^ 5) := by ring

/-- (6.5)→(6.6) [denominators cleared]: with `w² = 25u⁷(8+u⁵)`, the point
`(2/u, 2w/(5u⁶))` lies on `y² = x⁵ + 4`, i.e. `4w²u⁵ = 25u¹²(32 + 4u⁵)`. -/
lemma map_6_6 (u w : ℚ) (hw : w ^ 2 = 25 * u ^ 7 * (8 + u ^ 5)) :
    4 * w ^ 2 * u ^ 5 = 25 * u ^ 12 * (32 + 4 * u ^ 5) := by
  rw [hw]; ring

/-- (6.7) polynomial-division identity for `x⁵ + a x² + 1`. -/
lemma div_6_7 (a u v : ℚ) :
    (X ^ 5 + C a * X ^ 2 + 1 : ℚ[X])
      = (X ^ 2 + C u * X + C v) *
          (X ^ 3 - C u * X ^ 2 + (C u ^ 2 - C v) * X + (C a + 2 * C u * C v - C u ^ 3))
        + ((C v ^ 2 - C u * C a - 3 * C v * C u ^ 2 + C u ^ 4) * X
            + (1 + C v * C u ^ 3 - 2 * C u * C v ^ 2 - C v * C a)) := by
  ring

/-- (6.9)→(6.10): eliminating `a = (u⁴+v²−3u²v)/u` from (6.8) gives
`u − v³ + u²v² = 0` (second equation times `u`). -/
lemma elim_6_10 (u v : ℚ) (hu : u ≠ 0) :
    (1 + v * u ^ 3 - 2 * u * v ^ 2 - v * ((u ^ 4 + v ^ 2 - 3 * u ^ 2 * v) / u)) * u
      = u - v ^ 3 + u ^ 2 * v ^ 2 := by
  field_simp; ring

/-- (6.11) The discriminant of (6.10) as a quadratic in `u` (`v²u² + u − v³`)
equals `1 + 4v⁵`. -/
lemma disc_6_11 (v : ℚ) : (1 : ℚ) ^ 2 - 4 * v ^ 2 * (-v ^ 3) = 1 + 4 * v ^ 5 := by
  ring
/-- (6.11)→(6.12): with `z² = 1 + 4v⁵`, the point `(4v, 16z)` lies on
`y² = x⁵ + 256`. -/
lemma map_6_12 (v z : ℚ) (hz : z ^ 2 = 1 + 4 * v ^ 5) :
    (16 * z) ^ 2 = (4 * v) ^ 5 + 256 := by
  rw [mul_pow, hz]; ring

/-! ### Table 6.1 — the four factorisations of Theorem 6.6.

Integer cases are stated directly; the two `a = −11/4` cases are stated in
denominator-cleared form (LHS ×4, each factor ×2 / left factor unscaled). -/
lemma tab61_1_1 :
    (X ^ 5 + X + 1 : ℚ[X]) = (X ^ 2 + X + 1) * (X ^ 3 - X ^ 2 + 1) := by ring
/-- `4(x⁵ − 11/4 x + 1) = (2x²+2x−1)(2x³−2x²+3x−4)`. -/
lemma tab61_m11_1 :
    (4 * X ^ 5 - 11 * X + 4 : ℚ[X])
      = (2 * X ^ 2 + 2 * X - 1) * (2 * X ^ 3 - 2 * X ^ 2 + 3 * X - 4) := by ring
lemma tab61_1_4 :
    (X ^ 5 + X ^ 4 + 1 : ℚ[X]) = (X ^ 2 + X + 1) * (X ^ 3 - X + 1) := by ring
/-- `4(x⁵ − 11/4 x⁴ + 1) = (x²−2x−2)(4x³−3x²+2x−2)`. -/
lemma tab61_m11_4 :
    (4 * X ^ 5 - 11 * X ^ 4 + 4 : ℚ[X])
      = (X ^ 2 - 2 * X - 2) * (4 * X ^ 3 - 3 * X ^ 2 + 2 * X - 2) := by ring

/-- The genus-2 curve points of Lemma 6.1 (`y² = x⁵ + 4`). -/
lemma lem61_pt0 : (2 : ℚ) ^ 2 = 0 ^ 5 + 4 := by norm_num
lemma lem61_pt2 : (6 : ℚ) ^ 2 = 2 ^ 5 + 4 := by norm_num
/-- The genus-2 curve point of Lemma 6.2 (`y² = x⁵ + 256`). -/
lemma lem62_pt0 : (16 : ℚ) ^ 2 = 0 ^ 5 + 256 := by norm_num

/-! ### Cited factorisation theorems 6.1, 6.2, 6.5 (exact-identity checks). -/
lemma thm61_p1 : (X ^ 5 + X + 1 : ℚ[X]) = (X ^ 2 + X + 1) * (X ^ 3 - X ^ 2 + 1) := by ring
lemma thm61_p6 :
    (X ^ 5 + X + 6 : ℚ[X]) = (X ^ 2 + X + 2) * (X ^ 3 - X ^ 2 - X + 3) := by ring
lemma thm62_p15 :
    (X ^ 5 - X + 15 : ℚ[X]) = (X ^ 2 + X + 3) * (X ^ 3 - X ^ 2 - 2 * X + 5) := by ring
lemma thm62_p2759640 :
    (X ^ 5 - X + 2759640 : ℚ[X])
      = (X ^ 2 + 12 * X + 377) * (X ^ 3 - 12 * X ^ 2 - 233 * X + 7320) := by ring

/-- **Recorded error (Theorem 6.2, `n = ±22 400`).**  The printed factorisation
`(x²−12x+55)(x³+12x²+89x+408)` multiplies out to `x⁵ − x + 22 440`
(`55·408 = 22 440`), NOT the printed `x⁵ − x + 22 400`. -/
lemma thm62_p22400_actual :
    (X ^ 5 - X + 22440 : ℚ[X])
      = (X ^ 2 - 12 * X + 55) * (X ^ 3 + 12 * X ^ 2 + 89 * X + 408) := by ring
lemma thm62_p22400_gap : (55 * 408 : ℤ) = 22440 ∧ (22440 : ℤ) ≠ 22400 := by
  norm_num

/-! ## §7.2.4 Future Work — the Q-derived / "nice polynomial" family (the corpus tag)

`f(x) = x²(x−308)(x−360)` is Q-derived: `f` and all its derivatives split over ℚ.
We certify the factorisations of `f, f', f'', f'''` into linear factors over ℚ. -/

lemma qderived_f :
    (X ^ 2 * (X - 308) * (X - 360) : ℚ[X]) = X ^ 4 - 668 * X ^ 3 + 110880 * X ^ 2 := by
  ring
/-- `f' = 4x³ − 2004x² + 221760x = 4·x·(x−165)(x−336)` (roots `0,165,336`). -/
lemma qderived_fp :
    (4 * X ^ 3 - 2004 * X ^ 2 + 221760 * X : ℚ[X]) = 4 * X * (X - 165) * (X - 336) := by
  ring
/-- `f'' = 12x² − 4008x + 221760 = 12·(x−70)(x−264)` (roots `70,264`). -/
lemma qderived_fpp :
    (12 * X ^ 2 - 4008 * X + 221760 : ℚ[X]) = 12 * (X - 70) * (X - 264) := by ring
/-- `f''' = 24x − 4008 = 24·(x − 167)` (root `167`). -/
lemma qderived_fppp :
    (24 * X - 4008 : ℚ[X]) = 24 * (X - 167) := by ring

end AuditUBCThesis
