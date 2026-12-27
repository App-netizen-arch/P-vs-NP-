# Phase 5 — Topology, maps, compactness, and isotopes

**Status: implementation and source-bound audit drafted; CI verification pending.**

## 1. Source scope

Primary source: Theophilus Agama, *A Progress on the P vs NP Problem*, viXra:2412.0121 v1, Sections 3–4, printed pp. 9–11.

Supporting definitions are compared with the cited source papers:
- *Analysis on the Topology of Problem Spaces*, viXra:2410.0112 v1, Definition 2.1, printed pp. 2–3.
- *On Maps Between Problem and Solution Spaces*, viXra:2412.0001 v1, Definitions 2.1–3.5 and Proposition 3.1.

These texts are used to locate and compare the author's definitions. Their repetition is not independent mathematical validation.

## 2. Formal interpretation

The word **bounded** in Definition 3.1 means finite cardinality of the induced problem or solution set. It is not metric boundedness. The definition of a bounded map (Definition 3.2) is local: each designated bounded subspace must have a finite image. It does not by itself say that the map's total image is finite.

The source's **compactness** (Definition 3.3) is coverability by finitely many designated induced subspaces. The source does not define a topology, open sets, or continuity in this definition. The formal predicate `p5_compact_by_induced_cover` preserves this finite-cover meaning and should not be silently read as ordinary topological compactness.

## 3. Obligation decisions

| Obligation | Result | Formal evidence |
|---|---|---|
| P5-01 — finite boundedness implies existence of a reducible problem | **Refuted under literal Definition 1.8** | `p5_01_proposition_3_1_countermodel` |
| P5-02 — compact domain implies compact image for an arbitrary map | **Not entailed by the stated finite-cover definition** | `p5_02_stability_theorem_countermodel` |
| P5-03 — compatibility implies existence of a merger | **Refuted** | `p5_03_compatibility_does_not_imply_merger` |
| P5-04 — isotope-map ratio bound gives an all-input estimate | **Requires zero preservation** | `p5_04_ratio_definition_omits_zero_inputs` and the corrected characterization in `Map_Bounds.thy` |
| P5-05 — isotope axioms imply a genuine semi-norm | **Not established** | zero isotope assignment satisfies the literal axioms; no vector/scalar structure or definiteness is supplied |
| P5-06 — local bounded-map condition implies globally finite image | **Refuted** | `p5_local_bounded_map_can_have_infinite_range` |

## 4. Main mathematical findings

### Boundedness and reducibility

Definition 3.1 is cardinal finiteness. Under the literal Definition 1.8, irreducibility is stated as: every proper subproblem has a proper subproblem. If there are no proper subproblems, that universal statement is true vacuously. The finite singleton countermodel therefore contains an irreducible element but no reducible element, refuting Proposition 3.1 as a consequence of finite cardinality alone.

A repair needs an explicit existence/non-vacuity premise and a descent condition that guarantees a terminal proper subproblem (for example, an appropriate well-foundedness or minimal-element condition). The formal countermodel does not rule out stronger intended interpretations of reducibility.

### Compactness and maps

The source's compactness predicate is a finite cover by chosen induced subspaces. Theorem 3.4's stated implication from a compact domain to a compact image has no stated condition ensuring that images of the finitely many covering pieces are themselves coverable in the target. The Isabelle countermodel chooses a one-element cover of the domain and a target cover family containing only `{0}`; the identity image is not covered. A sufficient repair must include an image-cover property for the covering pieces, or a rigorously defined continuity condition that entails it.

### Compatibility and merger

Compatibility only asserts common membership in an induced space. A merger additionally requires a parent with the two specified maximal proper subproblems. The two-element common-space model with no proper-subproblem edges satisfies compatibility and has no merger witness.

### Isotopes and isotope maps

The literal isotope axioms require nonnegative values and subadditivity when a merger is defined. They allow the zero assignment and provide no vector-space operations or definiteness axiom. Thus the label "pseudo semi-norm" is not justified by those axioms alone.

Definition 4.5's ratio is taken only over inputs with nonzero isotope. Proposition 4.1's displayed all-input inequality also includes zero-isotope inputs. The missing condition is zero preservation. Isabelle proves:
- a positive-input ratio bound plus zero preservation and nonnegative input isotope imply the all-input map estimate;
- the all-input estimate implies both the positive-input ratio bound and zero preservation (with nonnegative output isotope);
- the zero-input countermodel satisfies the ratio definition vacuously while violating the all-input conclusion.

## 5. Executable checks

Python finite-domain models are in:
- `python/phase5/map_models.py`
- `python/phase5/isotope_experiments.py`
- `python/tests/test_phase5_audit.py`

They check finite supplied instances only. They are not used as proofs of universal or asymptotic statements.

## 6. Reproduction

```sh
python -m compileall -q python
python -m unittest discover -s python/tests -v
isabelle build -D formal P_vs_NP_Phase3 P_vs_NP_Scaffold
```

Final CI and commit evidence will be added after the branch's validation completes.
