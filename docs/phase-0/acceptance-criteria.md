# Phase 0 Acceptance Criteria

## Purpose

Establish an auditable, reproducible record of the exact source corpus before interpreting or formalizing the mathematical argument.

## Acceptance checklist

- [x] Retrieve and inspect the repository's 13-page primary PDF.
- [x] Identify the matching public archive record and exact public version.
- [x] Distinguish the target from similarly numbered viXra:2412.0103.
- [x] Record local repository snapshot, file path, byte size, and Git blob SHA.
- [x] Record the source's bibliographic metadata and archive status.
- [x] Identify all five references cited by the target and record stable locators where available.
- [x] Record retrieval dates, URLs, and extraction methods.
- [x] Build a section/definition/proposition/theorem crosswalk.
- [x] Separate source assertions from independently proved results.
- [x] Implement strict source-manifest validation and automated tests.
- [x] Add a small Isabelle/HOL provenance theory that checks the finite source-identifier inventory only.
- [x] Obtain a passing Python + Isabelle GitHub Actions run for the Phase 0 implementation commit.

## Verification commands

```bash
python python/validate_source_manifest.py sources/source-manifest.json
python -m unittest discover -s python/tests -v
isabelle build -D formal P_vs_NP_Scaffold
```

## Scope boundary

Phase 0 is bibliographic and documentary. Its Isabelle theory checks only the consistency of the recorded finite source identifiers and locators. It does **not** formalize, validate, or prove any mathematical statement in the target paper, and it does not establish (P=NP).

## Current status

Source recovery, documentary crosswalk, Python validation, and the Isabelle/HOL provenance session are complete. GitHub Actions run #49 passed both jobs on commit `2ba84c60bfaa7e32c4a853c4f460bc69e54d8f06`.
