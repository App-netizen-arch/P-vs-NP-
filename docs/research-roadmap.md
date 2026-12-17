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

**Status:** complete and merged into main. Final Phase 0 CI run [#56](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/50066734474) passed Python compilation, manifest validation, all 18 unit tests, and the Isabelle2026 session.

The target is viXra:2412.0121 v1. The previously confused viXra:2412.0103 record is the distinct paper *Problem Theory*, not the P-vs-NP target. The repository snapshot SHA fields, rendered-page crosswalk locators, and Phase 0 documentary-obligation ledger are recorded separately.

## Phase 1 — Formal semantic model

**Status:** initial formal semantic interface implemented on `phase-1/formal-semantics`. GitHub Actions run [#71](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/50074832399) passed Python compilation, manifest validation, all 34 repository tests, and the Isabelle2026 session on commit `017f806eac4b6dc2b40c91383e86d7dd72a4bee3`. The remaining source-interpretation obligations are still open.

Deliverables:
- formal/phase1/Problem_Model.thy
- formal/phase1/Solution_Model.thy
- formal/phase1/Subproblem_Relation.thy
- formal/phase1/Induced_Spaces.thy
- formal/phase1/Decision_Language_Model.thy
- formal/phase1/Phase1_Countermodels.thy
- python/phase1/ finite models and python/tests/test_phase1_semantics.py
- docs/phase-1/semantic-reconstruction.md
- proof-obligations/phase1.md
- reports/phase-1-progress-report.md

The source's abstract problems and solutions are separate typed objects. The induced spaces are kept as set-valued operators because the opening definitions do not yet provide a complete membership construction. Conditional all-subproblems and obtained-problem interpretations are also formalized without assuming reflexivity or Proposition 1.1. The 2022 predecessor v1/v2 difference is recorded: v1 states X in P_Y(X), while v2 and the 2024 target state Y in P_Y(X). The source's "complexity" and "index" are represented as cardinalities, not running-time functions. The standard decision-language/certificate model is separate and does not yet claim polynomial verifier bounds.

**Open obligations:** justify the exact members of P_Y(X) and S_Y(X), test Proposition 1.1 without assuming it, and either prove a source-faithful bridge to encoded decision languages or document that the manuscript does not provide one. Phase 1 does not assume Theorem 1.6 or any P-vs-NP conclusion.

## Phase 2 — Foundational structural claims

Audit reducibility, regularity, separability, equivalence, quotient spaces, overlap, symmetry, and related source claims. Search for finite models and countermodels.

## Phase 3 — Complexity definitions

Reconstruct resolution and verification complexity, aggregate sums, equilibrium, and transfer principles. Make finiteness, convergence, codomains, and uniformity assumptions explicit.

## Phase 4 — NP verifier bridge

Define verifier relations, certificates, certificate lengths, completeness, soundness, and polynomial runtime. Prove every transition to the source's abstract framework.

## Phase 5 — Topology, maps, compactness, and isotopes

Audit boundedness, compactness, continuity, compatibility, mergers, isotopes, and isotope norms using the source's definitions.

## Phase 6 — Target inference chain

Record every inference from NP verification toward the P conclusion, with dependencies, hypotheses, and formal proof obligations.

## Phase 7 — Independent reproduction

Rebuild from a clean checkout, rerun Python tests and Isabelle sessions, review assumptions, and publish reproducibility logs and limitations.

## Completion requirements

A phase requires inspected source material, Isabelle build evidence where formalization is relevant, executable Python tests/experiments, a phase-specific proof-obligation ledger, a report, and passing CI. For Phase 0, the ledger is documentary/provenance-focused rather than mathematical; mathematical proof obligations begin in Phase 1. The existence of placeholder files is not completion.

## Current status

Phase 0 is complete. Phase 1 is in progress. Phases 2–7 are not certified complete. No result for P versus NP is claimed.
