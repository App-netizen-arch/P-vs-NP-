# Isabelle/HOL formalization

Each mathematical research phase has a dedicated Isabelle theory and a corresponding Python verification track.

## Phase 0 — generated register consistency

Phase0_Provenance.thy is generated from sources/source-manifest.json by python/generate_phase0_theory.py. CI uses --check to fail if the committed theory is stale relative to the validated JSON manifest. The theory proves the length, distinctness, order and page-count sequence of the finite source inventory. It introduces no axioms for problem-space mathematics, complexity theory, isotopes, P or NP.

**Important boundary:** the theorem proves internal properties of the generated register. It does not establish that remote PDFs are authentic, that their metadata are correct, or that the papers' mathematical claims are valid. The Python baseline validator checks the manifest's structure and reviewed metadata; it does not fetch files.

With Isabelle2025-2 installed, run from the repository root:

~~~bash
python python/validate_source_manifest.py
python -m unittest discover -s python/tests -v
python python/generate_phase0_theory.py --check
isabelle version
isabelle build -D formal Problem_Space_Reconstruction
~~~

GitHub Actions is the authoritative recorded build environment for the pinned Isabelle session.

## Formalization policy

- State all definitions and assumptions explicitly.
- Prove derived facts; do not encode target conclusions as axioms.
- Keep source-faithful formalizations separate from repaired definitions.
- Use named locales or explicit assumptions when a theorem is conditional.
- Record mismatches between the source's informal objects and the formal model.
- A successful proof assistant build certifies the encoded theorem only, not the appropriateness of the model or its correspondence to the paper.
