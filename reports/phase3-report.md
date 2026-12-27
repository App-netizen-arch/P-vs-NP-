# Phase 3 — Final Independent Verification Report

**Date:** 26 December 2026  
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

**Complete structural instantiation:** Isabelle now proves the single theorem
`proposition_2_2_complete_structural_countermodel` in
`formal/phase3/Equilibrium.thy`. It supplies separate parent/subproblem and
parent-solution/subsolution datatypes, explicit subproblem and subsolution
relations, a solve relation, and separate resolution/verification cost
functions. Both parent structures have regular proper-descendant
enumerations covering every proper member. Every proper subproblem has its
matching proper subsolution, and conversely. The parent pair is solved with
both costs equal to one; each of the two proper-pair cost aggregates is also
one. Yet every solved proper pair has unequal resolution and verification
cost. The regularity predicate is stated locally with the same
proper-descendant enumeration semantics as Phase 2, keeping the Phase 3
Isabelle session self-contained. The model still uses abstract positive real
costs, not integer Turing-machine step counts.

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

**Latest validated implementation checkpoint:** `427924f0cae4229a260f3bc672381774bf082f26`.

The complete structural Proposition 2.2 countermodel and its explicit witness
proofs are included in this implementation checkpoint. Both required GitHub
Actions triggers completed successfully on this exact SHA:

- **Push workflow #623:** [successful run](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/51902472236).
- **Pull-request workflow #624:** [successful run](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/51902479942).

Each workflow completed both the Python and Isabelle jobs:

| Check | Push #623 | PR #624 |
|---|---:|---:|
| Python compilation | Passed | Passed |
| Source-manifest validation | Passed | Passed |
| Full repository Python suite | **78/78 passed** | **78/78 passed** |
| Isabelle2026 `P_vs_NP_Phase3` session | Passed | Passed |
| Isabelle2026 `P_vs_NP_Scaffold` session | Passed | Passed |

The Python logs explicitly report 78 tests and `OK` in each workflow.
The Isabelle logs explicitly report successful completion of both
`P_vs_NP_Phase3` and `P_vs_NP_Scaffold` in each workflow. Both runs used
the exact implementation SHA above.

**Independent targeted regression check:** the second independent Phase 3
review separately executed the ten Phase 3 regression tests in an isolated
Python harness; **10/10 passed**. This targeted run is not the same as, and
does not replace, the full 78-test repository suite. The independent reviewer
did not perform a fresh local Isabelle rebuild because Isabelle and Docker
were unavailable in that environment; the Isabelle theories and actual
successful GitHub Actions logs were inspected separately.

**Validation history:** the initial structural-model drafts were rejected
by CI before this checkpoint. Runs #615–#620 exposed and guided correction of
a Phase 2 locale dependency in the standalone Phase 3 session, declaration
ordering, and proof-method/witness issues. Those failed draft runs are not
counted as validation. The successful #623/#624 pair supersedes them.
Earlier documentation-checkpoint runs #613/#614 passed on
`f6cfc0f`, before the structural Proposition 2.2 extension.

Reproduce from the repository root:

- `python -m compileall -q python`
- `python python/validate_source_manifest.py sources/source-manifest.json`
- `python -m unittest discover -s python/tests -v`
- `python python/phase3/sum_experiments.py`
- `isabelle build -D formal P_vs_NP_Phase3`
- `isabelle build -D formal P_vs_NP_Scaffold`

The workflow pair above validates the exact implementation checkpoint, not a
later documentation-only commit. The final PR head and its subsequent
push/PR checks are the authoritative validation record for the combined
implementation and synchronized documentation.

## 5. Conclusion and boundary

Phase 3 is complete as a source-bound mathematical audit: definitions are reconstructed, each target claim is classified, invalid inferences have exact countermodels, and conditional results carry explicit hypotheses.

It does not supply the missing machine model, encoding, verifier implementation, polynomial certificate bounds, or uniformity bridge. Those remain Phase 4. Nothing in Phase 3 proves or disproves P=NP.
