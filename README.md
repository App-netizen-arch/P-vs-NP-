# P vs NP — Mathematical Reconstruction Project

This repository records a rigorous, source-traceable reconstruction of Theophilus Agama's problem-space and isotope framework, with the research objective of investigating a proof of `P = NP`.

## Research rules

1. Preserve the original terminology and intended results where mathematically defensible.
2. Do not silently repair or strengthen a source statement; record every change and its reason.
3. Every mathematical phase must include both an Isabelle/HOL formalization track and a Python verification track.
4. Python experiments are diagnostic; they do not replace proofs of universal statements or complexity bounds.
5. Isabelle proofs certify only the formal statements actually encoded. The correspondence between those statements and the intended mathematics must be documented.
6. No theorem is marked proved while required assumptions, construction details, or proof obligations remain unresolved.

## Repository layout

- `docs/phase-0/`: source register, provenance, and reconstruction protocol.
- `formal/`: Isabelle/HOL session and theories, organized by phase.
- `python/`: reproducible validation and counterexample experiments.
- `sources/`: source metadata and, where licensing permits, locally archived source texts.
- `proof-obligations/`: theorem statements, dependencies, and unresolved obligations.
- `reports/`: phase reports and audit results.

## Current status

**Phase 0 — Source recovery and version control: in progress.** The repository was empty at initialization. The first commit establishes the project structure; source identification and provenance records are being added before mathematical reconstruction begins.

See [`docs/phase-0/source-register.md`](docs/phase-0/source-register.md) and [`docs/phase-0/acceptance-criteria.md`](docs/phase-0/acceptance-criteria.md).
