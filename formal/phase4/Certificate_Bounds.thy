theory Certificate_Bounds
  imports Main
begin

text \<open>
A polynomial bound is indexed by the length of the encoded input. The
coefficient and degree are natural numbers; a zero coefficient is permitted
for the special empty-certificate construction.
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
This is the quantitative fact needed for finite aggregates: a uniform
per-certificate bound B gives a total bound |W|*B, not B. A separate bound on
the cardinality of W is necessary before a polynomial aggregate bound can be
concluded.
\<close>

lemma finite_aggregate_cost_bound:
  fixes W :: "'a set"
    and cost :: "'a \<Rightarrow> nat"
  assumes finite_W: "finite W"
    and pointwise_bound: "\<And>w. w \<in> W \<Longrightarrow> cost w \<le> B"
  shows "(\<Sum>w\<in>W. cost w) \<le> card W * B"
proof -
  have sum_le:
    "(\<Sum>w\<in>W. cost w) \<le> (\<Sum>w\<in>W. (λ_. B) w)"
  proof (rule sum_mono)
    show "finite W" by (rule finite_W)
  next
    fix w
    assume w_in: "w \<in> W"
    show "cost w \<le> (λ_. B) w"
      using pointwise_bound[OF w_in] by simp
  qed
  show ?thesis using sum_le by simp
qed

end
