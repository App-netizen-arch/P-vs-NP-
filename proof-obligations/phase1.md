# Phase 1 Proof-Obligation Ledger — Formal Semantic Model

**Phase:** 1 — Formal semantic model
**Status:** In progress; the Proposition 1.1 interpretation is an open source-semantic obligation.
**Primary source:** Theophilus Agama, *A Progress on the P vs NP Problem*, viXra:2412.0121 v1, printed p. 1.

| ID | Obligation | Evidence required | Current status | Result / limitation |
|---|---|---|---|---|
| P1-01 | Give abstract problems and abstract solutions separate explicit carriers. | Isabelle locale with independent type parameters. | Implemented | abstract_problem_model uses 'problem and 'solution independently. |
| P1-02 | Give solving and valid problem/solution pairs an explicit domain. | Typed predicate and validity definition; executable examples. | Implemented | solves X Y; valid_problem_solution_pair Y X. |
| P1-03 | Formalize the source's subproblem direction and proper-subproblem condition. | Exact orientation and strictness lemma. | Implemented | V ≤ Y is furnishes Y V; proper means relation plus V ≠ Y. No order laws are assumed. |
| P1-04 | Formalize the solution-specific induced problem space. | Set definition and membership equivalence. | Implemented | problem_space Y X = {V. required_for Y X V}. |
| P1-05 | Formalize Definition 1.3 and assess Proposition 1.1 without assuming it. | Candidate set definition, membership characterization, witness condition, and finite counterinterpretation if the claim is not entailed. | Partially implemented; claim not established under working reading | solution_space is solutions to members of P_Y(X); X ∈ S_Y(X) iff X solves some member of P_Y(X). A finite model has X solve Y but not the required component, so Proposition 1.1 does not follow from solves X Y alone under this interpretation. |
| P1-06 | Separate abstract problems from decision languages, encoded inputs, and certificates. | Distinct Isabelle datatypes/carriers and no unproved coercion. | Implemented | Decision_Language_Model.thy gives separate vocabulary; no encoding bridge is asserted. |
| P1-07 | Check finite interpretations of set constructions and relation direction. | Isabelle finite interpretation plus Python tests. | Implemented; CI pending | Finite Isabelle interpretation and Python suite cover induced sets, relation orientation and the Proposition 1.1 counterinterpretation. |
| P1-08 | Preserve under-specified relationships as explicit assumptions, not hidden axioms. | Base locale, optional coherence locale, counterinterpretation. | Implemented | required_for does not imply furnishes in the base locale; optional coherence locale states that strengthening explicitly. |
| P1-09 | Clarify which problems generate the solution space in Definition 1.3. | Source definition or explicit relation connecting “problems obtained” to P_Y(X). | Open | The working model identifies them with members of P_Y(X); the source wording does not formally specify this link. |
| P1-10 | Specify the map from abstract problems to standard decision languages. | Source definition or justified construction. | Deferred to Phase 4 | No encoding map is supplied by the Phase 1 source definitions; no map is postulated. |
| P1-11 | Resolve order laws needed by the source's structural theorems. | Source-level derivation or explicit additional hypotheses. | Deferred to Phase 2 | Reflexivity, transitivity, antisymmetry and totality are not assumed by the base locale. |
| P1-12 | Give finite/infinite space-size semantics. | Explicit cardinality codomain and treatment of infinite spaces. | Deferred to Phase 3 | Complexity is intentionally not formalized as nat in Phase 1. |
| P1-13 | Reproduce the formal and executable checks in CI. | Python compilation, all tests, Isabelle session build. | Pending | Record the exact successful run and commit after CI completes. |

## Phase 1 exit rule

P1-01 through P1-04, P1-06 through P1-08 must pass formal and executable checks. P1-05 and P1-09 must be reviewed and either justified from the source or retained as an explicit unresolved source mismatch/conditional hypothesis. P1-10 through P1-12 are phase-bounded carry-over questions, not hidden assumptions. P1-13 must be green before Phase 1 can be certified complete.

No result for P versus NP is asserted by this ledger.
