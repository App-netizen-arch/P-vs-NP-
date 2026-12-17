# Phase 0 Completion Report — Source Recovery and Provenance

**Review date:** 2026-12-17  
**Target repository:** `App-netizen-arch/P-vs-NP-`  
**Target artifact:** `docs/papers/pvsnp.pdf`

## Executive result

The target manuscript has been identified as Theophilus Agama's *A Progress on the P vs NP Problem*, dated 19 December 2024 in the manuscript and matching viXra:2412.0121 v1 (archive submission 20 December 2024). The repository PDF is 13 pages, 258,073 bytes, and has Git blob SHA-1 `34f5175925567035d2ab0930e9c6ce47773f8b2e`.

A critical provenance correction was made: viXra:2412.0103 is a different paper, *Problem Theory*, not another version of the P-vs-NP manuscript. The previous scaffold's version-comparison filename was therefore wrong and has been corrected to `version-comparison-2412.0121.md`.

The public viXra v1 PDF and repository PDF yielded matching extracted 13-page text. This is a content-level match only; no binary checksum comparison is claimed.

## Source corpus recovered

The target manuscript's five cited supporting works were located by DOI or public archive identifier:
1. *On the topology of problems and their solutions* (2023), DOI 10.14293/111.000/000058.v1; viXra:2303.0051.
2. *On the theory of problems and their solution spaces* (2022), DOI 10.14293/111.000/000051.v1.
3. *On the time complexity of problem and solution spaces* (2024), viXra:2409.0036.
4. *Analysis on the topology of problem spaces* (2024), viXra:2410.0112.
5. *On maps between problem and solution spaces* (2024), viXra:2412.0001.

The source register distinguishes public identifiers from publication status. The viXra records are preprint records and do not establish peer review. The cited background works are not mathematically audited in Phase 0.

## Deliverables

- Source register: `docs/phase-0/source-register.md`
- Retrieval log: `docs/phase-0/source-retrieval-log.md`
- Corpus audit: `docs/phase-0/source-corpus-audit.md`
- Definition/theorem crosswalk: `docs/phase-0/definition-theorem-crosswalk.md`
- Version comparison: `docs/phase-0/version-comparison-2412.0121.md`
- Machine-readable manifest: `sources/source-manifest.json`
- Python validator: `python/validate_source_manifest.py`
- Python tests: `python/tests/test_source_manifest.py`
- Isabelle/HOL provenance theory: `formal/phase0/Phase0_Provenance.thy`
- CI workflow: `.github/workflows/verify.yml`

## Independent checks implemented

The Python validator checks manifest schema, required fields, unique source identifiers, exactly one primary target, target artifact metadata, crosswalk references, and explicit disambiguation of viXra:2412.0103. Its unit tests cover valid input, placeholder rejection, duplicate IDs, missing primary source, malformed Git SHA, unknown crosswalk references, and duplicate crosswalk IDs.

The Isabelle theory defines a finite source-ID datatype and checks inventory size, locator distinctness, and the two key target/disambiguation locators. It contains no P-vs-NP theorem and no assumptions intended to prove one.

## Verification status

- Source-document extraction: completed for both repository PDF and viXra v1 PDF.
- Text-level source comparison: matching 13-page extracted text.
- Python validator and tests: passed in GitHub Actions run #49; all seven unit tests passed.
- Isabelle theory: passed the `P_vs_NP_Scaffold` session build using Isabelle2026 in GitHub Actions run #49.
- CI: GitHub Actions run [#49](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/50055733105) passed both jobs on implementation commit `2ba84c60bfaa7e32c4a853c4f460bc69e54d8f06`.

## Mathematical findings

**No mathematical result is claimed in this report.** The abstract asserts (P=NP), and Section 5.1 sketches an argument from an arbitrary (pin NP) to (pin P). Whether the definitions are coherent, the intermediate results valid, the isotope construction legitimate, and the final transfer establishes a uniform polynomial-time algorithm remains entirely open for the later phases.

The extracted text has OCR/layout artifacts in mathematical notation. Later audits must inspect the rendered PDF pages when resolving subscripts, inequalities, sums, and fractions. Finite experiments cannot establish asymptotic complexity claims.

## Phase 0 verdict

Source recovery and provenance documentation are complete. The Python validator, all seven tests, and the Isabelle2026 session build passed in GitHub Actions run #49. Phase 0 is **complete**. No P=NP conclusion is established.
