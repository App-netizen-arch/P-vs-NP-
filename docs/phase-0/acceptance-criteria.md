# Phase 0 — Acceptance criteria

Phase 0 is complete only when all conditions below are met.

## A. Source identification

- [x] Identify the five principal upstream works.
- [x] Identify the 13-page target manuscript record.
- [x] Identify the 2024 consolidated predecessor.
- [x] Identify the 2026 consolidated manuscript.
- [x] Match the target work to the user's supplied PDF (`pvsnp.pdf`, 13 pages; archive-copy comparison still pending).
- [ ] Obtain complete source texts or record access/licensing limitations.
- [ ] Verify dates, version identifiers, page counts, and DOI/archive metadata against the documents.

## B. Version comparison

- [ ] Build a definition crosswalk across S01–S08.
- [ ] Build a theorem/proposition crosswalk across S01–S08.
- [ ] Identify inherited statements and their original source.
- [ ] Identify changes between the 2024 target, 2024 consolidated work, and 2026 consolidated work.
- [ ] Identify every reference used by the target but not yet recovered.

## C. Isabelle/HOL Phase 0 formalization

The Phase 0 Isabelle theory formalizes source provenance bookkeeping only. It does not formalize or endorse mathematical claims in the papers.

Acceptance requires unique source identifiers, a finite explicit inventory, a well-formedness predicate, a theorem that identifiers are unique, and a successful Isabelle session build in the declared Isabelle version.

## D. Python Phase 0 validation

The Python script validates the machine-readable manifest:
- Required metadata fields exist.
- Source IDs are unique.
- URLs use HTTP or HTTPS.
- Each record has a non-empty title, author, and role.
- The inventory contains the target and all identified upstream records.

The script performs no network requests and does not claim that a URL is live or that document content has been verified.

## E. Exit decision

Phase 0 closes only after A–D are complete and a source-corpus report is committed. Mathematical reconstruction begins in Phase 1; no theorem is imported as an axiom merely because it appears in the source corpus.
