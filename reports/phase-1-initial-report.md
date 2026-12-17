# Phase 1 Initial Report — Formal Semantic Model

**Review date:** 2026-12-17  
**Repository:** App-netizen-arch/P-vs-NP-  
**Branch:** phase-1/semantic-model  
**Status:** Initial implementation; not yet certified complete.

## Objective

Translate the source's abstract vocabulary into explicit typed mathematical objects without assuming that the abstract framework is already a standard decision-language or verifier model.

## Source reviewed

The public viXra v1 PDF was read and its first three printed pages were inspected in rendered form. Phase 1's primary definitions are Definition 1.1, Definition 1.2, Definition 1.3, and Proposition 1.1 on printed page 1. Definitions 1.4–1.7 on page 2 and the later structural material on page 3 are recorded as boundaries/carry-over, not prematurely formalized as complexity or order theorems.

## Implemented model

The Isabelle locale abstract_problem_model uses separate type parameters for problems and solutions and three independent relations:

1. solves X Y: solution X solves problem Y.
2. furnishes Y V: providing a solution to Y furnishes a solution to V.
3. required_for Y X V: problem V is one of the problems required to provide solution X for target Y.

The induced problem space is the set of required problems. The induced solution space includes the supplied solution X and all solutions to members of the induced problem space, reflecting Proposition 1.1 explicitly.

The subproblem relation preserves the manuscript's direction: V is a subproblem of Y exactly when furnishes Y V. Proper subproblem adds inequality.

An optional coherence locale states that every required problem is a subproblem. This is not included in the base locale because the manuscript does not give a separate formal derivation of this implication in Definition 1.1. The finite counterinterpretation makes the assumption visible.

## Standard complexity objects kept separate

A distinct Isabelle theory defines encoded inputs, decision languages, certificates, and verifier acceptance. It provides no conversion from abstract problems or abstract solutions to these objects. In particular, it does not assert polynomial time, NP membership, or a certificate bound.

## Evidence and checks

- Isabelle: typed locale definitions and a finite interpretation with proved set equalities.
- Python: finite semantic model and tests for membership, relation orientation, valid-pair domains, coherence, and type separation.
- CI: pending at report creation; the final run must be recorded before certification.

## Findings and limitations

The source's words “required problems” and “subproblem” are represented by separate relations. Any implication between them must be justified from the source or carried as an explicit additional hypothesis. The source does not define an algorithmic map underlying “furnishes,” so it remains an uninterpreted relation in Phase 1.

The source's “complexity” as a number of problems is not assigned a natural-number value here. Infinite cardinality and subsequent time-complexity constructions are Phase 3 questions.

The source's later use of order-like reasoning is not licensed by this model: no reflexivity, transitivity, antisymmetry, or totality is assumed. These become Phase 2 obligations.

The relationship to the standard NP verifier definition is not assumed. It is deferred to Phase 4.

## Current verdict

The Phase 1 semantic model is implemented in a conservative, typed form. It is not a proof of any structural claim in the manuscript and does not establish P = NP. Phase 1 remains in progress until the current CI run and independent review of the formal and executable checks are complete.
