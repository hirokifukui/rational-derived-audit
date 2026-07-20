# Audit Report — verify_audit (family 1 corpus, standard protocol)

## Bibliography (confirmed from PDF front matter)

- **Title:** The parameterization of nice and Q-nice polynomials with four roots
- **Authors:** H Anton¹ᵃ, S H Sapar¹²ᵇ, M A M Johari²
  - ¹ Institute for Mathematical Research, Universiti Putra Malaysia, 43400 Serdang, Selangor
  - ² Department of Mathematics, Faculty of Science, Universiti Putra Malaysia, 43400 Serdang, Selangor
- **Venue:** 3rd International Conference on Mathematical Sciences and Statistics;
  J. Phys.: Conf. Ser. **1132** (2018) 012002 (IOP Publishing, Open Access, CC-BY 3.0)
- **DOI:** 10.1088/1742-6596/1132/1/012002
- **Length / scope:** 7 pages, single self-contained conference paper. Entire paper is
  in-scope (problem family = nice / Q-nice polynomials with four roots). No OUT-OF-SCOPE material.

Definitions used by the paper:
- *nice* — a univariate polynomial all of whose coefficients, and all roots of both `p` and `p'`,
  are **integers**.
- *Q-nice* — coefficients, roots, and critical points are **rational**.
- *totally nice* — roots of `p, p', …, p^(d-1)` are all integers (mentioned, not developed).

---

## 1. Claim inventory (verbatim-anchored) and verdicts

| # | Claim (paper label) | Statement (abridged) | Verdict | Evidence |
|---|---|---|---|---|
| E1 | Eq. (1) | `p(x)=x^{m0}(x−a)^{m1}(x−b)^{m2}(x−c)^{m3}`, one root shifted to 0 | SOUND (definitional) | structural; used throughout |
| E2 | Eq. (2) | `p'(x)=d·x^{m0−1}(x−a)^{m1−1}(x−b)^{m2−1}(x−c)^{m3−1}(x−q)(x−r)(x−s)` | SOUND | Sage C1: exact division verified for 5 multiplicity tuples |
| L1 | **Lemma 1.1** + Eqs (3),(4),(5) | four-root `p` (integer roots) is nice ⇔ ∃ integers `q,r,s` with the three symmetric-function relations | SOUND | Sage C1 (symbolic Vieta, 5 tuples); Lean `lemma11_deriv_quartic`, `lemma11_relations_quartic` (d=4 backbone, `ring`/`linear_combination`) |
| T1 | **Theorem 2.1** — construction, Eqs (6)–(11) | closed forms for `a,b,c,q,r,s` in `m0,m1,m2,m3,u` **satisfy the system (3),(4),(5)** identically | SOUND | Sage C2 (symbolic identity = 0); Lean `thm21_eq3/eq4/eq5` (`ring`) |
| T1-iff | **Theorem 2.1** — "**if and only if**" characterization of *all* nice 4-root polynomials | GAP | see §3 (verbatim quotes) |
| X1 | Example 1 (`m=(2,7,1,3)`, `u=−2`) incl. Eq. (24) | `p(x)=x²(x−259376)⁷(x+559000)(x+226200)³`, listed coeffs, `p'` factorization | SOUND | Sage C3: all coeffs match, `p'` factorization identity `True` |
| X2 | Example 2 (`m=(3,5,1,2)`, `u=5`) | `p(x)=x³(x+169125)⁵(x+109725)(x+85690)²`, listed coeffs, `p'` factorization | SOUND | Sage C4: all coeffs match, `p'` identity `True` |
| X3 | Example 3 — Q-nice (`m=(1,1,2,2)`, `u=1/7`) | rational `p(x)`, listed coeffs, factored form, `p'` factorization | SOUND | Sage C5: all coeffs match, roots & `p'` identity `True` |

Verdicts also encoded in Lean: `example1_system`, `example2_system`, `example3_system`
(the sextuples satisfy (3),(4),(5) by `norm_num`).

### Transcription defect (does not change any verdict)
- **Eq. (8)** as printed reads `c = (1/u)·d·(du−um1−d)·W·(d−m2)·u` — the trailing `·u` makes it
  inconsistent with the parameterization (12) and with every worked example. The intended formula is
  `c = d(d−m2)·L·W / u` (net factor `1/u`). Sage confirms: the literal-(8) reading **fails** relation
  (5) (`m0·a·b·c − d·q·r·s ≠ 0`), while the corrected reading satisfies all three (see `sage_partA.log`).
  Every numerical example uses the corrected reading and reproduces exactly.
- Intermediate steps have minor OCR/print slips with no effect on the final formulas:
  Eq. (19) `− d²m1  2 d²m2` (missing operator), Eq. (23) `dum1²  dum1 m2` (missing `−`). The final
  (6)–(11) are internally consistent and pass all checks.

---

## 2. Proof-structure summary (3–5 lines per result)

**Lemma 1.1.** Writes `p` in form (1); its derivative (2) has a fixed part
`x^{m0−1}(x−a)^{m1−1}(x−b)^{m2−1}(x−c)^{m3−1}` and a residual cubic `(x−q)(x−r)(x−s)`.
Matching the residual-cubic coefficients (Vieta) against the derivative expansion yields exactly
the three symmetric relations (3),(4),(5). `p` is nice iff that residual cubic has integer roots,
i.e. iff integers `q,r,s` satisfying (3)–(5) exist. (Attributed to Groves [5–7].)

**Theorem 2.1.** Sets `a=qu, b=rv, c=ds/(m0uv)` (12); substitutes into (3) to solve for `s` (13);
substitutes into (4) to get a quadratic (15) in `q,r`; **chooses** `v=d/(d−m2)` so the `r²`-coefficient
vanishes (16); solves the resulting linear relation, **letting** `r,s` be a specific factor pair of (19),
back-solves for `q` (23); and reassembles `a,b,c` via (12) to obtain (6)–(11). Three numerical
substitutions (two nice, one Q-nice) illustrate the family.

---

## 3. GAP — verbatim justification for T1-iff

Theorem 2.1 is stated (p. 2, l. 115–116) as an equivalence:
> "a polynomial `p(x)=x^{m0}(x−a)^{m1}(x−b)^{m2}(x−c)^{m3}` of degree `d = m0+m1+m2+m3`
> with four roots **is nice if and only if** [Eqs (6)–(11)] where `u` is a nonzero arbitrary parameter."

Neither direction of the "iff" is established as written:

- **Necessity ("only if" — every nice 4-root polynomial has this form) is not proved.** The derivation
  restricts the solution set by a free *choice*:
  > (p. 3) "One solution of (15) is obtained quite simply by taking `v = d/(d−m2)` that is when the
  > coefficient of `r²` in this equation vanishes."
  and by selecting one factorization of the product relation (19):
  > (p. 4) "Based on (19), we let `r = (…)` and … `s = (…)`."
  These pick **one** 1-parameter sub-family of the 2-parameter solution variety; nothing shows every
  nice four-root polynomial arises this way. So the `⇒` direction is unsupported.

- **Sufficiency ("if") is overstated for the *nice* (integer) case.** The proof's `(⇐)` reads in full:
  > (p. 5) "With these values of `a, b, c, q, r, and s` where `u` is an arbitrary parameter, a nice
  > polynomial … is obtained."
  Niceness additionally requires `a,b,c,q,r,s ∈ ℤ`. The formulas give `q=−dWK/u`, `c=d(d−m2)LW/u`
  (factor `1/u`), which are **not** integers for arbitrary `u`; the parameter must be chosen so all six
  are integers (the paper itself does this — `u=−2`, `u=5` — and for Q-nice picks `u=1/7`). Hence "`u`
  is an arbitrary parameter" is false for the nice case; only the *algebraic identity* `(6)–(11) ⟹
  system (3)–(5)` is unconditional (and is what we verified).

**Net:** the **construction** in Theorem 2.1 is SOUND — it provably yields solutions of the Lemma-1.1
system, and thus (for integer-valued choices of `u`) genuine nice/Q-nice polynomials with four roots,
as the three worked examples confirm exactly. The **"if and only if" characterization of all nice
four-root polynomials is a GAP** (necessity unproven; "arbitrary `u`" sufficiency incorrect). This does
not contradict the paper's Conclusion, which only claims that families "can be constructed."

---

## 4. Time table (each stage timestamped, JST)

| Stage | Action | Timestamp (2026-07-18) |
|---|---|---|
| 0 | Start / setup, path check | 12:29:02 |
| 1 | PDF text extraction (pdftotext) | 12:29:06 |
| 2a | Sage Part A: Lemma 1.1 (Vieta) + Theorem 2.1 identity | 12:31:10 |
| 2b | Sage Part B: three numerical examples | 12:32:03 / rerun 12:32:13 |
| 3 | Lean file authored; build attempts (2 repair rounds) | 12:35 – 13:11 |
| 3f | Lean final clean build (`LEAN_EXIT=0`, 0 errors/0 warnings) | 12:54:41 → 13:11:20 |
| 3g | Rebuild capturing `#print axioms` (`LEAN_EXIT=0`) | 13:11:49 → 13:21:26 |
| 4 | RESULT.md finalized | 13:22 |

---

## 5. Lean formalization — `~/lean/humanities-lean/Audit_qnice.lean`

- **Declarations (8 total):** `lemma11_deriv_quartic` (lemma), `lemma11_relations_quartic`,
  `thm21_eq3`, `thm21_eq4`, `thm21_eq5`, `example1_system`, `example2_system`, `example3_system`.
- **Proof methods:** `ring` (derivative expansion + the three Theorem-2.1 system identities),
  `linear_combination` (Lemma 1.1 coefficient comparison from `C`-lifted relations),
  `norm_num` (three numerical instances).
- **External inputs bound as hypotheses:** Lemma 1.1's symmetric relations (3),(4),(5) for the
  general-multiplicity case are the only external input (the paper cites Groves); the `d=4` backbone
  is proven outright.
- **Repair count (repair rounds to green):** **2**
  1. Lemma 1.1 coefficient comparison rewritten (coeff-`simp`+`linarith` → `linear_combination`
     from `C`-lifted relations, forward direction); `maxHeartbeats` bumped on `thm21_eq3/eq4`
     (default 200000 was hit by `ring` on Eq. (4)).
  2. `set_option … in` moved to precede the doc-comment (parse error).
  Final build: 0 errors, 0 warnings, `LEAN_EXIT=0`.
- **`#print axioms` (verbatim):**
  ```
  'AuditQnice.lemma11_deriv_quartic' depends on axioms: [propext, Classical.choice, Quot.sound]
  'AuditQnice.lemma11_relations_quartic' depends on axioms: [propext, Classical.choice, Quot.sound]
  'AuditQnice.thm21_eq3' depends on axioms: [propext, Quot.sound]
  'AuditQnice.thm21_eq4' depends on axioms: [propext, Quot.sound]
  'AuditQnice.thm21_eq5' depends on axioms: [propext, Quot.sound]
  'AuditQnice.example1_system' depends on axioms: [propext, Classical.choice, Quot.sound]
  'AuditQnice.example2_system' depends on axioms: [propext, Classical.choice, Quot.sound]
  'AuditQnice.example3_system' depends on axioms: [propext, Classical.choice, Quot.sound]
  ```
  Only the three standard Lean/Mathlib axioms — **no custom `axiom`, no `sorry`.**

### Sage logs
- `/tmp/cc_qnice/verify.sage`      → `/tmp/cc_qnice/sage_partA.log` (Lemma 1.1 all-True; Theorem 2.1 residuals =0; literal-(8) fails)
- `/tmp/cc_qnice/verify_B.sage`    → `/tmp/cc_qnice/sage_partB.log` (Examples 1,2,3 coeffs+`p'` factorization all match)

---

## 6. Overall assessment

| Object | Verdict |
|---|---|
| Lemma 1.1 (+ Eqs 2,3,4,5) | **SOUND** |
| Theorem 2.1 construction (Eqs 6–11 satisfy the system) | **SOUND** |
| Theorem 2.1 as "iff" for *all* nice 4-root polynomials | **GAP** (necessity unproven; "arbitrary u" sufficiency false) |
| Example 1 (nice) | **SOUND** |
| Example 2 (nice) | **SOUND** |
| Example 3 (Q-nice) | **SOUND** |
| Magma-required steps | none (no PENDING-MAGMA) |
| Unchecked claims | none |
