# Version comparison — viXra 2412.0103 v1 and v2, with S06 target

**Compared:** 16 December 2026

| Document | Date shown in PDF/archive | Pages | Structure |
|---|---|---:|---|
| S06 — A Progress on the P vs NP Problem | 19 Dec 2024 (archive submission 20 Dec 2024) | 13 | Five sections; Section 5.1 contains the P vs NP sketch |
| S07 — Problem Theory (2412.0103v1) | 17 Dec 2024 | 24 | Consolidated sections on spaces, reducibility, regularity, topology, time complexity, maps, and isotopes |
| S08 — Problem Theory and Application to the P vs NP Problem (2412.0103v2) | 25 Jun 2026 | 33 | Reorganized 16-section presentation; Section 15 is the P vs NP application |

## S07 to S08 structural changes

Both are consolidated presentations of the problem-space framework. S08 has 33 pages (not 24) and expands/reorganizes the contents through 16 sections. Its contents explicitly separate the time-complexity, topological analysis, maps, and isotope material, then place the P vs NP application in Section 15. Numbering changes across versions: for example, the time-complexity results appear in the Section 11 sequence in S08, the maps in Section 13, and isotopes in Section 14. Theorem/definition references must therefore always carry a source ID.

## Target-to-S08 proof-sketch lineage

At the level of the main inference sequence, S06 Section 5.1 and S08 Section 15 both organize the P vs NP sketch around the following steps:

1. Start with an arbitrary problem/language p in NP and a solution/certificate q that is verifiable in polynomial time.
2. Form the induced problem and solution spaces and define total resolution/verification quantities by summing over members of those spaces.
3. Infer polynomial verification for each member, then infer finite solution-space index and finite problem-space cardinality.
4. Introduce a surjective map from a P-associated induced space to the NP-associated induced space.
5. Infer boundedness and a finite isotope bound for that map.
6. Define the isotope on the source space from a sum of resolution complexities; use the P-side element to obtain a polynomial bound.
7. Transfer that bound through a preimage of the arbitrary NP-side problem and conclude that the problem is in P.

This is a structural comparison, not a correctness assessment. No step above is accepted as proved by virtue of appearing in either version. Phase 6 will check each implication with its quantifiers, domains, definitions, and dependencies.

## Metadata discrepancy retained

The S08 PDF itself states 25 June 2026 and the recovered PDF has 33 pages. The Academia DOI record 10.13140/RG.2.2.35010.34244 reports 10 April 2026 and 34 pages. The record may refer to a different uploaded version or pagination state; Phase 0 does not infer which. The manifest preserves the viXra PDF facts and records the Academia metadata separately.

## Comparison limits

This phase records section structure, labelled statements, and the P vs NP inference outline. It does not claim a mathematical line-by-line diff of every equation and proof across the three documents. PDF text extraction can distort symbols and formula layout; any later proof reconstruction must return to the page image for the precise statement.