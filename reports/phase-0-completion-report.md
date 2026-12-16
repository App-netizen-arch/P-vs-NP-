# Phase 0 report — source recovery and reviewed manifest baseline

**Date:** 16 December 2026  
**Status:** Documentary source corpus complete; manifest/generator corrections independently tested locally; GitHub CI re-run required for final closeout.  
**Project:** App-netizen-arch/P-vs-NP-

## 1. Scope

Phase 0 establishes the documentary and computational baseline for reconstructing Theophilus Agama's A Progress on the P vs NP Problem. It is not a mathematical audit of the claimed equality P = NP.

## 2. Source audit findings and corrections

The selected corpus contains eight primary PDF records with page counts 7, 7, 6, 7, 5, 13, 24 and 33. The five sources cited in S06 are represented by S01–S05. The audit corrected or clarified four documentary issues:

1. **S02 version distinction:** the manifest's selected version is the 7-page ScienceOpen DOI PDF. A separate viXra:2303.0051v1 copy is 6 pages and was submitted on 8 March 2023. These are no longer conflated.
2. **S07 chronology:** S07 is dated 17 December 2024 and S06 is dated 19 December 2024. S07 is a consolidated predecessor, not a later version.
3. **S08 related-record distinction:** the selected S08 PDF is the 33-page viXra v2 file dated 25 June 2026. The 34-page Academia DOI entry dated 10 April 2026 is stored separately as a related record; file/version identity is not established.
4. **Crosswalk omissions and terminology:** the selected index now records S01's final Conjectures 6.1–6.2; S02's omitted opening section (Definitions 1.1–1.3, Conjectures 1.4–1.5, Proposition 1.6); S05's Remark 3.7; S06's omitted Definition 1.10, Proposition 1.4 and Definition 2.10; and selected S08 isotope propositions and final conjectures. It also flags the S04 Theorem 3.2 problem-space/solution-space wording mismatch. The proof-sketch summary retains S06's problem/solution wording rather than identifying those objects prematurely as language/input and certificate.

The supplied S06 attachment is recorded as bibliographically and page-sequence matched with the viXra archive PDF. No byte-for-byte identity or checksum claim is made.

## 3. Formal/Python audit findings and corrections

The prior Isabelle theory duplicated the source IDs and page counts as hand-written constants. Although its build passed, it did not establish a link to the JSON manifest; its theorem name source_inventory_provenance_verified overstated what it proved. That has been replaced with a deterministic manifest-to-Isabelle generator and the narrower theorem source_manifest_export_consistent. CI checks that the committed theory matches the generator output before the Isabelle session is built.

The prior Python validator did not validate top-level schema fields, strict YYYY-MM-DD syntax, canonical ordering, the reviewed title/author/type/locator/identifier/date/page-count baseline, malformed URL hosts/ports, or the shape and identity of related-record metadata. These checks have been added.

## 4. Local test record

Independent local execution in the audit workspace:

| Check | Result |
|---|---|
| python python/validate_source_manifest.py | PASS |
| python -m unittest discover -s python/tests -v | PASS — 29 tests |
| python python/generate_phase0_theory.py --check | PASS |

The 29 tests include current-manifest acceptance; malformed roots/records; missing, duplicate, unexpected and misordered IDs; top-level schema/project/date errors; strict dates; URL scheme/host/port/userinfo validation; positive and boolean page counts; reviewed date/page-count mismatches; submission date checks; related-record validation; reviewed title/URL/PDF URL/identifier checks; and exact generator-output comparison.

The local environment did not have Isabelle installed. The regenerated theory has not been claimed to compile locally. GitHub Actions must build it using the Isabelle2025-2 container before this corrected Phase 0 closeout is declared CI-verified.

## 5. Verification boundary

The validator is offline. The Isabelle theorem proves the generated finite inventory's internal properties. The Python generator/CI check connects that theorem's source code to the current JSON manifest. Neither system authenticates external documents, proves the PDF binaries are unchanged, resolves the S08 hosted-record relationship, or verifies mathematical statements. Source indexes remain navigation aids; exact formula-level comparisons are deferred to Phases 1–6.

## 6. Decision

The defects found in the earlier Phase 0 implementation and documentation have been addressed in this correction set. The phase should remain marked CI re-verification pending until GitHub Actions passes on the correction commit. Upon a successful Python and Isabelle build, Phase 0 is complete as a documentary corpus and reviewed manifest baseline—not as a mathematical validation of the P vs NP argument.
