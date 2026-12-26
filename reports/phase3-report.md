# Phase 3 — Final Independent Verification Report

**Date:** 25 December 2026  
**Repository:** App-netizen-arch/P-vs-NP-  
**Branch:** phase-3/complexity-foundations  
**Status:** COMPLETE for the declared source-audit scope; source claims are not all proved.

## 1. Scope and method

This phase audits Section 2 of Theophilus Agama's *A Progress on the P vs NP Problem*, viXra:2412.0121 v1, printed pp. 4–8. The separately cited supporting source, *On the Time Complexity of Problem and Solution Spaces*, viXra:2409.0036 v1, Section 2, printed pp. 2–6, was inspected as a distinct document.

The audit compared source definitions, quantifiers, proof steps, and displayed sums against Isabelle/HOL theories and exact Python models. Finite Python tests are treated only as finite regression evidence. Exact countable results are proved mathematically and formalized where possible.

## 2. Final results

### Definitions 2.1–2.3 and polynomial profiles

Resolution and verification costs are represented as separate abstract functions on solved pairs. Pair equilibrium is pointwise equality. A distinct size-indexed profile model defines polynomial boundedness for every input size and proves that doubling preserves a polynomial bound.

The source does not specify a machine model, encoding, input-size function, algorithm-selection rule, or uniformity. Phase 3 therefore does not pretend an abstract pair-cost equality is already an algorithmic P-time theorem.

### Proposition 2.1

From total = component + remainder, non-negativity proves only a non-strict bound. Strictness needs a positive remainder. If every one of infinitely many separate jobs consumes at least one integer step, the total prefixes are unbounded; a finite parent total cannot coexist with that interpretation. The source does not settle its cost codomain and zero-cost convention.

### Proposition 2.2

The literal statement uses non-strict subproblem/subsolution relations, so its existential conclusion may be immediate under reflexivity. The proof's proper-indexed-chain reading is different.

Isabelle formalizes the exact countable sequences:

\[
a_i=\frac12\left(\frac12\right)^i,\qquad
b_j=\frac23\left(\frac13\right)^j.
\]

Both sums are one. Equality of any terms would imply 3^(j+1)=2^(i+2), impossible by parity. Thus all cross-index costs differ, while there is no equilibrium pair. This is a countermodel to the proper-indexed inference under positive real costs, not under integer machine-step semantics.

### Theorem 2.5

The source claims that regularity gives the tail identity:

\[
\sum_{i\geq2} C_r(T_i,K_i)=C_r(T_1,K_1).
\]

The source's regularity definition specifies an ordering/enumeration, not a numeric recurrence. Isabelle now provides a regular chain enumerating every proper subproblem, with maximal first element, and the exact geometric cost sequence c_n=3^(-(n+1)). The total is 1/2, the first term is 1/3, and the tail is 1/6. Therefore the “by regularity” identity does not follow from regularity alone.

This refutes the proof step. It does not establish that every strengthened theorem statement is false. Polynomial transfer still requires the recurrence and a uniform size-indexed runtime profile.

### Proposition 2.3

Termwise equality gives equal aggregates over the same finite index set. The countable statement is valid with matching index sets, summability, and parent-cost decompositions. These premises are separate in the formal proof.

### Theorem 2.7

Under the source's literal definition, irreducible means every proper subproblem has a proper subproblem. With no proper subproblems, this is vacuously true. Isabelle formalizes the one-element model: the problem is solvable, has no proper subproblem, and has finite resolution cost 1. Thus Theorem 2.7 needs at least a nonempty proper-subproblem premise and further operational assumptions.

Under the stronger discrete interpretation—infinitely many distinct subproblems, each separately requiring at least one machine step, all included in parent cost—the integer prefix sums are unbounded. The corresponding conditional theorem is proved.

### Theorem 2.8 and Corollary 2.1

Equilibrium extension is proved for one step, finite chains, and countable summable chains, provided both resolution and verification costs have matching additive decompositions and each layer is in equilibrium. Profile-level polynomial transfer is also proved for equality at every input size.

The source does not derive all such numerical decomposition and uniformity assumptions from order-theoretic regularity alone. The formalization keeps them visible.

### Definition 2.10 and Proposition 2.4

The displayed nested sums are ambiguous between a full Cartesian product and only pairs where the solution solves the problem. Both readings are formalized. The two-problem/two-solution countermodel gives solved-pair aggregates 2 and 2 but Cartesian aggregates 8 and 10. Solved-pair equality therefore does not imply equality over the full Cartesian product.

## 3. Artifact inventory

- formal/phase3/Resolution_Complexity.thy
- formal/phase3/Verification_Complexity.thy
- formal/phase3/Complexity_Sums.thy
- formal/phase3/Equilibrium.thy
- python/phase3/complexity_models.py
- python/phase3/sum_experiments.py
- python/tests/test_phase3_complexity.py
- proof-obligations/phase3.md
- docs/phase-3/complexity-definitions.md

## 4. Validation and reproducibility

**Final verified branch-head commit:** `93352b184b0c3626439ee176469450848f3eaf9a`.

Both required GitHub Actions triggers completed successfully on this exact commit:

- **Push workflow #598:** [successful run](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/51736848019).
- **Pull-request workflow #599:** [successful run](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/51736854550).

A subsequent push workflow #600 also passed on the same exact commit: [successful run #600](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/51742844931). The checks recorded for #598 and #599 are the required push/PR pair; #600 is additional confirmation.

Each of workflows #598 and #599 completed both required jobs:

| Check | Push #598 | PR #599 |
|---|---:|---:|
| Python compilation | Passed | Passed |
| Source-manifest validation | Passed | Passed |
| Full repository Python suite | **78/78 passed** | **78/78 passed** |
| Isabelle2026 `P_vs_NP_Phase3` session | Passed | Passed |
| Isabelle2026 `P_vs_NP_Scaffold` session | Passed | Passed |

The Isabelle logs explicitly show successful completion of both `P_vs_NP_Phase3` and `P_vs_NP_Scaffold`. Both runs identify the verified head as `93352b184b0c3626439ee176469450848f3eaf9a`; no required job failed, was cancelled, or was skipped on that head.

**Additional independent regression check:** the independent Phase 3 review separately executed the ten Phase 3 regression tests in an isolated Python harness; **10/10 passed**. This was a targeted Phase 3 run, not a second execution of all 78 repository tests. The reviewer did not perform a fresh local Isabelle rebuild because Isabelle and Docker were unavailable in that environment; the Isabelle source and actual successful GitHub Actions build logs were inspected instead.

Reproduce from the repository root:

- `python -m compileall -q python`
- `python python/validate_source_manifest.py sources/source-manifest.json`
- `python -m unittest discover -s python/tests -v`
- `python python/phase3/sum_experiments.py`
- `isabelle build -D formal P_vs_NP_Phase3`
- `isabelle build -D formal P_vs_NP_Scaffold`

The workflow evidence above is for the exact final code-and-documentation head, not an earlier code commit. Any later change to this branch requires fresh validation.

## 5. Conclusion and boundary

Phase 3 is complete as a source-bound mathematical audit: definitions are reconstructed, each target claim is classified, invalid inferences have exact countermodels, and conditional results carry explicit hypotheses.

It does not supply the missing machine model, encoding, verifier implementation, polynomial certificate bounds, or uniformity bridge. Those remain Phase 4. Nothing in Phase 3 proves or disproves P=NP.
