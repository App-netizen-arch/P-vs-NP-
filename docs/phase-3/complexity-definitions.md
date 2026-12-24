# Phase 3 — Complexity definitions and transfer principles

**Status:** In progress. The source reconstruction and first formal/computational models have been started; this phase is not complete.

## 1. Sources and exact scope

**Primary source:** Theophilus Agama, *A Progress on the P vs NP Problem*, viXra:2412.0121 v1, Section 2, printed pp. 4–8: https://vixra.org/pdf/2412.0121v1.pdf.

| Source locator | Item | Audit target |
|---|---|---|
| §2, p. 4 | Definitions 2.1–2.3 | Resolution time, verification time, equilibrium |
| §2, p. 5 | Proposition 2.1 | Component costs versus total cost |
| §2, pp. 5–6 | Proposition 2.2 | Existence of an equilibrium subproblem |
| §2, p. 6 | Theorem 2.5 | Polynomial-time transfer |
| §2, pp. 6–7 | Proposition 2.3 | Equilibrium from proper subproblems |
| §2, p. 7 | Theorem 2.7 | Irreducibility and infinite resolution cost |
| §2, pp. 7–8 | Theorem 2.8 and Corollary 2.1 | Extension and polynomial transfer |
| §2.1, p. 8 | Definition 2.10 and Proposition 2.4 | Aggregate space costs |

**Supporting source:** Theophilus Agama, *On the Time Complexity of Problem and Solution Spaces*, viXra:2409.0036 v1 (7 September 2024), six pages: https://vixra.org/pdf/2409.0036v1.pdf. This is examined as a distinct preprint version, not substituted for the target.

## 2. Source definitions reconstructed

For a solved pair `(T,U)`, the source defines:

- `Cr(T,U)`: algorithmic time required to generate solution `U` for problem `T`;
- `Cv(T,U)`: algorithmic time required to check `U` for correctness on `T`;
- equilibrium: `Cr(T,U) = Cv(T,U)`.

The source aggregates costs over enumerated subproblems/subsolutions and uses these quantities in transfer claims. The source does not define a machine model, encoding, input-size parameter, algorithm-selection or optimality convention, or uniformity. Therefore a scalar cost for one abstract pair is not, by itself, an asymptotic polynomial-time bound.

The Isabelle development separates (i) abstract non-negative pair-cost functions, (ii) size-indexed runtime profiles, and (iii) finite aggregate countermodels. Python additionally checks the countable exact-rational construction using `fractions.Fraction`. Phase 4 must provide the bridge from abstract problems to encoded inputs and uniform algorithms.

## 3. Preliminary mathematical findings

### P3-A — Proposition 2.1: strict component inequalities

If `total = component + remainder`, non-negativity gives only `component ≤ total`. Strict inequality requires a strictly positive remainder or another positive summand. Under a positive integer step-count interpretation, infinitely many separately executed subproblems have unbounded finite partial sums: the first `n` terms cost at least `n`. The source has not specified whether its costs are integer step counts, positive reals, or another measure.

### P3-B — Proposition 2.2: literal versus proper reading

The statement uses `Q ≤ T` and `L ≤ U`, not proper relations. If both relations are reflexive, choosing `Q=T` and `L=U` makes the conclusion immediate from the assumed parent equilibrium, provided the supplied solution is a subsolution of itself. The nontrivial reading in the proof appears to require a proper indexed subproblem/subsolution, but strictness is not stated in the proposition.

For this proper-indexed reading, the cross-index condition does not force a diagonal equality. Set
\[
a_i = 2^{-(i+1)}, \qquad b_j = 2\cdot 3^{-(j+1)}
\quad (i,j\geq 0).
\]
Both positive series sum to one. Equality of any terms would imply
[
3^{j+1}=2^{i+2},
]
an odd integer equalling an even integer. Hence all cross-index costs are unequal, parent totals are equal, and no diagonal indexed pair is in equilibrium. Isabelle formalizes the countable real-cost construction; Python checks exact rational partial sums and tails.

The countable real-cost countermodel is independently checked in Python with exact rational arithmetic; Isabelle currently formalizes its finite aggregate analogue rather than the countable cross-index inequality. If costs must be positive integer step counts for infinitely many separately executed jobs, a finite parent total is impossible instead. These interpretations must not be conflated.

### P3-C — Theorem 2.5: polynomial transfer

The source proof uses the identity that the tail sum of resolution costs equals the first maximal-subproblem cost. Phase 2's order-theoretic regularity does not itself imply this numerical recurrence. Even with that recurrence, polynomial time is meaningful only for a size-indexed family with a common input-size parameter and uniform constants. The Isabelle result proves only the closure fact that doubling a polynomially bounded profile preserves a polynomial bound.

### P3-D — Proposition 2.3 and Theorem 2.8: equilibrium transfer

Termwise equality transfers to aggregate equality when both sums use the same index set and summation convention. The finite case is formalized. Infinite aggregates additionally require convergence/summability and a common index set.

The upward extension in Theorem 2.8 is valid as finite additive induction if parent resolution and verification costs obey matching child-plus-layer decompositions. The source does not derive those numerical laws from regularity alone. The formal extension results therefore state them as explicit hypotheses.

### P3-E — Theorem 2.7: positive real costs versus step counts

Positive real summands can form a convergent series whose terms tend to zero. Positivity alone does not contradict solvability. In contrast, a non-empty execution measured in machine steps has an integer cost of at least one; infinitely many such executions force unbounded partial sums. The formal development proves the finite-prefix lower bound, but the parent-cost decomposition and infinite distinctness of required subproblems remain obligations.

### P3-F — Definition 2.10 and Proposition 2.4: index-set ambiguity

The displayed aggregate notation appears to sum over problem and solution spaces, whereas the prose and proposition discuss solutions that solve each problem. The index sets differ:
[
\{(T,L):T\in P,\ L\in S,\operatorname{Solves}(L,T)\}
\quad\text{versus}\quad P\times S.
]
Pointwise equality implies equality of sums over the same solved-pair index set. It does not imply equality over the full Cartesian product if unsolved pairs are included. Isabelle and Python provide a finite two-solution countermodel.

## 4. Current artifacts

- `formal/phase3/Resolution_Complexity.thy`: abstract pair-cost model, size-indexed profiles, polynomial profile predicate, and polynomial doubling.
- `formal/phase3/Verification_Complexity.thy`: separate scalar and profile equilibrium predicates.
- `formal/phase3/Complexity_Sums.thy`: solved-pair and Cartesian-product aggregate definitions, conditional finite aggregate equality, and a finite countermodel.
- `formal/phase3/Equilibrium.thy`: component inequalities, finite aggregate countermodel, integer step-cost lower bound, and conditional transfer lemmas.
- `python/phase3/complexity_models.py`: finite cost models, exact rational sequences, and finite-sample polynomial checks.
- `python/phase3/sum_experiments.py`: reproducible exact-arithmetic experiments.
- `python/tests/test_phase3_complexity.py`: Phase 3 regression tests.

## 5. Open obligations

1. Fix the intended cost codomain and reconcile it with the source's use of “algorithmic time” and infinity.
2. Define how `Cr(T,U)` and `Cv(T,U)` arise from actual algorithms and inputs.
3. Formalize the full regular-subproblem enumeration and subsolution relation without silently assuming reflexivity or composition.
4. Complete countable aggregate theorems with explicit convergence/summability hypotheses.
5. Determine whether the tail-decomposition identities used by Theorem 2.5 follow from any cited source definition; otherwise retain them as added hypotheses.
6. Reconcile the literal and proper-subproblem readings of Proposition 2.2.
7. Run the full Isabelle2026 session and repository Python suite on the same final Phase 3 commit.

**Phase status:** in progress. No Phase 3 completion claim and no P-versus-NP conclusion is made.
