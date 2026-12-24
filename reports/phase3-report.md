# Phase 3 — Preliminary Research Report

**Date:** 24 December 2026  
**Repository:** `App-netizen-arch/P-vs-NP-`  
**Branch:** `phase-3/complexity-foundations`  
**Status:** In progress; this is not a completion report.

## 1. Scope and sources

Phase 3 reconstructs Section 2 of Theophilus Agama's *A Progress on the P vs NP Problem*, viXra:2412.0121 v1, printed pp. 4–8: Definitions 2.1–2.3, Propositions 2.1–2.3, Theorems 2.5, 2.7 and 2.8, Corollary 2.1, and Definition 2.10/Proposition 2.4.

The target's supporting reference *On the Time Complexity of Problem and Solution Spaces*, viXra:2409.0036 v1, was inspected separately.

## 2. Source model reconstructed

For a solved pair `(T,U)`, the source defines resolution time `Cr(T,U)`, verification time `Cv(T,U)`, and equilibrium by equality of those two quantities. It then uses sums over subproblem/subsolution families to transfer inequalities, equilibrium, and polynomial-time claims.

The source does not specify a machine model, input encoding, input-size parameter, optimality convention, or uniformity. The formal development separates abstract pair-level costs from size-indexed runtime profiles. No polynomial-time statement is inferred from one scalar cost.

## 3. Preliminary mathematical findings

1. **Proposition 2.1:** If a total is a component plus a non-negative remainder, only a non-strict inequality follows. Strictness requires a positive remainder. If infinitely many subproblems are separately executed and each costs at least one integer step, their finite partial sums are unbounded.
2. **Proposition 2.2:** Its literal conclusion uses non-strict relations and may be immediate under reflexivity. For the nontrivial proper-indexed reading, the cross-index inequalities do not force a diagonal equilibrium: two positive real geometric series can both sum to one while all terms of one sequence differ from all terms of the other.
3. **Theorem 2.5:** The proof relies on a tail-sum identity equating the remaining resolution cost with the first maximal-subproblem cost. Phase 2's order regularity does not imply this numerical recurrence. Given the recurrence and a common size-indexed profile, polynomial closure under doubling is valid.
4. **Proposition 2.3:** Termwise equality implies aggregate equality over a common finite index set. Infinite sums require convergence/summability and a common index set.
5. **Theorem 2.7:** Positive real summands can converge to zero. Positive integer step counts, however, are at least one, so infinitely many separate executions have unbounded partial sums. A decomposition of parent cost and an infinite distinct family of required subproblems still need proof.
6. **Theorem 2.8:** Upward extension is valid under matching additive decompositions of resolution and verification costs at every layer. The numerical decompositions are not consequences of the order relation alone.
7. **Definition 2.10 / Proposition 2.4:** Equality of aggregates follows on the solved-pair index set. It need not hold on the full Cartesian product unless equality is also assumed for unsolved pairs.

## 4. Implemented checkpoint

### Isabelle/HOL

- Abstract pair-level resolution and verification cost functions with non-negativity assumptions.
- Size-indexed runtime profiles and a polynomial-profile predicate.
- A polynomial-doubling lemma.
- Separate scalar and profile equilibrium predicates.
- Solved-pair and Cartesian-product aggregate definitions.
- A finite model showing that equality on solved pairs does not imply equality on full Cartesian sums.
- A finite aggregate countermodel formalized in Isabelle/HOL.
- A stronger countable exact-rational geometric-series countermodel independently checked in Python; its infinite cross-index inequality is not currently formalized in Isabelle/HOL.
- Conditional finite-sum, integer-step, polynomial-transfer, and equilibrium-extension lemmas.

### Python

- A finite cost model and separate solved-pair and Cartesian-product aggregates.
- Exact `Fraction` sequences for the geometric construction.
- A two-component algebraic witness for the diagonal-equilibrium inference.
- Checks for positive integer prefix-cost lower bounds and finite-sample polynomial bounds.

Eight new Phase 3 regression tests passed locally in the isolated working directory. This is not yet the repository CI result.

## 5. Outstanding work

- Complete the Isabelle2026 session build and resolve any remaining proof-script errors.
- Complete a source-shaped proper-subproblem/subsolution chain for Proposition 2.2.
- Add countable aggregate theorems with explicit summability/domain hypotheses.
- Determine whether the tail-decomposition identities are justified by the cited regularity/topology definitions; otherwise retain them as extra hypotheses.
- Inspect remaining details of the extension and polynomial-transfer arguments.
- Run all Phase 0–3 checks on the same final commit and update the roadmap with the verified outcome.

## 6. Reproduction

From the repository root:

```bash
python -m compileall -q python
python python/validate_source_manifest.py sources/source-manifest.json
python -m unittest discover -s python/tests -v
isabelle build -D formal P_vs_NP_Scaffold
python python/phase3/sum_experiments.py
```

## 7. Current conclusion

Phase 3 has begun with a source-specific cost model and several substantive conditional results and countermodels. It is not complete. Nothing here establishes or refutes `P = NP`.
