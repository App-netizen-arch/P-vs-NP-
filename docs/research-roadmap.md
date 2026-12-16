# Research roadmap — reconstructing the problem-space P vs NP argument

**Repository:** App-netizen-arch/P-vs-NP-  
**Target:** Theophilus Agama, *A Progress on the P vs NP Problem* (S06)  
**Roadmap version:** 1.0  
**Baseline date:** 16 December 2026

## Purpose and governing rules

The project will reconstruct the argument in S06, using S01–S05 as its five cited foundations. S07 (17 December 2024) is a consolidated predecessor that predates the S06 target's 19 December 2024 date. S08 is a later consolidated PDF whose selected viXra v2 file is dated 25 June 2026; its separate Academia record has different date/page metadata and is not assumed to be the same file or version. The task is an independent mathematical investigation, not an assumption that the claimed conclusion is correct. The result may be a proof, a conditional theorem, a counterexample to an intermediate statement, or a documented failure to derive the conclusion.

The original terminology and inference sequence will be recorded before any repair is considered. A proposed repair must be put in a separately named branch or theory and must state exactly which hypotheses or definitions were added or changed. No claim is promoted to a theorem merely because it appears in a source manuscript.

**Verification rule:** Every mathematical phase must contain (1) an Isabelle/HOL formalization and a successful session build, and (2) reproducible Python tests or experiments. Isabelle establishes only the propositions actually encoded. Python can expose counterexamples and test finite instances; it cannot prove an unrestricted asymptotic statement by sampling.

## Phase sequence

### Phase 0 — Source recovery, provenance, and version control

**Goal:** Freeze the documentary basis for the reconstruction.

**Work:** Identify S01–S08; retrieve and parse the selected primary PDF texts; record stable locators, document/record dates, identifiers, page counts and license/access information; index selected definitions and labelled results without calling the index exhaustive; map the target bibliography to S01–S05; distinguish the S02 and S08 hosted records; compare S06 with S07 and S08; provide an Isabelle provenance theory and Python manifest validator.

**Artifacts:** sources/source-manifest.json, docs/phase-0/*, formal/phase0/Phase0_Provenance.thy, python/validate_source_manifest.py, unit tests, CI workflow, and a phase report.

**Exit criteria:** The eight selected records validate against the reviewed metadata baseline; known version and access limitations are documented; the five target references are located; selected source-navigation and version-comparison notes are committed; the Isabelle theory is a current generated export of the manifest; Python tests and the pinned Isabelle session build pass. Phase 0 does not authenticate external files or audit mathematical correctness. Any unresolved metadata discrepancy is explicitly retained rather than silently reconciled.

### Phase 1 — Formal semantic model of problems and solutions

**Goal:** Give precise mathematical objects to the core vocabulary before importing any theorem.

**Work:** Decide and document whether “problem”, “solution”, “subproblem”, “solves”, and “induced problem/solution space” are primitives or constructions. Provide typed definitions and explicit assumptions. Distinguish a decision language and an individual input from an abstract problem and a certificate. State the universe over which all spaces range.

**Isabelle track:** Define candidate datatypes/relations and prove only definitional consequences. Keep alternative semantics in separate theories until justified.

**Python track:** Build small finite relational models; enumerate subproblem and solve relations; check candidate definitions for consistency and identify ambiguous or contradictory interpretations.

**Exit criteria:** Every primitive has a type, domain, and interpretation; at least one nontrivial model exists; no hidden identification of an abstract “problem” with a language or input remains.

### Phase 2 — Audit foundational structural claims (S01–S02)

**Goal:** Reconstruct the problem-space, solution-space, equivalence, reducibility, regularity, alternative-solution, separability, quotient, overlap, and symmetry results.

**Isabelle track:** Formalize each source statement with its exact hypotheses; prove it or record the precise unprovable obligation. Do not use a paper's conclusion as an axiom.

**Python track:** Exhaustively enumerate small finite structures and test the implications under the recorded definitions. Search for countermodels when an implication is not derivable.

**Exit criteria:** A statement-by-statement result ledger labels each item proved, refuted, ambiguous, or dependent on an extra assumption. Any altered formulation is separately identified.

### Phase 3 — Audit resolution and verification complexity (S03 and S06 Section 2)

**Goal:** Reconstruct the complexity quantities, sums over subproblems, equilibrium, regularity conditions, maximal-subproblem transfer, and extension principles.

**Isabelle track:** Define costs with explicit codomains (for example, naturals or extended naturals), define finite versus infinite sums precisely, and state whether sums range over finite, countable, or otherwise indexed collections. Formalize the exact hypotheses of each proposition and theorem.

**Python track:** Test finite sums with zero and positive terms, empty and infinite index approximations, nonuniform families, and alternative decompositions. Include regression cases for every counterexample found.

**Exit criteria:** All uses of additivity, strict inequality, convergence, and polynomial bounds have explicit hypotheses. A finite numerical experiment is never used as proof of a universal complexity bound.

### Phase 4 — Connect the framework to standard NP verification

**Goal:** Make the bridge from an arbitrary NP language to the paper's abstract spaces fully explicit.

**Work:** Fix an encoding and a standard verifier relation V(x,w); specify certificate length, runtime as a function of input length, completeness/soundness, and the polynomial bound. Distinguish “a verifier exists for each language” from a single uniform procedure over an entire induced space. State exactly what maps a language/input/certificate to an element of each abstract space.

**Isabelle track:** Formalize a verifier relation and conditional polynomial-time contracts. Prove only consequences justified by the encoded uniformity and size assumptions.

**Python track:** Use small encoded languages and verifiers to test certificate relations, input-size versus certificate-size dependence, and nonuniform families. These are diagnostics, not a complexity-theoretic proof.

**Exit criteria:** Every transition from the standard definition of NP to a claim about all members of a problem or solution space is either proved from explicit assumptions or listed as an open obligation.

### Phase 5 — Audit topology, maps, compactness, and isotopes (S04–S05)

**Goal:** Determine whether the topological and isotope machinery is well-defined and whether the mapping results support the uses made of them in the P vs NP sketch.

**Isabelle track:** Formalize the actual definitions of boundedness, compactness, continuity, compatibility, merger, isotope, and isotope norm. Encode the domain/codomain and quantified conditions without replacing them by textbook definitions unless the source says so.

**Python track:** Construct finite and countably generated examples; test image/preimage claims, compactness transfer, boundedness, suprema/ratios, zero denominators, empty domains, and failure of uniform constants.

**Exit criteria:** Each map theorem has explicit assumptions on the map and spaces. “Finite set”, “finite cardinality”, “bounded”, “compact”, and “finite isotope” are not interchanged without proof.

### Phase 6 — Reconstruct the S06/S08 P vs NP inference chain

**Goal:** Encode the target proof sketch line by line, preserving its original statement and dependencies.

**Work:** Split the argument into numbered inference steps. For each step record its source definition/theorem, quantifiers, assumptions, and dependencies. Test the steps that infer polynomial verification for every space element, finite solution-space index, finite problem-space size, existence of a surjective map from a P-associated space, map boundedness, finite isotope norm, and transfer of a polynomial bound through a preimage.

**Isabelle track:** Build a dependency graph of lemmas. Prove each valid implication. Keep unproved assumptions visible; do not hide a gap behind sorry, axiomatization, or an imported theorem asserted without proof.

**Python track:** Search for finite countermodels to purely set-theoretic and map-theoretic implications; test cost aggregation and uniform-bound transfer. Label every experiment with the exact formal statement it probes.

**Exit criteria:** The complete argument is classified as proved, conditionally proved, refuted by a counterexample, or not established. A conclusion P = NP is recorded only if a formal proof from accepted definitions and assumptions exists and has been independently reviewed.

### Phase 7 — Independent reproduction and final report

**Goal:** Make the final result auditable by another researcher.

**Work:** Rebuild the project from a clean checkout; run all Python tests and Isabelle sessions; review assumptions and theorem dependencies; check that the formalization matches the prose; prepare a negative-results and limitations section; invite external scrutiny where feasible.

**Exit criteria:** A tagged reproducibility snapshot, full run logs, exact tool versions, a theorem ledger, a counterexample ledger, and a final report that states what is and is not established.

## Standard deliverables for every mathematical phase

Each phase must add:

1. formal/phaseN/ Isabelle theories, with no unproved placeholders in any theorem reported as proved.
2. python/phaseN/ executable tests or experiments and a documented command to run them.
3. proof-obligations/phaseN.md listing theorem statements, dependencies, assumptions, and status.
4. reports/phaseN-report.md recording methods, results, failures, and limitations.
5. CI checks for the Python suite and Isabelle session build.

A phase is not complete merely because the files exist. Completion requires the stated tests/builds to run and the report to preserve their actual outcomes.

## Decision policy

- **Proved:** a complete machine-checked derivation from the declared foundations and proved lemmas.
- **Conditionally proved:** the result follows only after explicit additional assumptions; list them verbatim.
- **Refuted:** a verified counterexample falsifies the statement as written.
- **Not established:** neither proof nor counterexample has been completed, or the statement is underspecified.
- **Source mismatch:** the formalized statement cannot be reliably aligned with the source text; do not report it as a proof or refutation of the source claim.

The project does not guarantee a positive result. A rigorous negative finding is a successful research outcome if it identifies exactly where an inference fails and is reproducible.