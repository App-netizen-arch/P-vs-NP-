# Phase 0 — Source register and version control

**Status:** Corrected source corpus, manifest baseline, and CI checks complete.  
**Baseline:** 16 December 2026.

## Identified source corpus

| ID | Work | Source date | PDF length | Primary locator | Role |
|---|---|---|---:|---|---|
| S01 | On the Theory of Problems and Their Solution Spaces | 2022-11-15 | 7 pp. | ScienceOpen DOI 10.14293/111.000/000051.v1 | Foundational problem/solution spaces, reducibility and regularity |
| S02 | On the Topology of Problems and Their Solutions | 2023-03-07 | 7 pp. | ScienceOpen DOI 10.14293/111.000/000058.v1 | Alternative solutions, separability, quotients, overlap and symmetry |
| S03 | On the Time Complexity of Problem and Solution Spaces | 2024-09-07 | 6 pp. | viXra:2409.0036v1 | Resolution and verification complexity |
| S04 | Analysis on the Topology of Problem Spaces | 2024-10-19 | 7 pp. | viXra:2410.0112v1 | Topological properties |
| S05 | On Maps Between Problem and Solution Spaces | 2024-12-01 | 5 pp. | viXra:2412.0001v1 | Maps, stability, compatibility, and isotopes |
| S06 | A Progress on the P vs NP Problem | 2024-12-19 (submission 2024-12-20) | 13 pp. | viXra:2412.0121v1; supplied pvsnp.pdf | Target manuscript |
| S07 | Problem Theory | 2024-12-17 | 24 pp. | viXra:2412.0103v1 | Consolidated predecessor |
| S08 | Problem Theory and Application to the P vs NP Problem | 2026-06-25 in PDF | 33 pp. | viXra:2412.0103v2 (separate Academia record in manifest) | Revised consolidated work, Section 15 P vs NP application |

## Bibliography closure

The five references in S06 are recovered and represented by S01–S05. S07 is a consolidated predecessor dated two days before S06; S08 is the later 2026 consolidated comparison PDF. Neither is cited in the S06 bibliography.

## Provenance and access notes

S01 and S02 ScienceOpen records state CC BY 4.0. No redistribution license was established for S03–S08, so the repository uses source links and bibliographic/statement indexes rather than mirroring those full PDF binaries. The target attachment is matched to the archive bibliographically and by page count/page sequence; no binary checksum equivalence is asserted.

S02's selected 7-page PDF is the ScienceOpen DOI version; a distinct viXra copy is 6 pages. S06 attachment/archive matching is bibliographic and page-sequence based only. S07's date precedes S06. S08's selected viXra v2 PDF is 33 pages and dated 25 June 2026; the separate Academia record reports 10 April 2026 and 34 pages, and no file/version identity is assumed.

## Corrected CI record

Final corrected commit 5666f9d44e7d79d446d634571c062db2574c5061 passed GitHub Actions run [#49754772311](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/49754772311): Python source-register validation (including 29 unit tests and the manifest-to-Isabelle export check) and the Isabelle2025-2 session build.

## Navigation

- Machine-readable source metadata: [source-manifest.json](../../sources/source-manifest.json)
- Retrieval evidence and access limitations: [source-retrieval-log.md](source-retrieval-log.md)
- Labelled definitions/theorems and lineage: [definition-theorem-crosswalk.md](definition-theorem-crosswalk.md)
- Source-level closeout decisions: [source-corpus-audit.md](source-corpus-audit.md)
- Phase roadmap: [research-roadmap.md](../research-roadmap.md)
- Phase 0 execution record: [phase-0-completion-report.md](../../reports/phase-0-completion-report.md)