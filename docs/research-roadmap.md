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

**Status:** complete as a typed semantic reconstruction and source-boundary audit on `phase-1/semantic-model`.

The phase introduces separate problem and solution carriers, the solving relation, the source's furnished-subproblem direction, the required-problem predicate, and induced problem/solution spaces. It formalizes the direct reading of Definition 1.3 as solutions to members of P_Y(X), but does not insert X by fiat. The finite Isabelle model shows that solves X Y alone does not provide the required self-membership witness under that reading.

The “problems obtained” phrase in Definition 1.3 is formalized through an independent relation. Full equality with the required-problem relation remains a stronger candidate interpretation; the weaker one-way required-to-obtained bridge needed by the later proof is also stated and checked conditionally. The proof of Theorem 1.6 uses that pointwise inference but does not derive a general bridge from the two definitions. “Furnishes” also remains a primitive relation with a separate candidate transfer semantics.

Final PR-head checks on Phase 1 head `5456abf871cd4fc4621a8f9cde2f6007cb808f2d`: push run [#221](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/50276879829) and PR run [#222](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/50276885107). Both passed Python compilation, Phase 0 manifest validation, all 40 repository tests, and the Isabelle2026 session. PR #3 was merged into `phase-0/source-recovery` at merge commit `640d39decb39d84b25eca5b4f31d89c5780152c6`; the default `main` ref was unchanged at the time checked.

Carry-over boundaries:
- Phase 2: audit the logical scope of the contradiction assumption, derive or refute the coverage and required-to-obtained premises, test the claimed solution-space embeddings and entropy argument in Theorem 1.6, and then examine order-like structural claims.
- Phase 3: define finite/infinite cardinalities and complexity semantics.
- Phase 4: justify any encoding from abstract problems/solutions to a decision language and resource-bounded verifier.

## Phase 2 — Foundational structural claims

**Status:** In progress on `phase-2/foundational-claims`; Phase 1 assumptions remain unchanged.

The first audit targets Theorem 1.6 and Proposition 1.2. The proof obligations separate the contradiction scope, coverage of solved problems, required-to-obtained bridge, solution-space and problem-space inclusions, strictness, and entropy/cardinality claims. The three-problem finite model is constructed to satisfy Theorem 1.6, coverage, the optional coherence condition, and the four elementary subproblem order laws, while the inclusion claimed by Proposition 1.2 still fails. This isolates an additional required-relation composition condition needed for nesting.

See `docs/phase-2/theorem-1-6-audit.md` and `proof-obligations/phase2.md`. The 55-test Python suite has passed; Isabelle2026 is still being checked on the current branch.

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

Phase 0 is documented and reproduced. Phase 1 is complete on its review branch. Phases 2–7 are not certified complete. No P-versus-NP result is claimed.
