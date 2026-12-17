# Phase 0 Acceptance Criteria

## Purpose

Establish an auditable, reproducible record of the exact source corpus before interpreting or formalizing the mathematical argument.

## Acceptance checklist

- [x] Retrieve and inspect the repository's 13-page primary PDF.
- [x] Identify the matching public archive record and exact public version.
- [x] Distinguish the target from similarly numbered viXra:2412.0103.
- [x] Record local repository snapshot using separate commit and root-tree SHAs.
- [x] Record local PDF path, byte size, and Git blob SHA.
- [x] Record the source's bibliographic metadata and archive status.
- [x] Identify all five references cited by the target and record stable locators where available.
- [x] Record retrieval dates, URLs, and extraction methods.
- [x] Build a section/definition/proposition/theorem crosswalk using printed page numbers checked against rendered pages.
- [x] Separate source assertions from independently proved results.
- [x] Implement strict source-manifest validation and automated tests, including malformed-type edge cases.
- [x] Add a small Isabelle/HOL provenance theory that checks the finite source-identifier inventory only.
- [x] Add the Phase 0 documentary-obligation ledger.
- [x] Obtain passing Python + Isabelle GitHub Actions evidence for the final correction commit (run #54).

## Verification commands

Use these commands from a clean checkout:

- python python/validate_source_manifest.py sources/source-manifest.json
- python -m unittest discover -s python/tests -v
- isabelle build -D formal P_vs_NP_Scaffold

## Scope boundary

Phase 0 is bibliographic and documentary. Its Isabelle theory checks only the consistency of the recorded finite source identifiers and locators. It does **not** formalize, validate, or prove any mathematical statement in the target paper, and it does not establish (P=NP).

The general roadmap requires a proof-obligation ledger for every phase. Phase 0's ledger is documentary rather than mathematical: its obligations concern source identity, versioning, provenance, citation traceability, page navigation, manifest consistency, and reproducible tooling. Mathematical proof obligations begin in Phase 1, where the source definitions and claims are reconstructed and assessed.

## Current status

The correction set is committed to the existing PR branch. GitHub Actions run [#54](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/50066334303) passed on final source-navigation commit `8d08ef1b43ff432f57b32b87121c3f069096f6ff`: Python compilation, manifest validation, all 18 unit tests, and the Isabelle2026 session build. The Phase 0 acceptance gate is passed.
