# Version comparison — viXra 2412.0103 v1 and v2, with S06 target

**Compared:** 16 December 2026

| Document | Date shown in PDF/archive | Pages | Structure |
|---|---|---:|---|
| S06 — A Progress on the P vs NP Problem | 19 Dec 2024 (viXra submission 20 Dec 2024) | 13 | Five sections; Section 5.1 contains the P vs NP sketch |
| S07 — Problem Theory (2412.0103v1) | 17 Dec 2024 | 24 | Consolidated predecessor; dated two days before S06 |
| S08 — Problem Theory and Application to the P vs NP Problem (2412.0103v2) | 25 Jun 2026 in the PDF | 33 | Reorganized 16-section presentation; Section 15 is the P vs NP application |

## S07 to S08 structural changes

S07 is not a later revision of S06: its PDF date is 17 December 2024, while S06 is dated 19 December 2024. S07 is treated as a consolidated predecessor. S08 is the later 2026 consolidated PDF. Its contents separate time-complexity, topological analysis, maps and isotope material, then place the P vs NP application in Section 15. Theorem/definition references must therefore always carry a source ID.

## S06-to-S08 proof-sketch lineage

At the level of the main inference sequence, S06 Section 5.1 and S08 Section 15 both organize the P vs NP sketch around the following steps, stated in the source's own terminology:

1. Start with a problem *p* in NP and a solution *q* which the manuscript says is verifiable in polynomial time.
2. Form the induced problem and solution spaces and define total resolution/verification quantities by summing over members of those spaces.
3. Infer polynomial verification for each member, then infer finite solution-space index and finite problem-space cardinality.
4. Introduce a surjective map from a P-associated induced space to the NP-associated induced space.
5. Infer boundedness and a finite isotope bound for that map.
6. Define the isotope on the source space from a sum of resolution complexities; use the P-side element to obtain a polynomial bound.
7. Transfer that bound through a preimage of the arbitrary NP-side problem and conclude that the problem is in P.

This is a structural comparison, not a correctness assessment. The source says “problem” and “solution”; this outline does not assume they already have the standard meanings of decision language/input and certificate. No step above is accepted as proved merely because it appears in either version. Phase 6 will check the implications with their quantifiers, domains, definitions and dependencies.

## S08 record distinction

The selected viXra v2 PDF itself states 25 June 2026 and has 33 pages. Its viXra archive listing uses the short title “Problem Theory”, whereas the PDF title page gives the expanded title. A separate Academia-hosted record with DOI 10.13140/RG.2.2.35010.34244 reports 10 April 2026 and 34 pages. The manifest records that Academia item as a related record only; the full Academia PDF was not independently recovered as a binary, and version/binary identity with viXra v2 is not established.

## Comparison limits

This file records section structure, selected labelled statements and the P vs NP inference outline. It does not claim a mathematical line-by-line diff of every equation and proof across S06, S07 and S08. PDF text extraction can distort symbols and formula layout; any later proof reconstruction must return to the corresponding page image.
