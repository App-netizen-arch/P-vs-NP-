# P vs NP — Independent Argument Reconstruction

This repository is a research workspace for a source-faithful reconstruction and independent audit of Theophilus Agama's *A Progress on the P vs NP Problem* (13-page version dated 19 December 2024; viXra:2412.0121 v1).

## Current state

- **Phase 0:** source identity, provenance, source navigation, documentary ledger, and provenance tooling passed review on phase-0/source-recovery.
- **Phase 1:** typed semantic-model implementation is in progress on phase-1/semantic-model; the exact relationship between Definitions 1.1 and 1.3 and Proposition 1.1 is intentionally left open rather than assumed.
- **Mathematical status:** the manuscript's claim (P=NP) is an author claim, not an established result of this repository. No P-vs-NP theorem is claimed proved here.
- Later phase directories remain scaffolding until their obligations are actually discharged.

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
- proof-obligations/: phase-specific documentary and mathematical obligations.
- reports/: phase and final reports.
- sources/: reviewed source manifest.

Phase 1 quick checks:

- python -m unittest discover -s python/tests -v
- isabelle build -D formal P_vs_NP_Scaffold

The Phase 1 model distinguishes abstract problem/solution types from encoded decision languages, inputs, certificates, and verifier relations. It does not yet prove any source structural theorem or P-vs-NP claim.
