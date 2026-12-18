# P vs NP — Independent Argument Reconstruction

This repository is a research workspace for a source-faithful reconstruction and independent audit of Theophilus Agama's *A Progress on the P vs NP Problem* (13-page version dated 19 December 2024; viXra:2412.0121 v1).

## Current state

- **Phase 0:** source identity, provenance, source navigation, documentary ledger, and provenance tooling passed review on phase-0/source-recovery.
- **Phase 1:** complete as a typed semantic reconstruction and source-boundary audit on `phase-1/semantic-model`. It distinguishes the direct interpretation of Definition 1.3 from an independent “obtained problems” relation, formalizes the weaker one-way required-to-obtained bridge used by the later proof, keeps furnishing transfer semantics conditional, and tests Proposition 1.1 without inserting it as an axiom. Final PR-head push run [#221](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/50276879829) and PR run [#222](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/50276885107) passed Python compilation, manifest validation, all 40 tests, and Isabelle2026 on Phase 1 head `5456abf871cd4fc4621a8f9cde2f6007cb808f2d`. PR #3 was merged into `phase-0/source-recovery` at `640d39decb39d84b25eca5b4f31d89c5780152c6`; the default `main` ref was unchanged at the time of verification. The initial report is historical and superseded.
- **Phase 2:** in progress on `phase-2/foundational-claims`. The initial independent audit of Theorem 1.6 and Proposition 1.2 is documented in `docs/phase-2/theorem-1-6-audit.md`; 55 Python tests pass on the current code review, while Isabelle verification remains pending.
- **Mathematical status:** the manuscript's claim (P=NP) is an author claim, not an established result of this repository. No P-vs-NP theorem is claimed proved here.
- Later phases remain incomplete until their own proof obligations are discharged.

## Methodological rules

- Reconstruct the actual source argument before proposing repairs.
- Preserve source terminology, assumptions, quantifiers, and inference order.
- Keep repairs and stronger assumptions in separate branches or theories.
- Use Isabelle/HOL for formalization and Python for executable models and finite experiments.
- Never represent finite experiments as proof of general or asymptotic claims.
- Report negative findings and limitations explicitly.

## Planned phases

0. Source recovery and provenance.
1. Formal semantics of problems and solutions.
2. Foundational structural claims.
3. Resolution and verification complexity.
4. Standard NP verifier bridge.
5. Topology, maps, compactness, and isotopes.
6. Full target P-vs-NP inference chain.
7. Independent reproduction and final report.

## Layout

- docs/: roadmap, source audit, terminology, and phase records.
- formal/: Isabelle/HOL session and phase theories.
- python/: validators, finite models, experiments, and tests.
- proof-obligations/: phase-specific proof-obligation ledgers.
- reports/: phase and final reports.
- sources/: reviewed source manifest.

## Verification commands

- `python -m unittest discover -s python/tests -v`
- `isabelle build -D formal P_vs_NP_Scaffold`

Phase 1 separates the manuscript's abstract problem/solution vocabulary from encoded decision languages, inputs, certificates, and verifier relations. It does not establish NP membership or any P-vs-NP conclusion.
