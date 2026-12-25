# Phase 4 — NP verifier bridge proof obligations

**Status: implementation in progress.** These obligations distinguish the conventional verifier theorem from the additional hypotheses needed to connect it to the source manuscript.

## Sources

- Primary: Theophilus Agama, *A Progress on the P vs NP Problem*, viXra:2412.0121 v1, §5.1, printed p. 12. The source PDF is recorded in sources/source-manifest.json.
- Standard verifier characterization: Harvard CS125, Fall 2016, Lecture 13, §13.1 and “A useful characterization of NP,” pp. 13-1 to 13-5: https://people.seas.harvard.edu/~cs125/fall16/lec13.pdf.

## Formal objects

- Input instances and certificates are finite strings (input_instance and certificate).
- A verifier is a deterministic relation verifies x w.
- Its runtime is a separate function runtime x w : nat.
- Certificate length and verifier runtime are bounded by explicit natural polynomials c * (n + 1)^d.
- The source problem/solution types remain distinct from encoded instances/certificates.

## Obligation ledger

| ID | Obligation | Status |
|---|---|---|
| P4-01 | Formalize soundness, completeness, polynomial certificate length, and polynomial verifier runtime. | Implemented in formal/phase4/Verifier_Model.thy; Isabelle validation pending. |
| P4-02 | Prove yes-instance iff existence of a polynomially bounded accepted certificate. | Locale theorem implemented; Isabelle validation pending. |
| P4-03 | Bridge abstract solves to encoded verifier acceptance in both directions. | Conditional locale theorem implemented; premises are additional representation assumptions. |
| P4-04 | Bound accepted source-encoded certificate runtime and connect pair verification cost to verifier steps. | Conditional theorem implemented; cost-identification premise is additional. |
| P4-05 | Determine whether individual polynomial verifier cost implies polynomial aggregate cost over an induced solution space. | Not established. Isabelle finite-set lemma gives aggregate <= cardinality × per-certificate bound. |
| P4-06 | Bound the number of certificates/induced solution pairs by a polynomial. | Not established. Binary candidate certificates of length <= n already number 2^(n+1)-1. |
| P4-07 | Independently formalize equivalence between verifier characterization and nondeterministic polynomial-time Turing machines. | Deferred. Standard equivalence is referenced; this repository does not yet encode Turing-machine traces. |
| P4-08 | Derive a P = NP conclusion from the Phase 4 bridge. | Not established; later phases and additional source obligations remain. |

## Required interpretation boundary

NP membership supplies a short, efficiently verifiable witness for each yes-instance. It does not, without further assumptions, supply:

- a polynomial bound for every abstract solution in S_p(q);
- a verifier/runtime correspondence for every induced pair (u,k);
- a polynomial bound on the cardinality of the set being summed;
- a polynomial bound on a sum over all possible certificates.

A finite aggregate and a polynomially bounded aggregate are different conclusions.
