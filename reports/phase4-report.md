# Phase 4 — NP verifier bridge report

**Status: initial abstract verifier-bridge scope implemented and CI-validated; Phase 4 remains in progress.**

## 1. Scope and source review

The primary target is *A Progress on the P vs NP Problem*, viXra:2412.0121 v1, Section 5.1, printed p. 12. The source argues from an NP instance and a polynomial-time-verifiable solution to polynomial verification cost for every pair in induced problem/solution spaces, then infers finiteness of a solution-space index and proceeds to a bounded-map argument.

The conventional verifier characterization says that every yes-instance has at least one polynomially bounded certificate accepted by a deterministic polynomial-time verifier, while no-instance inputs have no accepted certificate. The source manuscript's abstract notion of a solution is not automatically a finite-string certificate.

## 2. Formal model

The Isabelle theories formalize:
- a polynomial majorant \(c(n+1)^d\);
- verifier soundness and completeness;
- polynomial certificate length and a polynomial runtime cost function;
- the bounded-certificate characterization within a verifier locale;
- a conditional bridge from abstract source solutions to encoded certificates;
- an explicit assumption identifying source verification cost with verifier steps;
- finite aggregate-cost inequalities, including the cardinality factor and the conditional bound from a finite aggregate identity to each member.

The verifier predicate is a HOL function on finite strings. Runtime is a separate natural-number function. The current development does not implement a Turing machine or prove that an arbitrary predicate/cost pair is computable within its declared bound. Thus the formalized result is an abstract verifier specification plus conditional representation bridge, not an independent machine-level proof of the standard verifier/NP equivalence.

## 3. Source bridge conditions

The source bridge is intentionally conditional. It assumes:
1. encoded-language membership agrees with source solvability;
2. accepted certificates for encoded source problems correspond to source solutions (with exact equality to the source solution's encoding);
3. every solvable source problem has at least one bounded accepted encoded source witness;
4. verifier runtime is polynomial for every certificate within the declared certificate bound;
5. source pair verification cost equals the corresponding verifier step count.

The bounded-witness condition is existential. It does not assert that every abstract source solution has polynomial length. The paper does not supply these encodings, verifier data, uniformity, or cost-identification assumptions.

## 4. Aggregate-cost finding

For a finite family W with each individual natural-number verifier cost at most B, the formal upper bound is:

    sum(cost(w) for w in W) <= card(W) * B

If W is finite, an individual w belongs to W, the sum of nonnegative costs equals a parent cost, and that parent cost is at most B, Isabelle also proves cost(w) ≤ B. These premises must be supplied: the formalization does not prove that the source's induced index set is finite or that its aggregate identity holds.

For binary certificates of length at most n, the exact number of candidates is \(2^{n+1}-1\). The Python model counts an illustrative n+1 step cost per candidate, yielding \((2^{n+1}-1)(n+1)\) total abstract steps. This is not a formal asymptotic lower-bound proof, but it demonstrates the cardinality multiplier.

Therefore individual polynomial verification does not by itself establish polynomial aggregate work over all certificates or induced pairs.

### Exact binary candidate counting

The Phase 4 Isabelle theory now proves that the set of all binary strings of length at most `n` has cardinality `2^(n+1)-1`. The Python regression suite checks the same identity for `n = 0, …, 11`. This is an exact fact about the binary candidate universe, not a bound on the paper's abstract induced solution space.

## 5. Validation results

**Verified implementation commit:** `b8b73535e440304b8fbce8e8d6481ded7507408e`  
**Phase 3 base:** `427924f0cae4229a260f3bc672381774bf082f26`

- Python compilation: passed.
- Phase 0 source-manifest validation: passed.
- Complete repository Python suite: **88/88 passed**.
- Isabelle2026 `P_vs_NP_Phase3`: passed.
- Isabelle2026 `P_vs_NP_Scaffold`: passed, including `Certificate_Bounds`, `Verifier_Model`, and `NP_Bridge`.

Independent GitHub Actions triggers on the exact implementation commit:

- Push workflow #631: https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/51903135596 — successful.
- Pull-request workflow #632: https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/51903138793 — successful.

Both Isabelle logs show the Phase 3 and scaffold sessions finished successfully. The newly added exact binary-candidate cardinality theorem was included in these builds. The verifier's runtime remains an abstract cost function; no fresh local Isabelle build was claimed.

## 6. Open obligations and limitations

- The standard verifier/NP equivalence has not been independently formalized from a Turing-machine transition system.
- A polynomial bound on the cardinality of the source-induced problem/solution/certificate index set has not been proved.
- The source-to-certificate encoding, exact representation, polynomial witness-size bound, and cost-identification assumptions are additional bridge hypotheses.
- No P = NP or P ≠ NP conclusion follows from this phase.

## 7. Artifacts

- \`formal/phase4/Certificate_Bounds.thy\`
- \`formal/phase4/Verifier_Model.thy\`
- \`formal/phase4/NP_Bridge.thy\`
- \`python/phase4/verifier_models.py\`
- \`python/tests/test_phase4_verifier.py\`
- \`docs/phase-4/np-verifier-bridge.md\`
- \`proof-obligations/phase4.md\`

PR #9 is an open draft on a separate Phase 4 branch. It is stacked on the Phase 3 branch to keep the Phase 4 change isolated from PR #8. No merge is claimed.
