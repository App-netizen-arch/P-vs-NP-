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

Phase 1 deliberately leaves \(P_Y(X)\) and \(S_Y(X)\) as abstract set-valued operators.

## Phase 2 — Foundational structural claims

**Status:** complete for the declared abstract-semantic audit scope on `phase-2/independent-foundational-audit`, tracked by PR #6. Final verification passed on commit `1907dae100f4f667dccb061f9211037691058e39` in [workflow #401](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/50618949281); PR #6 remains open and unmerged for review. Stronger operational interpretations are recorded as qualifications, not treated as refuted.

Current scope:
- Theorem 1.6 and its existential logical negation;
- coverage, problem-to-solution-space bridge, and solution-space composition as distinct obligations;
- companion countermodels strengthened by earlier Proposition 1.1, \(Solves(X,Y)\Rightarrow X\in S_Y(X)\);
- the entropy sequence, strict nesting of its finite solution spaces, cardinality growth, and formal convergence to zero; the separate infinite-index/domain question remains for Phase 3;
- abstract-space countermodels for Propositions 1.2 and 1.3;
- reducibility and irreducibility, Proposition 1.4 under explicit transitivity and antisymmetry;
- a total-order countermodel to Theorem 1.11 under both all-subproblems enumeration and the proof's proper-subproblem-chain reading (with V as upper bound);
- mutual-providing equivalence and quotient/overlap results under explicit equivalence axioms;
- Python finite models, exact rational entropy checks, and exhaustive enumeration of 16 tiny abstract problem-space assignments.

The source-fidelity refactor preserves the Phase 1 abstract operators. Final same-head CI passed on `1907dae100f4f667dccb061f9211037691058e39`: Python compilation, source-manifest validation (7 sources and 10 crosswalk entries), **68 repository tests**, and the Isabelle2026 full-session build `P_vs_NP_Scaffold` ([workflow #401](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/50618949281)). The formal theories and countermodels were independently reviewed against the stated definitions. The reviews require a sharp distinction between non-entailment under the abstract interface and refutation of stronger operational readings. This is stated claim by claim, including Proposition 1.3's conditional solvability reading and the corresponding operational qualification for the problem-to-solution-space bridge. The strengthened Theorem 1.6 and Proposition 1.3 companion countermodels satisfy earlier Proposition 1.1; Proposition 1.2 is tested against it. The entropy counterexample now formally proves strict nesting, strict cardinality growth, and convergence of the reciprocal entropy to zero. The regression suite also executes the finite-countermodel inventory script. PR #6 remains open and unmerged.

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

A phase requires inspected source material, Isabelle build evidence where formalization is relevant, executable Python tests/experiments, a phase-specific proof-obligation ledger, a report, and passing CI on the same final commit. For Phase 0, the ledger is documentary/provenance-focused rather than mathematical; mathematical proof obligations begin in Phase 1. The existence of placeholder files is not completion.

## Current status

Phase 0 is complete and merged. Phase 1 is complete as a source-boundary audit. Phase 2 is complete for the declared abstract-semantic scope and verified on its branch; PR #6 awaits review and merge. Its operational-semantic limits are explicit. Phases 3–7 have not started. No result for P versus NP is claimed.
