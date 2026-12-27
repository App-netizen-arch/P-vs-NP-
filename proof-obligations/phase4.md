# Phase 4 — NP verifier bridge proof-obligation ledger

**Status: COMPLETE for the declared audit scope (26 December 2026).** Completion means that the source's verifier bridge has been formally audited and each obligation has a decision. It does not mean the source's P = NP conclusion has been proved.

## Sources

- Primary: Theophilus Agama, *A Progress on the P vs NP Problem*, viXra:2412.0121 v1, §5.1, printed p. 12. The source PDF is recorded in `sources/source-manifest.json`.
- Standard verifier characterization: Harvard CS125, Fall 2016, Lecture 13, §13.1 and “A useful characterization of NP,” pp. 13-1 to 13-5: https://people.seas.harvard.edu/~cs125/fall16/lec13.pdf.

## Formal objects

- Input instances and certificates are finite strings (`input_instance` and `certificate`).
- `polynomial_verifier_spec` formalizes soundness, completeness, existential bounded certificates, and polynomial runtime assumptions.
- `source_polynomial_verifier_bridge` connects abstract `solves` to encoded certificates only under explicit representation and cost-identification premises.
- `Turing_Machine_Bridge.thy` defines a finite-state transition model, a deterministic transition-trace verifier, and accepted-run step counting.
- Python tests are finite executable checks only; they do not prove polynomial runtime.

## Obligation ledger

| ID | Obligation | Final status |
|---|---|---|
| P4-01 | Formalize soundness, completeness, polynomial certificate length, and polynomial verifier runtime. | Complete. The verifier locale states these obligations; the trace-verifier model additionally derives cost from successful machine steps. |
| P4-02 | Prove yes-instance iff existence of a polynomially bounded accepted certificate. | Complete in the verifier locale. |
| P4-03 | Bridge abstract `solves` to encoded verifier acceptance in both directions. | Complete conditionally. The encoding, exact representation, and existential bounded-witness premises are explicit additional assumptions. |
| P4-04 | Bound accepted source-encoded certificate runtime and connect pair verification cost to verifier steps. | Complete conditionally. Runtime bounds and source-cost/step-count identity are stated as premises. |
| P4-05 | Determine whether individual polynomial verifier cost implies polynomial aggregate cost over an induced solution space. | Complete negative result. Isabelle proves the finite-sum factor `card(W)` and the conditional member bound only when finiteness and the aggregate identity are premises. |
| P4-06 | Bound the number of certificates/induced solution pairs by a polynomial. | Resolved negatively as an inference from current premises. The formal countermodel satisfies the full source-to-certificate bridge while its induced solution space is infinite. This does not assert that every operational interpretation of the source space is infinite. |
| P4-07 | Formalize the verifier/NP relation using a Turing-machine transition model. | Complete for the finite-state computation-history model: legal accepting runs correspond exactly to bounded accepted transition-trace certificates; deterministic replay cost is proved equal to trace length. A universal-machine encoding and generic compilation from every deterministic verifier to an NTM are not claimed. |
| P4-08 | Derive a P = NP conclusion from the Phase 4 bridge. | Not established; no such result is claimed. |

## P4-06 countermodel

`formal/phase4/Source_Index_Countermodel.thy` interprets the complete `source_polynomial_verifier_bridge` locale with constant witness/runtime bounds. Its selected witness is the empty string and both declared costs equal 1. Nevertheless, the Phase 1 obtained-solution-space construction returns all finite strings. Isabelle proves `p4_06_source_induced_space_can_be_infinite`.

Therefore the source-index cardinality conclusion is not a consequence of the bridge premises. A separate restriction on the obtained-problem relation or an explicit operational definition of the induced space is necessary.

## P4-07 machine results

`formal/phase4/Turing_Machine_Bridge.thy` defines finite-state machine configurations, input/work tapes, transition options, action-trace execution, a deterministic trace-verifier step/run, and verifier step counting. Isabelle proves:

- an accepted trace is exactly a legal accepting machine path;
- bounded nondeterministic acceptance is equivalent to the existence of a bounded accepted transition trace;
- a successful trace verifier performs exactly one verifier step per trace token;
- for every supplied trace, including rejected/malformed traces, the verifier step count is at most the certificate length;
- every certificate within a polynomial length bound therefore has polynomial verification cost, whether accepted or rejected;
- the corresponding polynomial-clock language characterization holds for this explicit finite-state model.

The theorem does not claim a universal Turing-machine coding theorem or a mechanized simulation of every arbitrary deterministic verifier. Those broader encodings remain outside this phase's stated model.

## Final validation checkpoint

- Implementation commit: `4fbf50c03dd026a27e31b797b5a8f66ce67c2a99`.
- Python compilation and Phase 0 source-manifest validation passed.
- Full repository Python suite: **88/88 passed**.
- Isabelle2026 `P_vs_NP_Phase3` and `P_vs_NP_Scaffold` both finished successfully.
- Push workflow #667: https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/51917342673.
- PR workflow #668: https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/51917346579.

**Final documentation checkpoint:** commit `992855f4251f49777f210faf8ccbc94a4c20a606`.
- Push workflow [#669](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/51917859562): success; Python and Isabelle jobs passed.
- Pull-request workflow [#670](https://github.com/App-netizen-arch/P-vs-NP-/actions/runs/51917864752): success; Python and Isabelle jobs passed.
- Both runs reported **88/88 Python tests** and successful Isabelle2026 builds of `P_vs_NP_Phase3` and `P_vs_NP_Scaffold` on the exact documentation commit.

**Integration status:** PR #9 merged the Phase 4 feature branch into `phase-3/complexity-foundations`. Integration PR #10 then merged the complete Phase 4 implementation into `main` on 27 December 2026 (merge commit `19c6929ba9d87dcf5b329caba4380f5db4e9e346`). The mathematical scope and results above are unchanged.

## Required interpretation boundary

Standard NP verification supplies at least one short witness for every yes-instance. It does not, without additional assumptions, supply:

- a polynomial bound for every abstract solution in the source's induced space;
- a verifier/runtime correspondence for every induced pair;
- a polynomial bound on the cardinality of the family being summed;
- a polynomial bound on the sum over every candidate certificate.

A finite aggregate, a bounded aggregate, and a polynomially bounded aggregate are distinct claims.
