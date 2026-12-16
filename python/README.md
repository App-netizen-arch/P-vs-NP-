# Python verification

Run the Phase 0 offline manifest check from the repository root:

    python3 python/validate_source_manifest.py

The script checks only local metadata structure. It does not fetch URLs and cannot establish that source documents are authentic, complete, or mathematically correct.

Every later phase must add reproducible scripts for finite examples and counterexample searches, tests with expected outcomes, a record of Python and dependency versions, and a clear statement of what the computation does and does not establish.
