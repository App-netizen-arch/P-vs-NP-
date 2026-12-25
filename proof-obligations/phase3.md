# Phase 3 — Complexity Definitions: Final Proof-Obligation Ledger

**Status: COMPLETE for the declared source-audit scope.** All obligations below have a final classification. “Complete” means the source claim is proved, conditionally proved, counterexampled, or explicitly not established with the missing premise identified; it does not mean every claim in the source is true.

**Primary source:** Theophilus Agama, *A Progress on the P vs NP Problem*, viXra:2412.0121 v1, Section 2, printed pp. 4–8.  
**Supporting source:** Theophilus Agama, *On the Time Complexity of Problem and Solution Spaces*, viXra:2409.0036 v1, Section 2, printed pp. 2–6.

## Obligation ledger

| ID | Target | Final result | Evidence |
|---|---|---|---|
| P3-01 | Definitions 2.1–2.3 | Abstract resolution, verification, and pair equilibrium formalized. Operational algorithmic realization remains outside Phase 3. | Resolution_Complexity.thy, Verification_Complexity.thy |
| P3-02 | Scalar versus asymptotic runtime | Separate size-indexed profile and all-input polynomial predicate formalized; polynomial doubling proved. | Resolution_Complexity.thy |
| P3-03 | Proposition 2.1 | Non-strict inequality follows from a nonnegative remainder; strictness needs a positive remainder. Infinite positive integer step costs have unbounded prefixes. Source's codomain/positivity convention is not fixed. | Equilibrium.thy |
| P3-04 | Proposition 2.2 | Literal reflexive reading is conditional/trivial. Proper-indexed reading is counterexampled by exact countable positive-real series with equal totals and no equilibrium pair. | Equilibrium.thy, complexity_models.py, Python tests |
| P3-05 | Theorem 2.5 | The key inference that regularity implies tail cost equals first/maximal cost is refuted by an exact regular-chain countermodel. The theorem conclusion is not established without an extra recurrence and uniform profile bridge. | Equilibrium.thy, complexity_models.py, Python tests |
| P3-06 | Proposition 2.3 | Common-index aggregate equality proved for finite sums and conditionally for countable summable sums. Parent decomposition is explicit. | Equilibrium.thy, Complexity_Sums.thy |
| P3-07 | Theorem 2.7 | False under the literal irreducibility definition when the proper-subproblem set is empty; one-point solved finite-cost countermodel formalized. Conditional discrete-step divergence proved for an infinite distinct job family. | Equilibrium.thy, complexity_models.py, Python tests |
| P3-08 | Theorem 2.8 | One-step, finite-chain, and countable-chain equilibrium extension proved under matching additive decompositions. Structural order alone does not supply these numerical hypotheses. | Equilibrium.thy |
| P3-09 | Corollary 2.1 | Polynomial transfer proved for equal profiles on every size. Scalar pair equilibrium is not a profile-level premise. | Equilibrium.thy |
| P3-10 | Definition 2.10 / Proposition 2.4 | Both solved-pair and Cartesian readings formalized. Finite countermodel refutes the unrestricted Cartesian implication. | Complexity_Sums.thy, Python tests |
| P3-11 | Reproducibility | **Passed on code commit `a789e7760cd5917bd792c039622dde036be06475`:** Python compilation and source-manifest validation passed; 78/78 repository tests passed; Isabelle2026 Phase 3 and repository scaffold sessions passed. Both push workflow #596 and PR workflow #597 succeeded. | [Push run #596](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/51736578536); [PR run #597](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/51736583848) |
| P3-12 | Report and roadmap | Final source crosswalk, exact assumptions, result classifications, artifact map, and completion boundary recorded. | This ledger, complexity-definitions.md, phase3-report.md, roadmap |

## Semantic boundary

The formal development distinguishes non-negative real abstract costs from positive integer machine-step counts. Countable real aggregates use summability assumptions. Positive integer costs for infinitely many distinct separately executed jobs force unbounded finite-prefix sums.

The primary source does not define a machine model, input encoding, input-size parameter, optimality convention, or uniformity. These remain Phase 4 obligations and are not silently assumed in Phase 3.

## Exit conditions

- Exact source pages and the supporting preprint inspected separately.
- Every Phase 3 source claim classified.
- The Proposition 2.2, Theorem 2.5 inference, and Theorem 2.7 definitional gaps have exact countermodels.
- Conditional aggregate and equilibrium-transfer lemmas have explicit hypotheses.
- Python and Isabelle validation pass on the same code commit; the subsequent report/ledger-only commit is revalidated separately.
- Report, ledger, and roadmap agree on status.
- No P-versus-NP conclusion is claimed.
