/- AuditBK1995.lean — Transcript formalisation of the main characterisation
   theorem of Buchholz–Kelly, "On rational-derived quartics",
   Bull. Austral. Math. Soc. 51 (1995) 121–132.

   Style: `starskel`. The elliptic-curve-deep inputs (rank of E, structure of
   E(ℚ), the group law, and the Lemmata 1–4 that are proved via intersecting
   lines with the cubic and eliminating y² through the curve equation) are
   carried as BOUND HYPOTHESES of a single theorem `bk1995_main`.
   The steps the paper actually closes by polynomial identity or concrete
   arithmetic are proved here for real with `ring` / `norm_num`, and are
   *threaded into* the main theorem: the non-RDP facts for (0,0) and (48,0)
   are DERIVED inside `bk1995_main` from the proven non-square discriminants
   plus the (bound) definitional link "RDP ⇒ square-condition".
   No `axiom`, no `sorry`.  -/
import Mathlib

namespace AuditBK1995

/-! ## Concrete objects of the paper -/

/-- The central curve  E : y² = x(x−48)(x+6)  (paper eq. (3)). -/
def onE (x y : ℚ) : Prop := y ^ 2 = x * (x - 48) * (x + 6)

/-- The rational map a : E(ℚ) → ℚ ,  a(x,y) = (5x + y + 30)/(9(x+2))
    (paper §3.2), giving the parameter of the quartic y = x²(x−1)(x−a). -/
def amap (x y : ℚ) : ℚ := (5 * x + y + 30) / (9 * (x + 2))

/-- The rational-derived condition on the parameter `a`: the discriminants of
    the quadratic parts of f′ and f″ are simultaneously rational squares
    (paper p.122, "9a²−14a+9 and 9a²−6a+9 are simultaneously rational
    squares"). Equivalent to f, f′, f″, f‴ all having rational roots. -/
def rdqCond (a : ℚ) : Prop :=
  (∃ r : ℚ, 9 * a ^ 2 - 14 * a + 9 = r ^ 2) ∧
  (∃ s : ℚ, 9 * a ^ 2 - 6 * a + 9 = s ^ 2)

/-! ## Concrete computations closed by `norm_num` / `ring`
     (these are the paper's calculation steps, verified for real). -/

/-- (Calc) The generator Q = (75, 405) lies on E. -/
theorem Q_on_E : onE 75 405 := by
  unfold onE; norm_num

/-- (Calc) The three 2-torsion points (−6,0),(0,0),(48,0) lie on E. -/
theorem torsion_on_E : onE (-6) 0 ∧ onE 0 0 ∧ onE 48 0 := by
  refine ⟨?_, ?_, ?_⟩ <;> (unfold onE; norm_num)

/-- (Calc) Discriminant of E is Δ = 2¹⁶·3¹⁰ (paper §3.1.1). -/
theorem disc_E : (2 : ℤ) ^ 16 * 3 ^ 10 = 3869835264 := by norm_num

/-- (Calc) a(75,405) = 90/77  (paper Table, n = 1). -/
theorem a_at_Q : amap 75 405 = 90 / 77 := by
  unfold amap; norm_num

/-- (Calc) a = 90/77 satisfies the rational-derived condition, with explicit
    square roots 171/77 and 291/77 (this is the n = 1 / Carroll IDQ case). -/
theorem rdqCond_at_Q : rdqCond (90 / 77) := by
  refine ⟨⟨171 / 77, ?_⟩, ⟨291 / 77, ?_⟩⟩ <;> norm_num

/-- (Calc) a(0,0) = 5/3 and a(48,0) = 3/5 (paper Thm 1 proof). -/
theorem a_at_00_48 : amap 0 0 = 5 / 3 ∧ amap 48 0 = 3 / 5 := by
  constructor <;> (unfold amap; norm_num)

/-- (Calc) The discriminant value 9a²−14a+9 at a = 5/3 equals 32/3, which is
    NOT a rational square (its lowest-terms denominator 3 is not a square).
    Hence (0,0) is not an RDP. -/
theorem a00_not_rdq : (9 * (5 / 3 : ℚ) ^ 2 - 14 * (5 / 3) + 9 = 32 / 3)
    ∧ ¬ ∃ r : ℚ, (32 / 3 : ℚ) = r ^ 2 := by
  refine ⟨by norm_num, ?_⟩
  rintro ⟨r, hr⟩
  -- 32/3 = r² would make 32/3 a rational square; but it is not (norm_num decides).
  have hsq : IsSquare (32 / 3 : ℚ) := ⟨r, by rw [hr]; ring⟩
  revert hsq; norm_num

/-- (Calc) The discriminant value 9a²−14a+9 at a = 3/5 equals 96/25, which is
    NOT a rational square. Hence (48,0) is not an RDP. -/
theorem a48_not_rdq : (9 * (3 / 5 : ℚ) ^ 2 - 14 * (3 / 5) + 9 = 96 / 25)
    ∧ ¬ ∃ r : ℚ, (96 / 25 : ℚ) = r ^ 2 := by
  refine ⟨by norm_num, ?_⟩
  rintro ⟨r, hr⟩
  have hsq : IsSquare (96 / 25 : ℚ) := ⟨r, by rw [hr]; ring⟩
  revert hsq; norm_num

/-! ## Transformation-chain identities (paper §2), closed by `ring`.
     These verify the birational reduction (2) → (3). -/

/-- Rescaling X = U/9, Y = V/9 sends the quartic (9X²−14X+9)(9X²−6X+9),
    times 81, to  U⁴ − 20U³ + 246U² − 1620U + 6561. -/
theorem rescale_identity (U : ℚ) :
    81 * ((9 * (U / 9) ^ 2 - 14 * (U / 9) + 9) *
          (9 * (U / 9) ^ 2 - 6 * (U / 9) + 9))
      = U ^ 4 - 20 * U ^ 3 + 246 * U ^ 2 - 1620 * U + 6561 := by
  ring

/-- Depressing the quartic via U = W + 5 gives  W⁴ + 96W² − 160W + 2736. -/
theorem depress_identity (W : ℚ) :
    ((W + 5) ^ 4 - 20 * (W + 5) ^ 3 + 246 * (W + 5) ^ 2
        - 1620 * (W + 5) + 6561)
      = W ^ 4 + 96 * W ^ 2 - 160 * W + 2736 := by
  ring

/-- Sanity: the original product of the two quadratics expands to
    81X⁴ − 180X³ + 246X² − 180X + 81 (paper eq. (2) numerator). -/
theorem quad_product (X : ℚ) :
    (9 * X ^ 2 - 14 * X + 9) * (9 * X ^ 2 - 6 * X + 9)
      = 81 * X ^ 4 - 180 * X ^ 3 + 246 * X ^ 2 - 180 * X + 81 := by
  ring

/-! ## Main transcript theorem.

  We model E(ℚ) abstractly as `EQ`, an additive group carrying the structural
  facts the paper establishes by elliptic-curve theory:

  * carrier `(ℤ/2 × ℤ/2) × ℤ` — rank 1, torsion = Klein 4-group (§3.1.1–3.1.2).
    torsion labels:  (0,0)=O-coset ↔ nQ ;  (1,1)=(−6,0) ;  (1,0)=(0,0) ;
    (0,1)=(48,0).
  * `Q = (75,405)` is the free generator, `Qelt = ((0,0),1)`.
  * `RDP : EQ → Prop` marks rational-derived points.

  BOUND (elliptic-curve) hypotheses of `bk1995_main`:
  * `hCoset` : RDP-ness depends only on the torsion coset — this packages
      Lemma 1 (RDP closed under −(·+Q)), Lemma 2 (closed under negation),
      Corollary, and Lemma 3 (closed under +(−6,0)); together they say adding
      any multiple of Q or the 2-torsion (−6,0) preserves RDP, so RDP factors
      through `EQ → ℤ/2×ℤ/2`, `g ↦ g.1`.
  * `hQ`, `hP6` : the base RDPs Q=(75,405) and (−6,0). (`hQ` is the paper's
      n=1 datum, verified real above in `rdqCond_at_Q`.)
  * `hRDPrdq` : being an RDP forces the square-condition on a (paper's
      *definition* p.122). This is the definitional bridge from the abstract
      RDP predicate to the concrete `rdqCond`, letting the *proven* non-square
      facts `a00_not_rdq` / `a48_not_rdq` refute RDP at (0,0),(48,0).
  * `haval00`,`haval48` : the concrete a-values 5/3, 3/5 (verified real in
      `a_at_00_48`).
  * `hInj` : a is one-to-one on E_A(ℚ)=⟨Q⟩ (Lemma 4).

  Conclusion = paper Theorem 1 (RDPs = index-2 subgroup ⟨(−6,0),Q⟩, a *proper*
  subgroup) together with Theorem 2 / Lemma 4 (a injective on ⟨Q⟩, which is
  infinite ⇒ #RDQ = ℵ₀). -/

/-- Carrier: E(ℚ) with torsion Klein-4 and free rank 1. -/
abbrev EQ := (ZMod 2 × ZMod 2) × ℤ

/-- Free generator Q = (75,405) as an element of the model. -/
def Qelt : EQ := ((0, 0), 1)

/-- The point (−6,0): the nontrivial RDP torsion element. -/
def Pelt : EQ := ((1, 1), 0)

/-- E_S(ℚ): RDP subgroup = { m(−6,0) + nQ : m∈{0,1}, n∈ℤ } (paper Thm 1). -/
def ESset : Set EQ := { g | g.1 = (0, 0) ∨ g.1 = (1, 1) }

/-- E_A(ℚ) = ⟨Q⟩ = { nQ : n∈ℤ } (paper Lemma 4). -/
def EAset : Set EQ := { g | g.1 = (0, 0) }

/-- Main theorem (transcript). All the elliptic-curve inputs are hypotheses;
    the non-RDP facts for (0,0),(48,0) are *derived* from the proven arithmetic
    (`a00_not_rdq`,`a48_not_rdq`). The conclusion packages paper Theorems 1,2. -/
theorem bk1995_main
    (RDP : EQ → Prop)
    -- Lemmas 1,2,3 + Corollary: RDP-ness depends only on the torsion coset.
    (hCoset : ∀ g h : EQ, g.1 = h.1 → (RDP g ↔ RDP h))
    -- Base RDPs: Q = (75,405) and P = (−6,0).
    (hQ : RDP Qelt) (hP6 : RDP Pelt)
    -- The a-map read off the model (Lemma-4 injective map a : E_A → ℚ).
    (aval : EQ → ℚ)
    -- Concrete a-values at the two non-RDP 2-torsion points (verified real).
    (haval00 : aval ((1, 0), 0) = 5 / 3)
    (haval48 : aval ((0, 1), 0) = 3 / 5)
    -- Paper's definition (p.122): an RDP forces the square-condition on a.
    (hRDPrdq : ∀ g : EQ, RDP g → rdqCond (aval g))
    -- Lemma 4: a is injective on E_A(ℚ) = ⟨Q⟩.
    (hInj : Set.InjOn aval EAset)
    : -- (Thm 1) The RDPs are exactly the subgroup E_S(ℚ):
      (∀ g, RDP g ↔ g ∈ ESset)
      -- (Thm 1) E_S(ℚ) is a *proper* subgroup: (0,0)∈E(ℚ) is not in it.
      ∧ (((1, 0), 0) ∉ ESset)
      -- (Thm 2 / Lemma 4) a injective on E_A(ℚ) ≅ ℤ ⇒ infinitely (ℵ₀) many RDQs.
      ∧ Set.InjOn aval EAset
      ∧ (Set.Infinite (EAset : Set EQ)) := by
  -- Derived non-RDP facts: (0,0) and (48,0) are not RDPs, because their
  -- a-values 5/3, 3/5 give non-square discriminants (proven above).
  have h00 : ¬ RDP (((1, 0) : ZMod 2 × ZMod 2), (0 : ℤ)) := by
    intro h
    obtain ⟨r, hr⟩ := (hRDPrdq _ h).1
    rw [haval00] at hr
    exact a00_not_rdq.2 ⟨r, by rw [← hr]; norm_num⟩
  have h48 : ¬ RDP (((0, 1) : ZMod 2 × ZMod 2), (0 : ℤ)) := by
    intro h
    obtain ⟨r, hr⟩ := (hRDPrdq _ h).1
    rw [haval48] at hr
    exact a48_not_rdq.2 ⟨r, by rw [← hr]; norm_num⟩
  -- Enumerate the Klein-4 torsion component.
  have enum : ∀ t : ZMod 2 × ZMod 2,
      t = (0, 0) ∨ t = (1, 0) ∨ t = (0, 1) ∨ t = (1, 1) := by decide
  -- Characterisation of RDP by torsion coset (paper Thm 1 core).
  have key : ∀ g : EQ, RDP g ↔ (g.1 = (0, 0) ∨ g.1 = (1, 1)) := by
    intro g
    constructor
    · intro hg
      rcases enum g.1 with h | h | h | h
      · exact Or.inl h
      · exact absurd ((hCoset g (((1, 0) : ZMod 2 × ZMod 2), (0 : ℤ)) h).mp hg) h00
      · exact absurd ((hCoset g (((0, 1) : ZMod 2 × ZMod 2), (0 : ℤ)) h).mp hg) h48
      · exact Or.inr h
    · rintro (h | h)
      · exact (hCoset g Qelt (by rw [h]; rfl)).mpr hQ
      · exact (hCoset g Pelt (by rw [h]; rfl)).mpr hP6
  refine ⟨?_, ?_, hInj, ?_⟩
  · -- Thm 1: RDP g ↔ g ∈ E_S
    intro g; rw [key g]; simp only [ESset, Set.mem_setOf_eq]
  · -- properness: (0,0) has torsion component (1,0) ∉ {(0,0),(1,1)}
    simp only [ESset, Set.mem_setOf_eq, not_or]
    constructor <;> decide
  · -- E_A(ℚ) = { g : g.1 = (0,0) } is infinite (it contains ((0,0), n) ∀ n)
    apply Set.infinite_of_injective_forall_mem
      (f := fun n : ℤ => (((0, 0) : ZMod 2 × ZMod 2), n))
    · intro a b hab; simpa using hab
    · intro n; simp [EAset]

/-! ## Axiom audit (verbatim `#print axioms` output recorded in RESULT.md). -/

#print axioms Q_on_E
#print axioms torsion_on_E
#print axioms disc_E
#print axioms a_at_Q
#print axioms rdqCond_at_Q
#print axioms a_at_00_48
#print axioms a00_not_rdq
#print axioms a48_not_rdq
#print axioms rescale_identity
#print axioms depress_identity
#print axioms quad_product
#print axioms bk1995_main

end AuditBK1995
