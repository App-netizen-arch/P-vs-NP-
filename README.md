# P vs NP — Independent Argument Reconstruction

This repository is a research workspace for a source-faithful reconstruction and independent audit of Theophilus Agama's *A Progress on the P vs NP Problem* (viXra:2412.0121 v1).

## Current state

- **Phase 0:** complete and merged into main, including source records, provenance checks, and CI evidence.
- **Phase 1:** complete as a source-faithful semantic model and boundary audit. Problems and solutions are distinct types; induced problem and solution spaces remain abstract set-valued operators.
- **Phase 2:** complete for its declared abstract-semantic scope and merged through PR #6. Paper A, which consolidates Phases 0–2, was merged through PR #7. Phase 2 establishes conditional results and finite countermodels only under its declared abstract interface.
- **Phase 3:** complete for the declared source-audit scope on branch \`phase-3/complexity-foundations\` (PR #8, separate from Phase 4).
- **Phase 4:** the initial NP-verifier bridge is implemented and validated on separate branch \`phase-4/np-verifier-bridge\`, tracked by draft PR #9. The PR is stacked on the Phase 3 branch to keep its diff isolated; it does not modify PR #8. The standard verifier conditions, conditional source/certificate bridge, finite aggregate lemmas, exact Isabelle theorem counting binary strings of length at most n as 2^(n+1)-1, Python finite audit, and successful Isabelle build are recorded in the Phase 4 report. The current implementation checkpoint passed 88/88 repository tests and both push/PR CI workflows. Phase 4 remains in progress because a Turing-machine formalization of the verifier/NP equivalence and a bound on the relevant aggregate index set are still open obligations.

**Mathematical status:** the manuscript's P=NP conclusion is an author claim, not an established result of this repository. No P-versus-NP theorem is claimed proved.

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
    isabelle build -D formal P_vs_NP_Phase3 P_vs_NP_Scaffold

The primary-source identity is viXra:2412.0121, not viXra:2412.0103 (a different paper titled *Problem Theory*). Phase 1 is a source-boundary audit; Phases 2 and 3 have explicit declared scopes. Phase 4 does not infer standard NP properties from the paper's abstract semantics without the separately stated bridge assumptions.
