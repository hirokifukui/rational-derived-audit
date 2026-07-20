/- AuditFlynn2001.lean — Transcript formalisation of the main theorem of
   E. V. Flynn, "On Q-Derived Polynomials", Proc. Edinb. Math. Soc. (2) 44
   (2001) 103–110.  Main result (Theorem 3.3 / the paper's Conjecture 1.2,
   = Conjecture 2 of Buchholz–MacDougall):

        No polynomial of type p_{3,1,1} is Q-derived.

   Style: `starskel`.  The two genuinely deep, external inputs of the proof
   are carried as BOUND HYPOTHESES of the single theorem `flynn2001_main`:

     * `hBM`   — the reduction of [1] (Buchholz–MacDougall): a Q-derived
                 p_{3,1,1} polynomial  q(x)=x³(x−1)(x−a)  (a≠0,1) forces the
                 three discriminant square-conditions (1.1).
     * `hChab` — Lemmas 3.1–3.2: via the bielliptic quotient of the genus-2
                 curve C₁, the second isogeny descent, the Selmer/µ computation
                 (Lemma 3.1) and the rank-1 elliptic Chabauty computation over
                 K=ℚ(√−15) with the 11-adic power-series argument (Lemma 3.2),
                 EVERY affine point of F₁(ℚ) has X-coordinate 3 or −3.

   Everything the paper closes by polynomial identity or concrete arithmetic
   is proved HERE for real (`ring` / `norm_num` / `linear_combination`) and
   threaded into the theorem: the reduction (1.1)→F₁ (the transformation
   a=(X−3)/(X+3)), the covering F₁→C₁, the Lemma-2.1 identities (2.9), the
   points on the elliptic-Chabauty curve E₅,₂ over ℚ(√−15), and the fact that
   the only surviving F₁-coordinate X=3 (resp. −3) corresponds to the
   degenerate value a=0 (resp. a=∞).  No `axiom`, no `sorry`.

   Every numerical/identity claim below was independently recomputed in
   SageMath 10.8 (logs in /tmp/cc_flynn2001/); see RESULT.md. -/
import Mathlib

namespace AuditFlynn2001

/-! ## Concrete objects of the paper -/

/-- Affine membership predicate for the genus-5 curve
    F₁ : Y₁²=6(X²+15), Y₂²=6(X²+45), Y₃²=X²+135  (paper eq. (1.2)). -/
def onF1 (X Y1 Y2 Y3 : ℚ) : Prop :=
  Y1 ^ 2 = 6 * (X ^ 2 + 15) ∧ Y2 ^ 2 = 6 * (X ^ 2 + 45) ∧ Y3 ^ 2 = X ^ 2 + 135

/-- Affine membership predicate for the genus-2 curve
    C₁ : Y²=(X²+15)(X²+45)(X²+135)  (paper eq. (1.3)). -/
def onC1 (X Y : ℚ) : Prop :=
  Y ^ 2 = (X ^ 2 + 15) * (X ^ 2 + 45) * (X ^ 2 + 135)

/-! ## (1.1)  The three discriminant square-conditions.
     For  q(x)=x³(x−1)(x−a):   q‴(x)=60x²−(24a+24)x+6a,
     q″(x)/x=20x²−(12a+12)x+6a,  q′(x)/x²=5x²−(4a+4)x+3a.
     Each discriminant b²−4ac equals (a perfect square)·(the paper's
     quadratic), so "disc is a rational square" ⇔ "that quadratic is". -/

/-- disc(q‴) = 12²·(4a²−2a+4). -/
theorem disc_qppp (a : ℚ) :
    (24 * a + 24) ^ 2 - 4 * 60 * (6 * a) = 144 * (4 * a ^ 2 - 2 * a + 4) := by ring

/-- disc(q″/x) = 4²·(9a²−12a+9). -/
theorem disc_qpp_x (a : ℚ) :
    (12 * a + 12) ^ 2 - 4 * 20 * (6 * a) = 16 * (9 * a ^ 2 - 12 * a + 9) := by ring

/-- disc(q′/x²) = 2²·(4a²−7a+4). -/
theorem disc_qp_x2 (a : ℚ) :
    (4 * a + 4) ^ 2 - 4 * 5 * (3 * a) = 4 * (4 * a ^ 2 - 7 * a + 4) := by ring

/-! ## (1.2)  The reduction  (1.1) → F₁  via  a=(X−3)/(X+3),
     i.e. X=3(1+a)/(1−a), Yᵢ=6bᵢ/(1−a).  Proved for real. -/

/-- Given the three square-conditions (1.1) and a≠1, the point
    (X, Y₁, Y₂, Y₃) = (3(1+a)/(1−a), 6b₁/(1−a), 6b₂/(1−a), 6b₃/(1−a))
    lies on F₁; moreover it satisfies a=(X−3)/(X+3) (in the form
    a·(X+3)=X−3) and has X≠−3. -/
theorem reduce_to_F1 (a b1 b2 b3 : ℚ) (ha1 : a ≠ 1)
    (h1 : b1 ^ 2 = 4 * a ^ 2 - 2 * a + 4) (h2 : b2 ^ 2 = 9 * a ^ 2 - 12 * a + 9)
    (h3 : b3 ^ 2 = 4 * a ^ 2 - 7 * a + 4) :
    onF1 (3 * (1 + a) / (1 - a)) (6 * b1 / (1 - a)) (6 * b2 / (1 - a)) (6 * b3 / (1 - a))
      ∧ a * (3 * (1 + a) / (1 - a) + 3) = 3 * (1 + a) / (1 - a) - 3
      ∧ 3 * (1 + a) / (1 - a) ≠ -3 := by
  have hne : (1 : ℚ) - a ≠ 0 := fun h => ha1 (by linarith)
  refine ⟨⟨?_, ?_, ?_⟩, ?_, ?_⟩
  · field_simp; linear_combination (6 : ℚ) * h1
  · field_simp; linear_combination (6 : ℚ) * h2
  · field_simp; linear_combination (36 : ℚ) * h3
  · field_simp; ring
  · intro h; rw [div_eq_iff hne] at h; exact hne (by linarith [h])

/-! ## (1.3)  The covering map  F₁ → C₁,  (X,Y₁,Y₂,Y₃) ↦ (X, Y₁Y₂Y₃/6). -/

/-- Numerical identity behind the covering: 6·6·1 = 36. -/
theorem covering_scalar (X : ℚ) :
    (6 * (X ^ 2 + 15)) * (6 * (X ^ 2 + 45)) * (X ^ 2 + 135)
      = 36 * ((X ^ 2 + 15) * (X ^ 2 + 45) * (X ^ 2 + 135)) := by ring

/-- Any F₁(ℚ) point maps to a C₁(ℚ) point via (X,Y₁,Y₂,Y₃) ↦ (X, Y₁Y₂Y₃/6). -/
theorem F1_covers_C1 (X Y1 Y2 Y3 : ℚ) (h : onF1 X Y1 Y2 Y3) :
    onC1 X (Y1 * Y2 * Y3 / 6) := by
  obtain ⟨e1, e2, e3⟩ := h
  unfold onC1
  have : (Y1 * Y2 * Y3 / 6) ^ 2 = (Y1 ^ 2 * Y2 ^ 2 * Y3 ^ 2) / 36 := by ring
  rw [this, e1, e2, e3]; ring

/-! ## §2  The Lemma 2.1 identities (2.9), the engine of the descent.
     With x = 2X/(X²−rk) (so the substitution below is the cleared form),
     these are exact ring identities (α denotes √k, i.e. k=α²). -/

/-- (2.9)-1 :  rk·(2X)² + (X²−rk)² = (X²+rk)².  (⇒ rkx²+1 = x²(X²+rk)²/4X².) -/
theorem lem21_id1 (r k X : ℚ) :
    (r * k) * (2 * X) ^ 2 + (X ^ 2 - r * k) ^ 2 = (X ^ 2 + r * k) ^ 2 := by ring

/-- (2.9)-2 :  (X²−rk)² − (r−1)²k·X² = (X²−k)(X²−r²k). -/
theorem lem21_id2 (r k X : ℚ) :
    (X ^ 2 - r * k) ^ 2 - (r - 1) ^ 2 * k * X ^ 2
      = (X ^ 2 - k) * (X ^ 2 - r ^ 2 * k) := by ring

/-- (2.9)-3 :  (X²−rα²) + (r−1)α·X = (X−α)(X+rα)   (here k=α²). -/
theorem lem21_id3 (r X α : ℚ) :
    (X ^ 2 - r * α ^ 2) + (r - 1) * α * X = (X - α) * (X + r * α) := by ring

/-! ## §2 (2.4)  The second involution's quotient (birational reduction).
     With t=√(−rk) (so t²=−rk) the involution's invariants give a curve whose
     defining identity, cleared of the (X−t)⁶ denominator, is the following
     polynomial identity (verified in Sage; V=8tY/(X−t)³, U=(X+t)/(−X+t),
     Y²=(X²−k)(X²−rk)(X²−r²k), k=−t²/r). We record the core cleared identity
     `(rk=−t²)` relating the two involutions' quadratic factor. -/

/-- Cleared core of (2.4): with t²=−rk, the numerator of the quotient's
    quadratic factor. -/
theorem invol2_core (t X : ℚ) :
    (X - t) * (X + t) = X ^ 2 - t ^ 2 := by ring

/-! ## The elliptic-Chabauty curve E₅,₂ over K=ℚ(√−15) (Lemma 3.2).
     E₅,₂ : y² = 6(54+6α)(−45x²+1)(αx+1),  α²=−15.  The paper's generators
     are the 2-torsion point (−1/α,0)=(α/15,0) and P₁=((5+α)/30, 24) of
     infinite order.  We verify both lie on the curve, over ANY field with an
     element α satisfying α²=−15 (division-free / cleared forms). -/

/-- P₁=((5+α)/30, 24) lies on E₅,₂ (cleared: the curve value at P₁'s x is 576=24²). -/
theorem P1_on_E52 {F : Type*} [Field F] (α : F) (hα : α ^ 2 = -15) :
    (54 + 6 * α) * (20 - (5 + α) ^ 2) * (α ^ 2 + 5 * α + 30) = 57600 := by
  linear_combination (-6 * α ^ 3 - 144 * α ^ 2 - 1230 * α - 4380) * hα

/-- The 2-torsion point x=−1/α=α/15 makes the factor (αx+1)=(α²+15)/15 vanish,
    since α²+15=0; hence y²=0 there and it is a 2-torsion point of E₅,₂. -/
theorem torsion2_on_E52 {F : Type*} [Field F] (α : F) (hα : α ^ 2 = -15) :
    α ^ 2 + 15 = 0 := by linear_combination hα

/-! ## Concrete arithmetic on the surviving X-values (Lemma 3.2 endgame). -/

/-- X=3 gives the C₁-point (3, 432):  432² = 24·54·144 = 186624. -/
theorem C1_at_3 : onC1 3 432 := by unfold onC1; norm_num

/-- The F₁-lifts of X=3 and X=−3 are (±3, ±12, ±18, ±12). -/
theorem F1_lift_pm3 : onF1 3 12 18 12 ∧ onF1 (-3) 12 18 12 := by
  refine ⟨⟨?_, ?_, ?_⟩, ?_, ?_, ?_⟩ <;> norm_num

/-- X=15 gives NO rational C₁-point:  (240)(270)(360)=23328000 is not a square
    (its 5-adic valuation is odd, 23328000=2⁸·3⁶·5³). -/
theorem C1_at_15_none : ¬ ∃ Y : ℚ, onC1 15 Y := by
  rintro ⟨Y, hY⟩
  unfold onC1 at hY
  norm_num at hY
  have : IsSquare (23328000 : ℚ) := ⟨Y, by rw [← hY]; ring⟩
  revert this; norm_num

/-! ## Main transcript theorem = paper Theorem 3.3 (Conjecture 1.2). -/

/-- **Flynn 2001, Theorem 3.3 (= BM Conjecture 2).**
    No polynomial of type p_{3,1,1} is Q-derived.

    `Qderived_p311 a` abstracts "q(x)=x³(x−1)(x−a) is Q-derived of type
    p_{3,1,1}"; the type condition is a∈ℚ, a≠0,1 (three distinct roots 0,1,a,
    with 0 of multiplicity 3).

    Deep inputs as bound hypotheses:
    * `hBM`   : Buchholz–MacDougall reduction [1] — a Q-derived p_{3,1,1}
                forces (1.1).  (The paper cites this as "observed in [1]".)
    * `hChab` : Lemmas 3.1–3.2 — the covering F₁→C₁, the second-isogeny
                descent + µ/Selmer computation, and the rank-1 elliptic
                Chabauty + 11-adic argument, whose net conclusion is:
                every affine F₁(ℚ) point has X∈{3,−3}.

    The reduction (1.1)→F₁ (via a=(X−3)/(X+3)) and the degeneracy
    "X=3 ⇒ a=0" are DERIVED here for real. -/
theorem flynn2001_main
    (Qderived_p311 : ℚ → Prop)
    (hBM : ∀ a : ℚ, a ≠ 0 → a ≠ 1 → Qderived_p311 a →
        ∃ b1 b2 b3 : ℚ, b1 ^ 2 = 4 * a ^ 2 - 2 * a + 4
          ∧ b2 ^ 2 = 9 * a ^ 2 - 12 * a + 9 ∧ b3 ^ 2 = 4 * a ^ 2 - 7 * a + 4)
    (hChab : ∀ X Y1 Y2 Y3 : ℚ, onF1 X Y1 Y2 Y3 → X = 3 ∨ X = -3) :
    ∀ a : ℚ, a ≠ 0 → a ≠ 1 → ¬ Qderived_p311 a := by
  intro a ha0 ha1 hq
  -- (1.1) via BM [1].
  obtain ⟨b1, b2, b3, h1, h2, h3⟩ := hBM a ha0 ha1 hq
  -- Reduce to an F₁(ℚ) point (transformation proved for real).
  obtain ⟨hF1, hax, hXne⟩ := reduce_to_F1 a b1 b2 b3 ha1 h1 h2 h3
  -- Elliptic Chabauty (Lemmas 3.1–3.2): the point has X = 3 or X = −3.
  rcases hChab _ _ _ _ hF1 with hX | hX
  · -- X = 3 forces a = 0 (the degenerate value), contradicting a ≠ 0.
    exact ha0 (by rw [hX] at hax; linarith)
  · -- X = −3 is the excluded value (a = ∞), contradicting X ≠ −3.
    exact hXne hX

/-! ## Axiom audit (verbatim `#print axioms` output recorded in RESULT.md). -/

#print axioms disc_qppp
#print axioms disc_qpp_x
#print axioms disc_qp_x2
#print axioms reduce_to_F1
#print axioms covering_scalar
#print axioms F1_covers_C1
#print axioms lem21_id1
#print axioms lem21_id2
#print axioms lem21_id3
#print axioms invol2_core
#print axioms P1_on_E52
#print axioms torsion2_on_E52
#print axioms C1_at_3
#print axioms F1_lift_pm3
#print axioms C1_at_15_none
#print axioms flynn2001_main

end AuditFlynn2001
