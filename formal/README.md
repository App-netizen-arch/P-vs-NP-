# Isabelle/HOL formalization

Each mathematical research phase has a dedicated Isabelle theory and a corresponding Python verification track.

## Phase 0

Phase 0 formalizes the finite S01–S08 source register and provenance bookkeeping only. It introduces no axioms for problem-space mathematics, complexity theory, isotopes, P, or NP.

With Isabelle installed, run from the repository root:

~~~bash
isabelle version
isabelle build -D formal Problem_Space_Reconstruction
~~~

The local execution environment used during Phase 0 did not contain an Isabelle executable. .github/workflows/verify.yml therefore builds the session in the pinned makarius/isabelle:Isabelle2025-2 container. The session is not described as build-verified until the corresponding GitHub Actions job succeeds.

## Formalization policy

- State all definitions and assumptions explicitly.
- Prove derived facts; do not encode target conclusions as axioms.
- Keep source-faithful formalizations separate from repaired definitions.
- Use named locales or explicit assumptions when a theorem is conditional.
- Record mismatches between the source's informal objects and the formal model.
- A successful proof assistant build certifies the encoded theorem only, not the appropriateness of the model or its correspondence to the paper.