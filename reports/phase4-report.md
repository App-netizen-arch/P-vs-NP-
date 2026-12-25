# Phase 4 — Initial verifier-bridge report

**Status: implementation and verification in progress.** This report records the first source audit and formal/Python models. It is not a Phase 4 completion claim.

## Scope and source review

The primary target is *A Progress on the P vs NP Problem*, viXra:2412.0121 v1, Section 5.1, printed p. 12. The source argues from an NP instance and its polynomial-time verifier to polynomial verification cost for every pair in its induced problem/solution spaces, then infers finiteness of the solution-space index and proceeds to a bounded-map argument.

The standard verifier characterization is taken as the conventional definition/theorem described in Harvard CS125, Fall 2016, Lecture 13, pp. 13-1 to 13-5. The source manuscript's abstract notion of a solution is not automatically a finite-string certificate.

## Formal model

The Isabelle development separates:
- soundness (accepted certificates imply language membership);
- completeness (yes-instances have an accepted certificate);
- polynomial certificate length;
- polynomial verifier runtime measured against encoded input length;
- a conditional bridge from source solutions to encoded certificates;
- an explicit assumption identifying the source's abstract verification cost with verifier steps.

The source bridge proves the bounded-certificate characterization and runtime bounds only under those additional assumptions. They are not consequences of the abstract solves relation alone.

## Aggregate-cost finding

For a finite certificate family W with each verifier cost at most B, the formal aggregate bound is sum(cost,w in W) <= card(W)*B. Therefore a polynomial per-certificate bound does not alone imply a polynomial aggregate bound. The Python model counts all binary certificates of length at most n as 2^(n+1)-1 and demonstrates the cardinality multiplier exactly.

This is a missing-hypothesis finding, not an asymptotic separation theorem. The repository has not yet formalized a Turing machine or re-proved the standard verifier/NP equivalence.

## Artifacts

- formal/phase4/Certificate_Bounds.thy
- formal/phase4/Verifier_Model.thy
- formal/phase4/NP_Bridge.thy
- python/phase4/verifier_models.py
- python/tests/test_phase4_verifier.py
- docs/phase-4/np-verifier-bridge.md
- proof-obligations/phase4.md

## Validation commands

    python -m compileall -q python
    python -m unittest discover -s python/tests -v
    isabelle build -D formal P_vs_NP_Phase3 P_vs_NP_Scaffold

The Isabelle result, complete test count, CI workflow ID, and final commit will be recorded only after a successful run on the final PR head. No P = NP or P != NP result is claimed.
