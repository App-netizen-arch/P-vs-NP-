# Isabelle/HOL formalization

Each mathematical research phase has a dedicated Isabelle theory and a corresponding Python verification track.

## Phase 0 — build verified

Phase 0 formalizes the finite S01–S08 source-ID datatype, the ordered eight-entry inventory, and the page-count function. It proves inventory length, distinctness, and the page-count sequence. It introduces no axioms for problem-space mathematics, complexity theory, isotopes, P, or NP.

Full bibliographic strings, dates, URLs, identifiers, access notes, and research roles are stored in sources/source-manifest.json and structurally checked by the Python validator. The Isabelle theory is intentionally a small provenance model, not a formalization of the underlying papers.

With Isabelle installed, run from the repository root:

~~~bash
isabelle version
isabelle build -D formal Problem_Space_Reconstruction
~~~

The local execution environment used during Phase 0 did not contain an Isabelle executable. The pinned GitHub Actions build completed successfully with Isabelle2025-2 in run [#49749373483](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/49749373483).

## Formalization policy

- State all definitions and assumptions explicitly.
- Prove derived facts; do not encode target conclusions as axioms.
- Keep source-faithful formalizations separate from repaired definitions.
- Use named locales or explicit assumptions when a theorem is conditional.
- Record mismatches between the source's informal objects and the formal model.
- A successful proof assistant build certifies the encoded theorem only, not the appropriateness of the model or its correspondence to the paper.