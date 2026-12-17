# Phase 0 Source Retrieval Log

**Retrieval/review date:** 2026-12-17  
**Time zone:** Asia/Karachi (UTC+05:00)

## Repository snapshot

- Repository: https://github.com/App-netizen-arch/P-vs-NP-
- Branch inspected: main
- Commit SHA: d7f2616df825b7cd75054451b292a5139b9eedf9
- Root tree SHA: 1f2cd6cee559b3b2af49822c294660f61df4a6b8
- Primary PDF path: docs/papers/pvsnp.pdf
- Primary PDF Git blob SHA: 34f5175925567035d2ab0930e9c6ce47773f8b2e
- Primary PDF size reported by Git tree: 258,073 bytes.

**Identifier correction:** the earlier record incorrectly placed the commit SHA in the tree_sha field. The GitHub Git commit object for the inspected main-branch commit explicitly reports commit SHA d7f2616df825b7cd75054451b292a5139b9eedf9 and root tree SHA 1f2cd6cee559b3b2af49822c294660f61df4a6b8. The manifest and source register now store these separately.

## Retrieval events

| Item | URL / locator | Method | Result |
|---|---|---|---|
| Research roadmap | [research-roadmap.md](https://github.com/App-netizen-arch/P-vs-NP-/blob/main/docs/research-roadmap.md) | GitHub repository file fetch | Read complete roadmap; Phase 0 was a scaffold placeholder. |
| Repository inventory | [Git tree](https://api.github.com/repos/App-netizen-arch/P-vs-NP-/git/trees/main?recursive=1) | GitHub Git tree API | Captured root tree SHA and all paths; confirmed Phase 0 documents and validator were placeholders. |
| Primary PDF | docs/papers/pvsnp.pdf | GitHub file fetch with base64 encoding; PDF text extraction via Firecrawl PDF parser | 13 pages; title, author, date, abstract, sections, definitions, results, proof sketch, and references extracted. |
| Matching archive record | [viXra:2412.0121](https://vixra.org/abs/2412.0121) | Live page retrieval | Confirmed title, author, category, 13-page count, v1 PDF URL and submission timestamp. |
| Archive v1 PDF | [2412.0121v1.pdf](https://vixra.org/pdf/2412.0121v1.pdf) | Live PDF retrieval and text extraction; rendered page screenshots checked for crosswalk corrections | 13 pages; extracted text matched the repository PDF extraction. Printed-page locators were checked visually on pages 2-12. |
| Similar-number record | [viXra:2412.0103](https://vixra.org/abs/2412.0103) | Live page retrieval | Identified as *Problem Theory*, 33 pages, v1/v2 history; not the target. |
| Ref. [1] | [ScienceOpen DOI record](https://doi.org/10.14293/111.000/000058.v1) and [viXra:2303.0051](https://vixra.org/abs/2303.0051) | Search result and record retrieval | Identity and 2023 date corroborated. |
| Ref. [2] | [ScienceOpen DOI record](https://doi.org/10.14293/111.000/000051.v1) | Search result | Identity and 2022 date corroborated. |
| Ref. [3] | [viXra:2409.0036](https://vixra.org/abs/2409.0036) | Search result / archive listing | Identity, author and 7 September 2024 submission date corroborated. |
| Ref. [4] | [viXra:2410.0112](https://vixra.org/abs/2410.0112) | Live page retrieval | Identity, author, date and 7-page count corroborated. |
| Ref. [5] | [viXra:2412.0001](https://vixra.org/abs/2412.0001) | Live page retrieval | Identity, author, date and 5-page count corroborated. |

## Extraction and integrity notes

1. The PDF parser reported 13 pages for both the repository PDF and viXra v1 PDF.
2. Their extracted textual content matched at the level returned by the parser, including the paper's definitions, numbered results, final P-vs-NP sketch, and references.
3. The repository's Git blob SHA and byte count identify the exact committed local artifact. The viXra PDF was not independently downloaded into this execution environment for a binary digest comparison; therefore byte identity is not asserted.
4. Archive submission time and the manuscript's printed date differ by one calendar day: manuscript date 19 December 2024; archive submission 20 December 2024.
5. Retrieval establishes what the source says and where it is hosted. It does not certify correctness, peer review, author identity beyond the archive's attribution, or truth of the mathematical claims.

## Reproduction

Run the following commands from a clean checkout: python python/validate_source_manifest.py sources/source-manifest.json; python -m unittest discover -s python/tests -v; isabelle build -D formal P_vs_NP_Scaffold.

The manifest validator checks the local documentary register. The Isabelle Phase 0 theory checks a finite identifier/locator inventory. Neither program verifies the target's mathematical argument.
