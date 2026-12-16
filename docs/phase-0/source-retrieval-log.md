# Phase 0 — Source retrieval log

**Updated:** 2026-12-16

| ID | Retrieval target | Result | Notes |
|---|---|---|---|
| S01 | ScienceOpen DOI 10.14293/111.000/000051.v1 | Article-page text extracted (10,325 characters) | Full page text was returned by the scraper; publication metadata and complete PDF pagination still need confirmation. |
| S02 | ScienceOpen DOI 10.14293/111.000/000058.v1 | Article-page text extracted (10,796 characters) | Record identifies electronic preprint date 7 March 2023. |
| S03 | viXra:2409.0036v1.pdf | PDF text parsed | Searchable full text available; record date 7 September 2024. |
| S04 | viXra:2410.0112v1.pdf | PDF text parsed | Searchable full text available; record date 19 October 2024. |
| S05 | viXra:2412.0001v1.pdf | PDF text parsed | Searchable full text available; record date 1 December 2024. |
| S06 | User attachment pvsnp.pdf and viXra:2412.0121v1.pdf | Attachment read in full (13 pages); archive PDF text parsed | Attachment title page says 19 December 2024; viXra submission record is 20 December 2024. Page-by-page archive comparison remains open. |
| S07 | viXra:2412.0103v1.pdf | PDF text parsed (64,755 characters) | 24-page consolidated predecessor. |
| S08 | viXra:2412.0103v2.pdf | PDF text parsed (99,514 characters) | 33-page revised consolidated work with Section 15 P vs NP application; viXra index says replaced 25 June 2026. |

## Retrieval limitations

- The Academia landing page for the 2026 consolidated work presents a login/download wall. The viXra v2 PDF provides a separately accessible archival copy, so the manifest points to that PDF while retaining the Academia DOI metadata.
- The ScienceOpen pages yielded article text, but title-page metadata and page counts still need to be cross-checked against the source PDFs.
- Search/scrape extraction is not a substitute for a careful page-by-page source audit. Equations and symbols can be corrupted by PDF text extraction; inspect the original page image whenever a formula is ambiguous.
- No source has been altered or silently corrected.

## Next retrieval tasks

1. Obtain and compare original PDF files for S01 and S02.
2. Compare the S06 attachment with the archived S06 PDF page by page.
3. Build a theorem/definition crosswalk for S01–S08.
4. Reconcile S08's Academia metadata (April 10, 2026; 34 pages) with the viXra v2 archive metadata (replacement June 25, 2026; 33 parsed pages).
