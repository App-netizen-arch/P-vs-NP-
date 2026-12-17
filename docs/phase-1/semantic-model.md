# Phase 1 — Formal Semantic Model

**Status:** Initial typed model implemented; certification pending CI and independent review.  
**Primary source:** Theophilus Agama, *A Progress on the P vs NP Problem*, viXra:2412.0121 v1.  
**Source locators:** Definition 1.1, Definition 1.2, Definition 1.3, and Proposition 1.1, printed p. 1.

## 1. Purpose and boundary

Phase 1 gives explicit carriers and relations to the manuscript's vocabulary of problems, solutions, solving, subproblems, induced problem spaces, and induced solution spaces. It also separates these abstract objects from the standard decision-language vocabulary used in complexity theory.

The target manuscript's notation P_Y(X) is called the *induced problem space*. It is not the complexity class P. Similarly, S_Y(X) is an induced set of solutions, not the class NP.

This phase does not formalize the later entropy, time-complexity, equilibrium, topology, isotope, verifier-to-problem, or P-vs-NP arguments.

## 2. Source statements transcribed

Definition 1.1 (printed p. 1) describes:

- A problem Y and a solution X to Y.
- P_Y(X), the collection of problems that must be solved to provide X as a solution to Y.
- A subproblem V of Y when providing a solution to Y furnishes a solution to V; the notation is V ≤ Y.
- A proper subproblem when V ≤ Y and V ≠ Y.

Definition 1.2 (printed p. 1) calls the number of members of P_Y(X) its size/complexity. The mathematical treatment of finite versus infinite cardinality and the source's later complexity sums is reserved for Phase 3; Phase 1 does not replace an infinite size with a natural number.

Definition 1.3 (printed p. 1) defines S_Y(X) as the collection of solutions to problems obtained as a result of providing X to Y. Proposition 1.1 immediately states X ∈ S_Y(X).

The source uses these as abstract notions; it does not define them as strings, languages, machines, or certificates on this page.

## 3. Typed interpretation

The Isabelle locale abstract_problem_model has three carrier-independent relations:

- solves X Y: solution X solves problem Y.
- furnishes Y V: providing a solution to Y furnishes a solution to V.
- required_for Y X V: problem V is one of the problems required to provide solution X for target problem Y.

The domains are explicit:

| Object | Isabelle type / role |
|---|---|
| Abstract problem | Uninterpreted type parameter 'problem |
| Abstract solution | Separate uninterpreted type parameter 'solution |
| Solving | 'solution ⇒ 'problem ⇒ bool |
| Furnishing relation | 'problem ⇒ 'problem ⇒ bool |
| Required-problem relation | 'problem ⇒ 'solution ⇒ 'problem ⇒ bool |
| P_Y(X) | 'problem set |
| S_Y(X) | 'solution set |

The induced problem space is represented by {V. required_for Y X V}. The subproblem relation is represented separately as V ≤ Y iff furnishes Y V. This preserves the source's two descriptions instead of silently identifying them.

The induced solution space is represented by insert X {T. ∃V ∈ P_Y(X). solves T V}. Including X is the explicit formal reading of Proposition 1.1, which the manuscript says follows immediately from Definition 1.3. The formal lemma is stated for a valid pair (solves X Y).

The core locale makes no axioms about reflexivity, transitivity, antisymmetry, totality, existence of solutions, or finiteness.

## 4. Coherence condition kept explicit

A natural coherence condition is:

    required_for Y X V ⟹ furnishes Y V

Under this additional assumption, every member of P_Y(X) is a subproblem of Y. The optional Isabelle locale coherent_problem_model records that strengthening and proves the corresponding subset lemma.

This condition is **not silently added** to the base locale. The source gives the descriptions side by side but does not provide a separate formal rule connecting the solution-specific required-problem relation with the solution-independent subproblem relation. The Phase 1 finite example includes both a coherent interpretation and a counterinterpretation showing why the bridge must remain visible. The relationship is carried into the Phase 2 obligation ledger for source-level examination.

## 5. Decision languages, inputs, and certificates

The separate theory Decision_Language_Model defines:

- encoded_input: an encoded input word.
- decision_language: a set of encoded inputs.
- certificate: a separately typed object.
- verifier_relation: a relation from an encoded input and certificate to a Boolean acceptance result.

No coercion or encoding map from an abstract problem to a decision language is postulated. No certificate is identified with an abstract solution. No completeness, soundness, polynomial certificate bound, or polynomial verifier runtime is asserted. Those obligations belong to Phase 4.

## 6. Executable finite model

python/phase1_semantics.py mirrors the typed relations with distinct Problem, Solution, EncodedInput, and Certificate classes. FiniteProblemModel validates carrier membership, requires a valid target/solution pair when constructing induced spaces, and exposes rather than hides any required-problem/subproblem mismatch.

python/tests/test_phase1_semantics.py tests the set constructions, relation orientation, proper-subproblem strictness, valid-pair domain, coherence countermodel, and separation of decision inputs and certificates.

formal/phase1/Phase1_Examples.thy supplies a finite Isabelle interpretation and proves the expected induced sets. It also demonstrates that reflexivity is not forced by the base subproblem relation.

## 7. Carry-over questions

1. Does the manuscript justify a general implication from V ∈ P_Y(X) to V ≤ Y, or does it require an extra coherence hypothesis?
2. What exact transformation or relation is intended by “providing a solution to Y furnishes a solution to V”? No algorithm or witness map is specified in Definition 1.1.
3. Later arguments use order-like reasoning. Which order laws are actually stated, derived, or merely used?
4. The source's complexity definition uses “number of problems” without a finite/infinite codomain convention. Phase 3 must resolve this without changing the source silently.
5. What map, if any, takes an abstract problem to a standard encoded decision language? No such bridge is asserted in Phase 1; Phase 4 must justify any bridge used for NP.

## 8. Current result

The core typed semantics and executable finite examples are implemented. The model is deliberately parameterized and conservative: it formalizes the stated vocabulary without deriving a P-vs-NP result or importing standard verifier assumptions into the abstract problem framework.

**Phase 1 is not certified complete until the current CI run is green and the carry-over questions have been reviewed for their phase boundaries.**
