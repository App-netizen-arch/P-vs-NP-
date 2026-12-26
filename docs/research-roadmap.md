# Research Roadmap

## Objective

Independently reconstruct and audit Theophilus Agama's *A Progress on the P vs NP Problem* without assuming its conclusion. The valid outcome may be a proof, a conditional theorem, a counterexample, or a documented failure to derive the conclusion.

## Methodological rules

- Reconstruct the source argument faithfully before attempting repairs.
- Preserve source terminology, definitions, quantifiers, and inference order.
- Keep alternative interpretations and stronger assumptions separate.
- Preserve the Phase 1 abstraction of induced problem and solution spaces as set-valued operators.
- Formalize mathematical statements in Isabelle/HOL.
- Use Python for finite models, executable checks, and counterexample searches.
- Do not treat finite experiments as proofs of unrestricted or asymptotic claims.
- Classify each target claim as proved, conditionally proved, refuted, not established, or source mismatch.
- Do not claim P=NP unless the entire inference chain is proved from accepted foundations and independently reviewed.

## Phase 0 — Source recovery and provenance

**Status:** complete and merged into main. Source provenance, page crosswalk, documentary ledger, Python checks, and Isabelle session are recorded in the repository.

The target is viXra:2412.0121 v1. The previously confused viXra:2412.0103 record is a distinct paper, *Problem Theory*.

## Phase 1 — Formal semantic model

**Status:** complete as a source-faithful semantic model and boundary audit. It separates abstract problems and solutions, solving, subproblem relations, induced spaces, and conventional decision-language objects. The source does not give unique operational membership predicates for the induced spaces or the encoding/verifier data needed for an unconditional NP bridge.

Phase 1 deliberately leaves P_Y(X) and S_Y(X) as abstract set-valued operators.

## Phase 2 — Foundational structural claims

**Status:** complete for the declared abstract-semantic audit scope. The Phase 2 implementation is included in main through merged PR #6 (20 December 2026). Paper A, which consolidates Phases 0–2, was merged through PR #7 (23 December 2026). The recorded Phase 2 formal and Python baseline is 6638b6c7586636cd2d659afaccb7efe4021071a4. Phase 2 establishes conditional results and finite countermodels only under its declared abstract interface. Stronger operational interpretations remain qualifications. It makes no P-versus-NP conclusion.

Current scope includes Theorem 1.6 and its exact existential negation; separate coverage, problem-to-solution-space bridge and composition obligations; Proposition 1.1-strengthened countermodels; entropy strict nesting and convergence to zero; Propositions 1.2–1.3; Proposition 1.4 under explicit order assumptions; Theorem 1.11 under two sequence-enumeration readings; and conditional equivalence/quotient results. The Phase 2 CI baseline recorded 68 Python tests and a successful Isabelle2026 session.

Detailed source analyses:
- docs/phase-2/theorem-1-6-audit.md
- docs/phase-2/order-and-equivalence-audit.md

Primary source: https://vixra.org/pdf/2412.0121v1.pdf, printed pp. 1–4.

## Phase 3 — Complexity definitions

**Status: complete for the declared source-audit scope** on branch phase-3/complexity-foundations. Section 2 of viXra:2412.0121 v1 (printed pp. 4–8) and the separate supporting preprint viXra:2409.0036 v1 were inspected. Definitions, aggregate semantics, and transfer claims are formalized with explicit assumptions. The proper-indexed Proposition 2.2 inference, Theorem 2.5's regularity-to-tail-cost step, and Theorem 2.7 under the literal irreducibility definition have countermodels. Proposition 2.3, Theorem 2.8, and Corollary 2.1 have conditional results with their decomposition/profile premises explicit. No P-versus-NP result is claimed.

Final artifacts: docs/phase-3/complexity-definitions.md, proof-obligations/phase3.md, reports/phase3-report.md, formal/phase3/, and python/phase3/.

## Phase 4 — NP verifier bridge

**Status: initial abstract verifier-bridge scope and exact binary-candidate counting theorem implemented and CI-validated** on separate branch `phase-4/np-verifier-bridge`, PR #9 (open/draft), based on the current `phase-3/complexity-foundations` head `427924f0cae4229a260f3bc672381774bf082f26`. The verifier locale, conditional source/certificate bridge, finite aggregate lemmas, exact Isabelle count `2^(n+1)-1` for all binary strings of length at most n, and Python audit are validated. On implementation commit `b8b73535e440304b8fbce8e8d6481ded7507408e`, push workflow #631 and PR workflow #632 passed; 88/88 repository tests passed, and Isabelle2026 built both `P_vs_NP_Phase3` and `P_vs_NP_Scaffold`.

Still open within Phase 4: formalizing the verifier/NP equivalence from an explicit Turing-machine transition system, proving computability and deriving runtime from machine steps, and establishing any polynomial cardinality/aggregate bound required by the source's induced-space argument. The binary-string candidate count is not a bound on the source's abstract induced solution space. No P-versus-NP conclusion is claimed.

See docs/phase-4/np-verifier-bridge.md, proof-obligations/phase4.md, and reports/phase4-report.md.

## Phase 5 — Topology, maps, compactness, and isotopes

Audit boundedness, compactness, continuity, compatibility, mergers, isotopes, and isotope norms using the source's definitions.

## Phase 6 — Target inference chain

Record every inference from NP verification toward the P conclusion, with dependencies, hypotheses, and formal proof obligations.

## Phase 7 — Independent reproduction

Rebuild from a clean checkout, rerun Python tests and Isabelle sessions, review assumptions, and publish reproducibility logs and limitations.

## Completion requirements

A phase requires inspected source material, Isabelle build evidence where formalization is relevant, executable Python tests/experiments, a phase-specific proof-obligation ledger, a report, and passing CI on the same final commit. For Phase 0, the ledger is documentary/provenance-focused rather than mathematical; mathematical proof obligations begin in Phase 1. The existence of placeholder files is not completion.

## Current status

Phase 0 is complete and merged. Phase 1 is complete as a source-boundary audit. Phase 2 is complete for its declared abstract-semantic scope and merged into main through PR #6; Paper A was merged through PR #7. Phase 3 is complete for its declared source-audit scope on phase-3/complexity-foundations (PR #8). Phase 4 has a validated initial verifier-bridge checkpoint on separate branch phase-4/np-verifier-bridge (PR #9, open/draft), including the exact binary-candidate cardinality theorem; Turing-machine semantics and source-induced index-set bounds remain open. Phases 5–7 remain planned. No result for P versus NP is claimed.
