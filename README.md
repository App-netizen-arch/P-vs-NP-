# P vs NP — Independent Argument Reconstruction

This repository is a research workspace for a source-faithful reconstruction and independent audit of Theophilus Agama's *A Progress on the P vs NP Problem* (viXra:2412.0121 v1).

## Current state

- **Phase 0:** complete and merged into main, including source records, provenance checks, and CI evidence.
- **Phase 1:** complete as a source-faithful semantic model and boundary audit. Problems and solutions are distinct types; induced problem and solution spaces remain abstract set-valued operators.
- **Phase 2:** complete for its declared abstract-semantic scope and merged through PR #6. Paper A, which consolidates Phases 0–2, was merged through PR #7. Phase 2 establishes conditional results and finite countermodels only under its declared abstract interface.
- **Phase 3:** complete for the declared source-audit scope and merged into `main` through PR #8.
- **Phase 4:** implementation complete for the declared NP-verifier bridge audit. PR #9 merged the Phase 4 feature branch into `phase-3/complexity-foundations`; that did **not** itself promote the work into `main`. Integration PR #10 merged the complete formal theories, Python checks, documentation, and CI configuration into `main` on 27 December 2026 (merge commit `19c6929ba9d87dcf5b329caba4380f5db4e9e346`). The phase includes the standard verifier specification, a conditional source/certificate bridge, finite aggregate-cost results, the exact binary-candidate count, a formal countermodel showing that source-index finiteness does not follow from the current premises, and a finite-state transition-trace verifier. P4-06 is resolved negatively. P4-07 is formalized only for the stated finite-state model; no universal-machine theorem or generic verifier compiler is claimed. On final documentation commit `992855f4251f49777f210faf8ccbc94a4c20a606`, both the push workflow [#669](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/51917859562) and PR workflow [#670](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/51917864752) passed. Each Python run reported 88/88 tests, and both Isabelle sessions built successfully.

**Mathematical status:** the manuscript's P=NP conclusion is an author claim, not an established result of this repository. No P-versus-NP theorem is claimed proved.

## Methodological rules

- Reconstruct the actual source argument before proposing repairs.
- Preserve source terminology, assumptions, quantifiers, and inference order.
- Preserve Phase 1's abstract set-valued operators; do not invent operational membership rules.
- Keep repairs and stronger assumptions separate from source statements.
- Use Isabelle/HOL for formalization and Python for finite countermodels and executable checks.
- Never represent finite experiments as proof of general or asymptotic claims.
- Report negative findings and limitations explicitly.

- **Phase 5:** implementation underway on `phase-5/topology-maps-isotopes`. It audits the primary source's finite-cardinality boundedness, induced-cover compactness, map boundedness, compatibility/merger, isotope axioms, and isotope-map ratio. The current formal findings include countermodels to the literal boundedness-to-reducibility, arbitrary compact-image stability, compatibility-to-merger, and unqualified zero-isotope transfer claims. CI verification is pending.
- **Phase 6:** a separate workstream is being prepared for the end-to-end inference-chain audit. It will use the completed results from Phases 0–5 and will not assume a P = NP conclusion.

## Planned phases

0. Source recovery and provenance.
1. Formal semantics of problems and solutions.
2. Foundational structural claims.
3. Resolution and verification complexity.
4. NP verifier bridge audit.
5. Topology, maps, compactness, and isotopes.
6. Full target P vs NP inference chain.
7. Independent reproduction.

A phase is complete only after source analysis, formal build, Python checks, proof-obligation ledger, report, and CI evidence are reviewed on the same final commit.

## Layout

- docs/: roadmap, source audit, terminology, and phase records.
- formal/: Isabelle/HOL session and phase theories.
- python/: validators, finite models, experiments, and tests.
- proof-obligations/: phase-specific proof-obligation ledgers.
- reports/: phase and final reports.
- sources/: reviewed source manifest.

## Verification commands

    python python/validate_source_manifest.py sources/source-manifest.json
    python -m compileall -q python
    python -m unittest discover -s python/tests -v
    isabelle build -D formal P_vs_NP_Phase3 P_vs_NP_Scaffold

The primary-source identity is viXra:2412.0121, not viXra:2412.0103 (a different paper titled *Problem Theory*). Phase 1 is a source-boundary audit; Phases 2 and 3 have explicit declared scopes. Phase 4 completes the verifier-bridge audit without inferring standard NP properties from the paper's abstract source semantics unless the separate bridge assumptions are supplied.
