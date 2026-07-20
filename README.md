# rational-derived-audit

Complete machine-assisted verification of the rational-derived (Q-derived)
polynomial literature, 1960-2019: every numbered claim of the family
re-verified by independent computer-algebra recomputation (Magma, SageMath)
and, where indicated, certified by the Lean 4 kernel.

This repository accompanies two papers (in submission):

1. *A gap in the classification of rational-derived quartics, corrected
   ranks, and the curve through the family* (submitted to J. Number Theory).
2. A companion paper reporting the audit methodology and the full census.

## Contents

- `audit/` — per-document audit directories (`*_audit/RESULT.md` with
  verdicts, `.sage`/`.log` computation scripts and logs), the census ledger
  (`CORPUS.md`, `TALLY.csv`), the frozen claim taxonomy
  (`CATEGORY_DEFINITIONS.md`), thirteen Lean audit files (`Audit*.lean`),
  and the dependency blueprint of the family (`blueprint/`).
- `certificates/` — the kernel certificates cited in the papers:
  `BMThm7Gap.lean` (the explicit quartic refuting the bridging step of
  Buchholz-MacDougall (2000), Theorem 7, unconditionally over Q) and
  `BMThm7Transcript.lean` (the proof-transcript skeleton, including
  `not_T0_claim_K`, the claim-level counterexample over Q(sqrt(3441))),
  with the adjudication record.

## Verification

Lean: toolchain `leanprover/lean4:v4.31.0-rc1`, mathlib pin `d568c8c`.
Every certificate compiles with `sorry`-count zero and axiom footprint
`[propext, Classical.choice, Quot.sound]`; check with `#print axioms`.

Computer algebra: SageMath 10.8 suffices to reproduce most logs; a minority
of cross-checks additionally used Magma V2.29. The three residual
discriminants at the heart of the counterexample (-59400, 60^2*57,
20^2*209) can be re-verified by hand in under a minute.

Working notes in the audit directories are partly in Japanese; they are the
authentic session records and are preserved as written.

## License

MIT for all scripts and Lean code. Audit notes and ledgers: CC BY 4.0.

## Author

Hiroki Fukui, M.D., Ph.D. — fukui@somec.org
Research Institute of Criminal Psychiatry / Sex Offender Medical Center, Tokyo;
Department of Neuropsychiatry, Kyoto University.
