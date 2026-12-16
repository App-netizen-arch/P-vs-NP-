# Python verification track

Python is used for reproducible structural checks, finite-model exploration, and counterexample searches. It is not used as a substitute for a mathematical proof of an unrestricted statement or a polynomial-time bound.

## Phase 0

Run from the repository root:

~~~bash
python python/validate_source_manifest.py
python -m unittest discover -s python/tests -v
~~~

The manifest validator is offline. It checks the exact S01–S08 source set, required metadata, unique IDs, ISO dates, absolute HTTP(S) source URLs, and positive page counts. It does not fetch URLs, authenticate PDFs, or validate the mathematics of the sources.

The same commands are run in .github/workflows/verify.yml. Every later mathematical phase must add a corresponding python/phaseN/ test/experiment suite and document its limits.