# Phase 0 — Source corpus audit and provenance decisions

**Audit date:** 16 December 2026  
**Corpus:** S01–S08 in sources/source-manifest.json

## Retrieval outcome

The following primary-source PDFs were retrieved and parsed as full documents on 16 December 2026: S01 (7 pages), S02 (7), S03 (6), S04 (7), S05 (5), S06 archive copy (13), S07 (24), and S08 (33). The two ScienceOpen records provide the PDF download paths and state a CC BY 4.0 license. No redistribution license was established for the viXra-hosted items; this repository therefore records source URLs and extracted bibliographic/statement indexes rather than mirroring their full PDF binaries.

The user's pvsnp.pdf attachment is 13 pages. Its title page identifies A Progress on the P vs NP Problem, Theophilus Agama, dated 19 December 2024. The viXra archive copy is also 13 pages and its submission record is dated 20 December 2024. Page count, title, author, document date, and section/page sequence were checked against the archive copy. This is a bibliographic and visual source match; it is **not** a cryptographic byte-for-byte identity claim.

## Date and version decisions

- S01 uses the precise ScienceOpen electronic-preprint date, 15 November 2022, rather than the month-only date previously stored.
- S02 uses 7 March 2023, the ScienceOpen electronic-preprint date.
- S06's title-page date (19 December 2024) and viXra submission date (20 December 2024) are separate fields and are not contradictory.
- S07 is the 24-page viXra:2412.0103v1 consolidated predecessor, dated 17 December 2024.
- S08 is recorded against the actual 33-page v2 PDF, which states 25 June 2026. The Academia metadata record for the associated DOI lists 10 April 2026 and 34 pages. This discrepancy remains open and both observations are retained.

## Source lineage

S01 introduces the base problem-space and solution-space vocabulary, with subproblem, reducibility, regularity, and connectedness notions. S02 adds alternative solutions, separability, quotient spaces, overlap, and symmetry. S03 adds resolution and verification costs and equilibrium. S04 adds topological notions such as compactness, density, boundedness, interior, convexity, and amenability. S05 adds maps, stability, compatibility, mergers, isotopes, and a uniform-bound characterization for isotope maps. S06's Sections 1–4 use this language and Section 5.1 assembles it into the P vs NP sketch. S07 and S08 are consolidated later presentations with changed numbering; S08 has a P vs NP application in Section 15.

The complete labelled-statement crosswalk and the target bibliography closure are in definition-theorem-crosswalk.md.

## Reproducibility and preservation

- The manifest is the machine-readable index of the eight source records.
- The local repository does not contain all original source PDFs. This is intentional for the viXra items because a clear redistribution license was not established; the canonical source URLs and page counts are preserved.
- Firecrawl PDF extraction and web PDF page viewing were used for retrieval. Extracted text can corrupt mathematical typography. Formula-level audit must return to the original page image whenever a symbol or layout affects meaning.
- The target attachment is preserved as a conversation upload, not as a Git repository object.
- No source has been silently edited, and no source theorem is assumed as an axiom.

## Phase 0 boundary

Phase 0 establishes a traceable documentary corpus and automated checks for the provenance register. It makes **no** determination that any definition is mathematically coherent, that any upstream theorem is valid, or that the P vs NP argument succeeds. Those questions begin in Phase 1 and continue through Phase 6.