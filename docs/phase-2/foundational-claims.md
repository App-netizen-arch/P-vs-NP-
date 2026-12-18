# Foundational Structural Claims — Phase 2

**Status:** In progress on the independent Phase 2 branch. The source-level audit and initial formal/Python artifacts are implemented; Isabelle CI and independent review remain pending.

## Purpose

Independently reconstruct and test the foundational results used by the manuscript's later complexity argument. Preserve source types, quantifiers, and assumptions. Do not convert an asserted premise into an axiom merely to make a proof compile.

## Source scope

The main Phase 2 targets in viXra:2412.0121 v1 are:

| Source item | Printed page | Audit target |
|---|---:|---|
| Theorem 1.6 | 2 | Self-membership, contradiction scope, coverage, induced-space inclusion, entropy |
| Definition 1.7 | 2 | Mutual-providing equivalence and missing reflexivity/transitivity |
| Proposition 1.2 | 3 | Induced problem-space inclusion |
| Proposition 1.3 | 3 | Solvability of required problems |
| Definitions 1.8–1.10 | 3–4 | Reducibility, regularity, maximal/minimal subproblems |
| Proposition 1.4 | 3 | Minimal proper subproblem implies reducibility |
| Theorem 1.11 | 4 | Maximal proper subproblems imply regularity |

## Initial findings

- The negation of Theorem 1.6's universal statement is existential; it is not global failure at every solved pair.
- Solved-problem coverage and the required-to-obtained relation are separate assumptions.
- A common solution in two induced solution spaces does not prove an inclusion between the spaces.
- A positive, strictly decreasing entropy sequence can converge to zero.
- Proposition 1.2 needs a composition principle for the solution-dependent required relation; subproblem order and coherence alone do not imply it.
- Proposition 1.3 needs an explicit solvability assumption.
- Proposition 1.4 follows under transitivity and antisymmetry; both are absent from the source's base relation.
- Mutual providing is symmetric, but it is not automatically reflexive or transitive. Quotient properties are conditional on equivalence axioms.
- Local maximal-proper-subproblem existence does not force an exhaustive descending sequence; a total-order countermodel refutes Theorem 1.11 under the source-shaped sequence interpretation.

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

Finite models demonstrate non-entailment in specified interpretations. They do not establish that every stronger interpretation of the source prose is false.

No Phase 2 completion claim and no P=NP claim is made until all verification obligations are closed.
