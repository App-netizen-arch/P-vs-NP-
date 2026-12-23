# Paper-A

**Title:** A Formal and Computational Audit of the Foundational Semantics and Structural Claims in a Proposed P versus NP Argument

Paper-A consolidates Phases 0–2 of the App-netizen-arch/P-vs-NP- research project. Draft 0.2 adds a version-pinned source-code supplement and automated source-integrity check.

## Status

- Draft: 0.2 (23 December 2026).
- Scope: source recovery/provenance, formal semantic reconstruction, and foundational structural claims (Phases 0–2 only).
- Review status: working-paper draft; further independent mathematical review is still required.
- Mathematical status: no proof of P = NP or P != NP is claimed.
- Phase 2: complete for its declared abstract-semantic scope and merged into `main` through PR #6 on 20 December 2026.
- Code baseline: `6638b6c7586636cd2d659afaccb7efe4021071a4`.

## Files

- `main.tex` — complete LaTeX manuscript source.
- `code-manifest.json` — exact Git blob SHA-1 pins for the principal Phase 0–2 Isabelle theories, Python models, tests, and source manifest.
- `build_code_supplement.py` — verifies the pinned source files and builds the companion ZIP.
- `CODE_SUPPLEMENT_README.md` — instructions included in the ZIP.
- `README.md` — this file.

## Build the PDF

Requires TeX Live with `pdflatex` and the packages used in `main.tex`.

```bash
cd papers/Paper-A
pdflatex -interaction=nonstopmode -halt-on-error main.tex
pdflatex -interaction=nonstopmode -halt-on-error main.tex
```

## Verify and package the code

Run from the repository root:

```bash
python papers/Paper-A/build_code_supplement.py
```

The builder verifies the exact Git blob SHA-1 of every file in `code-manifest.json` before creating `papers/Paper-A/Paper-A-Code-Supplement.zip`. The archive contains the selected Phase 0–2 sources, manifest, and reproduction instructions. For a complete run of the Python tests and Isabelle session, clone the entire repository and check out the code baseline above.

GitHub Actions builds both deliverables:
- `Paper-A-PDF`
- `Paper-A-Code-Supplement`

## Research boundary

Paper-A is limited to Phases 0–2. The Isabelle files for Phases 3–6 are placeholders and are not evidence of completed work. Those phases require their own source reconstruction, formal proofs, Python checks, proof-obligation ledgers, reports, and CI validation before their results can be incorporated into a later manuscript revision.
