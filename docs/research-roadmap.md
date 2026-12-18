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

**Status:** complete as a source-faithful semantic model and boundary audit. The formalization separates abstract problems and solutions, solving, subproblem relations, induced spaces, and conventional decision-language objects. The source does not give unique operational membership predicates for the induced spaces or the encoding/verifier data needed for an unconditional NP bridge.

Deliverables include the Phase 1 Isabelle theories, finite Python models and tests, source-semantic notes, the proof-obligation ledger, and a completion report. Phase 1 does not prove P=NP.

## Phase 2 — Foundational structural claims

**Status:** implementation in progress on `phase-2/independent-foundational-audit`. The current branch contains:

- a source-shaped formalization of Theorem 1.6 and its logical negation;
- separate obligations for solved-problem coverage, the required-to-obtained bridge, induced-space composition, and the entropy argument;
- countermodels for Propositions 1.2 and 1.3;
- reducibility and irreducibility definitions, with Proposition 1.4 derived only under explicit transitivity and antisymmetry assumptions;
- a total-order countermodel to Theorem 1.11 under the explicit sequence-enumeration definition of regularity;
- mutual-providing equivalence and quotient/overlap results conditional on the missing equivalence axioms;
- finite Python models, exact rational entropy checks, and exhaustive enumeration of 16 tiny required-relation interpretations.

The audit currently finds that common membership does not entail set inclusion, and positive strictly decreasing entropy can approach zero. These are counterexamples to specific inferences in the reconstructed proof, not a proof or refutation of P=NP. The Phase 2 branch is not complete until the Python suite, Isabelle2026 session, source review, ledger, report, and CI evidence have all been independently checked.

Detailed source analyses:
- docs/phase-2/theorem-1-6-audit.md
- docs/phase-2/order-and-equivalence-audit.md

Primary source: https://vixra.org/pdf/2412.0121v1.pdf, printed pp. 1–4.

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

Phase 0 is complete and merged. Phase 1 is complete as a source-boundary audit. Phase 2 is under implementation and independent verification on its separate branch. Phases 3–7 have not started. No result for P versus NP is claimed.
