# Phase 1 — Formal Semantic Model: Proof-Obligation Ledger

**Status:** In progress  
**Primary source:** Theophilus Agama, *A Progress on the P vs NP Problem*, viXra:2412.0121 v1, printed pp. 1–2.  
**Ledger type:** Semantic and mathematical obligations. No P-vs-NP conclusion is assumed.

## Scope

Phase 1 must give explicit types and domains to problems, solutions, solving, subproblems, and induced spaces, while distinguishing these abstract objects from standard decision-language instances and certificates.

## Obligation ledger

| ID | Obligation | Evidence / acceptance condition | Status |
|---|---|---|---|
| P1-01 | Separate abstract problems and solutions into different types. | Isabelle locale type parameters 'problem and 'solution; no identification of a problem with its answer. | Implemented |
| P1-02 | Represent the source's "X is a solution to Y" relation. | Typed relation solves :: solution => problem => bool; a valid pair is explicitly identified. | Implemented |
| P1-03 | Represent the author's subproblem relation with the correct orientation. | Typed relation subproblem V Y; strict/proper subproblem additionally requires V != Y. No order axioms are assumed without proof. | Interface implemented; transfer meaning open |
| P1-04 | Represent P_Y(X) as a set of problems and record its relation to subproblems. | Set-valued operator plus the source-level invariant that every member is a subproblem of Y. No converse or self-membership is assumed. | Implemented provisionally |
| P1-05 | Represent S_Y(X) as a set of solutions. | Set-valued operator with explicit membership predicate. The source's "problems obtained" construction remains unspecified. | Interface implemented; construction open |
| P1-06 | Interpret Definition 1.2's complexity correctly. | Guarded finite cardinality of P_Y(X), not algorithmic time. | Implemented |
| P1-07 | Interpret Definitions 1.4–1.5 on their stated domain. | Guarded finite index and reciprocal entropy only for a positive finite solution-space cardinality. Infinite/empty cases are not silently assigned values. | Implemented |
| P1-08 | Distinguish decision problems, inputs, and certificates. | Separate language-of-strings and verifier-relation model in Decision_Language_Model.thy. | Implemented |
| P1-09 | Check whether the minimal typed interface entails Proposition 1.1. | Isabelle and Python finite under-specification witness; identify the additional definition/axiom needed, if any. | Countermodel to minimal interface found; source interpretation open |
| P1-10 | Check whether the minimal typed interface entails Theorem 1.6. | Separate finite witness; do not assume Y in P_Y(X) in the Phase 1 locale. | Countermodel to minimal interface found; full source claim deferred to Phase 2 |
| P1-11 | Give a source-faithful construction of induced-space membership. | Explicitly define which subproblems are required and which subsequent problems are "obtained"; justify it from printed source text without circularly assuming Prop. 1.1 or Thm. 1.6. | Open |
| P1-12 | Bridge abstract source problems to encoded decision languages. | Supply a typed encoding/representation map and prove its preservation properties, or document that the source does not provide one. | Open |
| P1-13 | Reproduce formal and executable checks. | Python unit tests, Isabelle2026 session build, and GitHub Actions on the Phase 1 branch. | Passed | Run [#68](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/50073661800) passed both jobs on code commit `50ee907663b9bba4b12149fef9fc75b670f9daa0`; run [#69](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/50074157231) also passed on the documentation update. The code run compiled Python, validated the Phase 0 manifest, passed all 34 tests, and built the Isabelle2026 session. |

## Formalization cautions

- The source's C[P_Y(X)] is set cardinality. It is not a running-time function.
- The source's I[S_Y(X)] is also set cardinality.
- The reciprocal entropy formula is undefined at index zero and is not specified for infinite cardinality in ordinary real arithmetic.
- A verifier relation alone does not establish NP: polynomial certificate length and polynomial verifier runtime are not included in Phase 1.
- The finite countermodel tests the current minimal formal interface, not every possible intended interpretation of the author's prose.

## Exit condition

Phase 1 is complete only when the source-space membership construction and its relationship to the standard encoded decision-language model have been resolved or formally documented as unbridgeable from the source. Every additional axiom must be listed, justified by a source locator, and kept separate from the author's original statements. No P=NP theorem is claimed in this phase.


| P1-14 | Reconcile the target with the cited 2022 predecessor's version history. | Compare viXra:2211.0091 v1/v2 and the 2023 restatement; record the problem-space definition and self-membership statement changes without silently selecting a version. | Implemented as documentary finding; implications remain open |
| P1-15 | Characterize Theorem 1.6 under the all-subproblems interpretation. | Prove Y in {V. V <= Y} iff Y <= Y; do not assume reflexivity. | Formal conditional lemma implemented |
| P1-16 | Characterize Proposition 1.1 under an explicit obtained-problem relation. | Define S_Y(X) using an Obtained(Y,X,V) relation and show self-membership requires an obtained problem solved by X. | Formal conditional construction implemented |
| P1-17 | Make the subproblem transfer meaning explicit without silently choosing its quantifiers. | Provide a separately named candidate relation requiring each solution of Y to yield a transferred solution of V; keep it distinct from the primitive source relation until justified. | Candidate formalization added; source equivalence open |
