# Research Roadmap

## Objective

Independently reconstruct and audit Theophilus Agama's *A Progress on the P vs NP Problem* without assuming its conclusion. The valid outcome may be a proof, a conditional theorem, a counterexample, or a documented failure to derive the conclusion.

## Methodological rules

- Reconstruct the source argument faithfully before attempting repairs.
- Preserve source terminology, definitions, quantifiers, and inference order.
- Keep alternative interpretations and stronger assumptions separate.
- Formalize mathematical statements in Isabelle/HOL.
- Use Python for finite models, executable checks, and counterexample searches.
- Do not treat finite experiments as proofs of unrestricted or asymptotic claims.
- Classify each target claim as proved, conditionally proved, refuted, not established, or source mismatch.
- Do not claim P=NP unless the entire inference chain is proved from accepted foundations and independently reviewed.

## Phase 0 — Source recovery and provenance

**Status:** complete on phase-0/source-recovery. See proof-obligations/phase0.md and reports/phase-0-completion-report.md. The final PR-head workflow was run #57; source recovery and CI evidence do not establish a mathematical claim.

## Phase 1 — Formal semantic model

**Status:** implementation in progress on phase-1/semantic-model.

Phase 1 introduces separate abstract problem and solution carriers, the solving relation, the source's furnished-subproblem relation, and the induced problem space. It tests a direct reading of the induced solution space as solutions to required problems without inserting the supplied solution by fiat. Proposition 1.1 is not established under this reading; the source's relation between “problems required” and “problems obtained” remains open.

Decision languages, encoded inputs, certificates and verifier acceptance are typed separately. No bridge to the abstract problem model is assumed.

Primary deliverables:
- docs/phase-1/semantic-model.md
- formal/phase1/
- python/phase1_semantics.py
- python/tests/test_phase1_semantics.py
- proof-obligations/phase1.md
- reports/phase-1-initial-report.md

Order laws are deferred to Phase 2, infinite cardinality/complexity to Phase 3, and the encoding/verifier bridge to Phase 4.

## Phase 2 — Foundational structural claims

Audit reducibility, regularity, separability, equivalence, quotient spaces, overlap, symmetry, and related source claims. Search for finite models and countermodels.

## Phase 3 — Complexity definitions

Reconstruct resolution and verification complexity, aggregate sums, equilibrium, and transfer principles. Make finiteness, convergence, codomains, and uniformity assumptions explicit.

## Phase 4 — NP verifier bridge

Define verifier relations, certificates, certificate lengths, completeness, soundness, and polynomial runtime. Prove every transition to the source's abstract framework.

## Phase 5 — Topology, maps, and isotopes

Audit boundedness, compactness, continuity, compatibility, mergers, isotopes, and isotope norms using the source's definitions.

## Phase 6 — Target inference chain

Record every inference from NP verification toward the P conclusion, with dependencies, hypotheses, and formal proof obligations.

## Phase 7 — Independent reproduction

Rebuild from a clean checkout, rerun Python tests and Isabelle sessions, review assumptions, and publish reproducibility logs and limitations.

## Completion requirements

A phase requires inspected source material, formal build evidence where formalization is relevant, executable Python tests/experiments, a phase-specific proof-obligation ledger, a report, and passing CI. Open source ambiguities must be recorded explicitly and cannot be silently repaired by stronger assumptions.

## Current status

Phase 0 is documented and reproduced on its review branch. Phase 1 is under construction. No P-versus-NP result is claimed.
