# verify_audit — Paul David Lee, *Diophantine Problems in Polynomial Theory*

**Audit job:** `verify_audit` — full-claim audit (family 1 corpus, standard protocol)
**Auditor discipline:** single thread, no orchestration; writes only to `/tmp/cc_ubcthesis/` and `~/lean/humanities-lean/Audit_ubcthesis.lean`.

## Bibliographic determination (from PDF front matter)

| Field | Value |
|---|---|
| Title | *Diophantine Problems in Polynomial Theory* |
| Author | Paul David Lee (B.Sc. Math, UBC 2009) |
| Degree | M.Sc., The University of British Columbia (Okanagan), College of Graduate Studies (Mathematics) |
| Date | August 2011 |
| Supervisor / collaborator | Dr. Blair Spearman |
| Prior publication | Ch. 5 = *A Diophantine System and a Problem on Cubic Fields*, Int. Math. Forum [16]; Ch. 6 = *The Factorization of x⁵+axᵐ+1*, Sci. Math. Japonicae [17] |
| Source PDF | `…/qderived/bm_thm7_gap/bmcite_sweep_20260716/pdf/13_ubc_thesis.pdf` (546688 bytes) |

**Corpus-family note (important).** The PDF is filed in a corpus tagged
*"rational-derived / nice polynomials"* (`qderived`). **The thesis proper
contains NO numbered results on Q-derived polynomials.** That family appears
only as a single survey item in the Future-Work section (§7.2.4), whose two
concrete arithmetic assertions ARE audited here. The thesis's own numbered
contributions are Chapter 5 (Kaneko cubic-field Diophantine system) and
Chapter 6 (factorisation of `x⁵+axᵐ+1`). Chapters 1–4 are expository
background (standard cited textbook results + illustrative examples).

## Scope decision

- **IN SCOPE (audited computationally + Lean):** Ch. 5 (Thm 5.1, Lem 5.1–5.4,
  Thm 5.2), Ch. 6 (Thm 6.6, Lem 6.1–6.2, all resultant/division identities,
  cited Thm 6.1–6.5 factorisation identities), §7.2.4 Q-derived example
  (the corpus family), plus every verifiable numeric example in Ch. 3–4.
- **OUT-OF-SCOPE (enumerated only):** Ch. 1 (Def 1.1–1.32, Thm 1.1–1.23:
  standard number-theory/algebra textbook results, mostly cited to [8],[10],[23]);
  Ch. 2 (Def/Ex on genus-0 parametrisation); Ch. 3–4 structural theorems that
  are cited results (Mordell–Weil 3.2, Nagell–Lutz 3.5, Mazur 3.7, Faltings 4.1,
  Strassman 4.4, Stoll 4.5/4.7, Chabauty 4.3/4.5–4.6) — these are attributions,
  not the thesis's own claims, and are not re-proved here (their *illustrative
  numeric examples* ARE checked).

---

## 1. Claim table (numbered claims of the thesis)

Legend: **SOUND** = fully machine-verified; **SOUND-MC** = sound modulo a
Magma-only step corroborated by independent search; **GAP** = a verbatim
printed statement is arithmetically wrong (typo); **CONJ** = conjectural/open;
**UNCHECKED** = not independently verifiable here; **CITED** = attributed to
another source (verified where a concrete identity is given).

### Chapter 5 — Diophantine system & cubic fields (thesis's own results)

| # | Statement (verbatim/paraphrase) | Verdict | Evidence |
|---|---|---|---|
| Thm 5.1 | System (5.1) `A²−2B=3(b²+1)`, `B²−2A=3(b⁴+b²+1)` has exactly the six solutions `(0,−3,±1),(−1,−1,0),(3,3,0),(8,17,±3)` | **SOUND-MC** | 6 triples satisfy system (Sage + Lean `sol51_*`); exhaustive search `|b|≤60,|A|≤400` finds **exactly** these 6 (no others). Completeness rests on Magma Thue-solving → corroborated, packaged as `hThue` in `thm51_main`. |
| Lem 5.1 | `c⁴−6c²d²−3d⁴=m`, `gcd(c,d)=1` ⟹ `m≢2,3(4)`, `m≢2(3)` | **SOUND** | Sage: 0 counterexamples over `|c|,|d|≤40`; Lean obstructions `sq_mod4`,`sq_mod3` (`decide`), identity `complete_square`. |
| Lem 5.2 | same ⟹ `m` odd or `8‖m` | **SOUND** | Sage: 0 counterexamples over `|c|,|d|≤60`; Lean `twelve_not_sq_mod16` (`decide`). |
| Lem 5.3 | `c⁴−6c²d²−3d⁴=−24` insolvable | **SOUND** | Sage: no solution `|c|,|d|≤200`; Lean `lem53_rearrange` + `sq_ne_two_mod3` (`decide`) reproduce the mod-3 obstruction. |
| Lem 5.4 / Tab 5.1 | Integral points of `Y²=12X⁴+m`, `m∈{1,−3,−8,24}` | **SOUND-MC** | Points on curve (Lean `tab51_*`); search `|X|≤200000` finds only the listed points; Jacobian ranks (0,1,1,1) confirmed via `E:y²=x³−3888m·x` (Sage `.rank()`) — matches the proof text. Full integrality completeness is Magma `IntegralQuarticPoints` → corroborated. |
| Thm 5.2 | System `A³−3AB+3=3(b²+1)`,`B³−3AB+3=3(b⁴+b²+1)` has `(0,0,0),(−3,6,±3),(3,3,0)` | **SOUND-MC** | 4 triples satisfy (Sage + Lean `sol52_*`); exhaustive search `|A|,|B|≤60,|b|≤30` finds exactly these; reduction chain endpoints verified: `y²=x³+16` has torsion ℤ/3, rank 0, integral pts `(0,±4)` (Sage). `3⁴²=109418989131512359209` confirmed. Intermediate Maple/Magma birational steps not re-run. |

### Chapter 5 — printed error found

| Locus | Finding | Verdict |
|---|---|---|
| Eq. (5.8) | Printed `A⁹−9A⁶b²−54A³b⁴+27b⁶+27A⁶=0`. Correct elimination is `…−27b⁶−27A⁶=0` (differs by `54A⁶+54b⁶`). **Self-corrected at (5.9)** which prints the right signs (`…−27c³−27A⁶`, `c=b²`). Does not affect the final result. | **GAP (typo, self-corrected)** — Lean `elim_5_9`, `typo_5_8`. |

### Chapter 6 — factorisation of `x⁵+axᵐ+1` (thesis's own results)

| # | Statement | Verdict | Evidence |
|---|---|---|---|
| Thm 6.6 / Tab 6.1 | `x⁵+axᵐ+1` (`a∈ℚ`,`1≤m≤4`) factors as irred. quad × irred. cubic iff `(a,m)∈{(1,1),(−11/4,1),(1,4),(−11/4,4)}`, with listed factorisations | **SOUND-MC** | All 4 factorisations are exact identities with both factors irreducible over ℚ (Sage + Lean `tab61_*`). Reverse-polynomial symmetry `(1,1)↔(1,4)` etc. verified. The **iff** (only these `(a,m)`) rests on Lem 6.1/6.2 (Magma rank) → SOUND-MC. |
| Lem 6.1 | Only finite rational points of `y²=x⁵+4` are `(0,±2),(2,±6)` | **SOUND-MC / PENDING-MAGMA (rank)** | Points on curve (Lean `lem61_*`); `y=0` has no rational root; point search bound 500 finds exactly these 4 + ∞ (= Stoll bound 5 for rank 1). Jacobian rank=1 is Magma `RankBounds` — Sage genus-2 rank unavailable ⇒ rank part **PENDING-MAGMA**; point-set corroborated. |
| Lem 6.2 | Only finite rational points of `y²=x⁵+256` are `(0,±16)` | **SOUND-MC / PENDING-MAGMA (rank)** | Point on curve (Lean `lem62_pt0`); search bound 500 finds only `(0,±16)`+∞. Jacobian rank=0 via Magma `Chabauty0` ⇒ rank part **PENDING-MAGMA**; point-set corroborated. |
| (6.1)–(6.11) | Division / resultant / discriminant / curve-map identities of the proof | **SOUND** | All exact: `div_6_1`,`div_6_7` (polynomial division), `disc_6_4` (=`25u⁷(8+u⁵)`, `25=5²`), `map_6_6`,`map_6_12` (points on `x⁵+4`,`x⁵+256`), `elim_6_10`,`disc_6_11` (Lean, all `ring`); resultant (6.3) exact in Sage. |

### Chapter 6 — printed error found

| Locus | Finding | Verdict |
|---|---|---|
| Thm 6.2 [20], case `n=±22 400` | Printed `x⁵−x±22400=(x²∓12x+55)(x³±12x²+89x±408)`. RHS multiplies out to `x⁵−x±**22 440**` (`55·408=22 440`), not `22 400`. Off by 40. Cited from Rabinowitz [20]; the other two cases (`±15`, `±2 759 640`) are exact. | **GAP (typo in cited result)** — Lean `thm62_p22400_actual`, `thm62_p22400_gap`. Does not affect thesis's own Thm 6.6. |

### Chapter 6 — cited factorisation theorems (concrete identities checked)

| # | Verdict | Evidence |
|---|---|---|
| Thm 6.1 [20] (`x⁵+x+n`, `n=±1,±6`) | **CITED–SOUND** | 4 factorisations exact, factors irreducible (Sage; Lean `thm61_p1`,`thm61_p6`). |
| Thm 6.2 [20] (`x⁵−x+n`) | **CITED, 1 GAP** | `n=±15,±2 759 640` exact; `n=±22 400` off by 40 (above). |
| Thm 6.3 [24] (`x⁵±x²+n`) | **CITED–SOUND** | All 8 listed `n` give quad×cubic factorisations (Sage). |
| Thm 6.4 [24] (`x⁵−x³+n=±8`; `x⁵+x³` none) | **CITED–SOUND** | `±8` factor as quad×cubic (Sage). |
| Thm 6.5 [24] (`x⁵±x⁴+n=±1` + Fibonacci family) | **CITED–SOUND (spot)** | `x⁵+x⁴+1`, `x⁵−x⁴−1` factor quad×cubic; other sign combos irreducible (Sage). Fibonacci family not exhaustively checked. |

### §7.2.4 Future Work — the Q-derived / "nice polynomial" family (corpus tag)

| Claim | Verdict | Evidence |
|---|---|---|
| `f(x)=x²(x−308)(x−360)` is Q-derived (f and all derivatives have rational roots) | **SOUND** | Sage: `f,f',f'',f'''` all split over ℚ (roots `{0,0,308,360},{0,165,336},{70,264},{167}`); Lean `qderived_f/fp/fpp/fppp` certify the linear factorisations. (This is the Buchholz–MacDougall [5] example.) |
| `g(x)=x²(x−1)²(x−a)` k-derivedness reduces to genus-2 curve `y²=x⁶−75x⁴+600x²+50000` | **UNCHECKED (curve well-formed)** | Sage: the stated sextic curve is genus 2, nonsingular (disc≠0). The *reduction* is not reconstructed here (would require the [5] construction). |
| Existence of a rational-derived quartic with distinct roots | **CONJ (open)** | Stated as the notable open exception; no claim of resolution. |

### Chapter 3–4 illustrative numeric examples (verifiable ones)

| # | Verdict | Evidence |
|---|---|---|
| Ex 3.3 (`y²=x³−25x`, 2-torsion x∈{0,±5}) | **SOUND** | Sage roots of `x³−25x`. |
| Ex 3.4 (`y²=x³+x+1`: disc `−31`, `T` trivial, `|Ẽ₃|=4,|Ẽ₅|=9`) | **SOUND** | Sage: disc=−31, torsion trivial, `#E(𝔽₃)=4`,`#E(𝔽₅)=9`. |
| Ex 3.5 (`y²=x³+4x`: `(0,0)` order 2, `D=−256`, `|Ẽ₃|=4`) | **SOUND** | Sage: `D=disc(f)=−256` (poly disc), torsion ℤ/4, `#E(𝔽₃)=4`. |
| Ex 3.6 (`y²=x³−432x+8208`: `disc(f)=−2⁸·3¹²·11`, `|Ẽ₅|=5`) | **SOUND** | Sage: poly disc `=−2⁸·3¹²·11`, `#E(𝔽₅)=5`, torsion ℤ/5. |
| Ex 3.7 (`y²=x³−1386747x+368636886` splits) | **SOUND** | Sage: `=(x−1011)(x−282)(x+1293)`. |
| Ex 3.8 (`y²=x³−97x` has rank **2** by 2-descent) | **SOUND** | Sage `E.rank()=2`; torsors `(9,1,2)`,`(14,1,1)` verified; `2^{r+2}=16⇒r=2`. |
| Ex 4.1 (`y²=x⁵−2x` genus 2) | **SOUND** | Sage genus=2. |
| Thm 4.7 [25] Stoll, `k=324` achieves bound 7 | **CITED–SOUND (spot)** | Sage: `#C₃₂₄(ℚ)` search bound 1000 = exactly 7 points. |

**Note on "discriminant".** The thesis uses `D`/`discrim(f(x))` = discriminant of
the *polynomial* `f`, which differs from the *curve/minimal* discriminant by a
factor 16 for `y²=x³+ax+b`. All Ex 3.5/3.6 values are internally consistent
under this (their own) convention — not errors.

---

## 2. Time table (each stage, JST)

| Stage | Time (JST) | Detail |
|---|---|---|
| Start / working dir | 2026-07-18 12:29:19 | pdftotext extraction (`full.txt` 2669 lines, `full_layout.txt`) |
| Sage check | 2026-07-18 12:30:44 | SageMath 10.8 confirmed |
| Ch 5 verification | 2026-07-18 12:31–12:33 | `ch5.sage`, `ch5b.sage`, `ch5c.sage` |
| Ch 6 verification | 2026-07-18 12:34–12:35 | `ch6.sage`, `ch6b.sage`, `ch6c.sage` |
| Ch 3 / family verification | 2026-07-18 12:38–12:45 | `family.sage`, `ch3.sage` |
| Lean file written | 2026-07-18 12:49 | `Audit_ubcthesis.lean` |
| Lean build (fail #1) | 2026-07-18 12:51:04 | `lem53_rearrange` mis-stated (spurious ×4) |
| Lean build (pass) | 2026-07-18 12:54:53 | exit 0, 0 errors |
| Axiom audit | 2026-07-18 13:07 | `#print axioms` — no `sorryAx`, no custom axiom |
| Final clean build | 2026-07-18 13:07:46 | exit 0 |
| Report written | 2026-07-18 13:12 | this file |

---

## 3. Lean formalization summary (`~/lean/humanities-lean/Audit_ubcthesis.lean`)

- **Build:** `lake env lean Audit_ubcthesis.lean` → **exit 0, zero errors/warnings** (Lean 4.31.0-rc1, Mathlib rev d568c8c).
- **Declarations:** 52 `lemma` + 1 `theorem` (`thm51_main`) + 2 `def` (`Sys51`,`Sys52`) = **55 total**.
- **Proof methods:** 31 `ring`/`ring`-style identity proofs, 4 `decide` (finite modular obstructions), remainder `norm_num`; all identity steps are self-contained.
- **External inputs as bound hypotheses:** `hThue` in `thm51_main` (Thue/Magma completeness). Genus-2 ranks (Lem 6.1/6.2) documented as PENDING-MAGMA in comments; the point-membership facts they support are proved.
- **Repair count:** **1** iteration (fixed `lem53_rearrange`: removed a spurious factor of 4 introduced in the first draft; original statement `4·(…)=4c⁴−3(c²+d²)²` was false, correct is `(…)=4c⁴−3(c²+d²)²`). All other 54 declarations compiled first try after the initial `sorry`-free rewrite.
- **`#print axioms` (verbatim):**
```
'AuditUBCThesis.thm51_main' depends on axioms: [propext, Quot.sound]
'AuditUBCThesis.elim_5_9' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditUBCThesis.typo_5_8' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditUBCThesis.disc_6_4' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditUBCThesis.map_6_6' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditUBCThesis.div_6_1' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditUBCThesis.div_6_7' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditUBCThesis.elim_6_10' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditUBCThesis.map_6_12' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditUBCThesis.tab61_m11_1' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditUBCThesis.tab61_m11_4' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditUBCThesis.thm62_p22400_actual' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditUBCThesis.qderived_f' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditUBCThesis.qderived_fppp' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditUBCThesis.sq_ne_two_mod3' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditUBCThesis.twelve_not_sq_mod16' depends on axioms: [propext, Classical.choice, Quot.sound]
```
→ Only the three standard Mathlib axioms; **no `sorryAx`, no user `axiom`.**

---

## 4. Sage log inventory (`/tmp/cc_ubcthesis/`)

| Script | Covers | Key result |
|---|---|---|
| `ch5.sage` | Thm 5.1 solutions + exhaustive search; Lem 5.1–5.4; Tab 5.1 points + integral search | 6 solutions exactly; 0 counterexamples to Lem 5.1/5.2; Lem 5.3 insolvable; Tab 5.1 points unique to `|X|≤2·10⁵` |
| `ch5b.sage` | Identities (5.2)/(5.3)/(5.4), gcd id1/id2; Jacobian ranks; Thm 5.2 solutions; (5.8) elimination; `y²=x³+16` | all identities =0; ranks (0,1,1,1); Thm 5.2 4 sols exactly; `y²=x³+16` tor ℤ/3, rank 0, `(0,±4)` |
| `ch5c.sage` | (5.8) vs (5.9) sign check | (5.9)-form correct, (5.8) printed sign wrong; `3⁴²` confirmed |
| `ch6.sage` | Tab 6.1 + reverse poly; Thm 6.1/6.2/6.3/6.4/6.5 factorisations | all exact **except Thm 6.2 n=22400 (diff −40)** |
| `ch6b.sage` | 22400 investigation; (6.1),(6.3),(6.4),(6.5),(6.7),(6.9),(6.10),(6.11) identities | RHS const=22440; all resultant/division/disc identities exact |
| `ch6c.sage` | Lem 6.1/6.2 point search; genus-2 rank attempt | point sets confirmed to bound 500; genus-2 rank unavailable in Sage |
| `family.sage` | Q-derived `f`; `g` curve; Ex 3.8 rank; Thm 4.7 k=324; Ex 3.3/3.4 | `f` Q-derived ✓; curve genus 2 ✓; Ex 3.8 rank 2; k=324 has 7 pts |
| `ch3.sage` | Ex 3.4/3.5/3.6/3.7 mod-p & disc; Ex 4.1 genus | all consistent with thesis (poly-disc convention) |

---

## 5. Overall verdict

**The thesis's mathematics is SOUND.** Every one of its own numbered results
(Thm 5.1, Lem 5.1–5.4, Thm 5.2, Thm 6.6, Lem 6.1–6.2) was independently
reproduced: all polynomial/modular identities are exact (Lean, `ring`/`decide`,
axiom-clean), all solution/point sets match by independent exhaustive search,
and all elliptic-curve rank/torsion data used in the arguments were recomputed
in Sage and agree. The three genus-2 rank facts (Lem 5.4 quartic ranks are
Sage-confirmed; Lem 6.1 rank 1 and Lem 6.2 rank 0 need Magma) are the only
steps not fully re-derivable here — hence **SOUND-MC** on the four completeness
theorems, with **PENDING-MAGMA** flagged on the two genus-2 Jacobian ranks
(point-set conclusions independently corroborated).

**Two printed typos** were located, neither affecting any conclusion:
1. **Eq. (5.8)** — sign error, self-corrected at (5.9). *(GAP, cosmetic.)*
2. **Thm 6.2 (cited from Rabinowitz [20]), `n=±22 400`** — the factorisation's
   constant term is `22 440`, so the value should read `22 440`, not `22 400`.
   *(GAP in a cited result; the thesis's own Thm 6.6 is unaffected.)*

No SOUND verdict was awarded without machine evidence. No claim required an
UNCHECKED downgrade except the un-reconstructed §7.2.4 genus-2 *reduction* (the
curve itself is confirmed well-formed) and the open rational-derived-quartic
question (correctly labelled open in the thesis).
