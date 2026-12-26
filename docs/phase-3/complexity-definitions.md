# Phase 3 — Complexity definitions and transfer principles

**Status: COMPLETE for the declared source-audit scope.** The outcome includes proved conditional lemmas, exact countermodels, and source claims classified as not established or false under the source's literal definitions. No P-versus-NP conclusion is claimed.

## 1. Sources and scope

**Primary source:** Theophilus Agama, *A Progress on the P vs NP Problem*, viXra:2412.0121 v1, Section 2, printed pp. 4–8. [Original PDF](https://vixra.org/pdf/2412.0121v1.pdf).

**Supporting source:** Theophilus Agama, *On the Time Complexity of Problem and Solution Spaces*, viXra:2409.0036 v1, Section 2, printed pp. 2–6. [Original PDF](https://vixra.org/pdf/2409.0036v1.pdf).

The target/source text and page images were inspected. The supporting paper is treated as a distinct version and is not silently substituted for the target.

| Primary-source locator | Claim | Final classification |
|---|---|---|
| §2, p. 4 | Definitions 2.1–2.3 | Abstract definitions reconstructed; operational meaning under-specified |
| §2, p. 5 | Proposition 2.1 | Strict inequality requires a positive remainder; integer-step interpretation conflicts with finite total over infinitely many jobs |
| §2, pp. 5–6 | Proposition 2.2 | Literal non-strict reading may be reflexively trivial; proper-indexed inference is counterexampled |
| §2, p. 6 | Theorem 2.5 | The “by regularity” tail-cost identity is counterexampled; theorem conclusion not established |
| §2, pp. 6–7 | Proposition 2.3 | Valid for a common index set under matching aggregate definitions |
| §2, p. 7 | Theorem 2.7 | False under the literal irreducibility definition without a nonempty-proper-subproblem premise; conditional discrete-step result proved |
| §2, pp. 7–8 | Theorem 2.8 and Corollary 2.1 | Conditional additive/profile transfer lemmas proved; hypotheses are not all derived from structural order alone |
| §2.1, p. 8 | Definition 2.10 / Proposition 2.4 | Solved-pair versus Cartesian-product ambiguity exposed; unrestricted Cartesian implication counterexampled |

## 2. Cost model and semantic boundary

For a solved pair (T,U), the source defines resolution cost Cr(T,U), verification cost Cv(T,U), and equilibrium by Cr(T,U) = Cv(T,U).

The development uses two explicitly separated interpretations:

1. **Abstract real-cost model.** Costs are non-negative real numbers; countable aggregates use suminf with summability assumptions. A non-summable aggregate must be treated as infinite/unbounded, not as an ordinary finite real sum.
2. **Discrete execution model.** A non-empty execution has a positive integer step count. Infinitely many separately executed jobs then have unbounded finite-prefix sums.

The source does not choose a machine model, encoding, input-size parameter, algorithm-selection/optimality convention, or uniformity requirement. Those are not concealed inside the abstract real-cost model; the bridge to encoded uniform algorithms remains the subject of Phase 4.

## 3. Final mathematical findings

### P3-01 — Definitions 2.1–2.3

Resolution and verification are represented by separate pair-cost functions. Equilibrium is pointwise equality on a fixed solved pair. A single scalar equality does not establish equality of size-indexed runtime profiles.

### P3-02 — Scalar cost versus polynomial-time profiles

The profile predicate is explicit:

\[
\exists c,d\geq0\ \forall n,\quad
0\leq f(n)\leq c(n+1)^d.
\]

Isabelle proves polynomial closure under doubling. This is a valid closure lemma, not an algorithmic P-time result for the source's undefined operational cost model.

### P3-03 — Proposition 2.1

If total = component + remainder and remainder ≥ 0, then only a non-strict bound follows. Strictness requires a positive remainder (or at least one other strictly positive summand).

The supporting source defines parent costs as sums over subproblem/subsolution families. If infinitely many nonempty jobs are counted in integer machine steps, each term is at least one and finite parent cost is impossible. Thus the source's finite-total assumption requires a finite family, zero-cost terms, or a non-discrete real-cost interpretation; the source does not settle this.

### P3-04 — Proposition 2.2

The statement uses non-strict subproblem/subsolution relations. Under reflexivity, with the parent solving itself and being its own subsolution, the literal existential conclusion is immediate by choosing the parent itself. The intended nontrivial reading is the proper-indexed chain used in the proof.

The countable countermodel is now formalized in Isabelle/HOL. Define:

\[
a_i=\frac12\left(\frac12\right)^i,\qquad
b_j=\frac23\left(\frac13\right)^j.
\]

Then:

\[
\sum_{i=0}^{\infty}a_i=1,\qquad
\sum_{j=0}^{\infty}b_j=1.
\]

If a_i = b_j, then \(3^{j+1}=2^{i+2}\), impossible because the left side is odd and the right side is even. Hence every cross-index pair is unequal, which is stronger than the source's i ≠ j condition, while no diagonal pair is in equilibrium.

This refutes the proper-indexed algebraic inference in Proposition 2.2 under abstract positive real costs. It is not a countermodel to positive integer machine-step semantics.

### P3-05 — Theorem 2.5

The source's proof uses the identity:

\[
\sum_{i\geq2} C_r(T_i,K_i)=C_r(T_1,K_1).
\]

The source attributes this to regularity. But regularity specifies an ordered enumeration of subproblems; it does not constrain the numerical costs assigned to them.

Isabelle now supplies a regular chain enumerating every proper subproblem, with the first member maximal, and the exact positive summable sequence c_n=3^{-(n+1)}. Its total is 1/2, its first term is 1/3, and its tail after the first term is 1/6. Therefore the asserted tail identity does not follow from regularity alone.

This refutes the proof step, not every possible strengthened version of Theorem 2.5. The theorem conclusion remains unestablished unless the missing cost recurrence and a common size-indexed uniform runtime model are supplied.

### P3-06 — Proposition 2.3

Pointwise equality on a common index set implies equality of finite aggregates. For countable sums, the Isabelle development gives the corresponding conditional result under summability. Parent-cost decomposition is stated separately rather than smuggled in as an order-theoretic consequence.

### P3-07 — Theorem 2.7

The source defines irreducibility by saying that every proper subproblem has a proper subproblem. This condition is vacuously true when there are no proper subproblems. Isabelle constructs a one-problem model with no proper subproblems, a solution, and finite resolution cost 1. Thus Theorem 2.7 is false under that literal definition unless existence of at least one proper subproblem is added.

A valid operational conditional is also proved: an infinite sequence of distinct subproblems, each requiring at least one integer step and included in parent execution cost, has unbounded finite-prefix costs. The source does not establish all these premises from irreducibility alone.

### P3-08 — Theorem 2.8

One-step and finite/countable additive equilibrium-extension lemmas are proved. They explicitly require matching resolution and verification decompositions and equilibrium at the base/layers. The proof does not infer these numerical laws from a mere subproblem order.

### P3-09 — Corollary 2.1

Profile-level polynomial transfer is proved when the resolution and verification profiles agree for every input size. The source's pair-level scalar equilibrium is not itself that profile equality. The operational/uniform bridge is deferred to Phase 4.

### P3-10 — Definition 2.10 and Proposition 2.4

The displayed nested sum can be read as an unrestricted Cartesian sum, while the accompanying prose/proposition suggests summing only over solving pairs. The formal development defines both. A two-problem/two-solution countermodel has equal aggregates over solved pairs (2 and 2) but unequal Cartesian aggregates (8 and 10). Therefore equality on solving pairs does not imply equality over the full Cartesian product.

## 4. Formal and computational artifacts

- formal/phase3/Resolution_Complexity.thy: abstract pair-cost model and size-indexed polynomial profiles.
- formal/phase3/Verification_Complexity.thy: scalar and profile equilibrium.
- formal/phase3/Complexity_Sums.thy: common-index aggregate theorem and solved-pair/Cartesian countermodel.
- formal/phase3/Equilibrium.thy: strict/non-strict component inequalities, exact countable Proposition 2.2 countermodel, regular-chain tail-identity countermodel, vacuous-irreducibility countermodel, integer-step lower bounds, and conditional transfer lemmas.
- python/phase3/complexity_models.py: finite models and exact-rational countermodels.
- python/phase3/sum_experiments.py: reproducible exact-arithmetic experiments.
- python/tests/test_phase3_complexity.py: regression tests including the tail-identity and irreducibility countermodels.
- proof-obligations/phase3.md: final obligation classification.

## 5. Completion boundary

Phase 3 is complete as a **source-bound complexity-definition and transfer audit**: every target claim in its declared scope is classified as proved, conditionally proved, refuted under literal assumptions, or not established; the important failed inferences have exact countermodels; and the formal/computational evidence is tied to one commit and CI run.

Phase 3 does not establish a Turing-machine model, an encoding, a verifier implementation, polynomial certificate bounds, or uniformity. Those are Phase 4 obligations, not reasons to misrepresent the completed Phase 3 audit. No result for P=NP or P!=NP is claimed.
