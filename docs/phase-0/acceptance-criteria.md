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
- [ ] Obtain passing Python + Isabelle GitHub Actions evidence for the correction commit.

## Verification commands

Use these commands from a clean checkout:

- python python/validate_source_manifest.py sources/source-manifest.json
- python -m unittest discover -s python/tests -v
- isabelle build -D formal P_vs_NP_Scaffold

## Scope boundary

Phase 0 is bibliographic and documentary. Its Isabelle theory checks only the consistency of the recorded finite source identifiers and locators. It does **not** formalize, validate, or prove any mathematical statement in the target paper, and it does not establish (P=NP).

The general roadmap requires a proof-obligation ledger for every phase. Phase 0's ledger is documentary rather than mathematical: its obligations concern source identity, versioning, provenance, citation traceability, page navigation, manifest consistency, and reproducible tooling. Mathematical proof obligations begin in Phase 1, where the source definitions and claims are reconstructed and assessed.

## Current status

The correction set has been committed to the existing PR branch. The earlier implementation checks passed in GitHub Actions runs #50 and #51. The correction commit must pass its own Python and Isabelle CI checks before unconditional Phase 0 certification.
