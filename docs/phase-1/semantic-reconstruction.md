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

The only structural membership condition currently formalized is:

    v in problem_space y x  ==>  subproblem v y

This reflects the source's identification of members of an induced problem space as subproblems. It does not impose the converse, reflexivity, transitivity, or the membership of y itself.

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
