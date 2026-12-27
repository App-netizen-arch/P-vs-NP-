# Phase 5 — Topology, maps, compactness, and isotopes

**Status: Implementation drafted; Isabelle/Python CI verification pending.**

## Sources

- Primary: Theophilus Agama, *A Progress on the P vs NP Problem*, viXra:2412.0121 v1, Definitions 3.1–4.6, Proposition 3.1 and Propositions 4.1–4.2, printed pp. 9–11.
- Comparison sources cited by the primary: viXra:2410.0112 v1, *Analysis on the Topology of Problem Spaces*; viXra:2412.0001 v1, *On Maps Between Problem and Solution Spaces*.

The primary source is the target. Repeated definitions in the supporting papers are not treated as independent proofs.

## P5-01 — boundedness and reducibility

**Source:** Definition 3.1, Proposition 3.1, printed p. 9; related reducibility/irreducibility Definition 1.8, printed p. 3.

**Formalization:** bounded means finite cardinality. Literal irreducibility means every proper subproblem itself has a proper subproblem.

**Decision:** Proposition 3.1 does not follow from finiteness alone under the literal definition. A singleton with no proper subproblems is irreducible vacuously and contains no reducible element.

**Evidence:** `formal/phase5/Boundedness.thy`, theorem `p5_01_proposition_3_1_countermodel`.

**Missing premise:** non-vacuous existence of a proper subproblem and an appropriate descent/minimal-element condition.

## P5-02 — compactness and image stability

**Source:** Definitions 3.2–3.3 and Theorem 3.4, printed p. 9.

**Formalization:** compactness is finite coverability by designated induced subspaces. It is not standard open-cover compactness; no topology or continuity relation is supplied in this definition.

**Decision:** compactness of a domain alone does not imply compactness of the image under an arbitrary map in this finite-cover semantics. A countermodel has a one-element cover of the domain and a target cover system unable to cover the identity image.

**Evidence:** `formal/phase5/Compactness.thy`, theorem `p5_02_stability_theorem_countermodel`.

**Missing premise:** a property ensuring that images of the finitely many selected covering pieces have finite target induced covers, or a precisely defined continuity condition that entails that property.

## P5-03 — compatibility and merger

**Source:** Definitions 4.1–4.2, printed p. 10.

**Decision:** compatibility (common induced-space membership) does not imply a merger (existence of a parent with exactly the specified maximal proper subproblems).

**Evidence:** `formal/phase5/Compatibility.thy`, theorem `p5_03_compatibility_does_not_imply_merger`.

## P5-04 — isotope-map bound at zero inputs

**Source:** Definitions 4.3–4.5 and Proposition 4.1, printed pp. 10–11.

**Decision:** a ratio bound over nonzero input-isotope values does not imply the claimed all-input inequality. At an input with isotope zero, the ratio condition says nothing.

**Corrected result:** with nonnegative input/output isotope values, the global estimate is equivalent to the positive-input ratio bound together with zero preservation.

**Evidence:** `formal/phase5/Isotopes.thy`, theorem `p5_04_ratio_definition_omits_zero_inputs`; `formal/phase5/Map_Bounds.thy`, theorem `p5_proposition_4_1_corrected_characterization`.

## P5-05 — isotope terminology

**Source:** Definition 4.3, printed p. 10.

**Decision:** nonnegativity and merger-conditional subadditivity permit the zero assignment. The source does not specify vector operations, scalar multiplication, symmetry, or definiteness. The full semi-norm terminology is therefore not derived from the two stated conditions alone.

**Evidence:** `formal/phase5/Isotopes.thy`, lemma `p5_zero_assignment_satisfies_isotope_axioms`.

## P5-06 — local bounded map versus total range

**Source:** Definition 3.2, printed p. 9.

**Decision:** mapping every finite subspace to a finite image does not imply a finite total image. The identity map on the natural numbers is the counterexample.

**Evidence:** `formal/phase5/Problem_Maps.thy`, lemma `p5_local_bounded_map_can_have_infinite_range`.

## Executable finite checks

- `python/phase5/map_models.py`
- `python/phase5/isotope_experiments.py`
- `python/tests/test_phase5_audit.py`

The Python checks only validate the finite examples supplied. They do not replace Isabelle proofs or establish unrestricted claims.

## Validation record

Pending CI for the final Phase 5 branch head. Do not describe Phase 5 as CI-verified until both Python and Isabelle jobs have passed on the same final head SHA.
