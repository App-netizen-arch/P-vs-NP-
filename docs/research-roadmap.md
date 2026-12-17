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

**Implementation status:** complete on `phase-0/source-recovery`. The target was identified as viXra:2412.0121 v1. The repository's old `version-comparison-2412.0103.md` filename was a source-identity error: viXra:2412.0103 is *Problem Theory*, not the target P-vs-NP paper. The corrected record is `docs/phase-0/version-comparison-2412.0121.md`. Python validation and the Isabelle/HOL session both passed GitHub Actions run #49.

Deliverables:
- `docs/phase-0/source-register.md`
- `docs/phase-0/source-retrieval-log.md`
- `docs/phase-0/source-corpus-audit.md`
- `docs/phase-0/definition-theorem-crosswalk.md`
- `docs/phase-0/version-comparison-2412.0121.md`
- `sources/source-manifest.json`
- Python manifest validator and tests
- Isabelle provenance theory

**Certification gate:** passed. GitHub Actions run #49 (commit `2ba84c60bfaa7e32c4a853c4f460bc69e54d8f06`) reports success for both the Python and Isabelle2026 jobs. Phase 0 does not establish any mathematical claim in the paper.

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

Phase 0 is complete and independently checked by the successful Python + Isabelle2026 CI run. Phases 1–7 are not certified complete. No result for P versus NP is claimed.
