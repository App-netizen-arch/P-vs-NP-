# Phase 2 — Proof-Obligation Ledger

**Phase:** 2 — Foundational structural claims  
**Status:** Formalization and finite tests implemented; final Isabelle/CI verification pending.  
**Primary source:** Theophilus Agama, *A Progress on the P vs NP Problem*, viXra:2412.0121 v1, printed pp. 2–4.  
**Source PDF:** https://vixra.org/pdf/2412.0121v1.pdf

## Obligation ledger

| ID | Obligation | Evidence / acceptance condition | Current classification |
|---|---|---|---|
| P2-01 | Type Theorem 1.6 with exact universal quantifiers. | Isabelle predicate: every solved pair places its target in its own induced problem space. | Formalized |
| P2-02 | Distinguish the negation of the universal theorem from global nonmembership. | Exact existential negation lemma and finite mixed model with one failing and one successful pair. | Countermodel formalized |
| P2-03 | Justify coverage of every solved problem by some induced problem space. | Finite solved-but-uncovered interpretation; coverage is separate from the base relations. | Not derivable from base semantics |
| P2-04 | Justify the required-to-obtained bridge used by the proof. | Explicit conditional bridge predicate and interpretation where required items are not obtained. | Not derived from source definitions |
| P2-05 | Justify the claimed inclusion of entire induced spaces. | Finite model with common solution membership but no solution-space inclusion; conditional lemma under explicit composition and bridge assumptions. | Common-member inference invalid |
| P2-06 | Justify strict inclusion rather than non-strict inclusion. | Equal-set example shows inclusion need not be proper; properness requires a witness. | Missing strictness premise |
| P2-07 | Justify the asserted entropy contradiction. | Isabelle proves a positive strictly decreasing reciprocal-cardinality sequence; Python checks exact arbitrarily small positive bounds. | Claimed impossibility false in this generality |
| P2-08 | Specify finite/infinite index and entropy domains. | Reciprocal real entropy requires a finite positive index; cardinality treatment beyond this belongs to Phase 3. | Deferred dependency |
| P2-09 | Audit Proposition 1.2 and Proposition 1.3. | Prop. 1.2 countermodel has all displayed membership premises and a coherent total subproblem order but lacks required-relation composition; Prop. 1.3 countermodel has an unsolvable required problem. | Countermodels formalized |
| P2-10 | Audit Definition 1.7 and quotient/overlap consequences. | Mutual providing is symmetric; reflexivity/transitivity require assumptions. Quotient class and overlap lemmas are conditional. | Conditional results formalized |
| P2-11 | Audit Definitions 1.8–1.10 and Proposition 1.4. | Reducible/irreducible duality; Prop. 1.4 under transitivity and antisymmetry; separate countermodels for each missing order law. | Conditional theorem and countermodels formalized |
| P2-12 | Audit Theorem 1.11. | Total-order model in which every subproblem has a maximal proper subproblem but no exhaustive descending enumeration exists. | Countermodel formalized |

## Implemented artifacts

- Isabelle theories under formal/phase2/.
- Finite models and exact-rational entropy arithmetic under python/phase2/.
- Unit tests under python/tests/test_phase2_audit.py.
- Source-level audit notes under docs/phase-2/.

## Verification still required

1. Python source compilation and the complete repository unit-test suite.
2. Phase 0 manifest validation.
3. Isabelle2026 session build of P_vs_NP_Scaffold.
4. Independent review of the exact final branch head and the CI run results.
5. Synchronization of the final commit, this ledger, and the report.

Until those checks pass on the same commit, Phase 2 is not marked complete.

## Mathematical boundary

These results audit specific implications and assumptions in the manuscript. Finite interpretations do not settle all possible strengthened readings of the prose. No P=NP theorem is claimed or refuted by Phase 2.
