theory Target_Lemmas
  imports Target_Assumptions
begin

text \<open>
P6-02: individual polynomial bounds do not alone control a sum over an
index family. If W is finite, every cost is at most B(n), and card W is
at most A(n), the aggregate is at most card(W) * B(n). When both A and
B are polynomial majorants, their product is also a polynomial
majorant. This is the exact extra cardinality premise required by the
aggregate step.
\<close>

lemma p6_finite_aggregate_bound:
  fixes W :: "'a set" and cost :: "'a \<Rightarrow> nat"
  assumes finite_W: "finite W"
    and pointwise: "\<And>w. w \<in> W \<Longrightarrow> cost w \<le> B"
  shows "(\<Sum>w\<in>W. cost w) \<le> card W * B"
  by (rule finite_aggregate_cost_bound[OF finite_W pointwise])

lemma p6_polynomial_aggregate_bound:
  fixes W :: "'a set" and cost :: "'a \<Rightarrow> nat"
  assumes finite_W: "finite W"
    and pointwise:
      "\<And>w. w \<in> W \<Longrightarrow>
        cost w \<le> polynomial_bound_nat c1 d1 n"
    and cardinality:
      "card W \<le> polynomial_bound_nat c2 d2 n"
  shows "(\<Sum>w\<in>W. cost w) \<le>
    polynomial_bound_nat (c1 * c2) (d1 + d2) n"
proof -
  have aggregate:
    "(\<Sum>w\<in>W. cost w) \<le> card W * polynomial_bound_nat c1 d1 n"
    by (rule p6_finite_aggregate_bound[OF finite_W pointwise])
  have product:
    "card W * polynomial_bound_nat c1 d1 n
      \<le> polynomial_bound_nat c2 d2 n * polynomial_bound_nat c1 d1 n"
    by (rule mult_right_mono[OF cardinality]) simp
  have product_eq:
    "polynomial_bound_nat c2 d2 n * polynomial_bound_nat c1 d1 n
      = polynomial_bound_nat (c1 * c2) (d1 + d2) n"
    by (simp add: polynomial_bound_nat_def algebra_simps power_add)
  show ?thesis
    using aggregate product product_eq by linarith
qed

text \<open>
The Phase 4 bridge does not prove the cardinality premise above. Its
source-index countermodel satisfies the bridge premises while the induced
source solution space is infinite. Thus the finite-sum theorem cannot be
applied to that abstract index without additional source semantics.
\<close>

lemma p6_finite_index_is_explicit_hypothesis:
  assumes "p6_finite_index_obligation W"
  shows "finite W"
  using assms by (simp add: p6_finite_index_obligation_def)

text \<open>
P6-08: the final P step requires a uniform deterministic decider, its
correctness on every encoded input, and a polynomial step bound indexed
by input length. It is not enough to have a verifier for one certificate
on yes-instances. The formal predicate is deliberately an obligation
rather than a theorem derived from NP verification.
\<close>

lemma p6_decider_obligation_supplies_correctness:
  assumes "p6_uniform_deterministic_decider_obligation L decide steps c d"
  shows "\<forall>x. decide x \<longleftrightarrow> x \<in> L"
  using assms
  by (simp add: p6_uniform_deterministic_decider_obligation_def)

lemma p6_decider_obligation_supplies_uniform_bound:
  assumes "p6_uniform_deterministic_decider_obligation L decide steps c d"
  shows "\<forall>x. steps x \<le> polynomial_bound_nat c d (length x)"
  using assms
  by (simp add: p6_uniform_deterministic_decider_obligation_def)

end
