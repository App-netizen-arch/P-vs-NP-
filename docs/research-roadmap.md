# Research Roadmap

## Objective

Independently reconstruct and audit Theophilus Agama's *A Progress on the P vs NP Problem* without assuming its conclusion. A valid phase outcome may be a proof, a conditional theorem, a counterexample, or a documented failure to derive the conclusion.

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

Detailed source analyses:
- docs/phase-2/theorem-1-6-audit.md
- docs/phase-2/order-and-equivalence-audit.md

Primary source: https://vixra.org/pdf/2412.0121v1.pdf, printed pp. 1–4.

## Phase 3 — Complexity definitions

**Status: complete for the declared source-audit scope** on branch phase-3/complexity-foundations. Section 2 of viXra:2412.0121 v1 (printed pp. 4–8) and the separate supporting preprint viXra:2409.0036 v1 were inspected. Definitions, aggregate semantics, and transfer claims are formalized with explicit assumptions. The proper-indexed Proposition 2.2 inference, Theorem 2.5's regularity-to-tail-cost step, and Theorem 2.7 under the literal irreducibility definition have countermodels. Proposition 2.3, Theorem 2.8, and Corollary 2.1 have conditional results with their decomposition/profile premises explicit. No P-versus-NP result is claimed.

Final artifacts: docs/phase-3/complexity-definitions.md, proof-obligations/phase3.md, reports/phase3-report.md, formal/phase3/, and python/phase3/.

## Phase 4 — NP verifier bridge

**Status: COMPLETE for the declared source-audit scope.** The implementation is on branch `phase-4/np-verifier-bridge`. PR #9 merged that branch into `phase-3/complexity-foundations`; it did not update `main`. Integration PR #10 merged the complete Phase 4 changes into `main` on 27 December 2026 (merge commit `19c6929ba9d87dcf5b329caba4380f5db4e9e346`). The standard verifier locale, conditional source/certificate bridge, finite aggregate-cost analysis, exact binary-candidate count, Python audit, source-index countermodel, and finite-state machine trace verifier are implemented and CI-validated.

P4-06 is resolved negatively: Isabelle provides a countermodel satisfying the current source-to-certificate bridge while the induced obtained-solution space is infinite. Thus no finite or polynomial index-set bound follows from the current assumptions. This does not assert that every possible operational interpretation of the source's induced space is infinite.

P4-07 is formalized for the declared finite-state transition model: nondeterministic accepting paths correspond to bounded accepted transition-trace certificates, and the verifier's successful step count is proved equal to trace length. The model boundary is explicit; no universal-machine encoding or generic compiler for every arbitrary deterministic verifier is claimed.

Implementation commit `4fbf50c03dd026a27e31b797b5a8f66ce67c2a99` passed push workflow [#667](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/51917342673) and PR workflow [#668](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/51917346579). The final documentation checkpoint `992855f4251f49777f210faf8ccbc94a4c20a606` also passed push workflow [#669](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/51917859562) and PR workflow [#670](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/51917864752). Both final-checkpoint runs report 88/88 Python tests and successful Isabelle2026 builds of `P_vs_NP_Phase3` and `P_vs_NP_Scaffold`.

See docs/phase-4/np-verifier-bridge.md, proof-obligations/phase4.md, and reports/phase4-report.md.

## Phase 5 — Topology, maps, compactness, and isotopes

**Status: Implementation in progress** on branch `phase-5/topology-maps-isotopes`. The source's Sections 3–4 (printed pp. 9–11) are being audited with explicit distinctions between finite-cardinality boundedness, finite induced-cover compactness, local bounded maps, compatibility, mergers, isotope axioms, and isotope-map ratio bounds. Initial Isabelle countermodels identify missing premises in several source implications. CI verification is pending.

## Phase 6 — Target inference chain

**Status: Separate workstream in preparation.** A separate branch and PR will reconstruct Section 5.1 (printed p. 12) as a dependency-ordered chain. It will incorporate the established Phase 3–5 findings, preserve conditional assumptions, and classify the P conclusion as not established unless every inference is justified. No P = NP or P ≠ NP result is presupposed.

## Phase 7 — Independent reproduction

Rebuild from a clean checkout, rerun Python tests and Isabelle sessions, review assumptions, and publish reproducibility logs and limitations.

## Completion requirements

A phase requires inspected source material, Isabelle build evidence where formalization is relevant, executable Python tests/experiments, a phase-specific proof-obligation ledger, a report, and passing CI on the same final commit. For Phase 0, the ledger is documentary/provenance-focused rather than mathematical; mathematical proof obligations begin in Phase 1. Completion of an audit may be a formally established counterexample to an inference, provided the scope and interpretation boundary are recorded.

## Current status

Phase 0 is complete and merged. Phase 1 is complete as a source-boundary audit. Phase 2 is complete for its declared abstract-semantic scope and merged into main through PR #6; Paper A was merged through PR #7. Phase 3 is complete for its declared source-audit scope and merged into `main` through PR #8. Phase 4 is complete for its declared NP-verifier bridge audit; PR #9 merged it into the Phase 3 branch; integration PR #10 subsequently merged the complete Phase 4 work into `main` on 27 December 2026. Phase 5 is under implementation on its own branch. Phase 6 is being prepared as a separate branch and pull request. Phase 7 remains planned. No result for P versus NP is claimed.
