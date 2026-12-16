# Phase 0 report — source recovery and provenance baseline

**Date:** 16 December 2026  
**Status:** COMPLETE — source recovery, source-level crosswalk, Python checks, and Isabelle build passed  
**Project:** App-netizen-arch/P-vs-NP-

## 1. Scope

Phase 0 establishes the documentary and computational baseline for reconstructing Theophilus Agama's *A Progress on the P vs NP Problem*. It is not a mathematical audit of the claimed equality P = NP.

## 2. Completed source work

Eight sources, S01–S08, are recorded in sources/source-manifest.json. Their primary PDF texts have been retrieved and parsed, and their page counts are 7, 7, 6, 7, 5, 13, 24, and 33 pages respectively. The five cited works in the S06 bibliography are all present as S01–S05. A labelled definition/theorem index and source lineage are committed in docs/phase-0/definition-theorem-crosswalk.md.

The target attachment pvsnp.pdf is 13 pages and bibliographically matches the S06 archive copy. The title-page date is 19 December 2024; the viXra submission date is 20 December 2024. A byte-for-byte identity claim is not made.

S01 and S02 have publisher metadata and CC BY 4.0 license records. For the remaining viXra PDFs, redistribution permission was not established; the repository retains canonical source URLs and metadata rather than copying those files.

## 3. Version comparison

S07 is the 24-page 17 December 2024 consolidated predecessor. S08 is the 33-page v2 PDF that states 25 June 2026 and includes Section 15 on P vs NP. The associated Academia DOI record lists 10 April 2026 and 34 pages. This discrepancy is explicitly retained, not silently resolved. The target/S08 proof-sketch lineage is summarized in docs/phase-0/version-comparison-2412.0103.md.

## 4. Verification artifacts

- **Isabelle:** formal/phase0/Phase0_Provenance.thy defines the finite S01–S08 identifier datatype, their ordered inventory, and the page-count function. It proves the inventory length, distinctness, and page-count sequence, then combines those properties in source_inventory_provenance_verified.
- **Python:** python/validate_source_manifest.py validates the JSON structure, dates, IDs, URLs, and page counts. python/tests/test_source_manifest.py contains 10 positive/negative unit tests.
- **CI:** .github/workflows/verify.yml runs the Python validator/tests and builds the Isabelle session using the pinned makarius/isabelle:Isabelle2025-2 container.

The Isabelle theory covers bookkeeping only. It does not formalize a complexity-theoretic result. Python checks are structural tests, not proof of source accuracy or mathematical truth.

## 5. Execution record

GitHub Actions run [#49749373483](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/49749373483), triggered from commit d51fa6595543a36530fd993e78797b1b0fa8b5ee, completed successfully on 16 December 2026.

| Job | Result | Verified steps |
|---|---|---|
| Python source-register validation | PASS | Manifest validator and all 10 unit tests |
| Isabelle/HOL Phase 0 build | PASS | Isabelle version Isabelle2025-2; isabelle build -D formal Problem_Space_Reconstruction |

The local execution container did not have an Isabelle executable. The successful pinned GitHub Actions build is therefore the recorded Isabelle execution result. The exact workflow run and job logs are linked above.

## 6. Open limitations carried forward

1. No checksums or binary archive of all source PDFs are committed; this avoids assuming redistribution rights for S03–S08.
2. S06 attachment/archive matching is bibliographic and page-sequence based, not byte-level.
3. S08's Academia/viXra date and page-count discrepancy remains unresolved.
4. The crosswalk indexes labelled statements, but formula-level verification and proof correctness are deferred to Phases 1–6.
5. Phase 0 has not assessed whether the abstract definitions are coherent or whether any proposition/theorem in the sources is valid.

## 7. Decision

**Phase 0 is complete.** Source recovery, metadata normalization, target-reference closure, source-level crosswalk, version comparison, roadmap, Python verification, and Isabelle provenance formalization/build are complete. Phase 1 may begin with a formal reconstruction of the problem and solution objects. No P-versus-NP theorem has been proved or assumed by completing Phase 0.