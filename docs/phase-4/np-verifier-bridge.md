# Phase 4 — NP verifier bridge

**Status: initial verifier-bridge implementation validated; Phase 4 remains in progress.** This phase formalizes the standard verifier obligations at an abstract string/predicate/cost level and records the extra hypotheses needed to connect them to the source paper's abstract problem and solution spaces. It does not yet formalize a Turing-machine execution model.

## 1. Source material and interpretation

Primary target: Theophilus Agama, *A Progress on the P vs NP Problem*, viXra:2412.0121 v1, Section 5.1, printed p. 12. The sketch begins with a problem in NP and a polynomial-time-verifiable solution, then identifies sums of resolution/verification costs over induced problem and solution spaces with the costs of the original pair. It then infers polynomial cost for every induced pair and finiteness of the solution-space index.

Standard verifier reference: Harvard CS125, Fall 2016, Lecture 13, §13.1 and “A useful characterization of NP,” pp. 13-1 to 13-5. The standard characterization is existential: each yes-instance has at least one short certificate accepted by a deterministic polynomial-time verifier, while no-instance inputs have no accepted certificate. The verifier characterization is equivalent to NP under the usual computational model.

The repository models input instances and certificates as finite strings. In Isabelle, \`verifies\` is a Boolean predicate/function on an encoded input and certificate, and \`runtime\` is a separate natural-number cost function. The model states computational bounds as assumptions; it does not implement a Turing machine, prove the predicate computable, or derive its runtime from a transition system. Python wall-clock timing is not used as a proof of polynomial runtime.

## 2. Standard verifier conditions

For a language L over finite strings, a verifier V and polynomial bounds p and q satisfy:

- **Soundness:** if V(x,w) accepts, then x is in L.
- **Completeness:** if x is in L, there exists a certificate w with V(x,w) accepting.
- **Certificate bound:** a certificate can be chosen with |w| ≤ p(|x|) for each yes-instance.
- **Verifier-time bound:** every certificate within the declared length bound is checked within q(|x|) steps.

The formal polynomial majorant is \(c(n+1)^d\), with natural-number coefficient and degree. The \`polynomial_verifier_spec\` locale states soundness, completeness, certificate bound, and runtime bound separately. Isabelle proves the bounded-certificate characterization and that the locale satisfies the repository's abstract verifier predicate.

This is a formal specification of the verifier conditions, not an independent proof of the standard verifier/NP equivalence in a concrete Turing-machine model. That machine-level obligation remains open (P4-07).

## 3. Bridge to the source's abstract semantics

Phase 1 deliberately separated abstract source solutions from encoded certificates. Phase 4 does not identify them by fiat. The locale \`source_polynomial_verifier_bridge\` states the additional assumptions needed for a conditional connection:

1. Encoded-language membership agrees with source solvability.
2. Every accepted certificate for an encoded source problem corresponds to a source solution (the current exact-representation assumption also equates that certificate with the encoding of the source solution).
3. Every solvable source problem has **at least one** source solution whose encoded certificate is accepted and polynomially bounded. The hypothesis is existential; it does not assert that every abstract source solution is short.
4. The verifier runtime is polynomially bounded for certificates within the declared certificate-length bound.
5. If Phase 3's abstract verification cost is to be interpreted as verifier steps, source pair cost must be explicitly identified with that step count.

Under these hypotheses, Isabelle proves that encoded source solvability is equivalent to the existence of an accepted certificate within the explicit length bound. It also proves a polynomial runtime bound for bounded accepted certificates and the corresponding conditional source-pair cost theorem.

These are conditional bridge theorems. The original paper does not define the encoders, verifier predicate, certificate-length bound, or source-cost/step-count identity. Those hypotheses are additional formal bridge data, not claims attributed to the source.

## 4. Aggregate-cost obstruction

A per-certificate polynomial verifier bound does not by itself bound the sum of verification work over a family of certificates or induced pairs.

For a finite set W whose individual natural-number costs are at most B, Isabelle proves:

    sum(cost(w) for w in W) <= card(W) * B

It also proves the conditional term bound: if W is finite, w belongs to W, the sum of nonnegative costs over W equals a parent cost, and that parent cost is at most B, then cost(w) is at most B. This recovers an individual bound only **after** finiteness and the aggregate identity are assumed. It does not prove finiteness of W or bound its cardinality.

For binary certificates of length at most n, the number of candidate strings is:

    sum(i=0..n) 2^i = 2^(n+1)-1

The Python exact-counting model uses n+1 abstract steps per candidate and returns (2^(n+1)-1)(n+1) aggregate steps. This is an exact counting example, not a formal asymptotic lower-bound proof. It demonstrates why an individual polynomial verification bound alone does not provide a polynomial aggregate bound over all candidate certificates.

Consequently, the move in Section 5.1 from polynomial verification of an NP witness to polynomial bounds for every induced pair and a finite or polynomially controlled aggregate is not justified by the NP verifier definition alone. A precise correspondence, uniformity statement, and suitable index-set/cardinality or aggregation premise are still needed.


The exact binary-candidate count is also formalized in Isabelle. The recursive enumerator in `Certificate_Bounds.thy` is proved distinct and has length/cardinality `2^(n+1)-1`. This theorem concerns all binary strings up to length `n`, not the source's induced solution-space set; it therefore supports the aggregate-cardinality warning without pretending to prove P4-06 for the source model.

## 5. Current classification

| Obligation | Classification |
|---|---|
| Soundness/completeness and bounded-certificate characterization | Formalized in Isabelle as an explicit verifier locale; CI-validated |
| Polynomial certificate and runtime assumptions | Explicit parameters/hypotheses; not derived from the source's abstract \`solves\` relation |
| Source solution ↔ encoded certificate | Conditional Isabelle bridge; hypotheses are explicit and additional |
| Source verification cost ↔ verifier steps | Requires the explicit cost-identification assumption |
| Polynomial runtime for bounded accepted certificates | Conditional theorem; CI-validated |
| Per-item bound from a finite aggregate equal to a bounded parent cost | Conditional Isabelle theorem; finiteness and aggregate identity are premises |
| Polynomial bound for a sum over all induced solution/certificate pairs | Not established; a cardinality factor remains |
| Equivalence with nondeterministic polynomial time | Standard external characterization cited; not independently formalized as a Turing-machine theorem |
| P = NP conclusion | Not established |

## 6. Reproducibility and validation

Formal theories:

- \`formal/phase4/Certificate_Bounds.thy\`
- \`formal/phase4/Verifier_Model.thy\`
- \`formal/phase4/NP_Bridge.thy\`

Python model and tests:

- \`python/phase4/verifier_models.py\`
- \`python/tests/test_phase4_verifier.py\`

Commands:

    python -m compileall -q python
    python -m unittest discover -s python/tests -v
    isabelle build -D formal P_vs_NP_Phase3 P_vs_NP_Scaffold

**Verified implementation checkpoint:** `b8b73535e440304b8fbce8e8d6481ded7507408e`, based on the current Phase 3 head `427924f0cae4229a260f3bc672381774bf082f26`.

- Python compilation and source-manifest validation: passed.
- Complete repository Python suite: **88/88 tests passed**.
- Isabelle2026 `P_vs_NP_Phase3`: passed.
- Isabelle2026 `P_vs_NP_Scaffold`: passed, including `Certificate_Bounds`, `Verifier_Model`, and `NP_Bridge`.
- Push workflow #631: https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/51903135596 — successful.
- Pull-request workflow #632: https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/51903138793 — successful.

Both workflow triggers ran on the exact implementation checkpoint above. The Isabelle logs show both sessions finished successfully. This checkpoint proves the formal binary-candidate count but does not prove a polynomial cardinality bound for the source-induced solution space or the Turing-machine verifier/NP equivalence. Phase 4 therefore remains in progress. PR #9 is separate from PR #8, open, and draft; no merge is claimed.
