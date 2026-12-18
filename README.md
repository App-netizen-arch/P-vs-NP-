# P vs NP — Independent Argument Reconstruction

This repository is a research workspace for a source-faithful reconstruction and independent audit of Theophilus Agama's *A Progress on the P vs NP Problem* (13-page version dated 19 December 2024; viXra:2412.0121 v1).

## Current state

- **Phase 0:** complete and merged into main. Its source records, corrected printed-page crosswalk, documentary-obligation ledger, 18 Python tests, and Isabelle/HOL provenance theory passed GitHub Actions run #56.
- **Phase 1:** complete and CI-verified on the Phase 1 implementation branch. Its typed semantics distinguish problems, solutions, solving, subproblem relations, induced spaces, and the conditional decision-language bridge. The manuscript does not supply unique membership rules or an encoding/verifier map.
- **Phase 2:** implementation in progress on `phase-2/independent-foundational-audit`. It contains an Isabelle audit of Theorem 1.6, Propositions 1.2–1.4, Theorem 1.11, mutual-providing equivalence, and conditional quotient constructions, plus finite Python countermodels and exact rational entropy tests. The current branch has not yet passed its final Isabelle/CI review; do not treat Phase 2 as complete.
- **Mathematical status:** the manuscript's claim (P=NP) is an author claim, not an established result of this repository. No P-vs-NP theorem is claimed proved.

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

Phase 1 deliberately separates the manuscript's abstract problem/solution vocabulary from conventional decision languages and certificates. Phase 1 is complete as a source-faithful boundary audit, not as a proof of the manuscript's claims and not as a P=NP result.

Phase 2 currently audits foundational implications. Read docs/phase-2/theorem-1-6-audit.md and docs/phase-2/order-and-equivalence-audit.md for the exact source statements, extra assumptions, and countermodels.
