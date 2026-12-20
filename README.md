# P vs NP — Independent Argument Reconstruction

This repository is a research workspace for a source-faithful reconstruction and independent audit of Theophilus Agama's *A Progress on the P vs NP Problem* (viXra:2412.0121 v1).

## Current state

- **Phase 0:** complete and merged into main, including source records, provenance checks, and CI evidence.
- **Phase 1:** complete as a source-faithful semantic model and boundary audit. Problems and solutions are distinct types; induced problem and solution spaces remain abstract set-valued operators.
- **Phase 2:** complete for its declared abstract-semantic audit scope on `phase-2/independent-foundational-audit`, tracked by PR #6. The current PR head is `6638b6c7586636cd2d659afaccb7efe4021071a4`. The latest pull-request validation [workflow #406](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/50619265356) passed on merge-ref commit `24f7aaf329e5ef6e9463451c97b756d2e9ff8fd9`, combining that head with base `a1c78bbae5a2106ec96be6b9c553bf74feff65f6`: Python source compilation and source-manifest validation passed, **68 repository tests passed**, and the Isabelle2026 session `P_vs_NP_Scaffold` completed successfully. PR #6 remains open and unmerged for review. The branch includes Proposition 1.1-strengthened companion countermodels, formal strict-nesting and entropy-limit theorems, and an explicit operational-semantics qualification for the problem-to-solution-space bridge.
- **Mathematical status:** the manuscript's P=NP conclusion is an author claim, not an established result of this repository. No P-vs-NP theorem is claimed proved.

## Methodological rules

- Reconstruct the actual source argument before proposing repairs.
- Preserve source terminology, assumptions, quantifiers, and inference order.
- Preserve Phase 1's abstract set-valued operators; do not invent operational membership rules.
- Keep repairs and stronger assumptions separate from source statements.
- Use Isabelle/HOL for formalization and Python for finite countermodels and executable checks.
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

A phase is complete only after source analysis, formal build, Python checks, proof-obligation ledger, report, and CI evidence are reviewed on the same final commit.

## Layout

- docs/: roadmap, source audit, terminology, and phase records.
- formal/: Isabelle/HOL session and phase theories.
- python/: validators, finite models, experiments, and tests.
- proof-obligations/: phase-specific obligation ledgers.
- reports/: phase and final reports.
- sources/: reviewed source manifest.

## Verification commands

python python/validate_source_manifest.py sources/source-manifest.json
python -m unittest discover -s python/tests -v
isabelle build -D formal P_vs_NP_Scaffold

The primary-source identity is **viXra:2412.0121**, not viXra:2412.0103 (a different paper titled *Problem Theory*). See the Phase 0 source register and proof-obligations/phase0.md.

Phase 1 is complete as a source-boundary audit, not as a proof of the manuscript's claims and not as a P=NP result. Phase 2 is complete only for the documented abstract-semantic scope; stronger operational interpretations remain qualified, and PR #6 remains unmerged pending review.
