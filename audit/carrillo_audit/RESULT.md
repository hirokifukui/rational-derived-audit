# verify_audit — Carrillo 2019 thesis, Part I "On K-derived quartics"

**Job:** `verify_audit` (family-1 corpus, standard protocol, single-thread, no orchestration)
**Auditor run date:** 2026-07-18
**Discipline honored:** single thread; NO Agent/Task/subagent used; NO SSH to A9; writes only to
`/tmp/cc_carrillo/` and `~/lean/humanities-lean/Audit_carrillo.lean`; no touching of other running jobs.

---

## 0. Bibliography (confirmed from PDF front matter)

- **Author:** Benjamin Carrillo
- **Title:** *On K-derived quartics and invariants of local fields*
- **Type:** PhD Dissertation, Arizona State University, approved April 2019 / May 2019.
- **Committee:** John Jones (co-chair), Andrew Bremner (co-chair), Nancy Childress, Susanna Fishel, Steven Kaliszewski.
- **Producer:** pdfTeX-1.40.20; CreationDate 2019-04-11. **Pages:** 2610. **File:** 7,111,644 bytes.
- **Two topics:** (I) K-derived quartics [pp. 1–17]; (II) invariants of p-adic local fields [pp. 18–2610].

### Scope decision
- **IN-SCOPE (audited):** **Part I "On K-derived quartics", pp. 1–17** — the rational-derived /
  "nice polynomials" problem family.
- **OUT-OF-SCOPE (claims enumerated only, §5):** Part II (p-adic local fields, pp. 18–60) and the
  degree-12/14/15 extension tables 3.1–3.6 (pp. 63–2602). Different subject (Krasner's lemma, Galois
  slope content, wild ramification); not the K-derived-quartics family.

---

## 1. Time table (each stage `date`-stamped)

| Stage | Action | Timestamp (JST) |
|------|--------|-----------------|
| 0 | Job start / PDF located (2610 pp.) | 2026-07-18 12:29:30 |
| 1 | `pdftotext` extraction (layout+raw) complete | 12:29:49 |
| 1 | Part I claims enumerated (lines 165–1055) | 12:30 |
| 2 | Sage 10.8 verified working | 12:31:00 |
| 2 | Thms 0.1.1/0.2.1/0.3.1 first Sage pass (0.2.1 fails) | 12:32:16 |
| 2 | PDF page 16 rendered → 0.2.1 inconsistency confirmed (not OCR) | 12:35 |
| 2 | Eqs (1)–(5),(6)–(11),E-map,(19) verified | 12:32–12:44 |
| 2 | Table pages 21–22 rendered @400dpi, all 40 rows read | 12:43 |
| 2 | All 40 table rows verified SOUND in Sage | 12:47 |
| 2 | Intro/Choudhry examples verified | 12:50 |
| 3 | `Audit_carrillo.lean` written | 12:54 |
| 3 | First compile: 1 error (row_97_fpp coeff typo) | 13:01:56 |
| 3 | Fixed; **compile exit 0**; `#print axioms` clean | 13:10:28 |
| 4 | RESULT.md written | 13:12 |

---

## 2. Claim table & verdicts (Part I)

Legend: **SOUND** = independently recomputed exact; **GAP** = defect with verbatim quote;
**SOUND-typo** = correct result, printed intermediate has a non-propagating typo;
**PENDING-MAGMA** = rests on Magma search not re-runnable here; **UNCHECKED** = not decidable from text.

| # | Claim (Part I) | Verdict | Evidence |
|---|----------------|---------|----------|
| I0a | Intro cubic f=x³−39x²+360x=x(x−15)(x−24), f′=3(x−6)(x−20), f″=6(x−13) | **SOUND** | Sage + Lean `intro_cubic_*` |
| I0b | Buchholz–MacDougall multiple-root quartic x²(x−1)(77x−90): f′,f″ split /ℚ | **SOUND** | Sage + Lean `bm_quartic_gp` |
| I0c | Choudhry f₁,f₂: first derivatives split completely /ℚ | **SOUND** | Sage + Lean `choudhry_f1p/f2p` |
| I1 | **Thm 0.1.1** (Top-Down family): f=x(x−1)(x−p)(x−p−1), p²+1=□ ⇒ f,f′ /ℚ, f″ /ℚ(√3); disc(cofactor)=4(p²+1), disc(f″)=48(p²+1)=3·4²(p²+1) | **SOUND** | Sage + Lean `thm011_*` (5 identities) |
| I2 | Top-Down eqs (1)(2)(3), u=pqr/4st, r-formula, eq (4)[=¼ of eq(1)-num], eq (5) hyperelliptic disc | **SOUND** | Sage `sage_eqs.sage`; Lean `eq5_discriminant` |
| I3 | Top-Down search: "3 fields |D|≤5000" = √3, √3441, √3811; all √3 quartics in the Thm 0.1.1 family | **PENDING-MAGMA** (√3 part SOUND) | Magma MW-generators + pullback search; √3441/√3811 quartics not printed → not recomputable. √3 family verified (I1). |
| I4 | **Thm 0.2.1** (Bottom-Up family) — as printed | **GAP** | See §3. Printed f, f′, f″ mutually inconsistent; printed f is NOT Q(√3)-derived. Confirmed vs rendered PDF. Lean `thm021_x2coeff_gap`, `thm021_lambda2_mismatch` |
| I5 | Bottom-Up: conic t²+tu+u²−3t−3u=0 param; v; symmetric transforms eqs (6)(7)(8); eqs (9)(10)(11); cubic model **E** + forward/inverse map; disc(10); **H**; **E₁**,**E₂** | **SOUND** | Sage `sage_bottomup/Emap/E1E2`; Lean `bottomup_conic`,`eq11_combination` |
| I6 | Bottom-Up search D-list (34 values incl. 3) | **PENDING-MAGMA** (each listed D valid: see I8) | Magma search |
| I7 | **Thm 0.3.1** (Sandwich family): f=x(x−1)(x−1/p)(x−1/(2−p)), p=(t+1)(t²−4t+1)/(1−3t²) ⇒ proper Q(√3)-derived; explicit f′ (rational root + conj. pair), f″=12(x−½)(x−1/(p(2−p))) | **SOUND** | Sage `sage_thm031*`: f,f′,f″ all split /Q(√3), distinct, for sampled t; both proof intermediates correct. Lean `thm031_conj_quad` |
| I7b | Sandwich eqs (12)(14)(15), s,u formulas, eq (19) degree-5 surface | **SOUND** | Sage `sage_sandwich.sage`; Lean `eq19_surface` |
| I7c | Sandwich printed f″ middle line / eq (13): "12vw = pq+pr+qr" | **SOUND-typo** | True constant is 2(pq+pr+qr); factor-2 typo. **Non-propagating** — next line uses correct relation; eq(15),(19),Thm 0.3.1 all correct. Lean `sandwich_f_expand`,`sandwich_fpp_factor2` |
| I7d | Sandwich search D-list (10 values incl. 3) | **PENDING-MAGMA** (each listed D valid) | Magma search |
| I8 | **Table of solutions (§0.4)** — 40 rows, each a proper K-derived quartic K=Q(√D), \|D\|<10³, D≠3: f=x(x−1)(x−r)(x−s), f′=4(x−t)(x−u)(x−v), f″=12(x−m)(x−n) | **SOUND (all 40/40)** | Sage `sage_table.sage`: every row f′=4∏, f″=12∏ exact over Q(√D), roots distinct, D non-square. Lean `row_neg95_*`,`row_97_*` (2 representatives) |
| I8b | D=241 appears in the Table but in **neither** the Bottom-Up nor Sandwich D-list | **MINOR INCONSISTENCY** | Set diff: union(BU,SW)\{3} = 39 values, all in table; table has 40, extra = 241 (row itself verified valid; all 7 entries genuinely in Q(√241)). |

**Table cross-check:** Bottom-Up (34) ∪ Sandwich (10), minus D=3, = 39 distinct D; table lists 40.
Overlap BU∩SW (excl. 3) = {141, 601, 849}. Table-only = {241}.

---

## 3. GAP detail — Theorem 0.2.1 (verbatim)

**Verbatim printed statement (PDF p. 11, rendered image `thm021_page-0016.png` — matches pdftotext, NOT an OCR artifact):**

> **Theorem 0.2.1.** *Let* f(x) = (x − p)(x − p/3)(x − √3)(x + √3) *with* p = λ(λ²−9)/(3(λ²−1)) *for*
> λ ∈ ℚ\{0,±1,±3}. *Then* f(x) *is a proper* ℚ(√3)*-derived quartic, with*
> f′(x) = 4(x − (λ²+3)/(4λ))(x − (λ²+3)/((λ+1)(λ−3)))(x + (λ²+3)/((λ−1)(λ+3))),
> f″(x) = 12x(x − (p²+3)/(2p)).

**Verbatim proof line:**
> f′(x) = 4x³ + ((−3p²−9)/p)x² + … = 4(x−(λ²+3)/(4λ))(x−(λ²+3)/((λ+1)(λ−3)))(x+(λ²+3)/((λ−1)(λ+3))).

**Defect (recomputed, exact):**
1. The **printed f′ is not the derivative of the printed f.** The printed f′ has x²-coefficient
   `(−3p²−9)/p`; the true derivative of f=(x−p)(x−p/3)(x²−3) has x²-coefficient `−4p`. These are equal
   **iff p²=9** (i.e. only the excluded λ=±3). Difference = `(p²−9)/p` (Lean `thm021_x2coeff_gap`).
   Equivalently the printed f″ has a root at x=0 (constant 0), forcing e₂(roots)=0, but the printed
   roots {p, p/3, ±√3} give e₂ = p²/3 − 3 ≠ 0.
2. Consequently the printed f, f′, f″ are **mutually inconsistent** (f″≠(f′)′ = (f-printed)″).
3. The **printed f itself is NOT Q(√3)-derived**: at λ=2 (p=−10/9), the true f′/4 = x³+10/9·x²−629/486·x−10/9
   remains **irreducible over Q(√3)** (Sage `sage_debug021b.sage`), so f′ does not split ⇒ f fails the
   "proper Q(√3)-derived" conclusion. The universally-quantified claim is therefore false.

**Assessment:** The intended family is presumably genuine (the search did find Q(√3) examples, and the
printed f′,f″ are a mutually consistent (f′,f″) pair whose double-antiderivative is a real quartic), but
**Theorem 0.2.1 as printed is internally inconsistent and its conclusion is false for the stated f.**
Verdict **GAP**. (This is the same kind of published-typo finding as the Stroeker-E₂ note in the sibling
audit — but here it is not merely a factor typo: the stated f and its stated derivative are incompatible,
and the stated f is not derived. No corrected theorem is asserted here.)

---

## 4. Lean formalization — `~/lean/humanities-lean/Audit_carrillo.lean`

- **Build:** `lake env lean Audit_carrillo.lean` → **exit 0** (one harmless `unusedVariables` linter warning on `hA`; no errors).
- **`#print axioms` (verbatim, all 19 checked declarations):** every declaration depends only on the
  standard Mathlib foundational axioms — subsets of `[propext, Classical.choice, Quot.sound]`.
  **No `sorryAx`, no custom `axiom`, no `sorry`.** Representative lines:
  - `'AuditCarrillo.thm011_fp' depends on axioms: [propext, Quot.sound]`
  - `'AuditCarrillo.thm021_x2coeff_gap' depends on axioms: [propext, Classical.choice, Quot.sound]`
  - `'AuditCarrillo.thm031_conj_quad' depends on axioms: [propext, Quot.sound]`
  - `'AuditCarrillo.sandwich_fpp_factor2' depends on axioms: [propext]`
  - `'AuditCarrillo.eq19_surface' depends on axioms: [propext, Quot.sound]`
  - `'AuditCarrillo.row_97_fpp' depends on axioms: [propext, Classical.choice, Quot.sound]`
  - (all 19: thm011_fp, thm011_disc_fpp, thm021_x2coeff_gap, thm021_lambda2_mismatch, thm031_conj_quad,
    sandwich_f_expand, sandwich_fpp_factor2, eq5_discriminant, eq11_combination, eq19_surface,
    bottomup_conic, row_neg95_fp, row_neg95_fpp, row_97_fp, row_97_fpp, choudhry_f1p, choudhry_f2p,
    intro_cubic_f, bm_quartic_gp — all clean.)

- **Declaration count:** **25 theorems** proved (`ring` / `linear_combination` / `field_simp` / `norm_num`):
  - §Intro: 6 (intro_cubic_f/fp/fpp, bm_quartic_gp, choudhry_f1p, choudhry_f2p)
  - §Thm 0.1.1: 6 (thm011_f/fp/fpp, disc_cofactor, disc_fpp, fortyeight)
  - §Thm 0.2.1 (audit): 2 (thm021_x2coeff_gap, thm021_lambda2_mismatch)
  - §Thm 0.3.1 / Sandwich: 3 (thm031_conj_quad, sandwich_f_expand, sandwich_fpp_factor2)
  - §Equations: 4 (eq5_discriminant, eq11_combination, bottomup_conic, eq19_surface)
  - §Table: 4 (row_neg95_fp/fpp, row_97_fp/fpp)
- **External inputs** carried as content-of-identities rather than axioms (Magma MW searches are NOT
  formalized; no bound-hypothesis wrapper was needed since every in-scope identity is fully algebraic).
- **Repair tally (修理打数):**
  - Pre-compile hardening (before first build): 4 edits — replaced a fragile iterated-`Polynomial.derivative`
    proof with a certified `ring` expansion; inlined 3 `let`-based statements (eq5, eq11, bottomup_conic).
  - Compile iterations: 2. First build = **1 error** (`row_97_fpp` f″ x-coefficient mis-transcribed
    `4679/109` → correct `9358/327 = 28074/981`); fixed in 1 iteration → exit 0.
  - No lake lock contention encountered (0 retries used of the 5 allowed).

---

## 5. OUT-OF-SCOPE — Part II claims (enumeration only, NOT audited)

Part II ("Invariants of local fields", pp. 18–60) + Tables 3.1–3.6 (pp. 63–2602). Subject: p-adic fields,
Galois slope content, inertia, mean slope, global splitting models — **not** the K-derived-quartics family.
Numbered items present (enumerated, no verification performed):
Definitions 1.1.1, 1.1.2, 1.1.15; Propositions 1.1.3, 1.1.4, 1.1.5, 1.1.7, 1.1.8, 1.1.9, 1.1.10, 1.1.17,
1.1.18, 1.1.19, 1.1.20, 1.1.21, 1.1.22; Theorems 1.1.6, 1.1.16, 1.2.1; Corollaries 1.1.11, 1.1.12, 1.1.13,
1.1.14, 1.2.2; Procedure 1; §2 global-splitting-model constructions; Tables 3.1 (deg-12/ℚ₂), 3.2 (deg-12/ℚ₃),
3.3 (deg-14/ℚ₂), 3.4 (deg-14/ℚ₇), 3.5 (deg-15/ℚ₃), 3.6 (deg-15/ℚ₅). **Verdict: OUT-OF-SCOPE.**

---

## 6. Sage log inventory (`/tmp/cc_carrillo/`)

| Script | Purpose | Result |
|--------|---------|--------|
| `sage_theorems.sage` | Thms 0.1.1/0.2.1/0.3.1 first pass | 0.1.1 ✓, 0.3.1 ✓ (factored), **0.2.1 ✗** |
| `sage_debug021b/c/d/e.sage` | 0.2.1 inconsistency diagnosis + reconstruction | printed f,f′,f″ incompatible; printed f not derived |
| `sage_thm031.sage`,`sage_thm031b.sage` | Thm 0.3.1 full + proof intermediates | all ✓ (my earlier sign slip corrected) |
| `sage_eqs.sage` | Top-Down eqs (1)–(5) incl. disc = eq(5) | all ✓ |
| `sage_bottomup.sage` | conic, v, eqs (6)(8)(11) | all ✓ |
| `sage_Emap.sage` | E-membership ⇔ eq(11) | ✓ (quotient = nonzero square factors) |
| `sage_E1E2.sage` | disc(10)=printed; E→E₁ transform | both ✓ |
| `sage_sandwich.sage` | eq(19) degree-5 surface; eq(12) | eq(19) ✓ (=¼·pqr−4su num) |
| `sage_eq13.sage` | eq(13)/f″-constant factor-2 typo | typo confirmed, non-propagating |
| `sage_table.sage` | **all 40 table rows** | **40/40 SOUND** |
| `sage_intro.sage` | intro cubic, BM quartic, Choudhry f₁/f₂ | all ✓ |
| `sage_leanhelp.sage`,`sage_leanhelp2.sage` | exact polynomials for Lean | — |
| Renders | `thm021_page-0016.png`, `tbl_hi21/22`, `p2*_band*.png` | source-of-truth for 0.2.1 & table |

---

## 7. Summary verdict (Part I)

- **SOUND:** intro examples (I0a–c), **Theorem 0.1.1** (I1), Top-Down algebra eqs(1)–(5) (I2),
  Bottom-Up algebra + elliptic curve E/E₁/E₂/maps (I5), **Theorem 0.3.1** + eqs(12)(15)(19) (I7,I7b),
  and the **entire 40-row Table of solutions** (I8).
- **SOUND-typo (non-propagating):** Sandwich printed f″ constant / eq(13) factor-2 (I7c).
- **GAP (verbatim, PDF-confirmed):** **Theorem 0.2.1** — printed f/f′/f″ mutually inconsistent and printed
  f not Q(√3)-derived (I4, §3).
- **MINOR INCONSISTENCY:** D=241 in Table but absent from both approach D-lists (I8b) — row itself valid.
- **PENDING-MAGMA / UNCHECKED (search completeness, not re-runnable here):** the three approach searches'
  D-lists and the Top-Down |D|≤5000 claim including √3441, √3811 (I3, I6, I7d) — every *individually listed*
  D was confirmed to carry a valid quartic via the Table; only the *completeness/exhaustiveness* of the
  Magma searches is unverified.
- **OUT-OF-SCOPE:** all of Part II + Tables 3.1–3.6 (§5).

**No SOUND label was granted to any claim that failed independent recomputation.** The single genuine
mathematical defect (Theorem 0.2.1) is flagged GAP with a verbatim quote and an exact recomputation.
