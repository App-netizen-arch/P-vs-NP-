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

**Implementation status:** complete on `phase-0/source-recovery`. The target is viXra:2412.0121 v1. The previously confused viXra:2412.0103 record is the distinct paper *Problem Theory*, not the P-vs-NP target. The repository snapshot SHA fields, rendered-page crosswalk locators, and Phase 0 documentary-obligation ledger have been corrected.

Deliverables:
- docs/phase-0/source-register.md
- docs/phase-0/source-retrieval-log.md
- docs/phase-0/source-corpus-audit.md
- docs/phase-0/definition-theorem-crosswalk.md
- docs/phase-0/version-comparison-2412.0121.md
- sources/source-manifest.json
- python/validate_source_manifest.py and python/tests/test_source_manifest.py
- formal/phase0/Phase0_Provenance.thy
- proof-obligations/phase0.md
- reports/phase-0-completion-report.md

**Snapshot correction:** the inspected base commit is d7f2616df825b7cd75054451b292a5139b9eedf9; its actual root tree SHA is 1f2cd6cee559b3b2af49822c294660f61df4a6b8. These are separate Git objects and are recorded separately in the manifest and source register.

**Crosswalk correction:** locators use printed PDF page numbers checked against rendered pages, including spanning results: Proposition 2.2 on pp. 5–6, Proposition 2.3 on pp. 6–7, and Section 5.1 on p. 12.

**Final CI:** GitHub Actions run [#54](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/50066334303) passed on final source-navigation commit `8d08ef1b43ff432f57b32b87121c3f069096f6ff`. Python compilation, source-manifest validation, all 18 unit tests, and the Isabelle2026 `P_vs_NP_Scaffold` session passed.

**Scope boundary:** Phase 0 establishes source identity, provenance, and navigation only. It does not establish any mathematical claim in the paper.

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

A phase requires inspected source material, Isabelle build evidence where formalization is relevant, executable Python tests/experiments, a phase-specific proof-obligation ledger, a report, and passing CI. For Phase 0, the ledger is documentary/provenance-focused rather than mathematical; mathematical proof obligations begin in Phase 1. The existence of placeholder files is not completion.

## Current status

Phase 0 is complete on the correction branch. Phases 1–7 are not certified complete. No result for P versus NP is claimed.
