# Isabelle/HOL formalization

Each research phase has a dedicated Isabelle theory and corresponding Python verification artifacts.

## Phase 0

Phase 0 formalizes source-inventory provenance only. It deliberately does not introduce axioms for the problem-space theory or complexity-theory claims.

With Isabelle installed, run from the repository root:

    isabelle build -D formal Problem_Space_Reconstruction

The build has not yet been executed in this environment because an Isabelle executable is unavailable. Do not treat the source theory as build-verified until this command succeeds and the Isabelle version is recorded in the phase report.

## Formalization policy

- State definitions and assumptions explicitly.
- Prove derived facts; do not encode target conclusions as axioms.
- Keep source-faithful formalizations separate from repaired definitions.
- Use named locales or assumptions when a theorem is conditional.
- Record any mismatch between the paper's informal objects and the formal model.
- A successful proof assistant build certifies the formalized theorem only, not the appropriateness of the model.