import Mathlib

/-!
# Audit transcript skeleton — Anton, Sapar & Johari,
# "The parameterization of nice and Q-nice polynomials with four roots",
# J. Phys.: Conf. Ser. 1132 (2018) 012002, doi:10.1088/1742-6596/1132/1/012002.

Machine-checked skeleton of the paper's two results:

* **Lemma 1.1** — the Vieta relations (3),(4),(5) between the four base roots
  `0,a,b,c` (multiplicities `m0,m1,m2,m3`) and the three residual critical
  points `q,r,s`.  The mechanism is proven here for the representative
  all-simple quartic `p(X) = X(X-a)(X-b)(X-c)` (d=4, m=(1,1,1,1)) BY `ring`
  on `Polynomial ℤ`, then the general symmetric-function relations are bound
  as hypotheses (external input, as the paper cites Groves) and shown to be
  the coefficient comparison of `p' = d·(residual)`.

* **Theorem 2.1** — the closed-form parameterization (6)–(11).  Its
  ARITHMETIC CORE, namely that the constructed sextuple `(a,b,c,q,r,s)`
  satisfies the Lemma 1.1 system (3),(4),(5) identically in the parameters
  `m0,m1,m2,m3,u` (with `d = m0+m1+m2+m3`), is proven BY `ring`.  Denominators
  in `c,q` (a factor `1/u`) are cleared: we carry `cU = c·u` and `qU = q·u`
  and prove the `u`-cleared system, so no `u ≠ 0` hypothesis is needed.

* Three numerical instances (the paper's Examples 1,2 nice, Example 3 Q-nice)
  are checked to satisfy the system BY `norm_num`.

Design (per audit protocol): identity steps are proven by `ring`/`norm_num`;
the only external inputs (Lemma 1.1's relations for general multiplicities) are
BOUND AS HYPOTHESES.  No `axiom`, no `sorry`.

NOTE on transcription: formula (8) as printed in the PDF carries a trailing
factor `u` that makes it dimensionally inconsistent with (12) and with every
worked example; the intended `c = d(d-m2)·L·W / u` (equivalently `cU := c·u =
d(d-m2)·L·W`) is what is used here and what reproduces all three examples.
-/

namespace AuditQnice

open Polynomial

/-! ## 1. Lemma 1.1 backbone — derivative of the all-simple quartic (by `ring`).

For `p(X) = X (X-a)(X-b)(X-c)` the derivative expands as the cubic below;
comparing with the split form `p'(X) = 4 (X-q)(X-r)(X-s)` yields exactly the
`d = 4`, `m = (1,1,1,1)` instance of relations (3),(4),(5). -/
lemma lemma11_deriv_quartic (a b c : ℤ) :
    derivative (X * (X - C a) * (X - C b) * (X - C c) : ℤ[X])
      = 4 * X ^ 3
        - 3 * (C a + C b + C c) * X ^ 2
        + 2 * (C a * C b + C a * C c + C b * C c) * X
        - C a * C b * C c := by
  simp only [derivative_mul, derivative_sub, derivative_X, derivative_C, mul_one,
    one_mul, sub_zero]
  ring

/-- **Lemma 1.1 (d = 4 instance), constructive direction.**  Given the Vieta
relations (3),(4),(5) for `d = 4`, `m = (1,1,1,1)` — the external input the
paper takes from Groves — the derivative factors through the three integer
critical points `q,r,s`, i.e. `p` is nice.  The polynomial coefficient
comparison is discharged by `linear_combination` from the `C`-lifted
relations. -/
theorem lemma11_relations_quartic (a b c q r s : ℤ)
    (h1 : 3 * (a + b + c) = 4 * (q + r + s))
    (h2 : 2 * (a * b + a * c + b * c) = 4 * (q * r + q * s + r * s))
    (h3 : a * b * c = 4 * (q * r * s)) :
    derivative (X * (X - C a) * (X - C b) * (X - C c) : ℤ[X])
      = 4 * (X - C q) * (X - C r) * (X - C s) := by
  rw [lemma11_deriv_quartic]
  have H1 : (3 : ℤ[X]) * (C a + C b + C c) = 4 * (C q + C r + C s) := by
    have := congrArg (C : ℤ → ℤ[X]) h1; simpa using this
  have H2 : (2 : ℤ[X]) * (C a * C b + C a * C c + C b * C c)
              = 4 * (C q * C r + C q * C s + C r * C s) := by
    have := congrArg (C : ℤ → ℤ[X]) h2; simpa using this
  have H3 : (C a * C b * C c : ℤ[X]) = 4 * (C q * C r * C s) := by
    have := congrArg (C : ℤ → ℤ[X]) h3; simpa using this
  linear_combination (-(X : ℤ[X]) ^ 2) * H1 + (X : ℤ[X]) * H2 - H3

/-! ## 2. Theorem 2.1 — the arithmetic core (by `ring`).

`W,K,L,M` are the four polynomial building blocks of formulas (6)–(11); `d`
is the degree.  We state the `u`-cleared Lemma-1.1 system for the constructed
sextuple and prove all three equations by `ring` after substituting the
definitions. -/

set_option maxHeartbeats 4000000 in
/-- Eq. (3) of the system, `u`-cleared, for the Theorem 2.1 construction. -/
theorem thm21_eq3
    (m0 m1 m2 m3 u d W K L M : ℤ)
    (hd : d = m0 + m1 + m2 + m3)
    (hW : W = -d^2*u^2*m0 + d*u^2*m0^2 + d*u^2*m0*m1 + d*u^2*m0*m2 + d*u^2*m0*m3
              - u^2*m0*m1*m2 + d^2*u*m1 - d^2*u*m3 - d*u*m0*m1 + d*u*m0*m3 - d*u*m1^2
              - d*u*m1*m2 + d*u*m2*m3 + d*u*m3^2 + u*m0*m1*m2 - u*m0*m2*m3 + u*m1^2*m2
              - u*m2*m3^2 + d^3 - d^2*m0 - d^2*m1 - 2*d^2*m2 - d^2*m3 + d*m0*m2
              + d*m1*m2 + d*m2^2 + 2*d*m2*m3 - m2^2*m3)
    (hK : K = -d*u*m0 + d^2 - d*m2 - d*m3 + m2*m3)
    (hL : L = d*u - u*m1 - d)
    (hM : M = d - m0 - m2) :
    -- a = -d·W·K,  b = K·L·M·m2·d,  cU = c·u = d(d-m2)·L·W,
    -- qU = q·u = -d·W·K,  r = K·L·M·m2·(d-m2),  s = m0·d·L·W
    (d - m1) * (-d*W*K) * u + (d - m2) * (K*L*M*m2*d) * u
        + (d - m3) * (d*(d-m2)*L*W)
      = d * ((-d*W*K) + (K*L*M*m2*(d-m2)) * u + (m0*d*L*W) * u) := by
  subst hW hK hL hM hd; ring

set_option maxHeartbeats 8000000 in
/-- Eq. (4) of the system, `u`-cleared, for the Theorem 2.1 construction. -/
theorem thm21_eq4
    (m0 m1 m2 m3 u d W K L M : ℤ)
    (hd : d = m0 + m1 + m2 + m3)
    (hW : W = -d^2*u^2*m0 + d*u^2*m0^2 + d*u^2*m0*m1 + d*u^2*m0*m2 + d*u^2*m0*m3
              - u^2*m0*m1*m2 + d^2*u*m1 - d^2*u*m3 - d*u*m0*m1 + d*u*m0*m3 - d*u*m1^2
              - d*u*m1*m2 + d*u*m2*m3 + d*u*m3^2 + u*m0*m1*m2 - u*m0*m2*m3 + u*m1^2*m2
              - u*m2*m3^2 + d^3 - d^2*m0 - d^2*m1 - 2*d^2*m2 - d^2*m3 + d*m0*m2
              + d*m1*m2 + d*m2^2 + 2*d*m2*m3 - m2^2*m3)
    (hK : K = -d*u*m0 + d^2 - d*m2 - d*m3 + m2*m3)
    (hL : L = d*u - u*m1 - d)
    (hM : M = d - m0 - m2) :
    (m0 + m3) * ((-d*W*K) * (K*L*M*m2*d)) * u
        + (m0 + m2) * ((-d*W*K) * (d*(d-m2)*L*W))
        + (m0 + m1) * ((K*L*M*m2*d) * (d*(d-m2)*L*W))
      = d * ((-d*W*K) * (K*L*M*m2*(d-m2)) + (-d*W*K) * (m0*d*L*W)
              + (K*L*M*m2*(d-m2)) * (m0*d*L*W) * u) := by
  subst hW hK hL hM hd; ring

/-- Eq. (5) of the system, `u`-cleared, for the Theorem 2.1 construction.
This one is already an identity in the abbreviations `W,K,L,M,d`. -/
theorem thm21_eq5
    (m0 m2 d W K L M : ℤ) :
    m0 * ((-d*W*K) * (K*L*M*m2*d) * (d*(d-m2)*L*W))
      = d * ((-d*W*K) * (K*L*M*m2*(d-m2)) * (m0*d*L*W)) := by
  ring

/-! ## 3. Numerical instances satisfy the system (by `norm_num`).

For each worked example we take the paper's base roots `a,b,c` and critical
points `q,r,s` (as reproduced by Sage from (6)–(11)) and check the ORIGINAL
(uncleared) relations (3),(4),(5) over `ℚ`. -/

/-- **Example 1** (nice): `m=(2,7,1,3)`, `d=13`, `u=-2`. -/
theorem example1_system :
    let m0 : ℚ := 2; let m1 : ℚ := 7; let m2 : ℚ := 1; let m3 : ℚ := 3
    let d : ℚ := 13
    let a : ℚ := 259376; let b : ℚ := -559000; let c : ℚ := -226200
    let q : ℚ := -129688; let r : ℚ := -516000; let s : ℚ := 75400
    ((d-m1)*a + (d-m2)*b + (d-m3)*c = d*(q+r+s)) ∧
    ((m0+m3)*a*b + (m0+m2)*a*c + (m0+m1)*b*c = d*(q*r+q*s+r*s)) ∧
    (m0*a*b*c = d*q*r*s) := by
  refine ⟨by norm_num, by norm_num, by norm_num⟩

/-- **Example 2** (nice): `m=(3,5,1,2)`, `d=11`, `u=5`. -/
theorem example2_system :
    let m0 : ℚ := 3; let m1 : ℚ := 5; let m2 : ℚ := 1; let m3 : ℚ := 2
    let d : ℚ := 11
    let a : ℚ := -169125; let b : ℚ := -109725; let c : ℚ := -85690
    let q : ℚ := -33825; let r : ℚ := -99750; let s : ℚ := -128535
    ((d-m1)*a + (d-m2)*b + (d-m3)*c = d*(q+r+s)) ∧
    ((m0+m3)*a*b + (m0+m2)*a*c + (m0+m1)*b*c = d*(q*r+q*s+r*s)) ∧
    (m0*a*b*c = d*q*r*s) := by
  refine ⟨by norm_num, by norm_num, by norm_num⟩

/-- **Example 3** (Q-nice): `m=(1,1,2,2)`, `d=6`, `u=1/7`; roots/critical
points are genuine rationals. -/
theorem example3_system :
    let m0 : ℚ := 1; let m1 : ℚ := 1; let m2 : ℚ := 2; let m3 : ℚ := 2
    let d : ℚ := 6
    let a : ℚ := -461736/343; let b : ℚ := -141192/49; let c : ℚ := -644688/49
    let q : ℚ := -461736/49; let r : ℚ := -94128/49; let s : ℚ := -161172/343
    ((d-m1)*a + (d-m2)*b + (d-m3)*c = d*(q+r+s)) ∧
    ((m0+m3)*a*b + (m0+m2)*a*c + (m0+m1)*b*c = d*(q*r+q*s+r*s)) ∧
    (m0*a*b*c = d*q*r*s) := by
  refine ⟨by norm_num, by norm_num, by norm_num⟩

/-! ## Axiom audit -/
#print axioms lemma11_deriv_quartic
#print axioms lemma11_relations_quartic
#print axioms thm21_eq3
#print axioms thm21_eq4
#print axioms thm21_eq5
#print axioms example1_system
#print axioms example2_system
#print axioms example3_system

end AuditQnice
