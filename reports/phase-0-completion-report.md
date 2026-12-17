# Phase 0 Completion Report — Source Recovery and Provenance

**Review date:** 2026-12-17  
**Target repository:** App-netizen-arch/P-vs-NP-  
**Target artifact:** docs/papers/pvsnp.pdf

## Executive result

The target manuscript has been identified as Theophilus Agama's *A Progress on the P vs NP Problem*, dated 19 December 2024 in the manuscript and matching viXra:2412.0121 v1 (archive submission 20 December 2024). The repository PDF is 13 pages, 258,073 bytes, and has Git blob SHA-1 34f5175925567035d2ab0930e9c6ce47773f8b2e.

A critical provenance correction was made: viXra:2412.0103 is a different paper, *Problem Theory*, not another version of the P-vs-NP manuscript. The previous scaffold's version-comparison filename was therefore wrong and has been corrected to version-comparison-2412.0121.md.

The public viXra v1 PDF and repository PDF yielded matching extracted 13-page text. This is a content-level match only; no binary checksum comparison is claimed.

## Repository snapshot correction

The source snapshot is recorded using distinct Git identifiers:

- Inspected main commit SHA: d7f2616df825b7cd75054451b292a5139b9eedf9.
- Root tree SHA belonging to that commit: 1f2cd6cee559b3b2af49822c294660f61df4a6b8.

The GitHub Git commit API returns these as separate fields. The earlier manifest mistakenly copied the commit SHA into the tree field; the manifest, source register, and retrieval log now distinguish them.

## Source corpus recovered

The target manuscript's five cited supporting works were located by DOI or public archive identifier:
1. *On the topology of problems and their solutions* (2023), DOI 10.14293/111.000/000058.v1; viXra:2303.0051.
2. *On the theory of problems and their solution spaces* (2022), DOI 10.14293/111.000/000051.v1.
3. *On the time complexity of problem and solution spaces* (2024), viXra:2409.0036.
4. *Analysis on the topology of problem spaces* (2024), viXra:2410.0112.
5. *On maps between problem and solution spaces* (2024), viXra:2412.0001.

The source register distinguishes public identifiers from publication status. The viXra records are preprint records and do not establish peer review. The cited background works are not mathematically audited in Phase 0.

## Corrected printed-page crosswalk

Rendered pages of the public v1 PDF were checked. The crosswalk now records:
- Definitions 1.4–1.5 and Theorem 1.6 on p. 2; Definition 1.7 on p. 2.
- Definitions 1.8–1.10 and Propositions 1.2–1.4 on p. 3; Theorem 1.11 on p. 4.
- Definitions 2.1–2.3 on p. 4; Proposition 2.1 on p. 5; Proposition 2.2 spans pp. 5–6; Theorem 2.5 on p. 6; Proposition 2.3 spans pp. 6–7.
- Theorem 2.7 on p. 7; Theorem 2.8 spans pp. 7–8; Corollary 2.1, Definition 2.10 and Proposition 2.4 on p. 8.
- Definitions 3.1–3.3, Proposition 3.1 and Theorem 3.4 on p. 9.
- Definitions 4.1–4.5 on p. 10; Proposition 4.1, Definition 4.6 and Proposition 4.2 on p. 11.
- Section 5.1, the final P-vs-NP sketch, on p. 12.

## Deliverables

- Source register: docs/phase-0/source-register.md
- Retrieval log: docs/phase-0/source-retrieval-log.md
- Corpus audit: docs/phase-0/source-corpus-audit.md
- Definition/theorem crosswalk: docs/phase-0/definition-theorem-crosswalk.md
- Version comparison: docs/phase-0/version-comparison-2412.0121.md
- Machine-readable manifest: sources/source-manifest.json
- Python validator: python/validate_source_manifest.py
- Python tests: python/tests/test_source_manifest.py
- Isabelle/HOL provenance theory: formal/phase0/Phase0_Provenance.thy
- Documentary-obligation ledger: proof-obligations/phase0.md
- CI workflow: .github/workflows/verify.yml

## Independent checks implemented

The Python validator checks manifest schema, strict data types, valid ISO review date, known source roles, HTTPS locators, unique source identifiers, exactly one primary target, the exact target/disambiguation locators, primary artifact metadata, Git SHA-1 field formats, and crosswalk references. Its expanded tests cover malformed booleans, dates, roles, author entries, byte counts, locators, hashes, duplicate IDs, unknown references, and malformed crosswalk source identifiers.

The validator is intentionally local and structural: it does not make network calls, verify that an arbitrary Git object exists, or establish that archive metadata is true.

The Isabelle theory defines a finite source-ID datatype and checks inventory size, locator distinctness, and the two key target/disambiguation locators. It contains no P-vs-NP theorem and no assumptions intended to prove one.

## Final verification

- Source-document extraction: completed for both repository PDF and viXra v1 PDF.
- Text-level source comparison: matching 13-page extracted text; byte identity is not claimed.
- Git snapshot: inspected commit and root tree SHA are separately recorded and independently corroborated by GitHub's Git commit object.
- Crosswalk: printed-page locators, including the spanning results Proposition 2.2 (pp. 5–6) and Proposition 2.3 (pp. 6–7), were corrected against rendered PDF pages.
- Python: compile step, manifest validation, and all 18 unit tests passed.
- Isabelle: the Isabelle2026 `P_vs_NP_Scaffold` session build passed.
- Combined CI evidence: GitHub Actions run [#54](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/50066334303) passed both jobs on final source-navigation commit `8d08ef1b43ff432f57b32b87121c3f069096f6ff`.

## Mathematical findings

**No mathematical result is claimed in this report.** The abstract asserts (P=NP), and Section 5.1 sketches an argument from an arbitrary (p in NP) to (p in P). Whether the definitions are coherent, the intermediate results valid, the isotope construction legitimate, and the final transfer establishes a uniform polynomial-time algorithm remains open for the later phases.

The extracted text has OCR/layout artifacts in mathematical notation. Later audits must inspect the rendered PDF pages when resolving subscripts, inequalities, sums, and fractions. Finite experiments cannot establish asymptotic complexity claims.

## Phase 0 verdict

Phase 0 is **complete** against its documentary acceptance criteria. All ledger items P0-01 through P0-12 are closed, and the final correction commit passed both Python and Isabelle CI jobs in run #54. This certifies provenance, source navigation, documentary records, and reproducible scaffold checks only. It does not validate or establish the manuscript's mathematical argument or the claim P=NP.
