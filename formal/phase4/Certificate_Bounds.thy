theory Certificate_Bounds
  imports Main
begin

text \<open>
A polynomial bound is indexed by the length of the encoded input. The
coefficient and degree are natural numbers. A zero coefficient is permitted
for the special case in which only the empty certificate is allowed.
\<close>

definition polynomial_bound_nat :: "nat \<Rightarrow> nat \<Rightarrow> nat \<Rightarrow> nat" where
  "polynomial_bound_nat c d n = c * (n + 1) ^ d"

definition polynomially_bounded_nat :: "(nat \<Rightarrow> nat) \<Rightarrow> bool" where
  "polynomially_bounded_nat f \<longleftrightarrow>
    (\<exists>c d. \<forall>n. f n \<le> polynomial_bound_nat c d n)"

lemma polynomial_bound_nat_nonnegative:
  "0 \<le> polynomial_bound_nat c d n"
  by simp

lemma linear_input_bound:
  "polynomial_bound_nat 1 1 n = n + 1"
  by (simp add: polynomial_bound_nat_def)

lemma constant_polynomial_bound:
  "polynomial_bound_nat c 0 n = c"
  by (simp add: polynomial_bound_nat_def)

text \<open>
For a finite family W, a uniform per-certificate bound B gives an aggregate
bound card W * B. It does not give B as an aggregate bound unless the
cardinality contribution is separately controlled.
\<close>

lemma finite_aggregate_cost_bound:
  fixes W :: "'a set"
    and cost :: "'a \<Rightarrow> nat"
  assumes finite_W: "finite W"
    and pointwise_bound: "\<And>w. w \<in> W \<Longrightarrow> cost w \<le> B"
  shows "(\<Sum>w\<in>W. cost w) \<le> card W * B"
proof -
  have sum_le:
    "(\<Sum>w\<in>W. cost w) \<le> (\<Sum>w\<in>W. B)"
    using finite_W pointwise_bound
    by (intro sum_mono) auto
  show ?thesis using sum_le by simp
qed

lemma finite_aggregate_term_le_sum:
  fixes W :: "'a set"
    and cost :: "'a \<Rightarrow> nat"
  assumes finite_W: "finite W"
    and member_W: "w \<in> W"
  shows "cost w \<le> (\<Sum>v\<in>W. cost v)"
proof -
  have split:
    "(\<Sum>v\<in>W. cost v) =
      cost w + (\<Sum>v\<in>W - {w}. cost v)"
    by (rule sum.remove[OF finite_W member_W])
  have tail_nonnegative:
    "0 \<le> (\<Sum>v\<in>W - {w}. cost v)"
    by simp
  show ?thesis using split tail_nonnegative by linarith
qed

lemma finite_aggregate_term_le_parent_bound:
  fixes W :: "'a set"
    and cost :: "'a \<Rightarrow> nat"
  assumes finite_W: "finite W"
    and member_W: "w \<in> W"
    and aggregate_identity: "(\<Sum>v\<in>W. cost v) = parent_cost"
    and parent_bound: "parent_cost \<le> B"
  shows "cost w \<le> B"
proof -
  have term_le_sum:
    "cost w \<le> (\<Sum>v\<in>W. cost v)"
    by (rule finite_aggregate_term_le_sum[OF finite_W member_W])
  have sum_le_parent:
    "(\<Sum>v\<in>W. cost v) \<le> parent_cost"
    using aggregate_identity by simp
  have term_le_parent:
    "cost w \<le> parent_cost"
    by (rule order_trans[OF term_le_sum sum_le_parent])
  show ?thesis
    by (rule order_trans[OF term_le_parent parent_bound])
qed

end
