# Paper-A

**Title:** A Formal and Computational Audit of the Foundational Semantics and Structural Claims in a Proposed P versus NP Argument

Paper-A consolidates Phases 0–2 of the App-netizen-arch/P-vs-NP- research project.

## Status

- Draft: 0.1 (20 December 2026)
- Scope: source recovery/provenance, formal semantic reconstruction, and foundational structural claims.
- Review status: working-paper draft for independent review; a further second audit of Phases 0–2 is still required.
- Mathematical status: no proof of P = NP or P != NP is claimed.
- Phase 2 status: complete for its declared abstract-semantic scope on a separate open PR (#6); it is not yet merged into main.

## Files

- `main.tex` — complete LaTeX manuscript source.
- `README.md` — this file.

The PDF is built by GitHub Actions from `main.tex` and uploaded as the `Paper-A-PDF` workflow artifact.

## Build locally

Requires a TeX Live installation with `pdflatex` and the packages used in `main.tex`.

```bash
pdflatex -interaction=nonstopmode -halt-on-error main.tex
pdflatex -interaction=nonstopmode -halt-on-error main.tex
```

## Reproducibility references

The manuscript identifies the exact Phase 2 implementation revision, the verification-record checkpoints, and the relevant GitHub Actions runs. Do not treat the manuscript branch as the Phase 2 implementation branch, and do not cite Phase 2 as already merged into `main`.
