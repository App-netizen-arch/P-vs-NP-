# Paper-A source-code supplement

This archive accompanies Paper-A draft 0.2 and covers only Phases 0–2.

## Integrity and scope

The file list is pinned in `code-manifest.json` to implementation commit `6638b6c7586636cd2d659afaccb7efe4021071a4`. Each `git_blob_sha1` is the SHA-1 object identifier of the exact Git blob. The package builder checks each listed file before including it.

The archive contains selected Isabelle/HOL theories, the Phase 0 source manifest and validator, Python finite models, and the associated Phase 1–2 tests. It is an archival supplement, not a self-contained checkout: full imports, dependencies, and the complete repository test suite should be run from the full repository at the pinned revision.

## Full reproduction

```bash
git clone https://github.com/App-netizen-arch/P-vs-NP-.git
cd P-vs-NP-
git checkout 6638b6c7586636cd2d659afaccb7efe4021071a4
python -m compileall -q python
python python/validate_source_manifest.py sources/source-manifest.json
python -m unittest discover -s python/tests -v
isabelle build -D formal P_vs_NP_Scaffold
```

## Limits

Passing Isabelle establishes acceptance of the encoded theory in the declared session. Python tests check the implemented finite models and regressions. Neither the formal build nor finite tests establish that every informal interpretation of the target paper has been captured, and they do not prove or disprove P versus NP.
