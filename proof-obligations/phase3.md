# Phase 3 — Complexity Definitions: Proof-Obligation Ledger

**Status:** IN PROGRESS. Initial source reconstruction and formal/computational checks are under review; this is not a completed phase.
**Primary source:** Theophilus Agama, *A Progress on the P vs NP Problem*, viXra:2412.0121 v1, Section 2, printed pp. 4–8.
**Supporting source:** *On the Time Complexity of Problem and Solution Spaces*, viXra:2409.0036 v1, printed pp. 2–6.

## Semantic and cost-model boundary

The target defines pair-level resolution and verification times but does not specify a computational model, input encoding, input length, algorithm-selection convention, or uniformity. The formalization therefore separates abstract pair costs from size-indexed runtime profiles. Finite Python experiments are regression checks, not proofs of asymptotic statements.

## Obligation ledger

| ID | Obligation | Required evidence | Current status |
|---|---|---|---|
| P3-01 | Reconstruct Definitions 2.1–2.3. | Typed pair costs, solving domain, equilibrium predicate. | Formalized as an abstract non-negative cost model; algorithmic realization remains unspecified. |
| P3-02 | Separate scalar cost from asymptotic runtime. | Size-indexed profiles and explicit polynomial-bound predicate. | Formalized; link to encoded input length and uniform algorithms deferred to Phase 4. |
| P3-03 | Audit Proposition 2.1. | Prove non-strict and strict component inequalities with exact remainder assumptions. | Conditional results formalized; source positivity/decomposition premises require clarification. |
| P3-04 | Audit Proposition 2.2 literally and nontrivially. | Check reflexive ≤ reading; construct countable real-cost countermodel for proper indexed reading. | Literal reading identified as potentially trivial; finite countermodel formalized in Isabelle, while the stronger countable exact-real construction is independently checked in Python. |
| P3-05 | Audit Theorem 2.5. | Identify tail identity and prove polynomial closure under uniform profiles. | Polynomial doubling formalized; the tail identity is not derived from Phase 2 regularity. |
| P3-06 | Audit Proposition 2.3. | Prove aggregate equality from common-index pointwise equality and cost decomposition. | Finite version formalized; countable convergence and source decomposition remain open. |
| P3-07 | Audit Theorem 2.7. | Distinguish real-cost convergence from integer step-count semantics. | Positive-real summability distinction documented; positive-integer prefix-sum lower bound formalized. Parent-cost decomposition and infinite distinctness remain open. |
| P3-08 | Audit Theorem 2.8. | Formalize bottom-up extension with explicit additive decomposition. | One-step and finite-chain conditional extension lemmas formalized; derivation of decomposition from regularity remains open. |
| P3-09 | Audit Corollary 2.1. | Derive polynomial resolution from equilibrium and polynomial verification on a common size parameter. | Profile-level implication formalized; source-to-profile representation remains open. |
| P3-10 | Audit Definition 2.10 and Proposition 2.4. | Distinguish solved-pair sums from full Cartesian-product sums. | Both index readings formalized; solved-pair finite theorem and Cartesian finite countermodel implemented. |
| P3-11 | Verify Isabelle and Python artifacts. | Full session build, source compilation, and repository test suite on one commit. | Eight new Phase 3 Python tests pass; the full repository Python job has passed on recent branch commits. Isabelle2026 CI is still being debugged on the current branch head. |
| P3-12 | Produce phase report and reproducibility instructions. | Source locators, assumptions, findings, limitations, reproducible commands. | Initial report and source analysis drafted; phase remains in progress. |

## Exit conditions

Phase 3 cannot be declared complete until all source claims are classified, infinite-series and transfer obligations are proved or refuted with exact assumptions, Python and Isabelle checks pass on the same final commit, and the report distinguishes source claims from added hypotheses. No result for P versus NP is claimed here.
