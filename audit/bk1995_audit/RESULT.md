# RESULT — Audit of Buchholz–Kelly (1995), "On rational-derived quartics"

Bull. Austral. Math. Soc. **51** (1995) 121–132.
Audit target: every numbered/named claim + main-theorem Lean skeleton.
This document completes job `cc_bk1995` (finish pass). No prior Sage was re-run
except the single FLAG-1 adjudication (`sage_run3.log`, permitted by the job).

Discipline note on verdicts:
- **SOUND** — a gap-free *deductive* proof exists that I traced or reconstructed
  (paper argument with no jump, or a Lean `ring`/`norm_num` proof of the exact
  statement).
- **SOUND-MC** — confidence rests on a finite CAS computation / worked examples
  (Sage `rank()`, `torsion_subgroup()`, example points), not a hand-traced
  deductive proof.
- **GAP** — a located defect (with verbatim quote).
- **CONJ** — stated as conjecture. **UNCHECKED** — not verifiable from the
  material at hand (e.g. OCR-truncated).

SOUND is deliberately *not* over-assigned: the arithmetic-geometry core
(rank via 2-descent, Nagell–Lutz torsion) is CAS-backed → SOUND-MC, never SOUND.

---

## TASK 1 — FLAG-1: sign discrepancy in the Table (p.131), adjudicated

### The datum
`sage_run2.log` found: paper Table row `n=2` prints the point
`(5329/100, +129283/1000)`, which **is on the curve** but has *opposite* y-sign
to the computed `2Q = (5329/100, −129283/1000)`. The fresh run `sage_run3.log`
extends this to all four rows.

### Verbatim quote of the Table (layout-preserving extraction, `bk1995_layout.txt` L498–520)
```
    n                     n(75,405)                                       a      non-zero roots of IDQ

    1                      (75,405)                                   90/77             308,360

                   /5329   129283\                                    167167
    2                                                                               668668,1990440
                   V 100 '  1000 )                                    497610

           f2447877675                                            128665027260
    3                                                                               -514660109040,
           V 4713241 '                                            69283212011

             116043549439635N
                                                                                     277132848044
               10232446211 /

           /978328360054081                                7010366636418797651
    4                                                                            16695809521921862640,
           V 6685637635600 '                               4173952380480465660

            25593591021206391940079\
                                                                                 28041466545675190604
              17286785808865496000 )

                       Correspondence between elements of EA(Q) and IDQ's
```
The `/…\` and `V…)` glyphs are OCR artifacts of the tall parentheses around each
coordinate pair. Reconstructed points (all printed with **positive** y):
`n=2 → (5329/100, 129283/1000)`, `n=3 → (2447877675/4713241, 116043549439635/10232446211)`.

### (a) Does the paper state an `(X,Y) ≡ (X,−Y)` convention?  →  **NO.**
Every relevant passage treats `(x,y)` and `(x,−y)` as *distinct* points and only
identifies **quartics** (a ≡ 1/a), never points:
- L354 `LEMMA 2 . II (x,y) e E(Q) is any RDP then (x, -y) is also an RDP.`
  — asserts both are RDPs; an identification would make the lemma vacuous.
- L397 `From these two lemmata we can conclude that addition of points and
  negation of points on E preserves the property of being an RDP.`
  — negation *preserves a property*, not identifies points.
- L419 / L511 `the RDQ's corresponding to a and I/a are equivalent` /
  `the quartic y = x2(x — l)(x — I/a) is equivalent, under rescaling, to
  y = x2(x — l)(x — a)` — identification is at the level of the *parameter a*.
- L518 `it is sufficient to consider the positive multiples of Q as any negative
  multiple of Q will not provide us with any new RDQ's` — the Table therefore
  intends the **positive multiples `n·Q`, `n=1..4`**.
No sentence identifies `(X,Y)` with `(X,−Y)` or says "we list `|y|`". Convention absent.

### (b) Adjudication  →  **Table typo in the *point* column (y-sign), rows n=2 and n=3.**
Fresh computation (`sage_run3.log`), `Q=(75,405)`:

| n | computed `nQ` (authoritative) | Table point printed | Table pt = ? | Table a-value | a-value = a(+nQ)? |
|---|---|---|---|---|---|
| 1 | (75, **+**405) | (75, +405) | **+1Q** ✓ | 90/77 | ✓ |
| 2 | (5329/100, **−**129283/1000) | (5329/100, **+**129283/1000) | **−2Q** ✗ | 167167/497610 | ✓ (= a(2Q)) |
| 3 | (2447877675/4713241, **−**116043549439635/10232446211) | (…, **+**…) | **−3Q** ✗ | 128665027260/69283212011 | = −a(3Q) (OCR dropped sign) |
| 4 | (978328360054081/6685637635600, **+**25593591021206391940079/17286785808865496000) | (…, +…) | **+4Q** ✓ | 7010366636418797651/4173952380480465660 | ✓ |

**Why the *point* is the typo (not the a-value):** in each row the a-value and the
IDQ-roots are mutually consistent and correspond to `+nQ`, while only the point's
y-sign is wrong:
- The a-value column matches `a(nQ)` (n=1,2,4 exactly; n=3 up to a leading minus
  the OCR dropped — note the n=3 IDQ root `−514660109040` is *negative*, forcing a
  negative a, i.e. `a(3Q)=−128665027260/69283212011`, exactly the computed value).
- The IDQ-roots derive from the a-value, not the point: with `a=n/d`, the non-zero
  roots are `(4d, 4n)`. n=1: `a=90/77 → (4·77,4·90)=(308,360)` ✓.
  n=2: `a=167167/497610 → (4·497610,4·167167)=(1990440,668668)` ✓.
- The alternative point `−2Q=(5329/100,+129283/1000)` has `a(−2Q)=77/90`, which
  does **not** match the printed a-value 167167/497610 — so reading the printed
  point as authoritative would break the row.

**Verdict FLAG-1:** No `(X,Y)≡(X,−Y)` convention exists in the paper (part a =
negative). Therefore (part b) the Table's `n=2` and `n=3` **point coordinates
carry a y-sign typo**: as printed they equal `−2Q` and `−3Q`; the intended
entries are `2Q=(5329/100,−129283/1000)` and `3Q=(…,−116043549439635/10232446211)`,
which are the entries consistent with the (authoritative) a-value and IDQ-root
columns. The mathematics of the Table (a-values, roots, the "positive multiples
of Q" of L518) is otherwise **SOUND-MC**; the defect is confined to the display
sign of two point entries. (`sage_run3.log`.)

Aside: `sage_run3.log` also confirms the reciprocity `a(−nQ) = 1/a((n−1)Q)`
(n=2: `77/90 = 1/(90/77)`; n=3: `497610/167167 = 1/(167167/497610)`; n=4 likewise),
i.e. the content of the (OCR-truncated) Corollary to Lemma 1, `a(−(X+Q))=1/a(X)`.

---

## TASK 2 — Claim-by-claim audit

Item labels: MT = the unnumbered main Theorem (p.122); §-refs / L#, Cor, T# as
printed. "Basis" cites the proof trace and/or `sage_run{1,2,3}.log` lines.

| # | Claim (short, verbatim fragments in quotes) | Verdict | Basis |
|---|---|---|---|
| **MT** | (p.122) `All rational-derived quartics of the form y = x²(x−1)(x−a) for a≠0,1 are given by a=(5X+Y+30)/9(X+2) where (X,Y)∈E_A(Q).` | **SOUND-MC** | `sage_run1` CLAIM B/C/E: a-map yields an RDQ for `nQ`, `n=1..5`, and for `(−6,0)+nQ`; and *only* those cosets (CLAIM D/E cross-check). Full analytic proof rests on rank=1 (CAS). |
| A | (§3.1.1) `E: Y²=X(X−48)(X+6)`; `A = 2¹⁶3¹⁰` | **SOUND-MC** | `sage_run1` L6–12: `E = y²=x³−42x²−288x`, `factor(disc)=2^16*3^10`. Arithmetic `2¹⁶·3¹⁰=3869835264` proven deductively in Lean `disc_E`. |
| A-tors | (§3.1.1) `E_tors(Q) = {O,(−6,0),(0,0),(48,0)} ≅ Z/2Z⊕Z/2Z` | **SOUND-MC** | `sage_run1` L15–18: invariants `(2,2)`, torsion points exactly those four. Lean `torsion_on_E` proves all three 2-torsion pts lie on E. |
| A-ord4 | (§3.1.1) no points of order 4; casework `i,ii,iii` | **SOUND-MC** (conclusion); casework **UNCHECKED** | Conclusion follows from Sage torsion `(2,2)`. The printed quartic `…x₀⁴+(576+168x₁²)x₀²+…=0` and cases (L166–174) are OCR-garbled; not hand-traced. |
| A-rank | (§3.1.2) `rank of E is one`; `|α(E(Q))|=4`, `|α(Ê(Q))|=2` via 2-descent | **SOUND-MC** | `sage_run1` L14 `rank=1`. Descent tables (`d\|6`, solutions `(r,s,t)`) not independently re-derived. |
| A-gen | (§3.1.2) `E(Q)={mP+nQ}`, `P∈{(−6,0),(0,0),(48,0)}`, `Q=(75,405)`, `E(Q)≅Z/2⊕Z/2⊕Z` | **SOUND-MC** | `sage_run1` L20–24; `sage_run2` L4–11: `height(Q)=regulator`, `height(Q)/reg=1` ⇒ Q generates the free part (Sage's own gen is `(−2,20)`, related to Q by torsion, `sage_run2` L3). |
| §2 | transformation chain `(2)→(3)`: rescale `X=U/9,Y=V/9`; depress `U=W+5`; Mordell; reseat | **SOUND** | Lean `rescale_identity`, `depress_identity`, `quad_product` — exact polynomial identities by `ring`. `sage_run1` CLAIM F reproduces `U⁴−20U³+246U²−1620U+6561` and `W⁴+96W²−160W+2736`. (Mordell step & final reseat: algebraic, not re-derived → the two Sage/Lean-verified identities are SOUND; the Mordell substitution itself is UNCHECKED.) |
| Carr | (p.123) Carroll IDQ ⇒ `a=90/77`, `(X,Y)=(90/77,291·171/77²)` on (2), `(x,y)=(75,405)∈E(Q)` | **SOUND-MC** | `sage_run1` CLAIM B: `a(75,405)=90/77`, RDQ=True (`f,f′,f″,f‴` all rational roots). Lean `a_at_Q`, `Q_on_E`, `rdqCond_at_Q`. |
| L1 | (p.126) `If (x,y)∈E(Q) is RDP then −((x,y)+(75,405)) is also an RDP`; proof `da=1` | **SOUND-MC** | Consequence `a(−(X+Q))=1/a(X)` confirmed by `sage_run3` reciprocity (n=2,3,4). Paper's `n̄n−d̄d=0` elimination not re-derived. |
| Cor | (p.126) `Corollary` to Lemma 1 (statement OCR-truncated at L352) | **UNCHECKED** | Exact statement unrecoverable from OCR. The reciprocity it is used for (T2 proof L516) is verified (`sage_run3`), but the printed line itself cannot be checked. |
| L2 | (p.127) `If (x,y)∈E(Q) is RDP then (x,−y) is also an RDP`; identity via `p₁,p₂,p₃` | **SOUND-MC** | `sage_run1` CLAIM E: negation/other-coset members remain RDP across tested points. The `(90a−77)²[…]≡0` identity not independently expanded. |
| L3 | (p.128) `If X=(x,y)∈E(Q) is RDP and P=(−6,0) then …`; `n̄n−d̄d = 9(x³−42x²−288x−y²)=0` | **SOUND-MC** | The elimination `= 0` is exactly `y²=x³−42x²−288x` (the curve) — consistent. `sage_run1` CLAIM E rows `m=1` all RDP. |
| L4 | (p.129) `EA(Q)={n(75,405)}`, `a:EA(Q)→Q is one-to-one` | **SOUND-MC** | `sage_run1` CLAIM C: distinct a per n; Sage `Q` has infinite order so multiples distinct. Bézout casework (i–iv, L479–489) not hand-traced. Encoded as hypothesis `hInj` + `Set.Infinite` in Lean. |
| **T1** | (p.128) `The set of all rational-derived points forms a subgroup E_S(Q) of E(Q) where E_S(Q)={m(−6,0)+n(75,405)}, m=0,1, n∈Z` | **SOUND-MC** | `sage_run1` CLAIM E (both cosets RDP) + CLAIM D ((0,0),(48,0) not RDP). The subgroup characterization is *proven* in Lean `bk1995_main` (conclusion 1 & 2) from the derived non-RDP facts. |
| **T2** | (p.130) `The set of all rational-derived quartics with exactly three distinct roots is generated by [2 elements]`; `#RDQ's = ℵ₀` | **SOUND-MC** | Q infinite order (Sage) + L4 injectivity ⇒ ℵ₀. Lean `bk1995_main` conclusion 4 proves `Set.Infinite EAset`. |
| Tab | (p.131) Table: `n, n(75,405), a, IDQ roots`, `n=1..4` | **SOUND-MC + FLAG-1** | a-values `sage_run1` CLAIM C match (n=1,2,4; n=3 sign OCR); **point column y-sign typo n=2,3** (see FLAG-1, `sage_run3`). |
| D | (p.128, T1 proof) `a((0,0))=5/3 and a((48,0))=3/5 neither of which satisfy 9a²−14a+9∈Q²` | **SOUND** | Lean `a_at_00_48` (a-values) + `a00_not_rdq`,`a48_not_rdq`: `32/3` and `96/25` proven **not** rational squares deductively (`norm_num` decides `¬∃r`). `sage_run1` CLAIM D concurs. |
| Concl | (p.130) 4-distinct-root case: `a computer search has not found any examples` | **UNCHECKED** | Empirical negative result about a *different* case; out of scope, not re-run. |
| Add | (p.131) `ADDED IN PROOF … Richard Guy and Don Zagier had similar results … 1989` | n/a | Historical note, not a mathematical claim. |

Summary of verdicts: SOUND 2 (§2 identities, D), SOUND-MC 12, UNCHECKED 3
(Corollary statement, order-4 casework detail, 4-root conclusion), GAP 0
(the Table defect is a display-sign typo → recorded as **FLAG-1**, not a logical
gap in the mathematics), CONJ 0 in BK's own results. (Carroll's conjecture, which
BK *refute*, is quoted at L27–30 but is not a BK claim.)

---

## TASK 2 — Timing table

Times reconstructed from artifact mtimes (≈1 s resolution) + this pass's `date`
and `time` measurements. **The prior-pass Sage runs carry no internal
timestamps**, so their wall-times are recorded as UNKNOWN (only bounded by file
mtimes). This is stated honestly rather than guessed.

### Prior pass (2026-07-17, extraction + CAS gate; ended before RESULT/Lean)
| Segment | Interval (mtime bounds) | Duration | Note |
|---|---|---|---|
| Prompt in / job start | 23:56:58 | — | `PROMPT_bk1995.md` |
| Stage 1 extraction (pdftotext raw+layout) | 23:56:58 → 23:57:36 | ≈ 38 s (incl. prompt read) | `bk1995_raw.txt`, `bk1995_layout.txt` |
| Stage 2 author `verify_bk1995.sage` | 23:57:36 → 23:58:56 | ≈ 80 s | claim-enumeration + script |
| Stage 2 run #1 (rank/tors/gen/RDQ/transform) | 23:58:56 → 23:59:03 | ≤ 7 s bound; **exact wall UNKNOWN** | `sage_run1.log` (no timestamps in log) |
| Stage 2 author `verify_bk1995_b.sage` | 23:59:03 → 23:59:37 | ≈ 34 s | sign/height probe |
| Stage 2 run #2 (height, table coords, sign) | 23:59:37 → 23:59:44 | ≤ 7 s bound; **exact wall UNKNOWN** | `sage_run2.log` |
| Stage 3/4 (RESULT + Lean) | — | **not started (prior pass)** | — |

### This pass (2026-07-18, finish: FLAG-1 + RESULT + Lean)
| Segment | Interval | Duration | Note |
|---|---|---|---|
| Finish prompt in | 00:04:07 | — | `PROMPT_bk1995_finish.md` |
| Read artifacts + inspect Lean env | 00:04:07 → ≈ 00:08:50 | ≈ 4.7 min | (agent reading; wall incl. tool latency) |
| Task 1: author + run FLAG-1 Sage | 00:08:50 → 00:08:57 | 7 s (Sage compute 2.23 s, `time`) | `verify_bk1995_flag1.sage`, `sage_run3.log` |
| Task 3: build existing Lean file (baseline) | ≈ 00:12 | 48.3 s wall (`time`) | `lean_build_0.log`: 0 errors, 2 warnings |
| Task 3: rewrite Lean (thread arithmetic) + build | 00:13:01 → 00:14:02 | 61 s wall | `lean_build_1.log`: **0 errors, 0 warnings, attempt 1** |
| Task 3: confirm clean build (exit code) | ≈ 00:14 | ≈ 40 s wall | `lean_build_final.log`: `EXIT=0` |
| Task 2: write RESULT.md | 00:15– | — | this file |

---

## TASK 2 — Sage scripts & logs inventory

| File | Role |
|---|---|
| `verify_bk1995.sage` (+`.sage.py`) | Prior pass. Main CAS gate. CLAIM A (E, Δ, rank, torsion, generator), B (a-map + RDQ for a=90/77), C (Table n=1..4 a-values), D ((0,0),(48,0) not RDP), E (subgroup `{m(−6,0)+nQ}` RDP + cross-check), F (transformation identities). |
| `sage_run1.log` | Output of the above. Primary evidence for MT, A*, Carr, L*, T1, T2, D, Tab, §2. |
| `verify_bk1995_b.sage` (+`.sage.py`) | Prior pass. Generator relation of Q vs Sage's `(−2,20)`, canonical heights/regulator, division-by-2 tests, exact `nQ` coords for n=2,3,4, first detection of the n=2 sign mismatch. |
| `sage_run2.log` | Output of the above. Source of the FLAG-1 datum. |
| `verify_bk1995_flag1.sage` | **This pass** (the one permitted new run). FLAG-1 adjudication: for n=1..4 compares Table point vs `±nQ`, Table a-value vs `a(±nQ)`, RDQ of both, and the `a(−nQ)=1/a((n−1)Q)` reciprocity. |
| `sage_run3.log` | Output of the above. Evidence for the FLAG-1 verdict. |

---

## TASK 3 — Lean skeleton `AuditBK1995.lean`

Path: `~/lean/humanities-lean/AuditBK1995.lean`. Toolchain
`leanprover/lean4:v4.31.0-rc1`, mathlib rev `d568c8c…`.
Build command: `cd ~/lean/humanities-lean && ~/.elan/bin/lake env lean AuditBK1995.lean`.

**Design (starskel).** Concrete calculation steps of the paper are proved *for
real*; the elliptic-curve-deep inputs are carried as **bound hypotheses** of a
single theorem `bk1995_main`. Critically, the non-RDP facts for `(0,0)` and
`(48,0)` are **not assumed** — they are *derived inside* `bk1995_main` from the
proven non-square discriminants (`a00_not_rdq`, `a48_not_rdq`) plus the bound
definitional bridge `hRDPrdq : RDP g → rdqCond (aval g)` (the paper's p.122
definition). So the proven arithmetic genuinely feeds the main theorem rather
than sitting decoratively beside it.

**Real proofs (`ring`/`norm_num`), matching paper steps:**
- `Q_on_E`, `torsion_on_E` — the points lie on `E` (paper §3.1).
- `disc_E` — `2¹⁶·3¹⁰ = 3869835264` (paper §3.1.1).
- `a_at_Q`, `a_at_00_48` — a-values `90/77`, `5/3`, `3/5`.
- `rdqCond_at_Q` — `a=90/77` satisfies the square-condition (roots `171/77`,`291/77`).
- `a00_not_rdq`, `a48_not_rdq` — `32/3`, `96/25` are **not** rational squares
  (deductive `¬∃r`), i.e. `(0,0)`,`(48,0)` are not RDPs (paper Thm 1 proof).
- `rescale_identity`, `depress_identity`, `quad_product` — the §2 birational
  chain identities (CLAIM F).

**Bound hypotheses of `bk1995_main`** (mathlib-out-of-reach, no axiom/sorry):
`hCoset` (Lemmas 1,2,3 + Cor: RDP factors through the torsion coset),
`hQ`,`hP6` (base RDPs Q,(−6,0)), `aval` with `haval00/haval48` (concrete a-values),
`hRDPrdq` (RDP ⇒ square-condition), `hInj` (Lemma 4 injectivity).
**Conclusion** packages paper **Theorem 1** (RDPs = `E_S(Q)`, and it is a *proper*
subgroup: `(0,0)∉E_S`) and **Theorem 2 / Lemma 4** (`a` injective on `E_A(Q)`,
which is infinite ⇒ ℵ₀ RDQs).

**Declaration count:** 5 defs (`onE`,`amap`,`rdqCond`,`Qelt`,`Pelt`) +
1 abbrev (`EQ`) + 2 set-defs (`ESset`,`EAset`) + 12 theorems
(11 concrete + `bk1995_main`).

**Repair tally (this pass):**
- `lean_build_0.log` — the pre-existing draft: **0 errors**, 2 unused-variable
  warnings (`h00`,`h48` were vestigial — assumed, not used).
- Rewrote so the two facts are *derived and used* (removing the warnings and
  strengthening faithfulness).
- `lean_build_1.log` — rewritten file: **0 errors, 0 warnings, compiled on
  attempt 1**.
- `lean_build_final.log` — re-run for exit status: **`EXIT=0`**, no
  error/warning/sorry lines.
- **Total error-fixing repair iterations on the rewrite: 0.**

**`#print axioms` — verbatim output (`lean_build_final.log`):**
```
'AuditBK1995.Q_on_E' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditBK1995.torsion_on_E' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditBK1995.disc_E' depends on axioms: [propext]
'AuditBK1995.a_at_Q' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditBK1995.rdqCond_at_Q' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditBK1995.a_at_00_48' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditBK1995.a00_not_rdq' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditBK1995.a48_not_rdq' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditBK1995.rescale_identity' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditBK1995.depress_identity' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditBK1995.quad_product' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditBK1995.bk1995_main' depends on axioms: [propext, Classical.choice, Quot.sound]
```
Only the three standard foundational axioms (`propext`, `Classical.choice`,
`Quot.sound`; `disc_E` needs only `propext`). **No `sorryAx`, no user `axiom`** —
confirming the skeleton is sorry-free and axiom-free beyond Lean/mathlib's core.

---

## Honest limitations
- Rank=1 and torsion=Klein-4 rest on Sage's `rank()`/`torsion_subgroup()` (CAS),
  not on an independently hand-traced 2-descent → SOUND-MC, not SOUND.
- The paper's algebraic elimination steps in Lemmas 1–4 (e.g. `n̄n−d̄d=0`, the
  `p₁,p₂,p₃` identity, the Bézout casework) were checked for *consistency* and at
  the *worked-example* level (Sage), not expanded symbolically end-to-end.
- The Corollary to Lemma 1 and parts of the order-4 casework are OCR-truncated →
  UNCHECKED.
- The Mordell bi-rational step `(W,V)↔(S,T)` was not re-derived; only the two
  quartic normalisations around it were verified (`ring`).
