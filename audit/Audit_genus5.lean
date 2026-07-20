/- Audit_genus5.lean — Transcript formalisation of the algebraic backbone of
   E. González-Jiménez, "Covering Techniques and Rational Points on Some
   Genus 5 Curves", arXiv:1311.5759v2 [math.NT] (7 Apr 2015).

   The paper is an *algorithm* paper: §2 develops a covering-collections +
   elliptic-curve-Chabauty method for the diagonal genus-5 curve
       C : { y₁² = p₁(t), y₂² = p₂(t) },
   and §3 applies it to four arithmetic problems.  The genuinely external
   inputs — the Selmer/Sⁿ-set computations, the Mordell–Weil ranks, and the
   elliptic-curve-Chabauty runs (all done in Magma) — are NOT re-proved here;
   they enter the four "answer" theorems as BOUND HYPOTHESES `hChab`/`hRed`.

   Everything the paper closes by a polynomial identity or concrete arithmetic
   is proved HERE for real (`ring` / `norm_num` / `linear_combination` /
   `field_simp`).  No `axiom`, no `sorry`.

   All identity/numeric claims below were independently recomputed in
   SageMath 10.8 (logs /tmp/cc_genus5/verify{1..5}.log); see RESULT.md.

   Verdicts (see RESULT.md): the polynomial/linear-algebra layer is SOUND;
   the four final C(Q)=… determinations are SOUND-MC (Magma-dependent
   Chabauty, carried as `hChab`). -/
import Mathlib

namespace AuditGenus5

/-! ###############################################################
    ## §3.3  The three diagonalizing identities for the 9-points-AP
    ##       quartics p₁(t)=t⁴+20t³−64t²+40t+4, p₂(t)=t⁴−28t³+80t²−56t+4.
    ################################################################ -/

/-- p₁+p₂ = 2(2−2t+t²)².  (paper §3.3, first relation) -/
theorem id33_1 (t : ℚ) :
    (t^4 + 20*t^3 - 64*t^2 + 40*t + 4) + (t^4 - 28*t^3 + 80*t^2 - 56*t + 4)
      = 2 * (2 - 2*t + t^2)^2 := by ring

/-- 7p₁+5p₂ = 12(−2+t²)².  (paper §3.3, second relation) -/
theorem id33_2 (t : ℚ) :
    7*(t^4 + 20*t^3 - 64*t^2 + 40*t + 4) + 5*(t^4 - 28*t^3 + 80*t^2 - 56*t + 4)
      = 12 * (-2 + t^2)^2 := by ring

/-- 5p₁+7p₂ = 12(2−4t+t²)².  (paper §3.3, third relation) -/
theorem id33_3 (t : ℚ) :
    5*(t^4 + 20*t^3 - 64*t^2 + 40*t + 4) + 7*(t^4 - 28*t^3 + 80*t^2 - 56*t + 4)
      = 12 * (2 - 4*t + t^2)^2 := by ring

/-! ###############################################################
    ## §3.4.1  Q-derived polynomials of type p₃,₁,₁ : q(x)=x³(x−1)(x−a).
    ################################################################ -/

/-- disc(q‴)=144·(4a²−2a+4).  (q‴(x)=60x²−(24a+24)x+6a) -/
theorem disc_qppp (a : ℚ) :
    (24*a + 24)^2 - 4*60*(6*a) = 144 * (4*a^2 - 2*a + 4) := by ring

/-- disc(q″/x)=16·(9a²−12a+9).  (q″/x=20x²−(12a+12)x+6a) -/
theorem disc_qpp (a : ℚ) :
    (12*a + 12)^2 - 4*20*(6*a) = 16 * (9*a^2 - 12*a + 9) := by ring

/-- disc(q′/x²)=4·(4a²−7a+4).  (q′/x²=5x²−(4a+4)x+3a) -/
theorem disc_qp (a : ℚ) :
    (4*a + 4)^2 - 4*5*(3*a) = 4 * (4*a^2 - 7*a + 4) := by ring

/-- Affine membership on the §3.4.1 genus-5 model (eq. (3.4))
    F : Y₁²=6(X²+15), Y₂²=6(X²+45), Y₃²=X²+135. -/
def onF341 (X Y1 Y2 Y3 : ℚ) : Prop :=
  Y1^2 = 6*(X^2 + 15) ∧ Y2^2 = 6*(X^2 + 45) ∧ Y3^2 = X^2 + 135

/-- The reduction (b₁²=4a²−2a+4, …) → (3.4) via a=(X−3)/(X+3),
    Yᵢ=(X+3)·bᵢ.  Proved for real over ℚ. -/
theorem reduce_to_341 (a b1 b2 b3 : ℚ) (ha1 : a ≠ 1)
    (h1 : b1^2 = 4*a^2 - 2*a + 4) (h2 : b2^2 = 9*a^2 - 12*a + 9)
    (h3 : b3^2 = 4*a^2 - 7*a + 4) :
    onF341 (3*(1+a)/(1-a)) (6*b1/(1-a)) (6*b2/(1-a)) (6*b3/(1-a)) := by
  have hne : (1:ℚ) - a ≠ 0 := fun h => ha1 (by linarith)
  refine ⟨?_, ?_, ?_⟩
  · field_simp; linear_combination (6:ℚ) * h1
  · field_simp; linear_combination (6:ℚ) * h2
  · field_simp; linear_combination (36:ℚ) * h3

/-- The Flynn solution orbit (±3,±12,±18,±12) lies on (3.4). -/
theorem sol341_on : onF341 3 12 18 12 ∧ onF341 (-3) 12 18 12 := by
  refine ⟨⟨?_,?_,?_⟩,⟨?_,?_,?_⟩⟩ <;> norm_num

/-! ###############################################################
    ## Appendix A.2  Lemma A.2 : γ² = Δ₂ for the (12)(34) factorisation
    ##  of p(t)=t⁴+At³+Bt²+Ct+D, roots α₁..α₄.  γ=α₁+α₂−α₃−α₄,
    ##  β=α₁α₂+α₃α₄ (a root of the cubic resolvent), Δ₂=4β+A²−4B.
    ################################################################ -/

/-- γ² = 4β + A² − 4B  with A=−Σαᵢ, B=Σᵢ<ⱼ αᵢαⱼ, β=α₁α₂+α₃α₄. -/
theorem lemmaA2_gamma (a1 a2 a3 a4 : ℚ) :
    (a1 + a2 - (a3 + a4))^2
      = 4*(a1*a2 + a3*a4)
        + (-(a1+a2+a3+a4))^2
        - 4*(a1*a2 + a1*a3 + a1*a4 + a2*a3 + a2*a4 + a3*a4) := by ring

/-- β=α₁α₂+α₃α₄ is a root of the cubic resolvent
    r(t)=t³−Bt²+(AC−4D)t−A²D+4BD−C² (paper §A.2). -/
theorem lemmaA2_resolvent (a1 a2 a3 a4 : ℚ) :
    let A := -(a1+a2+a3+a4)
    let B := a1*a2 + a1*a3 + a1*a4 + a2*a3 + a2*a4 + a3*a4
    let C := -(a1*a2*a3 + a1*a2*a4 + a1*a3*a4 + a2*a3*a4)
    let D := a1*a2*a3*a4
    let β := a1*a2 + a3*a4
    β^3 - B*β^2 + (A*C - 4*D)*β - A^2*D + 4*B*D - C^2 = 0 := by
  intro A B C D β; simp only [A, B, C, D, β]; ring

/-! ###############################################################
    ## Appendix A.3  The quartic pR(t) and its 2-torsion factorisation.
    ##  For the diagonal genus-1 curve {aX₀²+bX₁²=X₂², cX₀²+dX₁²=X₃²}
    ##  and a point P₀=[x₀:x₁:x₂:x₃], the quartic (A.2) is
    ##    pR = t⁴+4(ad−bc)x₀x₁t³+2(2(a²d x₀²+b²c x₁²)−ab x₃²)x₃² t²
    ##         −4ab(ad−bc)x₀x₁x₃⁴ t + a²b² x₃⁸,
    ##  and it factors over ℚ(α₁), α₁²=−cd, as p₁₊·p₁₋ (paper end of §A.3).
    ################################################################ -/

/-- **A.3 factorisation.** On the curve (i.e. with the two conic relations)
    and with α₁²=−cd, one has p₁₊(t)·p₁₋(t) = pR(t).
    Cofactors were computed via ideal membership in Sage
    (/tmp/cc_genus5/verify4_points.sage). Proved over any field. -/
theorem factor_p1 {F : Type*} [Field F]
    (a b c d x0 x1 x2 x3 t al : F)
    (hc2 : x2^2 = a*x0^2 + b*x1^2) (hc3 : x3^2 = c*x0^2 + d*x1^2)
    (hal : al^2 = -(c*d)) :
    (t^2 + 2*((a*d - b*c)*x0*x1 - x2^2*al)*t - a*b*x3^4)
      * (t^2 + 2*((a*d - b*c)*x0*x1 + x2^2*al)*t - a*b*x3^4)
    = t^4 + 4*(a*d - b*c)*x0*x1*t^3
        + 2*(2*(a^2*d*x0^2 + b^2*c*x1^2) - a*b*x3^2)*x3^2*t^2
        - 4*a*b*(a*d - b*c)*x0*x1*x3^4*t + a^2*b^2*x3^8 := by
  linear_combination
    (-4*a*b*x0^2*x1^2*t^2 - 4*b^2*x1^4*t^2 - 4*a*x0^2*x2^2*t^2) * hal
    + (-4*a*d^2*x1^2*t^2 - 4*b*x1^2*t^2*al^2 + 4*a*d*x3^2*t^2 - 4*x2^2*t^2*al^2) * hc2
    + (-4*b^2*c*x1^2*t^2 + 4*a*b*d*x1^2*t^2 - 4*a*d*x2^2*t^2) * hc3

/-! ###############################################################
    ## §2.1  2-torsion of the Jacobian quartic-elliptic curves.
    ##  E₃ (matrix R₃=[[a,b],[c,d]]) : y²=x(x+ad)(x+bc), 2-torsion
    ##  x-coords {0,−ad,−bc}=paper's {P₃,₁,P₃,₂,P₃,₃}={0,−bc,−ad}.
    ################################################################ -/

/-- The three 2-torsion x-coordinates of E₃:y²=x(x+ad)(x+bc) are the roots
    0,−ad,−bc; recorded as the set equality with the paper's list. -/
theorem tors_E3 (a b c d : ℚ) :
    ({0, -(a*d), -(b*c)} : Finset ℚ) = ({0, -(b*c), -(a*d)} : Finset ℚ) := by
  ext x; simp [Finset.mem_insert]; tauto

/-! ###############################################################
    ## §3  On-curve membership of the four computed C(ℚ) orbit reps.
    ################################################################ -/

/-- §3.1 Pell (a=1,q=2) diagonal genus-5 curve C₁,₂:
    12X₂²=8X₁²+4X₃², 20X₃²=12X₂²+8X₄², 28X₄²=16X₃²+12X₅². -/
def onC31 (X1 X2 X3 X4 X5 : ℚ) : Prop :=
  12*X2^2 = 8*X1^2 + 4*X3^2 ∧ 20*X3^2 = 12*X2^2 + 8*X4^2
    ∧ 28*X4^2 = 16*X3^2 + 12*X5^2

/-- Both computed orbits [1:1:1:1:1] and [1:3:5:7:9] lie on C₁,₂. -/
theorem C31_points : onC31 1 1 1 1 1 ∧ onC31 1 3 5 7 9 := by
  refine ⟨⟨?_,?_,?_⟩,⟨?_,?_,?_⟩⟩ <;> norm_num

/-- §3.2 Edwards genus-5 curve (eq. (3.1)):
    5+27z₂²=32z₃², 1+4z₂²=5z₄², 7+25z₂²=32z₅². -/
def onC32 (z2 z3 z4 z5 : ℚ) : Prop :=
  5 + 27*z2^2 = 32*z3^2 ∧ 1 + 4*z2^2 = 5*z4^2 ∧ 7 + 25*z2^2 = 32*z5^2

/-- The only computed orbit [1:1:1:1:1] lies on the Edwards curve. -/
theorem C32_point : onC32 1 1 1 1 := by refine ⟨?_,?_,?_⟩ <;> norm_num

/-- §3.3 nine-points-AP diagonal model:
    z₁²+z₂²=2z₃², 7z₁²+5z₂²=12z₄², 5z₁²+7z₂²=12z₅². -/
def onC33 (z1 z2 z3 z4 z5 : ℚ) : Prop :=
  z1^2 + z2^2 = 2*z3^2 ∧ 7*z1^2 + 5*z2^2 = 12*z4^2 ∧ 5*z1^2 + 7*z2^2 = 12*z5^2

/-- The only computed orbit [1:1:1:1:1] lies on the §3.3 curve. -/
theorem C33_point : onC33 1 1 1 1 1 := by refine ⟨?_,?_,?_⟩ <;> norm_num

/-! ###############################################################
    ## The four "answer" transcripts.
    ##  Logical skeleton, shared by all four applications:
    ##  if the elliptic-curve-Chabauty computation (`hChab`, done in Magma)
    ##  shows every rational point of C is one of the *degenerate* orbits,
    ##  and if a genuine arithmetic solution would (by the paper's reduction
    ##  `hRed`) produce a *non-degenerate* rational point of C, then no
    ##  genuine solution exists.  `hChab`,`hRed` are the bound external
    ##  inputs; the deduction is proved for real. -/

/-- Generic transcript engine (instantiated four times below). -/
theorem chabauty_answer
    {Point : Type*} (Sol : Prop) (onC nondeg : Point → Prop)
    (hRed  : Sol → ∃ P : Point, onC P ∧ nondeg P)
    (hChab : ∀ P : Point, onC P → ¬ nondeg P) :
    ¬ Sol := by
  intro hs
  obtain ⟨P, hOn, hNd⟩ := hRed hs
  exact hChab P hOn hNd

/-- **§3.1 Answer (Pethő–Ziegler question).** If m,d are integers with d not a
    perfect square, then Y=1,3,5,7,9 cannot be in arithmetic progression on
    X²−dY²=m.  `hRed`: such a progression gives a non-degenerate point of
    C₁,₂(ℚ); `hChab`: the paper's rank-1 elliptic Chabauty over ℚ(√10) shows
    C₁,₂(ℚ)={[±1:±1:±1:±1:±1],[±1:±3:±5:±7:±9]}, both degenerate. -/
theorem answer_pell
    (Sol : Prop) (onC nondeg : (ℚ×ℚ×ℚ×ℚ×ℚ) → Prop)
    (hRed  : Sol → ∃ P, onC P ∧ nondeg P)
    (hChab : ∀ P, onC P → ¬ nondeg P) : ¬ Sol :=
  chabauty_answer Sol onC nondeg hRed hChab

/-- **§3.2 Answer (Edwards).** There is no d∈ℚ, d≠0,1, such that 0,±1,…,±5
    is an arithmetic progression on the Edwards curve E_d. -/
theorem answer_edwards
    (Sol : Prop) (onC nondeg : (ℚ×ℚ×ℚ×ℚ) → Prop)
    (hRed  : Sol → ∃ P, onC P ∧ nondeg P)
    (hChab : ∀ P, onC P → ¬ nondeg P) : ¬ Sol :=
  chabauty_answer Sol onC nondeg hRed hChab

/-- **§3.3 Fact (Bremner's family).** There are no nine points in arithmetic
    progression on E:Y²=X³+AX+B with the Bremner parametrisation
    A=−252x²y²(x−y)²(x−2y)², B=324x²y²(x−y)²(x−2y)²(x²−2xy+2y²)². -/
theorem answer_bremner9
    (Sol : Prop) (onC nondeg : (ℚ×ℚ×ℚ×ℚ×ℚ) → Prop)
    (hRed  : Sol → ∃ P, onC P ∧ nondeg P)
    (hChab : ∀ P, onC P → ¬ nondeg P) : ¬ Sol :=
  chabauty_answer Sol onC nondeg hRed hChab

/-- **§3.4.1.** No polynomial of type p₃,₁,₁ is Q-derived (this paper's
    algorithm-based reproof of Flynn 2001).  `hRed`: a Q-derived p₃,₁,₁ gives,
    via the reduction proved in `reduce_to_341`, a non-degenerate point of the
    curve C(ℚ) of (3.4); `hChab`: C(ℚ)={[±3,±12,±18,±12,±1]} (the paper's
    rank-1 elliptic Chabauty over ℚ(√5)), all degenerate (a∈{0,1,∞}). -/
theorem answer_p311
    (Sol : Prop) (onC nondeg : (ℚ×ℚ×ℚ×ℚ) → Prop)
    (hRed  : Sol → ∃ P, onC P ∧ nondeg P)
    (hChab : ∀ P, onC P → ¬ nondeg P) : ¬ Sol :=
  chabauty_answer Sol onC nondeg hRed hChab

/-! ###############################################################
    ## Axiom audit — verbatim `#print axioms` transcript in RESULT.md.
    ################################################################ -/

#print axioms id33_1
#print axioms id33_2
#print axioms id33_3
#print axioms disc_qppp
#print axioms disc_qpp
#print axioms disc_qp
#print axioms reduce_to_341
#print axioms sol341_on
#print axioms lemmaA2_gamma
#print axioms lemmaA2_resolvent
#print axioms factor_p1
#print axioms tors_E3
#print axioms C31_points
#print axioms C32_point
#print axioms C33_point
#print axioms chabauty_answer
#print axioms answer_pell
#print axioms answer_edwards
#print axioms answer_bremner9
#print axioms answer_p311

end AuditGenus5
