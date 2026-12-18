# Theorem 1.6 — Independent Proof Audit

**Primary source:** Theophilus Agama, *A Progress on the P vs NP Problem*, viXra:2412.0121 v1, printed p. 2.  
**Source PDF:** https://vixra.org/pdf/2412.0121v1.pdf  
**Status:** Formal audit and countermodels implemented on the independent Phase 2 branch. Isabelle CI and independent review remain pending.

## 1. Statement and notation

Theorem 1.6 asserts that if a solution X solves a problem Y, then Y belongs to the induced problem space P_Y(X). In the Phase 1 vocabulary, the statement is:

\[
\forall Y\,X.\; solves(X,Y)\longrightarrow required\_for(Y,X,Y).
\]

This is a universal statement over valid problem/solution pairs. Its logical negation is existential:

\[
\exists Y\,X.\; solves(X,Y)\land
\neg required\_for(Y,X,Y).
\]

The negation is not the stronger assertion that every solved pair fails self-membership.

## 2. Reconstruction of the source proof

The proof on printed page 2 makes the following moves:

1. Assume that the target membership fails.
2. Assert that every solved problem occurs as a required problem in at least one induced problem space.
3. From Y in P_V(U) and X solving Y, infer X in S_V(U).
4. Infer an inclusion between two entire induced solution spaces because they contain the same solution X.
5. Repeat the construction to obtain a strictly nested infinite chain.
6. Infer a positive strictly decreasing entropy sequence and claim that such a sequence is impossible.

These steps are distinct obligations. One cannot be substituted for another.

## 3. Findings

### P2-02 — Contradiction scope

A single counterexample to a universal theorem gives an existential witness. It does not establish that every valid pair fails the theorem. The Isabelle theory proves the exact negation and supplies a finite mixed interpretation with one failing pair and another pair satisfying self-membership. The same model satisfies solved-problem coverage.

**Classification:** The source's global-failure reading is stronger than the logical negation of the stated universal theorem. The iteration cannot use that stronger premise without justification.

### P2-03 — Coverage of solved problems

The source says that any solved problem must occur in some induced problem space. This is a separate coverage premise:

\[
\forall Y.\;(\exists X.\;solves(X,Y))
\longrightarrow
(\exists V\,U.\;solves(U,V)\land required\_for(V,U,Y)).
\]

It is not part of the Phase 1 typed relation interface. A second finite interpretation has a solved problem that appears in no induced problem space.

**Classification:** Not derived from the stated base semantics.

### P2-04 — Required-to-obtained bridge

Definition 1.1 describes problems required to provide a solution. Definition 1.3 describes problems obtained as a result of providing a solution. The source does not give a general membership rule identifying these collections.

The proof needs at least the pointwise inference that a problem used as a required member in the selected context is among the problems used to generate the corresponding solution space. The Isabelle model keeps this as a separate conditional bridge rather than an axiom.

**Classification:** A dependency is identified, but the source does not establish it from the definitions.

### P2-05 — A common member does not imply set inclusion

The proof infers an inclusion of entire solution spaces from the fact that a particular solution belongs to both spaces. This is invalid as a set-theoretic inference.

The formal finite model has:

\[
S_A=\{x_A,x_C\},\qquad S_B=\{x_A,x_B\}.
\]

The spaces share x_A, but \(S_A\not\subseteq S_B\).

The inclusion can be proved under an explicit closure/composition condition on required-space membership and the required-to-obtained bridge. The conditional Isabelle lemma records these assumptions.

**Classification:** The inclusion is not derivable from common membership alone.

### P2-06 — Strictness

The source writes a strict inclusion. Even proving ordinary inclusion would not establish proper inclusion; a separate witness in the larger set but not the smaller set is required.

**Classification:** The proof supplies neither the inclusion from its common-member premise nor a strictness witness.

### P2-07 — Entropy contradiction

A positive sequence may be strictly decreasing and converge to zero. For example, let

\[
S_n=\{0,1,\ldots,n\},\qquad
I[S_n]=n+1,\qquad
E[S_n]=\frac{1}{n+1}.
\]

Then every entropy value is positive and \(E[S_{n+1}]<E[S_n]\). The values can be made smaller than any prescribed positive rational number.

The Isabelle theory verifies positivity and strict decrease. The Python tests use exact rational arithmetic to check arbitrarily small positive bounds.

**Classification:** Positivity, strict decrease, and convergence toward zero do not constitute a contradiction. A further lower bound or incompatible condition would be needed.

### P2-08 — Entropy domain

The paper defines entropy as the reciprocal of the solution-space index. A real reciprocal requires a finite, positive index under the ordinary real-valued interpretation. Infinite cardinalities and any alternative extended-value convention remain outside this phase and are transferred to Phase 3.

**Classification:** Deferred dependency; no unsupported finite-index assumption is inserted into the general argument.

## 4. Additional foundational propositions

### Proposition 1.2, printed p. 3

The source infers an induced problem-space inclusion from common solution-space membership, requiredness of an intermediate problem, and a solving relation. A finite formal interpretation satisfies those displayed membership premises and even satisfies the optional coherence condition that every required problem is a subproblem of its target. Its subproblem relation is a total order. Nevertheless, the required-space composition condition fails and the claimed inclusion does not hold.

This isolates the missing condition: transitivity of the subproblem order does not, by itself, imply composition of the solution-dependent relation that defines the induced spaces.

### Proposition 1.3, printed p. 3

The source concludes that a required problem has a solution. A finite interpretation has a solved outer problem and a required inner problem with no solution. Existence needs an additional solvability premise.

## 5. Formal artifacts

- formal/phase2/Foundational_Results.thy: exact theorem negation, coverage and bridge predicates, conditional inclusion lemmas, finite counterinterpretations for Theorem 1.6 and Propositions 1.2–1.3, and the entropy sequence.
- python/phase2/audit_model.py: typed finite semantic models, relation-composition checks, and exact rational entropy calculations.
- python/phase2/model_enumeration.py: exhaustive enumeration of all 16 required-relation interpretations on the specified two-problem/two-solution carrier.
- python/phase2/countermodels.py: reproducible summary of the finite countermodels.
- python/tests/test_phase2_audit.py: regression tests for the logical dependencies and finite examples.

## 6. Scope and interpretation

The finite interpretations demonstrate that the displayed premises and base semantic interface do not entail the challenged inferences. They do not prove that every strengthened interpretation of the author's informal language is false. Each strengthening must be stated explicitly and then audited for consistency and consequences.

No result about P versus NP is claimed. In particular, this audit neither proves nor disproves P=NP.
