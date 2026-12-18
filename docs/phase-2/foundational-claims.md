# Foundational Structural Claims — Phase 2

**Status:** In progress on phase-2/foundational-claims. The initial audit focuses on Theorem 1.6 and the dependency in Proposition 1.2.

## First target: Theorem 1.6

Theorem 1.6 asserts Y in P_Y(X) whenever X solves Y. Its proof invokes several distinct premises and inferences:

- solved-problem coverage by some induced problem space;
- a required-to-obtained bridge for Definition 1.3;
- a whole-space inclusion inferred from a common element;
- repeated use of the contradiction assumption at newly selected pairs;
- a claim that positive decreasing entropy toward zero is impossible.

See the detailed Theorem 1.6 audit and proof-obligations/phase2.md.

## Proposition 1.2 and closure

The source's Proposition 1.2 claims P_Y(X) subset P_V(U) under premises X in S_V(U), Y in P_V(U), and X solves Y. The finite model now being checked is stronger than a generic set counterexample: it satisfies Theorem 1.6 for every valid pair, coverage, required-problem/subproblem coherence, and all four elementary order laws, but the asserted solution-space and problem-space inclusions still fail.

A conditional composition property on the solution-specific required_for relation is sufficient to prove nesting. It is kept separate from Phase 1's base locale so the argument cannot assume its own missing premise.

## Initial artifacts

- Isabelle: formal/phase2/Foundational_Results.thy.
- Python model: python/phase2/audit_model.py.
- Countermodel runner: python/phase2/countermodels.py.
- Tiny relation enumeration: python/phase2/model_enumeration.py.
- Tests: python/tests/test_phase2_audit.py.

The current Python CI job passes 55 repository tests. Isabelle verification is still in progress after fixing a malformed duplicate line in the theory.

## Remaining Phase 2 scope

After these dependencies, audit Proposition 1.3, Definitions 1.8–1.10, Proposition 1.4, and Theorem 1.11. No Phase 2 completion or P = NP claim is made.
