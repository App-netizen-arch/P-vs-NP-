# Phase 0 — Definition and theorem crosswalk (S01–S08)

**Source basis:** retrieved primary PDF text for S01–S08; checked 16 December 2026.  
**Purpose:** documentary indexing and lineage only. The entries below do not certify the statements as mathematically true.

## Source lineage at a glance

| Source | Length | Main contribution in this corpus | Relation to target |
|---|---:|---|---|
| S01 (2022) | 7 pp. | Foundational problem/solution spaces; subproblems, reducibility, regularity | First cited foundation in target bibliography |
| S02 (2023) | 7 pp. | Alternative solutions, separability, quotient spaces, overlap, symmetry | Second cited foundation in target bibliography |
| S03 (2024-09) | 6 pp. | Resolution/verification cost and equilibrium | Third cited foundation; supplies the complexity vocabulary used by target |
| S04 (2024-10) | 7 pp. | Topological analogues: compactness, density, boundedness, interior, convexity, amenability | Fourth cited foundation |
| S05 (2024-12) | 5 pp. | Maps, stability, compatibility, mergers, isotopes and isotope bounds | Fifth cited foundation; supplies map/isotope machinery |
| S06 (2024-12) | 13 pp. | Target P vs NP sketch | Reuses S01–S05 and combines their vocabulary |
| S07 (2024-12-17) | 24 pp. | Consolidated Problem Theory | Later integrated presentation before/around the S06 target |
| S08 (PDF dated 2026-06-25) | 33 pp. | Revised consolidated theory and Section 15 P vs NP application | Later version to compare against S06; metadata discrepancy retained |

## S01 — On the Theory of Problems and Their Solution Spaces

The 7-page ScienceOpen PDF identifies the first-stage framework and notes that time complexity is left for a later phase. Its main indexed items are:

- **Definitions 2.1–2.5:** induced problem space; its size/complexity; induced solution space; solution-space index; entropy-like reciprocal-index quantity.
- **Proposition 2.1:** inclusion of the supplied solution in the induced solution space.
- **Theorem 2.6:** self-inclusion of the original problem in its induced problem space.
- **Definition 2.7; Propositions 2.2–2.3:** equivalence of problems and induced subspace/solvability relations.
- **Definition 3.1; Theorem 3.2; Proposition 3.1:** reducible/irreducible problems, existence of a problem without a solution, and an irreducibility consequence under equivalence.
- **Definitions 4.1–4.2; Proposition 4.1; Theorem 4.3:** regularity and maximal/minimal subproblem structure.
- **Definition 5.1; Proposition 5.1:** connected/disconnected problem spaces.
- **Theorem 1.2** is also titled as an existence result for a problem with no solution; the same result is presented again as Theorem 3.2.

## S02 — On the Topology of Problems and Their Solutions

The 7-page ScienceOpen PDF extends S01:

- **Definition 2.1; Proposition 2.2:** alternative solutions and invariance of solution spaces under replacement by an alternative solution.
- **Definition 3.1; Theorem 3.2:** separability of a problem space and the claimed equivalence with separability of the corresponding solution space.
- **Definition 4.1; Proposition 4.2:** quotient problem spaces and a principal/ideal subspace result under regularity and a maximal-subproblem condition.
- **Definition 5.1; Proposition 5.2:** overlapping/non-overlapping spaces and a relation between overlap on the problem and solution sides.
- **Definition 6.1; Propositions 6.2–6.3:** symmetry of problem spaces and corresponding solution-space relations.

## S03 — On the Time Complexity of Problem and Solution Spaces

The 6-page viXra PDF supplies the target's resolution/verification vocabulary:

- **Definitions 2.1–2.3:** resolution complexity (time to generate a solution), verification complexity (time to check it), and equilibrium (equality of the two quantities).
- **Proposition 2.1:** a strict subproblem-cost inequality under finite total resolution and verification complexity.
- **Proposition 2.2:** a descent/transfer statement for equilibrium under regularity and an additional pairwise inequality condition.
- **Theorem 2.5:** polynomial verification-time conclusion from a polynomial-time maximal subproblem plus an equilibrium hypothesis.
- **Proposition 2.3:** aggregation of equilibrium from all proper subproblems to the whole problem.
- **Theorem 2.7:** an irreducible problem has infinite resolution complexity or is not solvable.
- **Theorem 2.8 (extension principle) and Corollary 2.1:** transfer of equilibrium and a polynomial-time consequence under the stated regularity/reducibility and subproblem conditions.
- **Definition 3.1; Proposition 3.1:** resolution/verification complexity of induced spaces as sums and a termwise-equilibrium relation for those totals.

## S04 — Analysis on the Topology of Problem Spaces

The 7-page viXra PDF studies:

- **Section 2, Definition 2.1 and Propositions 2.1–2.3:** compact problem/solution spaces and basic compactness properties.
- **Section 3, Definition 3.1 and Theorem 3.2:** dense spaces and a characterization relating problem-space and solution-space properties.
- **Section 4, Definition 4.1 and Proposition 4.1:** bounded problem and solution spaces.
- **Section 5, Definition 5.1 and Theorem 5.2:** interiors of problem and solution spaces.
- **Section 6, Definition 6.1, Proposition 6.1, and Theorem 6.2:** convex problem spaces and associated results.
- **Section 7, Definition 7.1 and Theorem 7.2:** amenable and totally amenable problem spaces.
- **Section 8, Proposition 8.1:** corresponding boundedness, compactness, and density statements for problem and solution spaces.

## S05 — On Maps Between Problem and Solution Spaces

The 5-page viXra PDF is the source for the target's map/isotope vocabulary:

- **Definitions 2.1–2.3:** continuity, boundedness, and compactness for maps between problem spaces.
- **Theorem 2.4 (Stability theorem):** compactness of the domain is used to claim compactness of the map/image.
- **Definitions 3.1–3.2:** compatibility and merger of problems/solutions.
- **Definitions 3.3–3.5:** isotope on a problem space, isotope-equipped spaces, and isotope of a map (a supremum of isotope ratios on nonzero-isotope domain elements).
- **Proposition 3.1:** finite isotope of a map characterized by a uniform multiplicative isotope bound.
- **Definitions 3.6 and 3.8; Proposition 3.2; Theorem 3.9:** further isotope-space and map properties. Some equation formatting in the extracted PDF text is degraded; those formulae must be checked against the page image when formally reconstructed.

## S06 — A Progress on the P vs NP Problem (target)

The 13-page target's organization and labelled results align the five foundations above:

- **Section 1, Definitions 1.1–1.9; Propositions 1.1–1.3; Theorem 1.6; Theorem 1.11:** problem/solution spaces, complexity/index/entropy, self-inclusion, equivalence, reducibility, and regularity/maximal-subproblem structure.
- **Section 2, Definitions 2.1–2.3:** resolution complexity, verification complexity, and equilibrium.
- **Section 2, Propositions 2.1–2.4; Theorems 2.5, 2.7, 2.8; Corollary 2.1:** subproblem cost, equilibrium transfer, maximal-subproblem polynomial conclusion, aggregation, irreducibility, extension principle, and space-level equality.
- **Section 3:** bounded/compact spaces and a stability-style map result.
- **Section 4:** compatibility, merger, isotope spaces, and bounded isotope maps; **Proposition 4.1** gives the uniform-constant characterization of finite isotope-map norm.
- **Section 5.1:** P vs NP proof sketch on page 12. It starts with an arbitrary NP problem and a polynomial verifier, defines totals over induced spaces, infers polynomial verification for each space element and finite indices/cardinalities, posits a surjective map from a P-associated space onto the NP-associated space, infers boundedness and a finite isotope bound, then transfers a polynomial isotope bound through a preimage to conclude the chosen NP problem lies in P.

The exact formulas and quantifiers in the 13-page target remain authoritative; the summary above is a navigation aid, not a substitute for the original PDF.

## S07 — Problem Theory (2024 consolidated predecessor)

The 24-page PDF consolidates the earlier development into sections on: problems and solution spaces; reducible/irreducible problems; regular/irregular problems and maximal/minimal subproblems; connected/disconnected spaces; alternative solutions; separable/inseparable spaces; quotient spaces; overlapping/non-overlapping spaces; symmetric spaces; time complexity; topology; maps; and isotopes. The numbering is shifted relative to the individual papers (for example, the time-complexity material is Section 12, maps Section 15, and isotopes Section 16). Do not cite a theorem by number without naming its source version.

## S08 — Problem Theory and Application to the P vs NP Problem (2026 revised consolidated PDF)

The retrieved 33-page PDF has a reorganized contents list: Sections 2–10 cover the foundational and relational space constructions; Section 11 time complexity; Section 12 topology; Section 13 maps; Section 14 isotopes; **Section 15 P vs NP application**; and Section 16 conclusion. The time-complexity statement numbering includes Theorem 11.10 and extension results; the map section contains Theorem 13.4 labelled the Stability theorem; the isotope section contains Definitions 14.4–14.10 and Theorem 14.11. Its Section 15 presents a later consolidated P vs NP sketch and must be compared line-by-line with S06 before any later statement is treated as a correction or clarification.

**Metadata note:** The PDF itself states 25 June 2026 and contains 33 pages. The related Academia record for DOI 10.13140/RG.2.2.35010.34244 lists 10 April 2026 and 34 pages. Both observations are preserved in the manifest; the mismatch is not resolved in Phase 0.

## Target bibliography closure

The S06 bibliography names five works, all represented in this corpus: S02, S01, S03, S04, and S05. S07 and S08 are later comparison sources, not references in the S06 bibliography. The broader reference lists in S07/S08 include additional background literature; they are not silently treated as necessary foundations for the S06 proof sketch.

## Crosswalk status and limits

This is an exhaustive **source and labelled-statement navigation register** for the eight identified documents, not a line-by-line verification of every proof. The extraction preserves theorem/definition numbering where readable. The PDF text parsers can corrupt mathematical symbols, subscripts, sums, and layout; formula-level formalization must re-check page images. Mathematical correctness, consistency of definitions, and validity of the P vs NP inference chain are reserved for Phases 1–6.