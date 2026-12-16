# Phase 0 — Acceptance criteria and closeout status

Phase 0 establishes a reproducible documentary baseline. It does not certify the mathematics or the P vs NP claim.

## A. Source identification and recovery

- [x] Identify the five principal works cited by S06 (S01–S05).
- [x] Identify the 13-page target manuscript record (S06).
- [x] Identify the 24-page consolidated predecessor (S07).
- [x] Identify the 33-page v2 consolidated manuscript (S08).
- [x] Retrieve/parse the complete PDF text for each S01–S08 source and record its page count.
- [x] Record stable primary-source URLs, bibliographic dates, version identifiers, and license/access notes.
- [x] Match the supplied 13-page pvsnp.pdf to the S06 archive copy bibliographically and by page sequence; explicitly do not claim byte-for-byte identity.
- [x] Record the S08 Academia/viXra date and page-count discrepancy without silently reconciling it.

## B. Source and version crosswalk

- [x] Inventory the principal definitions and labelled results of S01–S08 at source-navigation level.
- [x] Record the conceptual lineage from S01–S05 into S06 and later consolidated presentations S07–S08.
- [x] Confirm all five references in the S06 bibliography are represented as S01–S05.
- [x] Record differences in section/theorem numbering across versions so theorem numbers are always cited with their source version.
- [x] Record every reference used by the target and its corresponding corpus ID.
- [ ] Formula-level comparison of every mathematical statement and proof across all versions (deferred to Phases 1–6; extraction may corrupt symbols, and it is not needed to freeze the source register).

## C. Isabelle/HOL provenance formalization

- [x] Explicit finite source identifier type for S01–S08.
- [x] Explicit inventory including source title, author, date, page count, source locator, and role.
- [x] Formal predicates for nonempty records, uniqueness, and well-formedness.
- [x] Theorems for inventory length, identifier completeness/uniqueness, page-count sequence, and well-formedness.
- [x] CI workflow configured to build the theory using the pinned Isabelle2025-2 distribution.
- [ ] Successful Isabelle build result recorded from GitHub Actions. The local execution environment has no Isabelle executable; the remote build is the authoritative execution check.

## D. Python provenance validation

- [x] Offline manifest validator checks required fields, the exact S01–S08 identifier set, unique IDs, ISO dates, absolute HTTP(S) URLs, and positive page counts.
- [x] Unit tests cover the valid manifest and representative invalid records (duplicate/missing IDs, bad URLs/dates/page counts, malformed record/root).
- [x] CI workflow configured to run the validator and standard-library unit tests.
- [x] Local execution: manifest validator passed; 10 unit tests passed.
- [ ] Successful CI run recorded after the workflow commit.

## E. Phase 0 exit decision

The corpus, provenance files, source-level crosswalk, and test/build workflows are prepared. Phase 0 is **execution-pending** until GitHub Actions reports both Python validation and the Isabelle session build as passing. It will then close as a source-recovery/provenance phase with formula-level mathematical audit explicitly deferred. Phase 1 may begin only after the recorded CI result is green; no mathematical theorem is imported as an axiom.