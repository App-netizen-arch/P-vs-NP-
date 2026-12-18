# Foundational Structural Claims — Phase 2

**Status:** Abstract-space source refactor implemented; Python CI has passed on the current semantic refactor before the latest Isabelle repair. Latest Isabelle2026 verification remains pending.

## Purpose

Reconstruct and test the foundational results used by the paper's later complexity argument. Preserve source types, quantifiers, and assumptions. The Phase 1 abstraction is authoritative: induced problem and solution spaces remain independent set-valued operators because the source does not provide unique operational membership predicates.

## Source scope

| Source item | Printed page | Audit target |
|---|---:|---|
| Theorem 1.6 | 2 | Self-membership, logical negation, coverage, problem-to-solution bridge, solution-space inclusion, entropy |
| Definition 1.7 | 2 | Mutual-providing equivalence and missing reflexivity/transitivity |
| Proposition 1.2 | 3 | Induced problem-space inclusion |
| Proposition 1.3 | 3 | Solvability of induced problem-space members |
| Definitions 1.8–1.10 | 3–4 | Reducibility, regularity, maximal/minimal subproblems |
| Proposition 1.4 | 3 | Minimal proper subproblem implies reducibility |
| Theorem 1.11 | 4 | Maximal proper subproblems imply regularity |

## Main findings

- The negation of Theorem 1.6's universal statement is existential, not global failure at every solved pair.
- Solved-problem coverage is a separate property and does not follow from the Phase 1 interface.
- The implication from a problem-space member and a solving relation to solution-space membership is an independent bridge condition.
- Even with that bridge, the claimed whole solution-space inclusion needs a further solution-space composition condition.
- Common membership does not imply inclusion of entire sets.
- Positive strictly decreasing entropy can converge to zero.
- Proposition 1.2 is not entailed by its displayed premises in the explicit abstract-space countermodel, even with a coherent total subproblem order.
- Proposition 1.3 needs an additional solvability condition.
- Proposition 1.4 follows under transitivity and antisymmetry; finite countermodels show why each law matters.
- Theorem 1.11 has a total-order countermodel under the source-shaped exhaustive-sequence definition of regularity.
- Mutual providing is symmetric but not automatically reflexive or transitive. Quotient and overlap claims are conditional.

## Artifacts

- formal/phase2/Foundational_Results.thy
- formal/phase2/Reducibility.thy
- formal/phase2/Regularity.thy
- formal/phase2/Separability.thy
- formal/phase2/Quotient_Spaces.thy
- python/phase2/audit_model.py
- python/phase2/model_enumeration.py
- python/phase2/countermodels.py
- python/tests/test_phase2_audit.py
- docs/phase-2/theorem-1-6-audit.md
- docs/phase-2/order-and-equivalence-audit.md

Finite examples demonstrate non-entailment in the precise interpretations given; they are not proofs about all possible informal interpretations. No P=NP result is claimed.
