# Python verification track

Python is used for reproducible structural checks, finite-model exploration and counterexample searches. It is not a substitute for a mathematical proof of an unrestricted statement or a polynomial-time bound.

## Phase 0

Run from the repository root:

~~~bash
python python/validate_source_manifest.py
python -m unittest discover -s python/tests -v
python python/generate_phase0_theory.py --check
~~~

The offline manifest validator checks the top-level schema, exact S01–S08 order, unique IDs, strict document dates, selected-version titles/authors/types/locators/identifiers/dates/page-count baselines, URL syntax and the related-record schema. The generator produces the Isabelle finite inventory from the JSON; --check verifies that the committed theory is up to date.

Neither script fetches URLs, authenticates PDFs, checks binary identity or validates the mathematics. The expected metadata and page counts are a reviewed documentary baseline. When the project selects a different source version, update the manifest, baseline constants, tests and source notes together.

Every later mathematical phase must add a corresponding python/phaseN test/experiment suite and document its limits.
