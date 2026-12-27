# Phase 5 — Topology, maps, compactness, and isotopes

**Status: Formal implementation and source-bound audit drafted. CI verification pending.**

## Executive result

Phase 5 reconstructs the primary source's finite-cardinality boundedness, finite induced-cover compactness, local bounded maps, compatibility, merger, isotope, and isotope-map definitions. The phase does not reinterpret the source's word "compact" as ordinary topological compactness.

The audit finds four material gaps in the stated implications:

1. Finite boundedness does not by itself imply a reducible element when irreducibility is read literally and vacuously on isolated elements.
2. Compactness of the domain alone does not imply compactness of the image without a condition on images of the finite cover pieces.
3. Compatibility does not imply merger existence.
4. A map-isotope ratio over positive input-isotope values does not control zero-isotope inputs; zero preservation is additionally required.

The literal isotope axioms also permit the zero assignment and do not by themselves constitute a full norm/semi-norm structure. The local bounded-map condition does not imply globally finite image.

## Methods and formal artifacts

The phase uses Isabelle/HOL for definitions, conditional theorems, and explicit countermodels; Python is used only for finite example regression.

- `formal/phase5/Boundedness.thy`
- `formal/phase5/Compactness.thy`
- `formal/phase5/Problem_Maps.thy`
- `formal/phase5/Compatibility.thy`
- `formal/phase5/Isotopes.thy`
- `formal/phase5/Map_Bounds.thy`

## Obligation classification

- P5-01: refuted as a consequence of finiteness and the literal irreducibility definition alone; non-vacuity/descent premises are missing.
- P5-02: not entailed by the finite-cover compactness definition and arbitrary maps; a finite image-cover condition is missing.
- P5-03: refuted; a common induced space need not have a merger parent.
- P5-04: the source's ratio-bound-to-global-bound inference needs zero preservation; a corrected equivalence is formalized under nonnegative inputs and outputs.
- P5-05: full semi-norm properties are not established by nonnegativity plus merger-conditional subadditivity alone.
- P5-06: refuted; local finite-image boundedness can coexist with an infinite total range.

## Python checks

`python/phase5/map_models.py`, `python/phase5/isotope_experiments.py`, and `python/tests/test_phase5_audit.py` contain finite checks of the models. No finite experiment is represented as a proof of a general theorem.

## Reproduction

```sh
python -m compileall -q python
python -m unittest discover -s python/tests -v
isabelle build -D formal P_vs_NP_Phase3 P_vs_NP_Scaffold
```

The final report must be updated with the exact verified branch-head SHA and CI run URLs after both jobs pass.
