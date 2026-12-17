# Phase 1 — Formal Semantic Model: Proof-Obligation Ledger

**Status:** Complete as a source-faithful semantic model and boundary audit  
**Primary source:** Theophilus Agama, *A Progress on the P vs NP Problem*, viXra:2412.0121 v1, printed pp. 1–2.  
**Ledger type:** Semantic and mathematical obligations. No P-vs-NP conclusion is assumed.

## Scope

Phase 1 must give explicit types and domains to problems, solutions, solving, subproblems, and induced spaces, while distinguishing these abstract objects from standard decision-language instances and certificates.

## Obligation ledger

| ID | Obligation | Evidence / acceptance condition | Status |
|---|---|---|---|
| P1-01 | Separate abstract problems and solutions into different types. | Isabelle locale type parameters 'problem and 'solution; no identification of a problem with its answer. | Implemented |
| P1-02 | Represent the source's "X is a solution to Y" relation. | Typed relation solves :: solution => problem => bool; a valid pair is explicitly identified. | Implemented |
| P1-03 | Represent the author's subproblem relation with the correct orientation. | Typed relation subproblem V Y; strict/proper subproblem additionally requires V != Y. No order axioms are assumed without proof. | Typed interface complete; transfer quantifiers and witness classified as source-under-specified |
| P1-04 | Represent P_Y(X) as a set of problems and record its relation to subproblems. | Parameterized required_for membership predicate in Source_Semantics_Boundary.thy. The member-implies-subproblem rule is isolated as a separate refinement assumption, not treated as a source theorem. | Typed predicate complete; membership criterion unavailable in source |
| P1-05 | Represent S_Y(X) as a set of solutions. | Parameterized obtained relation and explicit membership construction in Source_Semantics_Boundary.thy. | Typed construction complete; obtained relation unavailable in source |
| P1-06 | Interpret Definition 1.2's complexity correctly. | Guarded finite cardinality of P_Y(X), not algorithmic time. | Implemented |
| P1-07 | Interpret Definitions 1.4–1.5 on their stated domain. | Guarded finite index and reciprocal entropy only for a positive finite solution-space cardinality. Infinite/empty cases are not silently assigned values. | Implemented |
| P1-08 | Distinguish decision problems, inputs, and certificates. | Separate language-of-strings and verifier-relation model in Decision_Language_Model.thy. | Implemented |
| P1-09 | Check whether the minimal typed interface entails Proposition 1.1. | Isabelle and Python finite under-specification witness; characterize the exact condition needed under the obtained-problem construction. | Closed: not entailed by minimal interface; conditional source-intent condition formalized |
| P1-10 | Check whether the minimal typed interface entails Theorem 1.6. | Separate finite witness; do not assume Y in P_Y(X) in the Phase 1 locale. | Closed for the minimal interface; audit of the paper's iterative entropy proof transferred to Phase 2 |
| P1-11 | Give a source-faithful construction of induced-space membership. | Expose required_for and obtained as explicit membership predicates; establish whether the source determines them uniquely. | Closed as source limitation: predicates are formalized, but the target and inspected predecessor texts do not define their membership rules |
| P1-12 | Bridge abstract source problems to encoded decision languages. | Conditional Isabelle bridge schema plus finite Python checker; list the extra encoders, verifier, and exactness assumptions. | Closed as source limitation: no encoding, language, verifier, or preservation data are supplied by the source |
| P1-13 | Reproduce formal and executable checks. | Python unit tests, Isabelle2026 session build, and GitHub Actions on the Phase 1 branch. | Passed: push run [#123](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/50079624274) and PR run [#124](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/50079639515), both on code commit `cca96770954f81c784509c42c8d1cdcb1c2487a9`; all 38 Python tests, manifest validation, compilation, and Isabelle2026 session succeeded |

## Formalization cautions

- The source's C[P_Y(X)] is set cardinality. It is not a running-time function.
- The source's I[S_Y(X)] is also set cardinality.
- The reciprocal entropy formula is undefined at index zero and is not specified for infinite cardinality in ordinary real arithmetic.
- A verifier relation alone does not establish NP: polynomial certificate length and polynomial verifier runtime are not included in Phase 1.
- The finite countermodel tests the current minimal formal interface, not every possible intended interpretation of the author's prose.

## Exit condition

Phase 1 is complete as a source-faithful semantic model and boundary audit. The latest code commit passed both Python and Isabelle2026 CI (runs #111 and #112). The two induced-space membership relations are explicit parameters, and the abstract-to-language bridge is a conditional schema; the inspected source texts do not supply the data needed to instantiate them. Every added assumption is separated from the source statements. The iterative Theorem 1.6 proof audit and any resource-bounded verifier construction belong to Phases 2 and 4 respectively. No P=NP theorem is claimed.


| P1-14 | Reconcile the target with the cited 2022 predecessor's version history. | Compare the DOI v1 PDF, viXra:2211.0091 v1/v2, and the 2023 restatement; record wording and self-membership changes without conflating versions. | Documentary reconciliation complete; mathematical consequences transferred to Phase 2 |
| P1-15 | Characterize Theorem 1.6 under the all-subproblems interpretation. | Prove Y in {V. V <= Y} iff Y <= Y; do not assume reflexivity. | Formal conditional lemma implemented |
| P1-16 | Characterize Proposition 1.1 under an explicit obtained-problem relation. | Define S_Y(X) using an Obtained(Y,X,V) relation and show self-membership requires an obtained problem solved by X. | Formal conditional construction implemented |
| P1-17 | Make the subproblem transfer meaning explicit without silently choosing its quantifiers. | Provide a separately named candidate relation requiring each solution of Y to yield a transferred solution of V; keep it distinct from the primitive source relation until justified. | Closed as source limitation: candidate interpretation is separate; source does not fix quantifiers or transfer witness |


## Completion evidence

- `formal/phase1/Source_Semantics_Boundary.thy`: direct predicate-level form of the two natural-language induced-space definitions; exact conditions for Proposition 1.1 and Theorem 1.6 are exposed.
- `formal/phase1/Decision_Language_Bridge.thy`: conditional representation schema; all bridge assumptions are explicit and additional to the source.
- `python/phase1/decision_languages.py`: finite bridge checker; tests explicitly distinguish a matching representation from a mismatched language.
- CI: [push run #123](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/50079624274) and [PR run #124](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/50079639515), both successful on code commit `cca96770954f81c784509c42c8d1cdcb1c2487a9`; 38 Python tests and the Isabelle2026 session passed. The subsequent documentation-only PR head also passed push run [#125](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/50080059450) and PR run [#126](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/50080079905).
- Source comparison: the cited 2022 DOI PDF uses the earlier "all sub-problems" wording and states (X \in P_Y(X)); the 2023 restatement and 2024 target use "all problems to be solved", and the 2024 target states (Y \in P_Y(X)). The DOI PDF also leaves "obtained" undefined (printed pp. 1–2).
