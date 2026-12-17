# Phase 0 Documentary Proof-Obligation Ledger

**Phase:** 0 — Source recovery and provenance  
**Review date:** 2026-12-17  
**Primary artifact:** Theophilus Agama, *A Progress on the P vs NP Problem*, viXra:2412.0121 v1  
**Ledger type:** Documentary/provenance obligations, not mathematical proof obligations.

## Why Phase 0 uses documentary obligations

Phase 0 establishes which source is being audited and makes its provenance and navigation reproducible. It does not yet formalize the paper's mathematical definitions or prove any mathematical theorem. Therefore this ledger records evidence obligations for source identity, version, bibliographic traceability, exact repository snapshot, page locators, and validation tooling. Mathematical obligations about the argument are opened in Phase 1 and later phases.

## Obligation ledger

| ID | Documentary obligation | Required evidence | Status | Evidence / limitation |
|---|---|---|---|---|
| P0-01 | Identify the exact primary manuscript. | Matching title, author, archive identifier/version, printed date, page count, repository artifact. | Closed | Source register and version comparison identify *A Progress on the P vs NP Problem*, Theophilus Agama, viXra:2412.0121 v1, 13 pages. |
| P0-02 | Disambiguate nearby archive identifier. | Separate title, record, version history, and page count for viXra:2412.0103. | Closed | The register records *Problem Theory* as a different 33-page paper; it is not the target. |
| P0-03 | Trace the target bibliography. | Stable DOI/archive locators for the five references and explicit limits on what identity checking proves. | Closed | Five records are listed in the source register; their identities are not treated as validation of their mathematical content. |
| P0-04 | Determine available target versions. | Archive version history checked and absence of later target version recorded when applicable. | Closed | The retrieved target record listed v1 only at review time; no v1-to-v2 target comparison was possible. |
| P0-05 | Pin the repository snapshot correctly. | Distinct commit SHA and root tree SHA returned by GitHub for the inspected commit. | Closed | Commit d7f2616df825b7cd75054451b292a5139b9eedf9; root tree 1f2cd6cee559b3b2af49822c294660f61df4a6b8. |
| P0-06 | Identify the local primary PDF artifact. | Repository path, byte count, Git blob SHA, and accurate statement of checksum scope. | Closed | docs/papers/pvsnp.pdf, 258,073 bytes, Git blob SHA-1 34f5175925567035d2ab0930e9c6ce47773f8b2e; not claimed to be a SHA-256 digest. |
| P0-07 | Compare local and public manuscript copies. | Page count and extracted-content comparison with limitations documented. | Closed | Matching 13-page extracted text; no binary checksum comparison, so byte identity is not claimed. |
| P0-08 | Provide accurate source navigation. | Definition/theorem crosswalk with printed page locators checked against rendered pages. | Closed | Crosswalk corrected to printed pages: Definitions 1.4–1.5 and Theorem 1.6 on p. 2; Definition 1.7 p. 2; Definition 1.10 and Proposition 1.4 p. 3; Theorem 3.4 p. 9; Definitions 4.1–4.5 p. 10; Definition 4.6 and Propositions 4.1–4.2 p. 11; Section 5.1 p. 12. Rendered-page checks also confirmed Proposition 2.2 spans pp. 5-6 and Proposition 2.3 spans pp. 6-7. |
| P0-09 | Validate machine-readable source inventory. | Validator checks required fields, valid types, unique IDs, known roles, dates, URLs, SHA formats, primary/disambiguation identity, and crosswalk references; unit tests exercise invalid cases. | Closed | Python validator and test suite. Structural validation does not fetch remote records or prove that an arbitrary Git object exists. |
| P0-10 | Formalize finite provenance consistency checks. | Isabelle theory compiles and proves the inventory/locator lemmas. | Closed | formal/phase0/Phase0_Provenance.thy; only finite source-ID and locator consistency is formalized. |
| P0-11 | Preserve audit trail and scope limitations. | Retrieval log, corpus audit, acceptance criteria, completion report, and explicit boundary against a P=NP claim. | Closed | Phase 0 documentation records preprint status, extraction limitations, mathematical non-claims, and future audit phases. |
| P0-12 | Reproduce the implementation checks. | Clean CI execution of Python validation/tests and Isabelle session build. | Closed | GitHub Actions run [#54](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/50066334303) passed on final source-navigation commit `8d08ef1b43ff432f57b32b87121c3f069096f6ff`: Python compilation, manifest validation, all 18 unit tests, and the Isabelle2026 `P_vs_NP_Scaffold` session build. |

## Exit decision

All documentary obligations P0-01 through P0-12 are closed. This ledger is the Phase 0 equivalent of the mathematical proof-obligation ledgers in later phases; it documents provenance claims rather than claiming any mathematical theorem. No P=NP result is established here.
