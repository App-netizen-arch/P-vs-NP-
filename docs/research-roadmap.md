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

The “problems obtained” phrase in Definition 1.3 is also formalized through an independent relation. The direct reading is recovered only under an explicit equality assumption; the source does not itself state that equality. A candidate universal solution-transfer interpretation of “furnishes” is formalized separately from the primitive relation. These alternatives make the semantic boundary inspectable rather than silently deciding the author's intent.

GitHub Actions passed both jobs on code commit `f9dcb903a3080b0fddfb04d3028305409961f32c`: push run [#166](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/50089895225) and PR run [#167](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/50089909532). Both ran Python compilation, Phase 0 manifest validation, all 39 repository tests, and the Isabelle2026 session.

Carry-over boundaries:
- Phase 2: derive or refute order laws and audit the proof of Theorem 1.6.
- Phase 3: define finite/infinite cardinalities and complexity semantics.
- Phase 4: justify any encoding from abstract problems/solutions to a decision language and resource-bounded verifier.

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

Phase 0 is documented and reproduced. Phase 1 is complete on its review branch. Phases 2–7 are not certified complete. No P-versus-NP result is claimed.
