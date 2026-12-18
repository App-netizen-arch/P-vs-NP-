# Foundational Structural Claims — Phase 2

**Status:** In progress on phase-2/foundational-claims. The initial audit focuses on Theorem 1.6 (printed p. 2); remaining structural claims are not yet audited.

## Purpose

Independently reconstruct and test the foundational results used by the manuscript's later complexity argument. Preserve the source's types, quantifiers, and assumptions. Do not convert an asserted premise into an axiom merely to make a proof compile.

## First target: Theorem 1.6

The theorem asserts Y in P_Y(X) whenever X solves Y. Its proof invokes coverage of solved problems by induced problem spaces, a required-to-obtained inference, a solution-space embedding, repeated application of a contradiction assumption, and an entropy contradiction.

These are separate proof obligations, documented in theorem-1-6-audit.md and proof-obligations/phase2.md.

## Initial formal and executable work

- Isabelle theory: formal/phase2/Foundational_Results.thy.
- Python finite models: python/phase2/audit_model.py.
- Tiny relation enumeration: python/phase2/model_enumeration.py.
- Tests: python/tests/test_phase2_audit.py.

The initial countermodels address (i) pointwise versus global failure, (ii) solved-problem coverage, (iii) the missing one-way bridge, (iv) the claimed solution-space embedding, and (v) the assertion that positive decreasing entropy toward zero is impossible.

## Remaining Phase 2 scope

After Theorem 1.6, audit Proposition 1.2, Proposition 1.3, Definitions 1.8–1.10, Proposition 1.4, and Theorem 1.11. In particular, determine which reflexivity, transitivity, antisymmetry, well-foundedness, maximality, and solution-transfer properties are actually stated or proved.

No Phase 2 completion or P = NP claim is made.
