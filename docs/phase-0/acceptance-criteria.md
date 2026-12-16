# Phase 0 — Acceptance criteria and closeout status

**Phase 0 status: COMPLETE.**

Phase 0 establishes a reproducible documentary and provenance baseline. It does not certify the mathematics or the P vs NP claim.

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
- [ ] Formula-level comparison of every mathematical statement and proof across all versions (explicitly deferred to Phases 1–6; PDF extraction can corrupt symbols and this is outside Phase 0's documentary closeout).

## C. Isabelle/HOL provenance formalization

- [x] Define a finite source_id datatype for S01–S08.
- [x] Define an explicit ordered inventory of all eight source identifiers.
- [x] Define the page-count function for the retrieved PDF versions.
- [x] Prove inventory length, identifier distinctness, and the exact page-count sequence.
- [x] Prove the combined Phase 0 provenance theorem without introducing any axiom about problem theory, complexity, P, or NP.
- [x] Configure CI to build the theory using the pinned Isabelle2025-2 container.
- [x] Successfully build the Isabelle session in GitHub Actions run [#49749373483](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/49749373483).

The Isabelle theory intentionally checks only the finite source IDs and page counts. Full bibliographic strings, URLs, dates, identifiers, and source roles are stored in sources/source-manifest.json and checked by Python.

## D. Python provenance validation

- [x] Offline manifest validator checks required fields, the exact S01–S08 identifier set, unique IDs, ISO dates, absolute HTTP(S) URLs, and positive page counts.
- [x] Unit tests cover the valid manifest and representative invalid records (duplicate/missing IDs, bad URLs/dates/page counts, malformed record/root).
- [x] Configure CI to run the validator and standard-library unit tests.
- [x] Successfully run the manifest validator and all 10 unit tests in GitHub Actions run [#49749373483](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/49749373483).

## E. Phase 0 exit decision

All Phase 0 exit requirements are met: the eight-source corpus and known access limitations are recorded; S06's cited bibliography is closed against S01–S05; the source-level definition/theorem crosswalk and version lineage are committed; the Python validator/tests pass; and the Isabelle2025-2 session builds successfully.

**Phase 0 is closed as a source-recovery and provenance phase.** Formula-level mathematical comparison is explicitly carried into Phases 1–6. Phase 1 may begin. No theorem from the source papers is imported as an axiom, and no conclusion about P versus NP has been proved in Phase 0.