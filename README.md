# P vs NP — Independent Argument Reconstruction

This repository is a research workspace for a source-faithful reconstruction and independent audit of Theophilus Agama's *A Progress on the P vs NP Problem* (13-page version dated 19 December 2024; viXra:2412.0121 v1).

## Current state

- **Phase 0:** complete on `phase-0/source-recovery`. The source register, corrected printed-page crosswalk, commit/tree provenance, documentary-obligation ledger, Python validator (18 tests), and Isabelle/HOL provenance theory passed GitHub Actions run #54.
- **Mathematical status:** the manuscript's claim (P=NP) is an author claim, not an established result of this repository. No P-vs-NP theorem is claimed proved here.
- Later phase directories remain scaffolding until their obligations are actually discharged.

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

A phase is complete only after its source analysis, formal build, Python checks, obligation ledger, report, and CI evidence are all reviewed. Phase 0's ledger is documentary/provenance-focused; it does not certify a mathematical result.

## Phase 0 quick checks

Run:
- python python/validate_source_manifest.py sources/source-manifest.json
- python -m unittest discover -s python/tests -v
- isabelle build -D formal P_vs_NP_Scaffold

The primary-source identity is **viXra:2412.0121**, not viXra:2412.0103 (a different paper titled *Problem Theory*). See the Phase 0 source register, version comparison, and proof-obligations/phase0.md.

The Phase 0 validator checks local record structure and consistency. It does not fetch external records or verify arbitrary Git objects.
