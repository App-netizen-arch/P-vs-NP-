# Phase 0 — Acceptance criteria and closeout status

**Phase 0 status: COMPLETE — corrected GitHub Actions run #49754772311 passed.**

Phase 0 establishes the selected source-document baseline and reproducible consistency checks. It does not certify mathematical correctness, source-file identity or the P vs NP claim.

## A. Source identification and recovery

- [x] Identify the five principal works cited by S06 (S01–S05).
- [x] Identify the 13-page target manuscript record (S06).
- [x] Identify the 24-page consolidated predecessor (S07), dated two days before S06.
- [x] Identify the 33-page viXra v2 consolidated PDF (S08).
- [x] Retrieve/parse the selected PDF text for each S01–S08 source and record its page count.
- [x] Record stable source URLs, document/record dates, version identifiers and license/access notes.
- [x] Distinguish the 7-page ScienceOpen S02 PDF from the separate 6-page viXra copy.
- [x] Record the supplied S06 attachment/archive match as bibliographic and page-sequence based only; do not claim byte-for-byte identity.
- [x] Store the 34-page Academia S08 entry as a related record, not as proven identical to the 33-page viXra v2 PDF.

## B. Source and version index

- [x] Index principal definitions and labelled results at source-navigation level; omitted or unindexed statements are not claimed to have been exhaustively audited.
- [x] Record the conceptual lineage from S01–S05 into S06 and the S07/S08 consolidated documents.
- [x] Map all five references in the S06 bibliography to S01–S05.
- [x] Record changed section/theorem numbering across source versions.
- [ ] Formula-level comparison of every mathematical statement and proof across all versions (deferred to Phases 1–6).

## C. Isabelle/HOL export check

- [x] Generate the finite source-ID datatype, ordered inventory and page-count function from the JSON manifest.
- [x] Check in CI that Phase0_Provenance.thy exactly matches the deterministic generator output.
- [x] Prove inventory length, identifier distinctness, order and page-count sequence in Isabelle/HOL.
- [x] Build the corrected session in the pinned Isabelle2025-2 container on the correction commit (run #49754772311).

**Scope:** the Isabelle theorem source_manifest_export_consistent proves properties of the generated finite register only. It does not verify PDF contents, external metadata, source authenticity or any mathematical claim in S01–S08.

## D. Python manifest validation

- [x] Validate required top-level schema/project/date fields.
- [x] Validate exact S01–S08 order and unique IDs.
- [x] Validate strict calendar dates and reviewed document-date baselines.
- [x] Validate selected titles, authors, types, primary locators and identifiers/DOIs.
- [x] Validate absolute HTTP(S) URLs with syntactically valid hosts/ports and reject credential-bearing URLs.
- [x] Validate page counts against the selected-PDF baseline, separately from related-record page counts.
- [x] Validate optional record notes and typed related-record metadata.
- [x] Exercise positive and malformed cases with standard-library unit tests.

**Scope:** the Python check is offline; it does not request URLs, download PDFs, compute checksums or inspect mathematical content. The baseline constants are reviewed documentary data and must be deliberately updated when the selected source version changes.

## E. Closeout decision

The corrected Python validator, all 29 unit tests, the manifest-to-Isabelle export check, and the pinned Isabelle2025-2 session passed in GitHub Actions run #49754772311 on commit 5666f9d44e7d79d446d634571c062db2574c5061. Phase 0 is closed as a documentary source-recovery and provenance phase. Formula-level source comparison, mathematical coherence, theorem correctness and the P vs NP inference audit remain reserved for later phases. No P-versus-NP theorem has been proved or assumed in Phase 0.
