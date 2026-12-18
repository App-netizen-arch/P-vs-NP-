# Phase 1 — Formal Semantic Model

**Status:** Complete as a typed semantic reconstruction and source-boundary audit.  
**Primary source:** Theophilus Agama, *A Progress on the P vs NP Problem*, viXra:2412.0121 v1.  
**Primary locators:** Definitions 1.1–1.3 and Proposition 1.1, printed p. 1; Theorem 1.6, printed p. 2.

## 1. Purpose and boundary

Phase 1 supplies explicit mathematical carriers and relations for the manuscript's abstract problems, solutions, solving, furnishing, required problems, and induced spaces. It also distinguishes these abstract objects from encoded decision-language inputs, certificates, and verifier relations.

The manuscript's notation P_Y(X) denotes an induced problem space, not the complexity class P. Likewise, S_Y(X) is an induced set of abstract solutions, not the class NP.

Phase 1 is complete as a semantic model and source-boundary audit. It does not prove Proposition 1.1 from the source text under every possible interpretation, and it does not prove P=NP. Order laws, cardinality/complexity, and resource-bounded verifier semantics are carried to Phases 2, 3, and 4 respectively.

## 2. Source statements transcribed

Definition 1.1 (printed p. 1) introduces a solution X to a problem Y and defines P_Y(X) as the collection of problems to be solved to provide X for Y. It separately says that V is a subproblem of Y when providing a solution to Y furnishes a solution to V.

Definition 1.2 calls the number of problems in P_Y(X) its size/complexity. Phase 1 does not reinterpret this cardinality as algorithmic running time; finite/infinite cardinality and later complexity sums are deferred to Phase 3.

Definition 1.3 (printed p. 1) describes S_Y(X) as the collection of solutions to problems “obtained as a result” of providing X for Y. Proposition 1.1 then asserts X ∈ S_Y(X), with the proof saying only that it follows by virtue of Definition 1.3.

Definitions 1.1 and 1.3, read in isolation, do not state a general set-theoretic identity between the required problems and the “problems obtained” used to generate the solution space. However, the proof of Theorem 1.6 on printed p. 2 later reasons from `Y ∈ P_V(U)` and “X solves Y” to `X ∈ S_V(U)`. That step implicitly uses at least the one-way bridge that a problem required in an induced problem space is among the problems whose solutions enter the corresponding induced solution space. Phase 1 therefore records both the under-specified definitions and the later proof's actual dependency; it does not describe the two collections as wholly unrelated.

Primary source: [viXra:2412.0121 v1 PDF](https://vixra.org/pdf/2412.0121v1.pdf).

## 3. Typed abstract model

The Isabelle locale `abstract_problem_model` uses independent type parameters and relations:

- `solves X Y`: solution X solves problem Y.
- `furnishes Y V`: the primitive problem-level furnishing relation in the orientation used by the paper.
- `required_for Y X V`: V is required when providing X for target Y.

The induced problem space is:

```
problem_space Y X = {V. required_for Y X V}
```

The predicate `valid_problem_solution_pair Y X` is exactly `solves X Y`. The Python finite model enforces this domain when constructing an induced space. Isabelle functions are total at the HOL level, but source statements about P_Y(X) and S_Y(X) are interpreted on valid problem/solution pairs.

The subproblem relation is defined in the source orientation:

```
subproblem_of V Y  iff  furnishes Y V
proper_subproblem_of V Y  iff  subproblem_of V Y and V != Y
```

No reflexivity, transitivity, antisymmetry, or totality is assumed in the base locale.

## 4. Direct candidate interpretation of the induced solution space

For a first explicit interpretation, Phase 1 reads the problems “obtained” in Definition 1.3 as the members of P_Y(X). Under this **candidate direct reading**:

```
solution_space Y X =
  {T. exists V. V in problem_space Y X and solves T V}
```

Isabelle proves the exact membership equivalence:

```
T in solution_space Y X
  iff exists V. required_for Y X V and solves T V
```

In particular:

```
X in solution_space Y X
  iff exists V. required_for Y X V and solves X V
```

The supplied solution is not inserted into S_Y(X) by fiat. The later Theorem 1.6 proof uses the direct-membership inference in a different instance: from `Y ∈ P_V(U)` and `X` solving `Y`, it infers `X ∈ S_V(U)`. The one-way bridge needed for that inference is made explicit below.

## 5. Proposition 1.1: what is and is not established

The finite Isabelle interpretation has:
- Whole_Answer solves Whole_Problem;
- P_Whole_Problem(Whole_Answer) contains Component_Problem;
- Whole_Answer does not solve Component_Problem;
- Component_Answer does solve Component_Problem.

Therefore Whole_Answer is not in the candidate solution space. This is a counterinterpretation to the inference that merely knowing X solves Y is enough under the direct reading. It is **not** a refutation of Proposition 1.1 under every possible interpretation of “problems obtained”.

Under the direct reading, the formal model also proves a useful conditional: if Y itself is a member of P_Y(X), then X ∈ S_Y(X), because X solves Y. This matches the later target statement Theorem 1.6, but Phase 1 does not assume that theorem. Whether Theorem 1.6 is valid is a Phase 2 proof audit.

## 6. Independent “obtained” relation

The new theory `Solution_Space_Interpretations.thy` formalizes Definition 1.3 with an independent, explicitly typed relation:

```
obtained : Problem x Solution x Problem -> bool
S_obtained(Y,X) = {T. exists V. obtained(Y,X,V) and solves(T,V)}
```

It proves:

```
X in S_obtained(Y,X)
  iff exists V. obtained(Y,X,V) and solves(X,V)
```

The full direct identification is recovered under the stronger explicit assumption:

```
for every V: obtained(Y,X,V) iff required_for(Y,X,V)
```

But equality is stronger than the inference needed in Theorem 1.6. The new lemma `required_solution_space_subset_obtained_solution_space` proves that the one-way condition

```
required_for(Y,X,V) implies obtained(Y,X,V)
```

is enough to embed the direct candidate solution space into the independently defined obtained solution space. Together with `solves X Y` and `required_for Y X Y`, that weaker bridge yields `X ∈ S_Y(X)`. A Python finite test checks a strict superset case: the obtained collection may contain additional problems while still supporting the implication.

The manuscript's Theorem 1.6 proof uses this one-way inference at the particular instance `Y ∈ P_V(U)`. It does not state a general quantified bridge as a separate axiom. Phase 1 exposes the exact condition instead of silently assuming equality.

## 7. “Furnishes a solution” is kept distinct from its candidate operationalization

The primitive `furnishes Y V` remains a problem-level relation. The source prose does not specify a transformation on solutions or its quantifiers.

The new `Furnishing_Transfer.thy` gives one candidate operational semantics: for every solution X of Y, there exists a solution T of V together with a transfer witness from X to T. It proves the consequences of that candidate relation, including its vacuous truth when Y has no solutions. The candidate is **not** identified with the primitive `furnishes` relation.

The optional locale `coherent_problem_model` separately states:

```
required_for Y X V ==> furnishes Y V
```

Under that additional assumption, every member of P_Y(X) is a subproblem of Y. The base model does not assume it.

## 8. Conventional computational objects

`Decision_Language_Model.thy` separately defines encoded inputs, decision languages, certificates, and verifier acceptance. It introduces no encoding from abstract problems or solutions, no certificate identification, and no polynomial length/runtime assumptions. The source-to-NP bridge is deferred to Phase 4.

## 9. Executable finite model and verification

`python/phase1_semantics.py` mirrors the typed relations and now includes:
- the direct required-problem solution-space constructor;
- an independent obtained-problem solution-space constructor;
- one finite candidate furnishing-by-transfer checker;
- explicit valid-pair checks.

The tests cover the direct interpretation, independent and larger obtained relations, the one-way required-to-obtained inclusion, the Proposition 1.1 witness condition, transfer witnesses for each source solution, vacuity, coherence, and the separation of decision inputs and certificates.

Final Phase 1 code-review verification passed on implementation review commit `cc8dd983884e28fa19f9008e5a5852c538907395` in runs #181/#182. Documentation synchronization on `a0e51cd2578a12cf5059313ca26c6dbb293d5d21` passed in runs #218/#219. The final Phase 1 PR head `5456abf871cd4fc4621a8f9cde2f6007cb808f2d` passed:
- Push run [#221](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/50276879829): Python compilation, Phase 0 manifest validation, all 40 repository tests, and Isabelle2026.
- Pull-request run [#222](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/50276885107): the same checks.

The initial report is preserved as a historical, superseded snapshot.

## 10. Phase 1 completion and handoff

Phase 1 is complete as a formal semantic reconstruction and boundary audit:
- P1-01–P1-08 are implemented and checked.
- P1-05 is closed by formalizing the candidate direct reading, its exact witness condition, a finite counterinterpretation, and the conditional alternative using an independent obtained relation.
- P1-09 is closed as an explicit source-boundary result: Definitions 1.1 and 1.3 do not state a general identity, while Theorem 1.6's proof uses a pointwise required-to-obtained inference. The formalization records that one-way condition explicitly.
- P1-13 passed on final Phase 1 PR-head run [#221](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/50276879829) and final PR run [#222](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/50276885107), both on `5456abf871cd4fc4621a8f9cde2f6007cb808f2d`.
- P1-10 (encoding/verifier bridge) is Phase 4; P1-11 (order laws) is Phase 2; P1-12 (cardinality and complexity codomains) is Phase 3.

No conclusion about P versus NP follows from Phase 1. The intended semantics of “obtained” and the proof of Theorem 1.6 remain mathematical questions for subsequent audit, not hidden assumptions.
