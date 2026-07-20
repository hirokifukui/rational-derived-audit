# BLUEPRINT_STATUS — verify_audit

Champagne / `lean_formalization/verify_audit` — leanblueprint (Massot method, Tao
project style). Generated single-thread, no orchestration.

- Start: 2026-07-18 15:40:57 JST
- End:   2026-07-18 15:50:xx JST (incl. BK1995 chapter add + full re-verify)
- Source of truth: `CORPUS.md` (family ledger v2, frozen 2026-07-18).
- Style reference (read-only): `tao_blueprints/pfr/blueprint/src/`.

## Outputs
- `src/content.tex` (body), `src/web.tex`, `src/print.tex`,
  `src/macros/common.tex`
- `dep_graph.dot`
- `BLUEPRINT_STATUS.md` (this file)

## Compile check (standalone LaTeX)
`print.tex` neutralises the plasTeX commands (`\lean`, `\leanok`, `\uses`, …) and
compiles with plain `pdflatex`:

```
pdflatex -output-directory=/tmp/cc_bp_verify_audit print.tex   # x2 for cleveref
-> print.pdf, 17 pages, 292 KB, exit 0, 0 errors, 0 undefined references
```

`web.tex` targets the real `leanblueprint web` / plasTeX pipeline (needs the
`blueprint` package); it is not meant for plain pdflatex.

## Node census
- Total labelled environment blocks: **63**
  - **42 GREEN** (kernel-verified, `\lean{}` + `\leanok`)
  - **21 WHITE** (no `\lean`), of which **5 are meta/scaffolding**
    (`rem:theme`, `rem:legend`, `rem:tierb-scope`, `rem:bm-mode`, `rem:global`)
    → **16 genuine open-kernel math nodes**.
- **BLUE nodes (lean-but-unverified): 0.** All 13 audit Lean files carry a
  recorded kernel certificate (CORPUS v2: error 0 / sorry 0 / native_decide 0,
  all declarations std-3), so every `\lean{}` node is also `\leanok`.

### White (open-kernel) math nodes — the point of the graph
| node | why open | verdict |
|------|----------|---------|
| `def:E0` | orbit engine, CAS/MC only, not formalised | unifying discovery |
| `thm:bm-class` | BM 2000 audited in Sage only (no Lean file) | SOUND-MC |
| `thm:bm-thm2` | BM 2000, Sage only | conditional |
| `conj:bm-conj12` | explicit conjectures (Conj 2 proved by Flynn) | CONJ |
| `thm:bm-thm7` | BM 2000, Sage only | **GAP** |
| `thm:bm-table5` | BM 2000, Sage only | **GAP** (rank 1→2, m=33) |
| `rem:bm-obs1` | BM 2000, Sage only | ERRATUM (Obs 1 false + 3 typos) |
| `rem:carroll-refuted` | counterexample reconstructed by CAS/MC, not in Lean | **REFUTED** |
| `thm:bc-385` | 385-curve rank distribution rests on Magma | PENDING-MAGMA |
| `rem:carrillo-p3` | statement-level erratum (p/3 → 3/p) | ERRATUM |
| `thm:carrillo-search` | search exhaustiveness rests on Magma | PENDING-MAGMA |
| `thm:qnice-21-iff` | false direction not formalised (does not hold) | **GAP** |
| `thm:g5-selmer` | Selmer tables rest on Magma | PENDING-MAGMA |
| `thm:ubc-rank` | Lee Lem 6.1–6.2 rank rests on Magma | PENDING-MAGMA |
| `thm:buchi-xiao` | Family 2 calibration point, not formalised | GAP |
| `rem:unobtainable` | 2.5 AU-journal + 2 unpublished items | UNOBTAINABLE |

Note: several *defects* are GREEN because the Lean lemma kernel-certifies that the
paper's step fails: `thm:carrillo-021` (`thm021_x2coeff_gap`),
`ex:stroeker-41` (`f42_fp_roots` + rank note), `rem:stroeker-typo`
(`disc_E2_typo_gap`), `thm:ubc-rab` (`thm62_p22400_gap`), `rem:lncs-typo`
(`thm10_correct_z`). Fill = formalisation status; badge = mathematical verdict.

## `\lean{}` name verification log
All `\lean{}` names are fully qualified `<namespace>.<decl>` and were
grep-verified to exist in the vault Lean files (read-only; no `lake` run — kernel
status taken from the recorded CORPUS v2 certificate).

- Distinct `\lean{}` names in `content.tex`: **237**
- Verified present: **237 / 237** (grep of
  `^\s*(theorem|lemma|noncomputable def|def|abbrev|structure)\s+<decl>` in the
  file whose `namespace <ns>` matches).
- 2 names contain a Lean prime (`thm22_split_f'`, `thm22_split_f''`); these were
  additionally confirmed by literal `grep -F` (regex escaping only — they exist).
- Namespaces used (grep-confirmed): `AuditBK1995`, `AuditFlynn2001`,
  `AuditTierB`, `Audit_bremner16`, `AuditCarrillo`, `AuditDiocalc`, `AuditEvard`,
  `AuditGenus5`, `AuditLncscov`, `AuditNiceRational`, `AuditQnice`,
  `AuditStroeker`, `AuditUBCThesis`.
  BK1995 (`bk1995_main` + 14 supporting decls) has its own chapter
  (`def:bk-objects`, `lem:bk-avalues`, `thm:bk-main`); its y-sign erratum note
  stays in `rem:global`.

## `\uses` / `\label` consistency
- `\label`s defined: 63; distinct `\uses` targets: 37.
- `\uses` targets with no matching `\label`: **0**.

## dep_graph.dot
- 63 graph entities (+5 legend nodes; 68 declared node ids total). Node **fill** = formalisation
  (palegreen = leanok / white = open kernel); node **border** = verdict
  (red = GAP/REFUTED, orange = CONJ, gray-dashed = PENDING-MAGMA/UNOBTAINABLE).
- Syntactic self-check (graphviz `dot` was NOT available in this environment):
  braces balanced (2/2) and all **58 edge endpoints** are declared nodes.
  Render later with `dot -Tsvg dep_graph.dot -o dep_graph.svg`.

## Coverage vs CORPUS ledger v2
- 4 genuine mathematical errors represented: BM Thm 7 (`thm:bm-thm7`),
  BM Table 5 m=33 (`thm:bm-table5`), Stroeker Ex 4.1 (`ex:stroeker-41`),
  qnice Thm 2.1 "iff" (`thm:qnice-21-iff`).
- 1 REFUTED-BY-LATER: Carroll 1989 (`rem:carroll-refuted`).
- 2 statement errata: Carrillo Thm 0.2.1 p/3→3/p (`rem:carrillo-p3`),
  diocalc Eq (24) (folded into `thm:dio-quintic`).
- 1 transitive error: Rabinowitz via Lee Thm 6.2 (`thm:ubc-rab`).
- Micro-typos: Stroeker 8T²→81T² (`rem:stroeker-typo`), LNCS Thm 10 z
  (`rem:lncs-typo`), MacLeod exponent (`lem:mac-deriv`), BK1995 y-sign / BM /
  Bremner16 / Carrillo (in `rem:global`).
- Unifying discovery E0 threaded through: `def:E0` → guy, bm, str_41, carroll_ref.

## Remaining work
1. **Render the graph**: `dot` unavailable here — run
   `dot -Tsvg dep_graph.dot` on a machine with graphviz.
2. **Micro-typo granularity**: BK1995 y-sign, some Bremner16/Carrillo typos are
   summarised in `rem:global` rather than given their own nodes; promote to
   individual nodes if per-typo tracking is wanted. `AuditBK1995.bk1995_main`
   and many leaf identity lemmas exist in the vault but are not all cited
   (blueprint is at claim granularity, not one-node-per-lemma).
3. **Caldwell 1990** (obtained scan, OCR pending) has no node yet — add when the
   OCR-side audit produces claims.
4. **PENDING-MAGMA (A9 queue)** nodes stay white until independent re-verification:
   Bremner16 385-curve, ubcthesis Lem 6.1–6.2, genus5 Selmer, Carrillo search.
5. **UNOBTAINABLE**: 2.5 Australian-journal items + Guy 1989 / Zagier 1989
   manuscripts — upgrade `rem:unobtainable` to per-item nodes on retrieval.
6. Optional: split `content.tex` into `chapter/*.tex` like PFR if the file grows.

## Discipline compliance
- Single thread; no Agent/Task/subagent; no nested `claude`.
- No `lake` run; `\leanok` asserted only from the recorded CORPUS v2 kernel
  certificate; `\lean{}` names only from grep-verified declarations.
- Writes confined to `blueprint/` and `/tmp/cc_bp_verify_audit/`; no vault file
  edited.
