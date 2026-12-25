# Phase 4 — NP verifier bridge

**Status: implementation and proof audit in progress.** This phase creates a separate verifier/certificate model and records the conditions required to connect that model to the source paper's abstract problem and solution spaces.

## 1. Source material and interpretation

Primary target: Theophilus Agama, *A Progress on the P vs NP Problem*, viXra:2412.0121 v1, Section 5.1, printed p. 12. The sketch begins with a problem in NP and a polynomial-time-verifiable solution, then identifies sums of resolution/verification costs over induced problem and solution spaces with the costs of the original pair. It then infers polynomial cost for every induced pair and finiteness of the solution-space index.

Standard verifier reference: Harvard CS125, Fall 2016, Lecture 13, §13.1 and “A useful characterization of NP,” pp. 13-1 to 13-5. It states the verifier characterization: a yes-instance has at least one certificate accepted by a deterministic verifier, a no-instance has none, and certificate length and verifier time are polynomially bounded. It also sketches the equivalence with nondeterministic polynomial time.

The repository models input instances and certificates as finite strings. The verifier is a deterministic Boolean function of an encoded input and a certificate; its step count is a separate mathematical function. Python wall-clock timing is not used as a proof of polynomial runtime.

## 2. Standard verifier conditions

For a language L over finite strings, a verifier V and polynomial bounds p and q satisfy:

- **Soundness:** if V(x,w) accepts, then x is in L.
- **Completeness:** if x is in L, there exists a certificate w with V(x,w) accepting.
- **Certificate bound:** every certificate needed for a yes-instance can be chosen with |w| ≤ p(|x|).
- **Verifier-time bound:** for every certificate within that length bound, verification takes at most q(|x|) steps.

The formal model makes the certificate and runtime bounds explicit as c(n+1)^d. This is a convenient polynomial majorant; it does not pick a machine model or prove the runtime function corresponds to an implementation on a Turing machine.

The equivalence between this verifier characterization and nondeterministic polynomial time is a standard theorem referenced from the lecture notes. The repository has not yet formalized a Turing-machine transition system or independently proved that equivalence.

## 3. Bridge to the source's abstract semantics

Phase 1 already separated abstract solutions from encoded certificates. Phase 4 does not identify them by fiat. The locale source_polynomial_verifier_bridge repeats the bridge obligations and adds:

1. A source solution encodes to an accepted certificate.
2. Every accepted certificate for an encoded source problem comes from a source solution.
3. The encoded language agrees with source solvability.
4. Encoded source solutions have polynomial certificate length.
5. Verifier runtime on those source-generated certificates has a polynomial bound in encoded input length.
6. If Phase 3's abstract verification cost is to be read as verifier steps, a cost-identification assumption is required.

Under these hypotheses, Isabelle proves that encoded source solvability is equivalent to the existence of an accepted certificate within the explicit length bound. It also proves the polynomial runtime bound for accepted source-encoded certificates and the corresponding conditional pair-cost bound.

These are conditional bridge theorems. The original paper does not define the encoders, the verifier relation, the certificate-length bound, or the cost-identification equation; those hypotheses are not attributed to the source.

## 4. Aggregate-cost obstruction

A per-certificate polynomial verifier bound does not bound the sum of verification work over all certificates. For any finite set W, Isabelle proves:

    sum(cost(w) for w in W) <= |W| * B

whenever each individual cost is at most B. Thus a polynomial aggregate also needs a suitable bound on the number of terms (or a different aggregation semantics).

For binary certificates of length at most n, the number of candidate strings is:

    sum(i=0..n) 2^i = 2^(n+1)-1.

The Python exact-counting model uses n+1 steps per candidate and returns (2^(n+1)-1)(n+1) aggregate steps. This is an illustrative counting identity, not a formal asymptotic lower-bound proof. It is enough to show that an individual polynomial bound alone does not supply the missing cardinality hypothesis.

Consequently, the move in Section 5.1 from “the verifier for the NP instance is polynomial” to polynomial bounds for every induced pair and a finite or polynomially controlled aggregate is not justified by the NP verifier definition alone. Additional correspondences, uniformity statements, and cardinality/aggregate premises must be proved.

## 5. Current classification

| Obligation | Classification |
|---|---|
| Soundness/completeness and bounded-certificate characterization | Formalized in Isabelle as an explicit verifier locale |
| Polynomial certificate and runtime assumptions | Explicit parameters/hypotheses; not derived from the paper's abstract solves relation |
| Source solution ↔ encoded certificate | Conditional Isabelle bridge, with both directions stated |
| Source verification cost ↔ verifier steps | Requires an explicit cost-identification assumption |
| Polynomial runtime for each source-encoded accepted certificate | Conditional theorem |
| Polynomial bound for a sum over all induced solution/certificate pairs | Not established; finite aggregate theorem exhibits the required cardinality factor |
| Equivalence with nondeterministic polynomial time | Standard external characterization cited; not independently formalized as a Turing-machine theorem |
| P = NP conclusion | Not established |

## 6. Reproducibility

Formal theories: formal/phase4/Certificate_Bounds.thy, formal/phase4/Verifier_Model.thy, and formal/phase4/NP_Bridge.thy.

Python model and tests: python/phase4/verifier_models.py and python/tests/test_phase4_verifier.py.

Commands:

    python -m compileall -q python
    python -m unittest discover -s python/tests -v
    isabelle build -D formal P_vs_NP_Phase3 P_vs_NP_Scaffold

Finite Python checks cover only their enumerated domains. Isabelle proves the stated abstract lemmas and conditional locale theorems; it does not validate unstated source assumptions or prove P = NP.
