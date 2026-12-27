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


section \<open>Exact size of the binary certificate search space\<close>

fun binary_words_upto :: "nat \<Rightarrow> bool list list" where
  "binary_words_upto 0 = [[]]"
| "binary_words_upto (Suc n) =
    [] # (map (Cons False) (binary_words_upto n) @
          map (Cons True) (binary_words_upto n))"

lemma distinct_map_cons:
  fixes b :: bool
  assumes "distinct xs"
  shows "distinct (map (Cons b) xs)"
  using assms by (induction xs) auto

lemma binary_words_upto_distinct:
  "distinct (binary_words_upto n)"
proof (induction n)
  case 0
  then show ?case by simp
next
  case (Suc n)
  have d_false:
    "distinct (map (Cons False) (binary_words_upto n))"
    by (rule distinct_map_cons[OF Suc.IH])
  have d_true:
    "distinct (map (Cons True) (binary_words_upto n))"
    by (rule distinct_map_cons[OF Suc.IH])
  have empty_false:
    "set [[] :: bool list] \<inter>
      set (map (Cons False) (binary_words_upto n)) = {}"
    by auto
  have empty_true:
    "set [[] :: bool list] \<inter>
      set (map (Cons True) (binary_words_upto n)) = {}"
    by auto
  have false_true:
    "set (map (Cons False) (binary_words_upto n)) \<inter>
      set (map (Cons True) (binary_words_upto n)) = {}"
    by auto
  show ?case
    using d_false d_true empty_false empty_true false_true
    by (simp add: distinct_append)
qed

lemma length_binary_words_upto:
  "length (binary_words_upto n) = 2^(n + 1) - 1"
proof (induction n)
  case 0
  then show ?case by simp
next
  case (Suc n)
  have positive_power: "1 \<le> (2::nat)^n" by simp
  show ?case
    using Suc.IH positive_power
    by (simp add: algebra_simps; arith)
qed

definition binary_candidates_upto :: "nat \<Rightarrow> bool list set" where
  "binary_candidates_upto n = set (binary_words_upto n)"

lemma finite_binary_candidates_upto:
  "finite (binary_candidates_upto n)"
  by (simp add: binary_candidates_upto_def)

theorem binary_candidate_count_exact:
  "card (binary_candidates_upto n) = 2^(n + 1) - 1"
proof -
  have distinct_words: "distinct (binary_words_upto n)"
    by (rule binary_words_upto_distinct)
  have count_words:
    "card (set (binary_words_upto n)) = length (binary_words_upto n)"
    using distinct_words by (rule distinct_card)
  show ?thesis
    using count_words length_binary_words_upto[of n]
    by (simp add: binary_candidates_upto_def)
qed

text \<open>
The theorem counts all binary strings of length at most n. It formalizes
the candidate-space cardinality example, not the cardinality of the source
paper's induced solution space. No polynomial bound for that induced space
is inferred from this finite-string counting identity.
\<close>

end
