# P vs NP — Independent Argument Reconstruction

This repository is a research workspace for a source-faithful reconstruction and independent audit of Theophilus Agama's *A Progress on the P vs NP Problem* (13-page version dated 19 December 2024; viXra:2412.0121 v1).

## Current state

- **Phase 0:** complete and merged into main. Its source records, corrected printed-page crosswalk, documentary-obligation ledger, 18 Python tests, and Isabelle/HOL provenance theory passed GitHub Actions run #56.
- **Phase 1:** initial formal semantic model implemented on `phase-1/formal-semantics`. GitHub Actions run [#71](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/50074832399) passed Python (34 repository tests) and Isabelle2026 on commit `017f806eac4b6dc2b40c91383e86d7dd72a4bee3`. The induced-space membership and decision-language bridge obligations remain open. The audit records the 2022 predecessor's v1/v2 change in the self-membership statement.
- **Mathematical status:** the manuscript's claim (P=NP) is an author claim, not an established result of this repository. No P-vs-NP theorem is claimed proved.

## Rules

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
6. Full target P vs NP inference chain.
7. Independent reproduction and final report.

## Layout

- docs/: roadmap, source audit, terminology, and phase records.
- formal/: Isabelle/HOL session and phase theories.
- python/: validators, finite models, experiments, and tests.
- proof-obligations/: phase-specific documentary and mathematical obligations.
- reports/: phase and final reports.
- sources/: reviewed source manifest.

A phase is complete only after its source analysis, formal build, Python checks, obligation ledger, report, and CI evidence are all reviewed.

## Verification commands

python python/validate_source_manifest.py sources/source-manifest.json
python -m unittest discover -s python/tests -v
isabelle build -D formal P_vs_NP_Scaffold

The primary-source identity is **viXra:2412.0121**, not viXra:2412.0103 (a different paper titled *Problem Theory*). See the Phase 0 source register, version comparison, and proof-obligations/phase0.md.

Phase 1 deliberately separates the manuscript's abstract problem/solution vocabulary from conventional decision languages and certificates. It is still an audit in progress, not a P=NP result.
