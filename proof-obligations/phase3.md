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
| P3-04 | Proposition 2.2 | Literal reflexive reading is conditional/trivial. The proper-indexed implication has an exact countable positive-real counterexample. The complete structural Isabelle theorem `proposition_2_2_complete_structural_countermodel` now instantiates regular problem/subproblem and solution/subsolution chains, solve correspondence, separate costs, equal parent/aggregate totals, and proves no proper solved pair is in equilibrium. The independent targeted Phase 3 regression run passed **10/10** (separate from the 78-test CI suite). | Equilibrium.thy, complexity_models.py, 10/10 independent targeted regression run |
| P3-05 | Theorem 2.5 | The key inference that regularity implies tail cost equals first/maximal cost is refuted by an exact regular-chain countermodel. The theorem conclusion is not established without an extra recurrence and uniform profile bridge. | Equilibrium.thy, complexity_models.py, Python tests |
| P3-06 | Proposition 2.3 | Common-index aggregate equality proved for finite sums and conditionally for countable summable sums. Parent decomposition is explicit. | Equilibrium.thy, Complexity_Sums.thy |
| P3-07 | Theorem 2.7 | False under the literal irreducibility definition when the proper-subproblem set is empty; one-point solved finite-cost countermodel formalized. Conditional discrete-step divergence proved for an infinite distinct job family. | Equilibrium.thy, complexity_models.py, Python tests |
| P3-08 | Theorem 2.8 | One-step, finite-chain, and countable-chain equilibrium extension proved under matching additive decompositions. Structural order alone does not supply these numerical hypotheses. | Equilibrium.thy |
| P3-09 | Corollary 2.1 | Polynomial transfer proved for equal profiles on every size. Scalar pair equilibrium is not a profile-level premise. | Equilibrium.thy |
| P3-10 | Definition 2.10 / Proposition 2.4 | Both solved-pair and Cartesian readings formalized. Finite countermodel refutes the unrestricted Cartesian implication. | Complexity_Sums.thy, Python tests |
| P3-11 | Reproducibility | **Passed on implementation checkpoint `427924f0cae4229a260f3bc672381774bf082f26`:** Python compilation and source-manifest validation passed; **78/78** repository tests passed; Isabelle2026 Phase 3 and scaffold sessions passed. Push workflow #623 and PR workflow #624 both succeeded on this exact SHA. The earlier checkpoint `93352b...` and documentation checkpoint `f6cfc0f...` are superseded; runs #615–#620 were failed intermediate structural-model drafts and were corrected before #623/#624. | [Push #623](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/51902472236); [PR #624](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/51902479942) |
| P3-12 | Report and roadmap | Final source crosswalk, exact assumptions, result classifications, artifact map, and completion boundary recorded. | This ledger, complexity-definitions.md, phase3-report.md, roadmap |

## Semantic boundary

The formal development distinguishes non-negative real abstract costs from positive integer machine-step counts. Countable real aggregates use summability assumptions. Positive integer costs for infinitely many distinct separately executed jobs force unbounded finite-prefix sums.

The primary source does not define a machine model, input encoding, input-size parameter, optimality convention, or uniformity. These remain Phase 4 obligations and are not silently assumed in Phase 3.


## Independent verification supplement

The second independent Phase 3 review additionally ran the ten Phase 3 regression tests in an isolated Python harness; **10/10 passed**. This targeted run is distinct from the 78-test full-repository CI suite. The reviewer did not have Isabelle or Docker available for a fresh local rebuild, so the formal theories and the successful GitHub Actions logs were independently inspected instead. The added structural Proposition 2.2 theorem is covered by the latest successful Isabelle runs #623 and #624.

## Exit conditions

- Exact source pages and the supporting preprint inspected separately.
- Every Phase 3 source claim classified.
- The Proposition 2.2, Theorem 2.5 inference, and Theorem 2.7 definitional gaps have exact countermodels.
- Conditional aggregate and equilibrium-transfer lemmas have explicit hypotheses.
- Python and Isabelle validation pass on implementation checkpoint `427924f0cae4229a260f3bc672381774bf082f26` (push #623 and PR #624); the later documentation-only synchronization commit is separately rechecked on the final PR head.
- Report, ledger, and roadmap agree on status.
- No P-versus-NP conclusion is claimed.
