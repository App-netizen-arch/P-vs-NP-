# Phase 0 — Source register and version control

**Status:** In progress  
**Repository baseline:** Initialized from an empty GitHub repository on 2026-12-16.

## Identified source corpus

| ID | Work | Date / identifier | Role | Current status |
|---|---|---|---|---|
| S01 | *On the Theory of Problems and Their Solution Spaces* | 2022; DOI 10.14293/111.000/000051.v1 | Foundational definitions | Identified; full-text audit pending |
| S02 | *On the Topology of Problems and Their Solutions* | 2023-03-07; DOI 10.14293/111.000/000058.v1 | Separability and quotient spaces | Identified; full-text audit pending |
| S03 | *On the Time Complexity of Problem and Solution Spaces* | 2024-09-07; viXra:2409.0036 | Resolution/verification complexity | Searchable full text identified; audit pending |
| S04 | *Analysis on the Topology of Problem Spaces* | 2024-10-19; viXra:2410.0112 | Topological constructions | Searchable full text identified; audit pending |
| S05 | *On Maps Between Problem and Solution Spaces* | 2024-12-01; viXra:2412.0001 | Maps and isotope framework | Searchable full text identified; audit pending |
| S06 | *A Progress on the P vs NP Problem* | 2024-12-19 (document date; submitted 2024-12-20); viXra:2412.0121 | Target 13-page manuscript | Matched to the user's attached `pvsnp.pdf` (13 pages); archive-copy comparison pending |
| S07 | *Problem Theory* | 2024-12-17; viXra:2412.0103 | 24-page consolidated predecessor | Identified; version comparison pending |
| S08 | *Problem Theory and Application to the P vs NP Problem* | viXra:2412.0103v2; replaced 2026-06-25; Academia record dated 2026-04-10 | 33-page revised consolidated manuscript | Full PDF text retrieved; detailed comparison pending |

Canonical URLs and machine-readable metadata are in `sources/source-manifest.json`.

## Provenance notes

1. S01 was located through ScienceOpen; DOI `10.14293/111.000/000051.v1`.
2. S02 was located through ScienceOpen; DOI `10.14293/111.000/000058.v1`. The indexed record gives 7 March 2023.
3. S03–S07 were located through viXra records and indexed PDF text.
4. S08 is identified as the revised viXra archive file 2412.0103v2.pdf. The viXra index reports a replacement on 25 June 2026; the parsed PDF contains 33 pages and includes Section 15, Application to the P vs NP problem. The Academia record carries DOI 10.13140/RG.2.2.35010.34244 and lists an April 10, 2026 date and 34 pages. These differing date/page observations are preserved pending title-page and pagination reconciliation.
5. S07 (2412.0103v1) and S08 (2412.0103v2) are distinct archive versions and must not be conflated. The v1 parsed PDF is 24 pages; the v2 parsed PDF is 33 pages and has a new P vs NP application section.
6. The user's original 13-page attachment `pvsnp.pdf` has been read in full (13 pages) and matched by title, author, contents, and document date to the target work. The archive copy remains to be compared for exact version identity.

## Retrieval and comparison protocol

For each source:
- Obtain the complete PDF or publisher-hosted text.
- Record exact title, author, date, version, DOI/archive identifier, page count, and retrieval URL.
- Preserve the original source unchanged where redistribution terms permit. Otherwise preserve metadata, stable URL, and audit notes.
- Extract definitions, propositions, theorem statements, proofs, and cross-references into a source map with page/line locations.
- Compare later versions against earlier ones; record changes rather than silently substituting formulations.
- Mark whether each statement is original, inherited, revised, or newly introduced.
- Record every reference used by the target but not yet recovered.

## Important boundary

This register is a provenance inventory, not a mathematical endorsement. No theorem is accepted merely because it appears in a source manuscript or a later version.
