# Research Roadmap

> **Scaffold placeholder.** All phases below are planned; this file does not mark any phase complete.

## Objective
Independently reconstruct and audit the target P vs NP argument without assuming its conclusion. The valid outcome may be a proof, a conditional theorem, a counterexample, or a documented failure to derive the conclusion.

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
Identify source versions, metadata, stable locators, retrieval details, and version relationships. Rebuild the source register and definition/theorem crosswalk.

## Phase 1 — Formal semantic model
Define problems, solutions, subproblems, solving, and induced spaces with explicit types and domains. Distinguish abstract problems, decision languages, inputs, and certificates.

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
A phase requires inspected source material, Isabelle build evidence, executable Python tests/experiments, a proof-obligation ledger, a report, and passing CI. The existence of placeholder files is not completion.

## Current status
This is a clean scaffold reset. No research phase is certified complete by this document.
