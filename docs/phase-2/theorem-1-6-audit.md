# Theorem 1.6 and Proposition 1.2 — Independent Audit

**Date:** 18 December 2026  
**Source under audit:** Theophilus Agama, *A Progress on the P vs NP Problem*, viXra:2412.0121 v1.  
**Locators:** Theorem 1.6 and Definitions 1.4–1.5, printed p. 2; Proposition 1.2, printed p. 3.  
**Phase 1 dependency:** typed base locale and conditional required-to-obtained relation.  
**Status:** Initial independent audit; Phase 2 Isabelle build is still being verified.

## 1. Exact target statement

Theorem 1.6 states that if X is a solution to problem Y, then Y is a member of the induced problem space P_Y(X).

The Phase 1 typed form is:

\[
\forall Y\in Problem,\ \forall X\in Solution.\quad
solves(X,Y)\Rightarrow required\_for(Y,X,Y).
\]

This is a universal statement over valid problem/solution pairs. Its logical negation is:

\[
\exists Y,X.\quad solves(X,Y)\land
\neg required\_for(Y,X,Y).
\]

The negation therefore supplies at least one counterexample pair. It does not state that every solved pair fails self-membership.

## 2. Contradiction assumption and iteration

The proof begins by supposing that a target problem is not in its own induced space. Later it says that V is not in P_V(U) “under the assumption”, then repeats this for K and further pairs, finally describing an arbitrary problem space.

This repeated application is a global nonmembership assumption:

\[
\forall Y,X.\quad solves(X,Y)\Rightarrow
\neg required\_for(Y,X,Y).
\]

That is strictly stronger than the negation of Theorem 1.6, which is existential. The Isabelle model distinguishes the two predicates. A finite two-problem interpretation has one valid pair that fails self-membership and another valid pair that satisfies it. This proves the quantifier distinction is substantive.

**Finding:** the iterative proof must justify why failure transfers to each newly selected pair, or explicitly state the global assumption and show that it is the correct contradiction assumption. A single counterexample to the universal theorem does not suffice.

## 3. Solved-problem coverage

The proof says that because Y is a solved problem, it must belong to some induced problem space P_V(U).

The required formal premise is:

\[
\forall Y.\;(\exists X.\ solves(X,Y))
\Rightarrow
(\exists V,U.\ solves(U,V)\land required\_for(V,U,Y)).
\]

This is a coverage property. It does not follow from the Phase 1 base locale, which only introduces the carriers and relations. A finite model with solved problems and an empty required-problem relation falsifies coverage. Another finite model satisfies coverage but falsifies Theorem 1.6.

**Finding:** coverage is an additional premise whose source-level justification must be identified. It must not be silently introduced as a consequence of the definitions.

## 4. Required problems versus obtained problems

The proof uses the inference:

- Y belongs to P_V(U);
- X solves Y;
- therefore X belongs to S_V(U).

Definition 1.1 describes the required problems in P_V(U). Definition 1.3 defines S_V(U) through solutions to problems “obtained as a result” of providing U for V. Those are not formally identified by a general set equation in the definitions.

The exact one-way condition that would justify this inference is:

\[
required\_for(V,U,Z)\Rightarrow obtained(V,U,Z).
\]

Together with solves(X,Y) and required_for(V,U,Y), it places X in the obtained solution space for (V,U). Phase 1 formalized this as a conditional bridge. It did not prove that the bridge is an unconditional consequence of the source definitions.

The proof of Theorem 1.6 itself uses the pointwise instance. That use is evidence of the intended dependency, but using a relation in a proof is not the same as proving the relation from the earlier definitions.

**Finding:** the Phase 2 source audit must decide whether the words in Definitions 1.1 and 1.3, read in the author's intended semantics, entail the pointwise bridge. Until that is demonstrated, the step remains conditional.

## 5. A shared solution does not establish a whole-space inclusion

The proof next infers:

\[
S_Y(X)\subseteq S_V(U)
\]

because X is asserted to belong to both sets.

Set-theoretically, this does not follow. A common element establishes nonempty intersection, not inclusion. To prove the inclusion, every member of S_Y(X) must also be shown to belong to S_V(U).

The same issue appears in the next structural result, Proposition 1.2, which claims:

\[
P_Y(X)\subseteq P_V(U)
\]

from the premises \(X\in S_V(U)\), \(Y\in P_V(U)\), and solves(X,Y).

The Isabelle/Python three-problem model is deliberately stronger than an arbitrary set example. It satisfies all the following:

- Theorem 1.6 for every valid problem/solution pair.
- Coverage of every solved problem by an induced problem space.
- Required-problem/subproblem coherence: every required problem is furnished by its target.
- Reflexivity, transitivity, antisymmetry, and totality of the induced subproblem relation.
- The premises of Proposition 1.2 for the contexts (A,xA) and (B,xB).

Yet:

\[
P_A(x_A)=\{A,C\},\qquad
P_B(x_B)=\{A,B\},
\]

so \(P_A(x_A)\not\subseteq P_B(x_B)\). The corresponding solution spaces are:

\[
S_A(x_A)=\{x_A,x_C\},\qquad
S_B(x_B)=\{x_A,x_B\},
\]

and the first is not a subset of the second either.

The countermodel has the required relation:
- P_A(x_A) requires A and C;
- P_B(x_B) requires A and B;
- P_C(x_C) requires C.

Its furnished-subproblem relation is:
- A furnishes A and C;
- B furnishes A, B, and C;
- C furnishes C.

Thus the counterexample satisfies the optional Phase 1 coherence condition and all four elementary order laws. The failing inclusion is not repaired merely by assuming a partial order or total order on subproblems.

## 6. The exact closure condition needed for nesting

A sufficient solution-specific composition condition is:

\[
\begin{aligned}
&required\_for(V,U,Y)\land solves(X,Y)\\
&\qquad\land required\_for(Y,X,Z)
\Rightarrow required\_for(V,U,Z).
\end{aligned}
\]

In words: if Y is required in the outer context (V,U), X solves Y, and Z is required to provide X for Y, then Z must also be required in the outer context (V,U).

Under this condition, the Isabelle theory proves:

\[
P_Y(X)\subseteq P_V(U)
\]

and, using the direct solution-space interpretation,

\[
S_Y(X)\subseteq S_V(U).
\]

This is a conditional theorem, not a base axiom. The strong finite model above satisfies the ordinary subproblem order laws and required/subproblem coherence but violates this solution-specific composition condition. Hence those order laws alone do not imply the required-space nesting.

The proof obligation is now precise: either derive this closure condition from a source definition or theorem, or do not use the induced-space inclusion.

## 7. Strictness is a separate issue

The paper uses the proper-subspace notation, which requires both inclusion and inequality. Even a valid inclusion does not establish properness. The finite Isabelle theory records the elementary distinction between a set and itself. The stronger three-problem model already falsifies inclusion, so the target's strict chain has an earlier failure before strictness is reached.

## 8. Entropy argument

Definitions 1.4 and 1.5 define the index as the number of solutions and entropy as its reciprocal. Theorem 1.6's proof claims that an infinite strictly decreasing positive entropy sequence tending toward zero is impossible.

But such sequences exist. Take:

\[
S_n=\{0,1,\ldots,n\},\qquad I[S_n]=n+1.
\]

Then:

\[
E[S_n]=\frac{1}{n+1}>0,
\qquad E[S_{n+1}]<E[S_n],
\qquad \lim_{n\to\infty}E[S_n]=0.
\]

There is no contradiction in positivity, strict decrease, and convergence to zero. A contradiction would require an additional incompatible lower bound, a positive limit, constancy, or another condition not supplied by the bare sequence properties.

There is also a cardinality issue for infinite solution spaces. The reciprocal 1/I[S] is an ordinary real expression only after specifying a finite nonzero index or a suitable extended interpretation. Moreover, for infinite sets, a proper subset can have the same cardinality as the whole set. These questions must be handled in Phase 3 rather than hidden inside Phase 2.

## 9. Earlier-source comparison

The target paper cites earlier work by the same author. The 2022 preprint *On the Theory of Problems and Their Solution Spaces* (DOI 10.14293/111.000/000051.v1) contains Theorem 2.6 with the same iterative embedding and entropy argument. Its Definition 2.1 describes P_Y(X) as “all sub-problems” to be solved, whereas the target 2024 Definition 1.1 says “all problems” to be solved. The 2023 preprint *On the Topology of Problems and Their Solutions* (DOI 10.14293/111.000/000058.v1) repeats the 2024 opening definitions. These same-author preprints establish textual lineage, not independent mathematical validation.

The audit keeps the 2024 target's exact wording as primary. It does not silently import the broader 2022 definition.

Sources:
- 2024 target: https://vixra.org/pdf/2412.0121v1.pdf
- 2022 precursor: https://africarxiv.ubuntunet.net/server/api/core/bitstreams/b993c98a-58b3-4d4c-8008-514fe0fbc57c/content
- 2023 predecessor: https://scispace.com/pdf/on-the-topology-of-problems-and-their-solutions-2ieuuwz4.pdf

## 10. Current status and limitations

The Python suite on the current initial Phase 2 code commit passed 55 tests. The Isabelle2026 build is being checked after correcting a malformed duplicate line in the theory; earlier failed builds are not counted as successful verification.

The formal countermodels are counterinterpretations to the explicitly represented assumptions. They do not prove that no stronger intended semantics could make the source claims true. The Phase 2 audit remains in progress, including Proposition 1.3, Definitions 1.8–1.10, Proposition 1.4, and Theorem 1.11.

No Phase 2 completion claim and no P = NP conclusion are made.
