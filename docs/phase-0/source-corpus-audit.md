# Phase 0 Source Corpus Audit

## 1. Corpus selection

The target is the 13-page manuscript *A Progress on the P vs NP Problem* by Theophilus Agama, dated 19 December 2024 in the manuscript. The matching archive record is viXra:2412.0121 v1, submitted 20 December 2024. The exact repository artifact is `docs/papers/pvsnp.pdf`, Git blob SHA `34f5175925567035d2ab0930e9c6ce47773f8b2e`, size 258,073 bytes.

The five works in the target's bibliography are included as supporting context because the target explicitly cites them as the development of its problem-theory framework. Their inclusion does not mean their statements have been checked.

## 2. Source identity and version audit

The repository PDF and public viXra v1 PDF both yield 13 pages and matching extracted text. The public viXra record lists only v1. No v2 of viXra:2412.0121 was found at retrieval time.

A nearby identifier must be kept separate: viXra:2412.0103 is *Problem Theory*, a different 33-page work with v1 and v2 history. It is not the target manuscript. The old scaffold filename `version-comparison-2412.0103.md` was therefore a provenance error and has been replaced by the correctly named `version-comparison-2412.0121.md`.

## 3. Source reliability and publication status

- viXra is a preprint repository, not a journal.
- The viXra record explicitly cautions that papers hosted there may not have been verified by peer review.
- No peer-reviewed journal publication, DOI, or external mathematical validation for the target was identified in the retrieved record.
- The paper's own abstract states (P=NP). This is a claim to audit, not a result accepted by this project.

## 4. Scope of recovered source material

The extracted source includes:
- problem spaces and solution spaces (Definitions 1.1–1.5);
- induced-space membership, equivalence, reducibility, regularity, maximal/minimal subproblems (Theorem 1.6, Definitions 1.7–1.10, Propositions 1.2–1.4, Theorem 1.11);
- resolution and verification time, equilibrium, and infinite sums (Definitions 2.1–2.3, Propositions 2.1–2.4, Theorems 2.5, 2.7, 2.8, Corollary 2.1, Definition 2.10);
- boundedness, compactness, maps (Definitions 3.1–3.3, Proposition 3.1, Theorem 3.4);
- compatibility, mergers, isotopes, and bounded isotope maps (Definitions 4.1–4.6, Propositions 4.1–4.2);
- the final P-vs-NP sketch in Section 5.1.

The exact source wording, notation, quantifiers and inference order are reserved for later mathematical phases. Phase 0 records locators only; it does not reinterpret or repair the arguments.

## 5. Known source limitations

1. The extracted PDF text contains OCR/layout artifacts, especially for subscripts, inequalities, sums, and fractions. Any mathematical audit must compare formulae against the rendered PDF pages, not rely solely on flattened text.
2. The source's bibliography uses inconsistent publication venues and incomplete metadata for some items. Stable DOI or archive locators were recovered where available; the remaining bibliographic descriptions are retained as source citations, not silently normalized.
3. The target's final argument uses an abstract problem-space framework and introduces a surjective map from a problem indexed by (xin P) to the target problem (pin NP). Whether this construction is well-defined, whether its assumptions are justified, and whether the complexity transfer is valid are Phase 1–6 questions, not Phase 0 conclusions.
4. The archive's v1 record is not evidence of peer review or correctness.
5. The extracted-text match is not a cryptographic byte-for-byte comparison between the two PDF downloads.

## 6. Audit verdict

**Source recovery: satisfactory for Phase 0 documentation.** The target is identified, the near-collision with viXra:2412.0103 is resolved, the repository artifact is pinned by Git blob SHA, the public v1 record is identified, the five cited background works are cross-referenced, and the source's version/publication limitations are recorded.

**Mathematical verdict: not assessed in Phase 0.** No P-vs-NP conclusion is proved, refuted, or accepted by this audit.
