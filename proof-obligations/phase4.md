# Phase 4 — NP verifier bridge proof obligations

**Status: initial abstract verifier-bridge scope and exact binary-candidate counting theorem implemented and CI-validated. Phase 4 remains in progress.** This ledger separates what has been formally proved conditionally from what remains absent from the source or outside the current formal machine model.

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
| P4-06 | Bound the number of certificates/induced solution pairs by a polynomial. | Not established for the source-induced set. Isabelle proves that the set of all binary strings of length ≤ `n` has cardinality `2^(n+1)-1`; Python checks the same identity for n = 0,…,11. This exact candidate-space result is a warning about cardinality, not a bound on the source-induced index set. |
| P4-07 | Independently formalize equivalence between verifier characterization and nondeterministic polynomial-time Turing machines. | Deferred. The standard equivalence is referenced; this repository does not yet encode Turing-machine traces. |
| P4-08 | Derive a P = NP conclusion from the Phase 4 bridge. | Not established; no such result is claimed. |

## Current validation checkpoint

- Implementation commit: `b8b73535e440304b8fbce8e8d6481ded7507408e`.
- Phase 3 base: `427924f0cae4229a260f3bc672381774bf082f26`.
- Python compilation and source-manifest validation passed; the full repository suite reported **88/88 passed**.
- Isabelle2026 `P_vs_NP_Phase3` and `P_vs_NP_Scaffold` both passed, including the new `binary_candidate_count_exact` theorem.
- Push workflow #631: https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/51903135596.
- Pull-request workflow #632: https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/51903138793.

Both workflows completed successfully on the exact implementation commit. P4-06 and P4-07 remain open as described above; Phase 4 is not complete.

## Required interpretation boundary

NP membership supplies a short, efficiently verifiable witness for each yes-instance. It does not, without further assumptions, supply:

- a polynomial bound for every abstract solution in \(S_p(q)\);
- a verifier/runtime correspondence for every induced pair \((u,k)\);
- a polynomial bound on the cardinality of the set being summed;
- a polynomial bound on a sum over all possible certificates.

A finite aggregate, a bounded aggregate, and a polynomially bounded aggregate are distinct claims.
