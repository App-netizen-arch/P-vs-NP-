# Phase 1 — Formal Semantic Model

**Status:** Initial typed model implemented; semantic and CI review remain in progress.
**Primary source:** Theophilus Agama, *A Progress on the P vs NP Problem*, viXra:2412.0121 v1.
**Primary locators:** Definitions 1.1–1.3 and Proposition 1.1, printed p. 1.

## 1. Purpose and boundary

Phase 1 gives explicit carriers and relations to the manuscript's vocabulary of problems, solutions, solving, subproblems, induced problem spaces, and induced solution spaces. It separately represents standard decision-language objects so they cannot be confused with the author's abstract problem vocabulary.

The manuscript's notation P_Y(X) denotes an induced problem space; it is not the complexity class P. Likewise, S_Y(X) is an induced set of solutions, not the class NP.

This phase does not formalize the later entropy, time-complexity, equilibrium, topology, isotope, verifier-to-problem, or final P-vs-NP arguments.

## 2. Source statements transcribed

Definition 1.1 (printed p. 1) describes:

- A problem Y and a solution X to Y.
- P_Y(X), the collection of all problems to be solved to provide solution X to problem Y.
- A subproblem V of Y when providing a solution to Y furnishes a solution to V; the notation is V ≤ Y.
- A proper subproblem when V ≤ Y and V ≠ Y.

Definition 1.2 (printed p. 1) calls the number of members of P_Y(X) its size/complexity. The treatment of finite versus infinite size and later complexity sums is deferred to Phase 3.

Definition 1.3 (printed p. 1) describes S_Y(X) as the collection of all solutions to problems obtained as a result of providing solution X to Y. Proposition 1.1 then asserts X ∈ S_Y(X), saying this follows from Definition 1.3.

The source does not give an explicit typed relation connecting the “problems obtained” in Definition 1.3 to the “problems to be solved” in Definition 1.1. The initial model makes one candidate identification explicit and tests its consequences instead of hiding it.

## 3. Typed interpretation

The Isabelle locale abstract_problem_model uses separate carrier types and three independent relations:

- solves X Y: solution X solves problem Y.
- furnishes Y V: providing a solution to Y furnishes a solution to V.
- required_for Y X V: problem V is required to provide solution X for target problem Y.

| Object | Isabelle type / role |
|---|---|
| Abstract problem | Uninterpreted type parameter 'problem |
| Abstract solution | Separate uninterpreted type parameter 'solution |
| Solving | 'solution ⇒ 'problem ⇒ bool |
| Furnishing relation | 'problem ⇒ 'problem ⇒ bool |
| Required-problem relation | 'problem ⇒ 'solution ⇒ 'problem ⇒ bool |
| P_Y(X) | 'problem set |
| S_Y(X) | 'solution set |

The induced problem space is represented by the set of V satisfying required_for Y X V. The subproblem relation is represented separately as V ≤ Y iff furnishes Y V. The two relations are not identified.

### Working interpretation of the solution space

For the first formal model, “problems obtained” in Definition 1.3 is read as the members of P_Y(X). Thus S_Y(X) is the set of T for which there exists V in P_Y(X) such that T solves V.

Importantly, X is **not inserted** into this set by definition. That would make Proposition 1.1 true by construction rather than test whether it follows from the source definitions.

The formal theory proves the membership characterization:

X ∈ S_Y(X) iff there exists V in P_Y(X) such that X solves V.

Consequently, the fact that X solves Y does not, by itself, establish Proposition 1.1 under this working interpretation. A separate witness is required. The finite Isabelle example gives a model where X solves Y, P_Y(X) contains a component problem, but X does not solve that component; therefore X is not in the resulting S_Y(X).

This is a counterinterpretation to the proposed direct identification, not a proof that the source's Proposition 1.1 is false under every possible reading. The phrase “problems obtained as a result” could refer to a distinct collection that the source has not formally connected to P_Y(X). That missing connection remains an explicit semantic obligation.

The core locale makes no axioms about reflexivity, transitivity, antisymmetry, totality, existence of solutions, or finiteness.

## 4. Coherence condition kept explicit

A further possible coherence condition is:

    required_for Y X V ⟹ furnishes Y V

Under this additional assumption, every member of P_Y(X) is a subproblem of Y. The optional Isabelle locale coherent_problem_model records that strengthening and proves the corresponding subset lemma.

This condition is not silently added to the base locale. The source gives the descriptions side by side but does not state a separate formal rule connecting the solution-specific required-problem relation with the solution-independent subproblem relation. The relation must be examined in Phase 2 before using order-style arguments.

## 5. Decision languages, inputs, and certificates

The separate theory Decision_Language_Model defines:

- encoded_input: an encoded input word.
- decision_language: a set of encoded inputs.
- certificate: a separately typed object.
- verifier_relation: a relation from an encoded input and certificate to Boolean acceptance.

No coercion or encoding map from an abstract problem to a decision language is postulated. No certificate is identified with an abstract solution. No completeness, soundness, polynomial certificate bound, or polynomial verifier runtime is asserted. Those obligations belong to Phase 4.

## 6. Executable finite model and formal example

python/phase1_semantics.py mirrors the typed relations with distinct Problem, Solution, EncodedInput, and Certificate classes. FiniteProblemModel validates carrier membership, requires a valid target/solution pair when constructing induced spaces, and exposes rather than hides a required-problem/subproblem mismatch.

python/tests/test_phase1_semantics.py tests the set constructions, relation orientation, proper-subproblem strictness, valid-pair domain, the Proposition 1.1 witness issue, coherence, and separation of decision inputs and certificates.

formal/phase1/Phase1_Examples.thy provides a finite Isabelle interpretation. It proves the induced sets and records a concrete counterinterpretation to deriving Proposition 1.1 from only solves X Y under the working solution-space reading. It also demonstrates that reflexivity is not forced by the base subproblem relation.

## 7. Carry-over questions

1. Does the manuscript identify the “problems obtained” in Definition 1.3 with the members of P_Y(X), or is another relation intended?
2. If the two collections are the same, what justifies Proposition 1.1? Does it require Y ∈ P_Y(X), or another witness that X solves a member of P_Y(X)?
3. Does the manuscript justify a general implication from V ∈ P_Y(X) to V ≤ Y, or does it require the extra coherence hypothesis?
4. What exact transformation or relation is intended by “providing a solution to Y furnishes a solution to V”? No algorithm or witness map is specified in Definition 1.1.
5. Later arguments use order-like reasoning. Which order laws are actually stated, derived, or merely used?
6. The source's complexity definition uses “number of problems” without a finite/infinite codomain convention. Phase 3 must resolve this without changing the source silently.
7. What map, if any, takes an abstract problem to a standard encoded decision language? No such bridge is asserted in Phase 1; Phase 4 must justify any bridge used for NP.

## 8. Current result

The core typed carriers, relations, induced problem space, a candidate induced solution space, and executable finite examples have been implemented. Proposition 1.1 is not silently encoded into the solution-space definition: under the current direct reading, the formalization exposes a missing witness condition and a finite counterinterpretation. The source's exact intended relation between Definitions 1.1 and 1.3 remains open.

**Phase 1 is not certified complete.** The current CI run must pass, and the source-level ambiguity around Proposition 1.1 must remain visible for independent review.
