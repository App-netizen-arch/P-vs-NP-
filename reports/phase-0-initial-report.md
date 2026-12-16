# Phase 0 — Initial source-recovery report

**As of:** 2026-12-16  
**Status:** In progress; target manuscript identified, source corpus not yet fully retrieved or version-compared.

## 1. Repository initialization

The supplied repository was confirmed to exist, be public, and be empty at the start of this work. The project baseline and research rules were committed to its `main` branch.

Repository: https://github.com/App-netizen-arch/P-vs-NP-

## 2. Target manuscript identification

The conversation attachment `pvsnp.pdf` was located in the current conversation's files and read in full. It contains 13 pages and identifies itself as:

- Title: *A Progress on the P vs NP Problem*
- Author: Theophilus Agama
- Document date: December 19, 2024
- Abstract claim: (P=NP)
- References: five earlier works, corresponding to S01–S05 in the source manifest.

The viXra archive index identifies the corresponding record as viXra:2412.0121, submitted December 20, 2024. The one-day difference is recorded as document date versus archive submission date, not treated as a contradiction.

The attachment and archive record have been matched by title, author, date, page count, and subject. A byte-for-byte or page-by-page comparison with the archived PDF has not yet been performed.

## 3. Upstream sources identified

The five works cited in the target's bibliography have been located:

1. S02 — *On the Topology of Problems and Their Solutions* (ScienceOpen DOI 10.14293/111.000/000058.v1; 7 March 2023).
2. S01 — *On the Theory of Problems and Their Solution Spaces* (ScienceOpen DOI 10.14293/111.000/000051.v1; 2022).
3. S03 — *On the Time Complexity of Problem and Solution Spaces* (viXra:2409.0036; 7 September 2024).
4. S04 — *Analysis on the Topology of Problem Spaces* (viXra:2410.0112; 19 October 2024).
5. S05 — *On Maps Between Problem and Solution Spaces* (viXra:2412.0001; 1 December 2024).

Two additional version-control sources have been identified:

- S07 — *Problem Theory*, viXra:2412.0103, dated 17 December 2024; a 24-page consolidated predecessor.
- S08 — *Problem Theory and Application to the P vs NP Problem*, dated 10 April 2026 in the indexed record, DOI 10.13140/RG.2.2.35010.34244; a later 34-page consolidated manuscript with Section 15 on the P vs NP application.

The sources are catalogued in `sources/source-manifest.json`. Their full texts still need retrieval and comparison.

## 4. Preliminary structural observations from the target

The target's organization is confirmed from the full attachment:

- Section 1: problem and solution spaces, entropy, reducibility, regularity, and maximal/minimal subproblems.
- Section 2: resolution/verification complexity, equilibrium, decomposition, and extension principles.
- Section 3: bounded problem/solution spaces and a stability theorem for maps.
- Section 4: compatibility, mergers, isotopes, and bounded isotope maps.
- Section 5: a sketch application to P vs NP.

These are descriptive source notes, not a new mathematical audit. The next phase must preserve the source statements exactly before evaluating or changing them.

## 5. Formalization and computational artifacts

Added to the repository:

- Isabelle session skeleton: `formal/ROOT`.
- Isabelle Phase 0 provenance theory: `formal/phase0/Phase0_Provenance.thy`.
- Python manifest validator: `python/validate_source_manifest.py`.
- Machine-readable source register: `sources/source-manifest.json`.

The Isabelle theory formalizes only source-inventory bookkeeping. It does not encode any problem-theory or complexity-theory claim.

**Execution status:** Neither the Isabelle session nor the Python validator has yet been executed in a local build environment. Their presence in the repository must not be described as a successful build or test.

## 6. Remaining Phase 0 work

1. Retrieve complete copies of S01–S05, S07, and S08.
2. Retrieve the viXra archive copy of S06 and compare it against the attached `pvsnp.pdf`.
3. Confirm exact page counts, dates, version identifiers, and bibliographic metadata.
4. Extract theorem/definition inventories from every source.
5. Build a cross-version definition and theorem map.
6. Identify references cited by the sources but not yet in the corpus.
7. Run the Python validator.
8. Build the Isabelle session using a recorded Isabelle version.
9. Commit a Phase 0 completion report before starting mathematical reconstruction.

## 7. Phase 0 conclusion

The empty repository has been initialized and the target manuscript plus its five cited upstream references have been identified. Phase 0 is **not complete**: full source retrieval, version comparison, and execution of both verification tracks remain outstanding.
