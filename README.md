# P vs NP — Mathematical Reconstruction Project

This repository records a rigorous, source-traceable reconstruction of Theophilus Agama's problem-space and isotope framework, with the research objective of independently investigating the argument for P = NP in the target manuscript.

## Research rules

1. Preserve original terminology and the source's inference sequence before evaluating it.
2. Do not silently repair, strengthen, or reinterpret a statement. Put any repaired argument in a separate, clearly labelled track.
3. Every mathematical phase must include both an Isabelle/HOL formalization and a Python verification track.
4. Python experiments are diagnostic; they do not replace proofs of universal statements or asymptotic complexity bounds.
5. Isabelle certifies only the formal statements actually encoded. The correspondence between those statements and the source mathematics must be documented.
6. No theorem is marked proved while required assumptions, constructions, or proof obligations remain unresolved.
7. A negative result or a discovered gap is an acceptable research outcome. The project does not presuppose that P = NP follows.

## Start here

- [Research roadmap](docs/research-roadmap.md)
- [Phase 0 source register](docs/phase-0/source-register.md)
- [Phase 0 definition/theorem crosswalk](docs/phase-0/definition-theorem-crosswalk.md)
- [Phase 0 source-corpus audit](docs/phase-0/source-corpus-audit.md)
- [Phase 0 acceptance criteria](docs/phase-0/acceptance-criteria.md)
- [Phase 0 report](reports/phase-0-completion-report.md)

## Repository layout

- docs/: research roadmap, source crosswalks, and audit protocols.
- formal/: Isabelle/HOL sessions and theories, organized by phase.
- python/: reproducible manifest checks, tests, and later-phase experiments.
- sources/: machine-readable source metadata and canonical URLs.
- proof-obligations/: theorem statements, dependencies, and unresolved obligations (added phase by phase).
- reports/: phase reports and audit results.
- .github/workflows/: continuous verification of Python tests and Isabelle sessions.

## Current status

**Phase 0 — source recovery and provenance: execution-pending.** The eight-source register, source-level definition/theorem crosswalk, target/version comparison, Isabelle provenance theory, Python validator/tests, roadmap, and CI workflow are committed. Phase 0 closes only after the Python and Isabelle GitHub Actions jobs pass; the local environment did not have Isabelle installed.

The mathematical audit has not yet started. No claim that the source argument proves P = NP is made by this repository status.