# P vs NP — Independent Argument Reconstruction

This repository is a research workspace for an independent, source-faithful reconstruction and formal audit of the target P vs NP argument.

## Current state
The repository has been reset to the planned scaffold. **All phase materials are placeholders until implemented and verified.** This scaffold does not establish (P=NP) or (P\ne NP).

The former Phase 0 source audit, formal theory, and completion reports were intentionally removed in this reset. They must be reconstructed and revalidated before being treated as current evidence.

## Rules
- Reconstruct the actual source argument before proposing repairs.
- Preserve source terminology, assumptions, quantifiers, and inference order.
- Keep repairs and stronger assumptions in separate branches or theories.
- Use Isabelle/HOL for formalization and Python for executable models and finite experiments.
- Never represent finite experiments as proof of general or asymptotic claims.
- Do not report a claim as proved if it depends on an unproved placeholder or unsupported axiom.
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
- `docs/`: roadmap, source audit, terminology, and phase records.
- `formal/`: Isabelle/HOL session and phase theories.
- `python/`: validators, finite models, experiments, and tests.
- `proof-obligations/`: mathematical obligations and status.
- `reports/`: phase and final reports.
- `sources/`: source manifest.

A phase is complete only after its source analysis, formal build, Python checks, obligation ledger, report, and CI evidence are all reviewed.
