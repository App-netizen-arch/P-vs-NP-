# Phase 0 — Source corpus audit and provenance decisions

**Audit date:** 16 December 2026  
**Corpus:** S01–S08 in sources/source-manifest.json

## Retrieval outcome

The selected primary PDFs were retrieved and parsed as full documents: S01 (7 pages), S02 (7), S03 (6), S04 (7), S05 (5), S06 archive copy (13), S07 (24), and S08 (33). The S01 and S02 ScienceOpen records state a CC BY 4.0 license. A redistribution license was not established for S03–S08, so this repository records source URLs and extracted bibliographic/statement indexes rather than mirroring those full PDF binaries.

The selected S02 record is the 7-page ScienceOpen DOI copy, with a 7 March 2023 preprint date. A separate viXra:2303.0051v1 copy is 6 pages and was submitted on 8 March 2023. It is explicitly not substituted for the ScienceOpen version in the manifest's page-count baseline.

The supplied pvsnp.pdf attachment is recorded as a 13-page document whose title page identifies A Progress on the P vs NP Problem, Theophilus Agama, dated 19 December 2024. The viXra archive copy is also 13 pages and has a submission date of 20 December 2024. The recorded comparison is bibliographic and page-sequence based; it is not a cryptographic byte-for-byte identity claim.

## Date and version decisions

- S01 uses the ScienceOpen electronic-preprint date, 15 November 2022.
- S02 uses the ScienceOpen electronic-preprint date, 7 March 2023; its 6-page viXra copy is a separate record with an 8 March 2023 submission timestamp.
- S06's title-page date (19 December 2024) and viXra submission date (20 December 2024) are separate fields.
- S07 is the 24-page viXra:2412.0103v1 consolidated predecessor, dated 17 December 2024. It predates S06 by two days.
- S08 is recorded against the actual 33-page viXra v2 PDF, which states 25 June 2026. The separate Academia record for DOI 10.13140/RG.2.2.35010.34244 lists 10 April 2026 and 34 pages. It is stored as a related hosted record; no same-version or binary-identity claim is made.

## Source lineage

S01 introduces the base problem-space and solution-space vocabulary, with subproblem, reducibility, regularity and connectedness notions. S02 adds alternative solutions, separability, quotient spaces, overlap and symmetry. S03 adds resolution and verification costs and equilibrium. S04 adds topological notions such as compactness, density, boundedness, interior, convexity and amenability. S05 adds maps, stability, compatibility, mergers, isotopes and a uniform-bound characterization for isotope maps. S06's Sections 1–4 use this language and Section 5.1 assembles it into the P vs NP sketch. S07 is a consolidated predecessor dated just before S06; S08 is a 2026 revised consolidated PDF with a P vs NP application in Section 15.

The selected labelled-statement navigation index and target bibliography closure are in definition-theorem-crosswalk.md.

## Reproducibility and preservation

- The manifest stores selected source-version metadata and related-record distinctions.
- The repository does not contain all original source PDFs. This is intentional for viXra items because a clear redistribution license was not established.
- PDF extraction can corrupt mathematical typography. Formula-level audit must return to the original page image whenever a symbol or layout affects meaning.
- The target attachment is preserved as a conversation upload, not as a Git repository object.
- No source has been silently edited, and no source theorem is assumed as an axiom.

## Phase 0 verification boundary

Phase 0 establishes a traceable documentary corpus and automated checks that the manifest conforms to the reviewed source-register baseline. The generator exports the manifest's finite IDs and page counts to Isabelle; CI checks the export is current and Isabelle proves properties of that generated list. This does not independently authenticate the remote PDFs, verify all bibliography metadata against the live source on every build, establish file identity, or determine that any theorem is mathematically true. No conclusion about P versus NP is made here.
