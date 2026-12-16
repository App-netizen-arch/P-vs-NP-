# Phase 0 — Source retrieval log

**Updated:** 2026-12-16

| ID | Primary retrieval target | Result | Pages | Notes |
|---|---|---|---:|---|
| S01 | ScienceOpen DOI 10.14293/111.000/000051.v1; PDF logic theory.pdf | Full PDF text retrieved and parsed | 7 | ScienceOpen record states electronic preprint date 15 Nov 2022 and CC BY 4.0. |
| S02 | ScienceOpen DOI 10.14293/111.000/000058.v1; PDF problem topology.pdf | Primary PDF parsed | 7 | ScienceOpen date 7 Mar 2023, CC BY 4.0. Separate viXra:2303.0051v1 copy is 6 pages and is not selected here. |
| S03 | viXra:2409.0036v1.pdf | Full PDF text retrieved and parsed | 6 | Date 7 Sep 2024; definitions and labelled time-complexity results indexed. |
| S04 | viXra:2410.0112v1.pdf | Full PDF text retrieved and parsed | 7 | Date 19 Oct 2024; topological sections and labelled results indexed. |
| S05 | viXra:2412.0001v1.pdf | Full PDF text retrieved and parsed | 5 | Date 1 Dec 2024; map and isotope sections indexed. |
| S06 | User attachment pvsnp.pdf and viXra:2412.0121v1.pdf | Attachment text read in full; archive PDF text parsed and 13 page images inspected | 13 | Document date 19 Dec 2024; archive submission date 20 Dec 2024. Bibliographic/page-sequence match recorded; no byte-level identity claim. |
| S07 | viXra:2412.0103v1.pdf | Primary PDF parsed | 24 | Dated 17 Dec 2024; consolidated predecessor to S06, which is dated 19 Dec 2024. |
| S08 | viXra:2412.0103v2.pdf | Primary PDF parsed | 33 | PDF title page says 25 Jun 2026; Section 15 is the P vs NP application. Separate Academia record reports 10 Apr 2026 and 34 pages; identity is not established. |

## Primary PDF locations

- S01: https://www.scienceopen.com/document_file/bdd67e97-0150-4050-8b0a-03e256372ebc/ScienceOpenPreprint/logic%20theory.pdf
- S02: https://www.scienceopen.com/document_file/614ed3ab-a585-45d4-8e26-970e7c23be05/ScienceOpenPreprint/problem%20topology.pdf
- S03: https://mail.vixra.org/pdf/2409.0036v1.pdf
- S04: https://www.vixra.org/pdf/2410.0112v1.pdf
- S05: https://www.vixra.org/pdf/2412.0001v1.pdf
- S06: https://mail.vixra.org/pdf/2412.0121v1.pdf
- S07: https://www.vixra.org/pdf/2412.0103v1.pdf
- S08: https://www.vixra.org/pdf/2412.0103v2.pdf

## Retrieval limitations and preservation rules

- The Academia landing page for the 2026 consolidated work presents a login/download wall. The viXra v2 PDF is used as the recovered primary PDF; the Academia DOI/date/page-count metadata are preserved as a separate record observation.
- S01 and S02 records state CC BY 4.0. No redistribution license was established for the viXra PDFs. The repository therefore stores metadata, canonical links, and source-level indexes rather than rehosting every PDF.
- PDF-to-text extraction can corrupt equation layout and special symbols. It is suitable for locating headings and statements but not for final formula-level interpretation; page images must be consulted in Phases 1–6.
- The attached S06 PDF is a conversation upload, not a file committed to Git. Page count, title, author, document date, and page sequence were compared with the archive copy. No checksum comparison is claimed.

## Retrieval completion

All eight selected source records have a retrieved primary PDF text and recorded page count. A selected, non-exhaustive source-navigation index and version lineage are in definition-theorem-crosswalk.md and source-corpus-audit.md. This closes Phase 0 source recovery at the metadata/text-index level while leaving formula-level mathematical comparison to later phases.