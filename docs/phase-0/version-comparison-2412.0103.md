# Source-version comparison: viXra 2412.0103

**Sources:** S07 (2412.0103v1) and S08 (2412.0103v2)
**Comparison status:** Initial structural comparison complete; detailed theorem crosswalk remains open.

## Version observations

| Property | v1 | v2 |
|---|---|---|
| Archive URL | https://vixra.org/pdf/2412.0103v1.pdf | https://vixra.org/pdf/2412.0103v2.pdf |
| Indexed title | Problem Theory | Problem Theory and Application to the P vs NP Problem |
| Parsed PDF length | 24 pages | 33 pages |
| Main structure | Consolidated problem theory | Expanded theory with an explicit P vs NP application |
| Relevant final section | No Section 15 P vs NP application in parsed v1 heading structure | Section 15, Application to the P vs NP problem; Section 16 conclusion |

The viXra index reports the v2 file as replaced on 25 June 2026. The Academia record associated with DOI 10.13140/RG.2.2.35010.34244 lists an April 10, 2026 date and 34 pages. These are retained as distinct metadata observations; the discrepancy between 33 parsed PDF pages and 34 on the Academia record is not silently resolved.

## Initial comparison of the P vs NP argument

The v2 Section 15 proof sketch repeats the same core chain visible in the 13-page target S06:

1. Start with an arbitrary problem/language in NP and a polynomial-time verifier.
2. Infer polynomial verification for every problem/solution pair in the induced problem and solution spaces.
3. Infer finite solution-space index and finite problem-space cardinality.
4. Introduce a surjective map from a P-associated problem space onto the NP-associated problem space.
5. Infer boundedness of the map from finiteness of the target problem space.
6. Infer a finite isotope norm and a uniform isotope inequality.
7. Define the isotope through a sum of resolution complexities.
8. Transfer a polynomial bound from a selected preimage and conclude polynomial resolution for the NP problem.

This is a source-comparison observation, not yet a fresh line-by-line proof audit of v2. It establishes that the later consolidated version retains the same central proof strategy rather than replacing it with an explicit deterministic algorithm or a different reduction-based argument.

## Version-control consequence

The 2026 consolidated manuscript must be treated as an additional source version, not as an automatic correction of the 2024 target. Every changed definition, proposition, theorem, and proof in v2 must be compared with v1 and S06 before it can be used in reconstruction.

## Remaining work

- Compare all definitions and theorem statements in v1 versus v2.
- Identify newly introduced results used by Section 15.
- Trace each Section 15 premise to its exact earlier theorem and proof.
- Check whether any hypotheses were added, removed, or strengthened.
- Match the Academia metadata and page count to the viXra v2 title page.
