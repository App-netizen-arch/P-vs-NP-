# Phase 4 — NP verifier bridge proof obligations

**Status: initial abstract verifier-bridge scope implemented and CI-validated. Phase 4 remains in progress.** This ledger separates what has been formally proved conditionally from what remains absent from the source or outside the current formal machine model.

## Sources

- Primary: Theophilus Agama, *A Progress on the P vs NP Problem*, viXra:2412.0121 v1, §5.1, printed p. 12. The source PDF is recorded in sources/source-manifest.json.
- Standard verifier characterization: Harvard CS125, Fall 2016, Lecture 13, §13.1 and “A useful characterization of NP,” pp. 13-1 to 13-5: https://people.seas.harvard.edu/~cs125/fall16/lec13.pdf.

## Formal objects

- Input instances and certificates are finite strings (\`input_instance\` and \`certificate\`).
- \`verifies x w\` is an Isabelle Boolean predicate/function, not an implemented Turing-machine program.
- Runtime is a separate natural-number cost function.
- Certificate length and runtime bounds are explicit polynomials \(c(n+1)^d\).
- Source problem/solution types remain distinct from encoded instances/certificates.

## Obligation ledger

| ID | Obligation | Status |
|---|---|---|
| P4-01 | Formalize soundness, completeness, polynomial certificate length, and polynomial verifier runtime. | Implemented in \`formal/phase4/Verifier_Model.thy\`; Isabelle2026 build passed. The runtime is an explicit cost function, not derived from machine execution. |
| P4-02 | Prove yes-instance iff existence of a polynomially bounded accepted certificate. | Implemented as a locale theorem; Isabelle2026 build passed. |
| P4-03 | Bridge abstract \`solves\` to encoded verifier acceptance in both directions. | Conditional locale theorem proved; encoding and exact-representation premises are additional assumptions. |
| P4-04 | Bound accepted source-encoded certificate runtime and connect pair verification cost to verifier steps. | Conditional theorems proved; certificate-length and cost-identification premises remain explicit. |
| P4-05 | Determine whether individual polynomial verifier cost implies polynomial aggregate cost over an induced solution space. | Refuted as an automatic inference. Isabelle proves a finite sum bound with the factor \`card W\`, and a conditional term bound if the finite aggregate equals a bounded parent cost. |
| P4-06 | Bound the number of certificates/induced solution pairs by a polynomial. | Not established for the source-induced set. Isabelle now proves that all binary strings of length ≤ n number 2^(n+1)-1; this exact candidate-space result is a warning about cardinality, not a bound on the source-induced index set. |
| P4-07 | Independently formalize equivalence between verifier characterization and nondeterministic polynomial-time Turing machines. | Deferred. The standard equivalence is referenced; this repository does not yet encode Turing-machine traces. |
| P4-08 | Derive a P = NP conclusion from the Phase 4 bridge. | Not established; no such result is claimed. |

## Required interpretation boundary

NP membership supplies a short, efficiently verifiable witness for each yes-instance. It does not, without further assumptions, supply:

- a polynomial bound for every abstract solution in \(S_p(q)\);
- a verifier/runtime correspondence for every induced pair \((u,k)\);
- a polynomial bound on the cardinality of the set being summed;
- a polynomial bound on a sum over all possible certificates.

A finite aggregate, a bounded aggregate, and a polynomially bounded aggregate are distinct claims.
