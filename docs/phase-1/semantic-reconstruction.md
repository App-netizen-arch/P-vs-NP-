# Phase 1 — Formal Semantic Reconstruction

**Status:** Initial formal model implemented; source-semantic bridge and unresolved statements remain open.  
**Primary source:** Theophilus Agama, *A Progress on the P vs NP Problem*, viXra:2412.0121 v1.  
**Source pages inspected:** printed pp. 1–2, checked against rendered PDF pages.

## 1. Source statements being reconstructed

The source introduces the following objects:

| Source item | Source meaning | Printed page |
|---|---|---:|
| Definition 1.1 | A solution X to problem Y; the induced problem space P_Y(X); the subproblem relation V <= Y | 1 |
| Definition 1.2 | C[P_Y(X)] is the number of problems in P_Y(X) | 1 |
| Definition 1.3 | The induced solution space S_Y(X) is a collection of solutions to problems obtained after providing X for Y | 1 |
| Proposition 1.1 | X belongs to S_Y(X) | 1 |
| Definition 1.4 | I[S_Y(X)] is the number of solutions in S_Y(X) | 2 |
| Definition 1.5 | E[S] = 1 / I[S_Y(X)] | 2 |

The source PDF is available at https://vixra.org/pdf/2412.0121v1.pdf.

## 2. Typed source-level model

The Isabelle theories under formal/phase1/ separate the following types and objects:

- A problem is a member of an abstract type 'problem.
- A solution is a member of a distinct abstract type 'solution.
- solves x y records that solution x solves problem y.
- subproblem v y records the author's stated subproblem relation: providing a solution to y furnishes a solution to v.
- problem_space y x represents P_Y(X) as a set of problems.
- solution_space y x represents S_Y(X) as a set of solutions.

The working locale uses one provisional structural membership condition:

    v in problem_space y x  ==>  subproblem v y

This is an explicit model assumption, not a theorem derived from the prose. It does not impose the converse, reflexivity, transitivity, or membership of y itself. Whether the target's phrase "all problems to be solved" entails this exact condition remains part of the source-semantics audit.

The source statements

    x in solution_space y x
    y in problem_space y x

are represented as separate propositions. They are not inserted as axioms. The first is Proposition 1.1; the second is Theorem 1.6 and belongs to the later foundational audit.

## 3. Cardinality is not running time

Definition 1.2 calls the number of problems in the induced set its complexity. Definition 1.4 calls the number of solutions its index. These are set cardinalities, not algorithmic time bounds.

The formal interface returns a natural-number cardinality only when the relevant set is finite. Entropy is represented only when the solution set is finite and nonempty:

    E(S) = 1 / card(S)

For an empty set, division by zero is undefined. For an infinite set, the source does not specify a cardinal-arithmetic convention or a map from infinite cardinalities into the real numbers. The formalization therefore returns an undefined option outside the finite-positive domain rather than silently assigning a value.

This is a domain restriction for faithful formal reasoning, not a repair of the paper.

## 4. Why the source definitions remain under-specified

The natural-language definitions do not yet provide a complete construction for either induced space:

1. Definition 1.1 does not specify a procedure or predicate that determines exactly which problems belong to P_Y(X). "All problems to be solved" is not operationally characterized.
2. The subproblem relation is described by a solution-transfer statement, but no transfer map or relation between encodings/solutions is supplied.
3. Definition 1.3 refers to "problems obtained" after providing X for Y, but does not formally define that class of obtained problems or how their solution sets are collected.
4. The connection between the generic source notions and encoded decision languages is not supplied.
5. The phrase "furnishes a solution" in the definition of V <= Y does not specify whether every solution to Y transfers, whether one chosen solution suffices, or what transfer operation produces the solution to V.

For this reason the Isabelle model uses set-valued operators as explicit parameters. This preserves the author's objects without inventing a membership rule. A later interpretation can refine these operators only if it is justified by the text.

## 5. Separate conventional decision-language model

Decision_Language_Model.thy introduces a different vocabulary:

- An input instance is an encoded string.
- A decision problem is a language L of yes-instances.
- A certificate is a string.
- A verifier is a relation V(x,w).

A certificate representation is exact when:

    x in L  <->  there exists w such that V(x,w)

This is semantic exactness only. It does not assert that certificates have polynomial length, that V is computable in polynomial time, or that the source's abstract "solution" is a certificate. Those are separate obligations for later phases.

## 6. Finite countermodel checks

Phase1_Countermodels.thy and python/tests/test_phase1_semantics.py include finite models showing that the current minimal typed interface, by itself, does not entail either self-membership statement:

- X in S_Y(X) (Proposition 1.1).
- Y in P_Y(X) (Theorem 1.6).

The finite model has a valid solution/problem pair but empty induced-space sets. It satisfies the one formal membership invariant vacuously. This is an under-specification witness for the current interface; it is **not** claimed to be a counterexample to the author's intended natural-language definitions.

Finite tests are consistency and counterexample-search tools. They cannot establish a theorem about arbitrary or infinite problem spaces.

## 7. Phase 1 boundary

This phase does not prove or disprove P=NP. It creates a typed semantic interface and isolates exactly which connections still need justification. The next work is to decide, from the source text, whether a defensible membership construction can be formalized for P_Y(X) and S_Y(X), and whether the author's abstract objects can be mapped to standard encoded decision problems without adding assumptions not present in the manuscript.


## 8. Predecessor-paper version history and statement drift

The target cites the 2022 work *On the theory of problems and their solution spaces* as reference [2]. The related viXra archive entry is [viXra:2211.0091](https://vixra.org/abs/2211.0091). Its history lists v1 submitted 15 November 2022 and v2 replaced 12 December 2022. The archive comment explicitly notes that an important correction was made to the problem-space definition.

A comparison of the two public PDFs reveals a material change:

| Item | viXra v1 (15 Nov 2022) | viXra v2 (12 Dec 2022) |
|---|---|---|
| Definition 2.1 | Describes P_Y(X) using “all sub-problems” of the problem to be solved. | Describes P_Y(X) as the collection of “all problems to be solved” to provide X for Y. |
| Theorem 2.6 | States X ∈ P_Y(X). | States Y ∈ P_Y(X). |

In both versions, Definition 2.3 describes S_Y(X) using solutions to problems “obtained” after providing X to Y, and Proposition 2.1 states X ∈ S_Y(X) by virtue of that definition.

The 2023 paper *On the topology of problems and their solutions* restates the problem space as the collection of problems to be solved to provide X for Y and defines V ≤ Y by solution transfer. The 2024 target uses this corrected problem-space wording and its Theorem 1.6 states Y ∈ P_Y(X), matching the v2 form of the 2022 predecessor.

This matters for faithful reconstruction: v1's statement X ∈ P_Y(X) is type-inconsistent with its own declared categories (X is called a solution, while P_Y(X) is a set of problems), unless a further identification or coercion is supplied. v2 changes the theorem to Y ∈ P_Y(X), which at least has matching problem/set element types. This is a record of statement drift, not a conclusion about the author's intent.

The target bibliography cites DOI 10.14293/111.000/000051.v1. The presence of a later viXra v2 replacement does not establish that the target author intended to cite or rely on that later version. The relationship between those publication records must remain explicit in subsequent audit work.

## 9. Conditional constructions now available

The formal model keeps the exact source-space membership operators abstract, but provides two inspectable constructions:

1. An all-subproblems interpretation, P_Y(X) = {V | V ≤ Y}. Under this interpretation, Y ∈ P_Y(X) is equivalent to Y ≤ Y, i.e. reflexivity of the subproblem relation. The formal theory proves this equivalence but does not assume reflexivity.
2. A generated solution-space interpretation, S_Y(X) = {T | there exists V such that Obtained(Y,X,V) and T solves V}. Under this interpretation, X ∈ S_Y(X) is equivalent to the existence of an obtained problem V that X solves. If V = Y is among the obtained problems, and X solves Y, then Proposition 1.1 follows. The source does not define the Obtained relation or explicitly establish this condition.

These are conditional interpretations, not replacements for the source definitions. They isolate the missing semantic data without smuggling the desired propositions in as axioms.

## 10. Candidate formalization of subproblem transfer

Subproblem_Relation.thy now includes a separate relation called subproblem_via_transfer. It states that for every solution x of Y, there exists a solution t of V together with a transfer witness relating x and t. This is one plausible formal reading of the phrase that a solution to Y furnishes a solution to V. The source does not specify the quantifiers or define the transfer witness, so the candidate relation is not equated with the source's primitive subproblem relation. Its adequacy remains open under P1-17.

## 11. Final source-semantics boundary

The target's wording is now represented directly by two explicit predicates in `Source_Semantics_Boundary.thy`:

- `required_for(V,Y,X)`: V is one of the problems that must be solved to provide X as a solution to Y. The target does not give an independent membership test for this predicate.
- `obtained(Y,X,V)`: V is a problem obtained after providing X for Y. The target does not define which V satisfy this relation.

The corresponding spaces are constructed by set comprehension, so their membership conditions are no longer hidden inside an arbitrary set-valued function:

```
V ∈ P_Y(X)  iff  required_for(V,Y,X)
T ∈ S_Y(X)  iff  exists V. obtained(Y,X,V) and solves(T,V)
```

The formal consequences are exact and conditional:

```
Y ∈ P_Y(X)  iff  required_for(Y,Y,X)
X ∈ S_Y(X)  iff  exists V. obtained(Y,X,V) and solves(X,V)
```

Thus Theorem 1.6 requires the first condition. Proposition 1.1 follows if the original problem Y is among the problems obtained after providing X for Y, because X already solves Y. The paper states Proposition 1.1 and says it follows from Definition 1.3, but it does not spell out this membership rule. The parameter is kept explicit rather than inserted as an axiom.

The provisional invariant used by the earlier `induced_space_model`,

```
V ∈ P_Y(X)  ==>  V ≤ Y
```

is not treated as a theorem of the 2024 definition. It is an optional refinement assumption. This distinction matters because the 2024 target says "all problems to be solved", whereas the 2022 DOI version uses the earlier phrase "all sub-problems of problem to be solved".

## 12. Version-specific source evidence

The cited DOI artifact can now be inspected directly: [Agama, *On the theory of problems and their solution spaces*, DOI 10.14293/111.000/000051.v1](https://africarxiv.ubuntunet.net/server/api/core/bitstreams/b993c98a-58b3-4d4c-8008-514fe0fbc57c/content). Its printed pp. 1–2 define P_Y(X) using "all sub-problems" and state Theorem 2.6 as X ∈ P_Y(X). That membership statement is ill-typed under the paper's own separate categories: X is a solution, while P_Y(X) is a set of problems. The 2024 target instead states Y ∈ P_Y(X), which is type-compatible, but changes the definition wording to "all the problems to be solved". The March 2023 restatement repeats that latter wording and retains the informal "obtained" construction for solution spaces.

This means the DOI v1, the later viXra v2, the 2023 restatement, and the 2024 target must not be conflated. The exact DOI PDF does not repair the missing membership rule: it still does not define which problems are "obtained" for S_Y(X), nor does it supply an encoding into strings/certificates.

## 13. Conditional bridge to decision languages

`Decision_Language_Bridge.thy` gives a reusable locale for a future, explicit representation. It requires:
1. an encoding of each abstract problem as an input string;
2. an encoding of each abstract solution as a certificate;
3. a verifier relation that agrees exactly with the source `solves` relation on encoded pairs;
4. completeness of the source-solution encoding for verifier witnesses; and
5. a decision language whose yes-instances are exactly the encoded solvable problems.

Under those assumptions, the theory proves that encoded language membership is equivalent to existence of a verifying certificate. These assumptions are not extracted from the target paper. They are a contract that a future application must instantiate and prove. In particular, the locale does not impose polynomial certificate length or polynomial verifier runtime, so it does not by itself establish membership in NP.

The Python helper `source_decision_bridge_is_exact` checks the corresponding finite-domain conditions on supplied encodings, a language, a verifier, and a finite certificate pool. Such a test can falsify a proposed finite representation; it cannot establish a universal or polynomial-time theorem.

## 14. Phase 1 closure

Phase 1 is complete as a formal semantic interface plus an explicit source-limit audit. We have not invented unique meanings for "required" or "obtained", and we have not silently equated abstract solutions with certificates. The unresolved mathematical content is now precisely located:

- Phase 2: audit the iterative embeddings and entropy argument used for Theorem 1.6.
- Phase 4: instantiate and justify a concrete encoding/verifier bridge, including resource bounds, if the source argument can support one.

No P-vs-NP conclusion follows from Phase 1.

