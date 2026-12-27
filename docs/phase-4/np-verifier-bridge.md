# Phase 4 — NP verifier bridge: final audit

**Status: COMPLETE for the declared source-audit scope (26 December 2026).** This phase audits whether Section 5.1 of the source paper obtains its induced-space conclusions from standard NP verification. It ends with a formal countermodel to one of the source inferences and a machine-level computation-trace verifier within an explicitly delimited finite-state model. It does not prove P = NP or P ≠ NP.

## 1. Source material and question

Primary target: Theophilus Agama, *A Progress on the P vs NP Problem*, viXra:2412.0121 v1, Section 5.1, printed p. 12.

The source argument starts from an NP problem and a polynomial-time-verifiable solution, then moves to verification costs over induced problem/solution pairs and infers finiteness or control of an induced solution-space index. The audit asks whether the usual existential witness guarantee for NP justifies those universal and aggregate conclusions.

Standard verifier reference: Harvard CS125, Fall 2016, Lecture 13, §13.1 and “A useful characterization of NP,” pp. 13-1 to 13-5: https://people.seas.harvard.edu/~cs125/fall16/lec13.pdf.

## 2. Standard verifier specification

For a language L over finite strings, a verifier V and polynomial bounds p and q satisfy:

- **Soundness:** if V(x,w) accepts, then x is in L.
- **Completeness:** if x is in L, at least one certificate w is accepted.
- **Certificate bound:** a certificate can be chosen with |w| ≤ p(|x|) for each yes-instance.
- **Verifier-time bound:** every certificate within the declared length bound is checked within q(|x|) steps.

The Isabelle development uses the polynomial majorant c(n+1)^d. The `polynomial_verifier_spec` locale states soundness, completeness, certificate length, and verifier runtime separately. `Verifier_Model.thy` proves the bounded-certificate characterization within that locale.

The abstract verifier runtime is a separate natural-number cost function. It is an assumption in this first specification, not a machine-execution result. The machine-level results in Section 6 add an explicit transition model for finite-state computation traces.

## 3. Conditional bridge to the source semantics

Phase 1 deliberately keeps abstract source problems and solutions distinct from finite-string inputs and certificates. Phase 4 does not identify them by definition.

The locale `source_polynomial_verifier_bridge` requires the following additional premises:

1. Encoded-language membership agrees with source solvability.
2. Every accepted certificate for an encoded source problem corresponds to a source solution, with exact equality to the encoding of that solution.
3. Every solvable source problem has **at least one** source solution whose encoded certificate is accepted and polynomially bounded. This is existential; it does not say every abstract source solution is short.
4. Runtime is polynomial for certificates within the declared length bound.
5. Source pair-verification cost equals the corresponding verifier step count if the Phase 3 cost is to be interpreted as machine steps.

Under those assumptions, Isabelle proves encoded source solvability iff an accepted bounded certificate exists, plus the corresponding conditional runtime and source-pair cost results.

These are bridge hypotheses supplied by the formal development. The source paper does not itself define the encoders, verifier, certificate-size polynomial, or cost-to-step correspondence. Therefore the bridge remains conditional and cannot be attributed to the source as an established theorem.

## 4. Aggregate-cost result

For a finite family W whose individual natural-number costs are at most B, Isabelle proves:

    sum(cost(w) for w in W) <= card(W) * B

It also proves that an individual member is at most a bounded parent cost when the index set is finite, the member belongs to it, and the aggregate identity is supplied. Finiteness and the aggregate identity are premises, not consequences.

For binary certificates of length at most n, `binary_candidate_count_exact` proves the exact count:

    2^(n+1) - 1

The theorem counts all binary candidate strings. It is not a count or a polynomial upper bound for the source's abstract induced solution space.

## 5. P4-06 — source-induced cardinality: resolved negatively

`Source_Index_Countermodel.thy` constructs a model satisfying the complete `source_polynomial_verifier_bridge` locale while the induced solution space is infinite.

In the countermodel:

- every source solution solves the single abstract problem;
- the encoded instance is the empty string;
- the empty certificate is an accepted bounded witness;
- the verifier and source-pair costs are both constant 1;
- the induced obtained-solution space is the set of all finite strings.

Isabelle proves `p4_06_source_induced_space_can_be_infinite`. The string universe is shown infinite using an injective family of strings with pairwise distinct lengths.

**Decision:** no finite, and therefore no polynomial, cardinality bound for the source-induced solution/index set follows from the current Phase 4 bridge assumptions. A stronger restriction on the source's obtained-problem relation or an explicit operational definition of the induced space is required.

This countermodel does **not** assert that every intended operational interpretation of the paper's induced space is infinite. It proves that the present abstract definitions and verifier-bridge premises do not rule out infinitude. P4-06 is therefore closed as a failed inference, not as a positive polynomial-bound theorem.

## 6. P4-07 — finite-state Turing transition and trace verifier

`Turing_Machine_Bridge.thy` defines a finite-state, finite-alphabet, multi-tape transition model with an input tape, a work tape, configurations, and a list of possible transition actions at each configuration.

The deterministic trace verifier:

- receives one action token at a time;
- checks that the token is among the machine's legal actions in the current configuration;
- applies that transition and advances to the next configuration;
- rejects an illegal action.

The formal results include:

- `tm_trace_verifier_step_is_deterministic`: the verifier's one-step function is deterministic;
- `tm_trace_verifier_run_matches_action_trace`: replaying a trace gives the same result as the machine's legal action-trace execution;
- `tm_np_acceptance_iff_trace_verifier_certificate`: bounded nondeterministic acceptance iff there exists a legal accepting trace certificate within the same bound;
- `tm_trace_verifier_step_count_on_success`: an accepted trace takes exactly one verifier step per trace token;
- `tm_trace_verifier_step_count_le_length`: for every trace, including a malformed or rejected one, the verifier's step count is at most the trace length because it stops at the first illegal action;
- `tm_trace_verifier_cost_bounded_for_all_certificates`: every certificate within a polynomial length bound has a polynomial verification-step bound, whether it is accepted or rejected;
- `tm_trace_verifier_cost_is_linear_on_acceptance`: accepted-trace verifier cost equals certificate length;
- `tm_trace_verifier_cost_polynomial_from_certificate_bound`: a polynomial trace-length bound yields the same polynomial step bound;
- `finite_state_polynomial_np_iff_trace_verifier_language`: a language accepted within a fixed polynomial clock by this machine is exactly a language with polynomially bounded accepted transition-trace certificates in this model.

This is a concrete computation-history verifier formalization for the declared finite-state transition model. The verifier executes the machine's actual transition function; its step count is not a free-standing abstract cost assumption. The all-certificates bound includes rejected traces: each malformed trace stops at its first illegal action, so the verifier performs no more steps than the number of supplied action tokens.

**Model boundary:** the formal equivalence is the finite-state machine/transition-trace characterization for the same machine. It is not a proof of a universal-machine coding theorem or a fully mechanized compiler from every arbitrary deterministic verifier model to a nondeterministic Turing machine. The repository does not claim those stronger encodings or simulation theorems. This boundary is important and is retained in the proof ledger.

## 7. Final obligation classification

| Obligation | Final decision |
|---|---|
| P4-01 — verifier soundness, completeness, certificate length and time | Formalized in the verifier locale; machine trace costs additionally derived in Section 6 |
| P4-02 — yes-instance iff bounded accepted certificate | Proved in the verifier locale |
| P4-03 — source solving to encoded verifier acceptance | Conditional bridge proved; encodings and representation assumptions remain explicit |
| P4-04 — bounded certificate runtime and source cost correspondence | Conditional theorems proved under the stated cost-identification premise |
| P4-05 — individual polynomial cost implies polynomial aggregate cost | Refuted as an automatic inference; finite sums expose the cardinality factor |
| P4-06 — polynomial bound on source-induced solution/index set | Resolved negatively: the current premises admit an infinite induced set |
| P4-07 — machine-level verifier/NP bridge | Formalized for finite-state computation traces with deterministic replay and derived linear step count; universal-machine and arbitrary-verifier compilation are outside the claimed model |
| P4-08 — derive P = NP | Not established and not claimed |

## 8. Final validation

**Implementation head:** `4fbf50c03dd026a27e31b797b5a8f66ce67c2a99`

- Repository Python suite: **88/88 tests passed**.
- Python compilation and Phase 0 source-manifest validation: passed.
- Isabelle2026 `P_vs_NP_Phase3`: finished successfully.
- Isabelle2026 `P_vs_NP_Scaffold`: finished successfully, including `Certificate_Bounds`, `Verifier_Model`, `NP_Bridge`, `Source_Index_Countermodel`, and `Turing_Machine_Bridge`.
- Push workflow #667: https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/51917342673 — successful.
- PR workflow #668: https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/51917346579 — successful.

Both triggers ran on the exact implementation head above. The final documentation checkpoint `992855f4251f49777f210faf8ccbc94a4c20a606` was also independently validated: push workflow [#669](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/51917859562) and PR workflow [#670](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/51917864752) both succeeded, with 88/88 Python tests and both Isabelle sessions passing.

## 9. Reproduction

    python python/validate_source_manifest.py sources/source-manifest.json
    python -m compileall -q python
    python -m unittest discover -s python/tests -v
    isabelle build -D formal P_vs_NP_Phase3 P_vs_NP_Scaffold

## 10. Final decision

**Phase 4 is complete as an independent audit of the source's NP-verifier bridge.** The standard verifier requirements and a concrete finite-state trace verifier are formalized. The source-to-certificate bridge remains conditional, and the proposed source-induced cardinality inference is disproved as a consequence of the current premises by a verified countermodel.

No result for P versus NP is proved. PR #9 was merged into the Phase 3 branch; integration PR #10 merged the complete Phase 4 implementation into `main` on 27 December 2026 (merge commit `19c6929ba9d87dcf5b329caba4380f5db4e9e346`).
