theory Equilibrium
  imports Complexity_Sums
begin

text \<open>
This theory audits the algebraic steps used in the source's Propositions 2.1,
2.2, 2.3, Theorems 2.5, 2.7, 2.8, and Corollary 2.1. Every decomposition or
uniform bound not supplied by the source is stated as a separate assumption.
\<close>

section \<open>Proposition 2.1: component costs in a finite sum\<close>

lemma component_below_total_if_remainder_positive:
  fixes component remainder total :: real
  assumes decomposition: "total = component + remainder"
    and remainder_positive: "0 < remainder"
  shows "component < total"
  using decomposition remainder_positive by linarith

lemma component_at_most_total_if_remainder_nonnegative:
  fixes component remainder total :: real
  assumes decomposition: "total = component + remainder"
    and remainder_nonnegative: "0 \<le> remainder"
  shows "component \<le> total"
  using decomposition remainder_nonnegative by linarith

lemma finite_sum_equal_if_terms_equal:
  assumes finite_index: "finite I"
    and pointwise: "\<And>i. i \<in> I \<Longrightarrow> cr i = cv i"
  shows "(\<Sum>i\<in>I. cr i) = (\<Sum>i\<in>I. cv i)"
proof (rule sum.cong)
  show "I = I" by simp
next
  fix i
  assume i_mem: "i \<in> I"
  show "cr i = cv i" by (rule pointwise[OF i_mem])
qed

lemma summable_term_strictly_below_total_if_other_positive:
  fixes f :: "nat \<Rightarrow> real"
  assumes summable_f: "summable f"
    and nonnegative: "\<And>n. 0 \<le> f n"
    and different: "j \<noteq> i"
    and positive_other: "0 < f j"
  shows "f i < suminf f"
proof -
  have finite_pair: "finite {i,j}" by simp
  have pair_bound: "sum f {i,j} \<le> suminf f"
    by (rule sum_le_suminf[OF summable_f finite_pair nonnegative])
  have pair_sum: "sum f {i,j} = f i + f j"
    using different by simp
  from pair_bound pair_sum positive_other show ?thesis
    by linarith
qed

lemma positive_summable_terms_strictly_below_total:
  fixes f :: "nat \<Rightarrow> real"
  assumes summable_f: "summable f"
    and positive: "\<And>n. 0 < f n"
  shows "\<forall>i::nat. f i < suminf f"
proof (rule allI)
  fix i :: nat
  have nonnegative: "\<And>n. 0 \<le> f n"
  proof -
    fix n
    have "0 < f n" by (rule positive)
    then show "0 \<le> f n" by linarith
  qed
  show "f i < suminf f"
  proof (cases i)
    case 0
    have different: "(1::nat) \<noteq> 0" by simp
    have positive_other: "0 < f (1::nat)" by (rule positive)
    show ?thesis
      using summable_term_strictly_below_total_if_other_positive[
        where i=0 and j=1, OF summable_f nonnegative different positive_other]
      by (simp add: 0)
  next
    case (Suc k)
    have different: "(0::nat) \<noteq> Suc k" by simp
    have positive_other: "0 < f (0::nat)" by (rule positive)
    show ?thesis
      using summable_term_strictly_below_total_if_other_positive[
        where i="Suc k" and j=0, OF summable_f nonnegative different positive_other]
      by (simp add: Suc)
  qed
qed

section \<open>Positive integer step costs cannot have a finite infinite sum\<close>

lemma positive_step_prefix_sum_lower_bound:
  fixes c :: "nat \<Rightarrow> nat"
  assumes positive: "\<And>i. 1 \<le> c i"
  shows "n \<le> (\<Sum>i<n. c i)"
proof (induction n)
  case 0
  then show ?case by simp
next
  case (Suc n)
  have positive_n: "1 \<le> c n" by (rule positive)
  show ?case using Suc.IH positive_n by (simp add: sum.lessThan_Suc; linarith)
qed

lemma positive_step_prefix_sums_unbounded:
  fixes c :: "nat \<Rightarrow> nat"
  assumes positive: "\<And>i. 1 \<le> c i"
  shows "\<forall>B. \<exists>n. B < (\<Sum>i<n. c i)"
proof
  fix B
  have lower: "Suc B \<le> (\<Sum>i<Suc B. c i)"
    by (rule positive_step_prefix_sum_lower_bound[OF positive])
  show "\<exists>n. B < (\<Sum>i<n. c i)"
    using lower by (intro exI[of _ "Suc B"]) simp
qed

section \<open>Proposition 2.2: the proper-subproblem reading\<close>

text \<open>
The next real-valued cost sequences are a countable countermodel to the
proper-subproblem conclusion of Proposition 2.2. Both positive series sum
to one. Every resolution term differs from every verification term, so the
cross-index hypothesis holds (in a stronger form) but no indexed proper
subproblem is in equilibrium. These are abstract real costs, not integer
machine-step counts.
\<close>

lemma proposition_2_2_finite_aggregate_countermodel:
  "(\<Sum>i\<in>{0::nat,1}. (if i = 0 then (1/3::real) else 2/3)) = 1
   \<and> (\<Sum>i\<in>{0::nat,1}. (if i = 0 then (1/4::real) else 3/4)) = 1
   \<and> (\<forall>i\<in>{0::nat,1}. \<forall>j\<in>{0::nat,1}.
        (if i = 0 then (1/3::real) else 2/3) \<noteq>
        (if j = 0 then (1/4::real) else 3/4))"
  by (simp; field_simp; linarith)

text \<open>
The finite Isabelle countermodel proves that equal aggregate costs do not
force any matching termwise equality. The stronger countable positive-real
countermodel is checked independently with exact rational arithmetic in the
Phase 3 Python tests. The source's non-strict subproblem relations still make
the literal parent-level conclusion reflexive when the parent solves itself.
\<close>

lemma proposition_2_2_literal_reflexive_reading:
  assumes subproblem_refl: "subproblem T T"
    and subsolution_refl: "subsolution U U"
    and solves: "solves U T"
    and parent_equilibrium: "Cr T U = Cv T U"
  shows "\<exists>Q L. subproblem Q T \<and> subsolution L U \<and> solves L Q \<and> Cr Q L = Cv Q L"
  using subproblem_refl subsolution_refl solves parent_equilibrium by blast

section \<open>Proposition 2.3: bottom-up equilibrium transfer\<close>

lemma finite_proposition_2_3:
  assumes finite_subproblems: "finite I"
    and pairwise_equilibrium: "\<And>i. i \<in> I \<Longrightarrow> cr i = cv i"
    and resolution_decomposition: "parent_r = base_r + (\<Sum>i\<in>I. cr i)"
    and verification_decomposition: "parent_v = base_v + (\<Sum>i\<in>I. cv i)"
    and base_equilibrium: "base_r = base_v"
  shows "parent_r = parent_v"
proof -
  have sums_equal: "(\<Sum>i\<in>I. cr i) = (\<Sum>i\<in>I. cv i)"
    by (rule finite_sum_equal_if_terms_equal[OF finite_subproblems pairwise_equilibrium])
  show ?thesis
    using resolution_decomposition verification_decomposition
      base_equilibrium sums_equal by simp
qed

lemma countable_aggregate_equality_if_terms_equal:
  fixes cr cv :: "nat \<Rightarrow> real"
  assumes pointwise: "\<And>i. cr i = cv i"
  shows "suminf cr = suminf cv"
  by (rule suminf_cong[OF pointwise])

lemma countable_proposition_2_3:
  fixes cr cv :: "nat \<Rightarrow> real"
  assumes resolution_summable: "summable cr"
    and verification_summable: "summable cv"
    and pairwise_equilibrium: "\<And>i. cr i = cv i"
    and parent_resolution_decomposition: "parent_r = base_r + suminf cr"
    and parent_verification_decomposition: "parent_v = base_v + suminf cv"
    and base_equilibrium: "base_r = base_v"
  shows "parent_r = parent_v"
proof -
  have aggregates_equal: "suminf cr = suminf cv"
    by (rule countable_aggregate_equality_if_terms_equal[OF pairwise_equilibrium])
  show ?thesis
    using parent_resolution_decomposition parent_verification_decomposition
      base_equilibrium aggregates_equal by simp
qed

section \<open>Theorem 2.5: polynomial transfer\<close>

lemma theorem_2_5_profile_transfer_under_tail_equality:
  assumes head_poly: "polynomial_time_profile head"
    and tail_equals_head: "tail = head"
    and parent_decomposition: "parent = (\<lambda>n. head n + tail n)"
  shows "polynomial_time_profile parent"
proof -
  have doubled: "polynomial_time_profile (\<lambda>n. 2 * head n)"
    by (rule polynomial_profile_double[OF head_poly])
  show ?thesis using doubled tail_equals_head parent_decomposition by simp
qed

text \<open>
Theorem 2.5's displayed proof uses the identity
\<Sum>_{i\<ge>2} Cr(T_i,K_i) = Cr(T_1,K_1). The order-theoretic definition of
regularity in Phase 2 does not itself imply this cost identity. The lemma
above is therefore explicitly conditional on the source's unproved tail
identity and on an input-size-indexed runtime profile.
\<close>

section \<open>Theorem 2.7: positive integer execution costs\<close>

lemma finite_total_incompatible_with_infinitely_many_positive_step_costs:
  fixes c :: "nat \<Rightarrow> nat"
  assumes positive: "\<And>i. 1 \<le> c i"
  shows "\<not> (\<exists>B. \<forall>n. (\<Sum>i<n. c i) \<le> B)"
proof
  assume bounded: "\<exists>B. \<forall>n. (\<Sum>i<n. c i) \<le> B"
  then obtain B where bound: "\<forall>n. (\<Sum>i<n. c i) \<le> B" by blast
  have lower: "Suc B \<le> (\<Sum>i<Suc B. c i)"
    by (rule positive_step_prefix_sum_lower_bound[OF positive])
  have upper: "(\<Sum>i<Suc B. c i) \<le> B" using bound by blast
  from lower upper show False by linarith
qed


text \<open>
For genuine step counts, every terminating non-empty execution has a
positive integer cost. Infinitely many separately executed proper
subproblems then force unbounded partial sums. This gives a precise route
to an infinite total, but it requires a decomposition of the parent runtime
into those executions and an infinite family of distinct required subproblems.
The source instead argues that real-valued costs tend to zero and calls that
incompatible with solvability; no positive lower bound is stated there.
\<close>

section \<open>Theorem 2.8 and Corollary 2.1: extension under additive decomposition\<close>

lemma one_step_equilibrium_extension:
  assumes child_equilibrium: "child_r = child_v"
    and layer_equilibrium: "layer_r = layer_v"
    and resolution_decomposition: "parent_r = child_r + layer_r"
    and verification_decomposition: "parent_v = child_v + layer_v"
  shows "parent_r = parent_v"
  using child_equilibrium layer_equilibrium resolution_decomposition
    verification_decomposition by simp

lemma finite_chain_equilibrium_extension:
  assumes finite_layers: "finite I"
    and base_equilibrium: "base_r = base_v"
    and every_layer_equilibrium: "\<And>i. i \<in> I \<Longrightarrow> r_layer i = v_layer i"
    and resolution_decomposition: "parent_r = base_r + (\<Sum>i\<in>I. r_layer i)"
    and verification_decomposition: "parent_v = base_v + (\<Sum>i\<in>I. v_layer i)"
  shows "parent_r = parent_v"
proof -
  have layers_equal: "(\<Sum>i\<in>I. r_layer i) = (\<Sum>i\<in>I. v_layer i)"
    by (rule finite_sum_equal_if_terms_equal[OF finite_layers every_layer_equilibrium])
  show ?thesis
    using base_equilibrium resolution_decomposition verification_decomposition
      layers_equal by simp
qed

lemma countable_chain_equilibrium_extension:
  fixes r_layer v_layer :: "nat \<Rightarrow> real"
  assumes resolution_layers_summable: "summable r_layer"
    and verification_layers_summable: "summable v_layer"
    and base_equilibrium: "base_r = base_v"
    and every_layer_equilibrium: "\<And>i. r_layer i = v_layer i"
    and resolution_decomposition: "parent_r = base_r + suminf r_layer"
    and verification_decomposition: "parent_v = base_v + suminf v_layer"
  shows "parent_r = parent_v"
proof -
  have layers_equal: "suminf r_layer = suminf v_layer"
    by (rule countable_aggregate_equality_if_terms_equal[OF every_layer_equilibrium])
  show ?thesis
    using base_equilibrium resolution_decomposition verification_decomposition
      layers_equal by simp
qed

lemma corollary_2_1_profile_transfer:
  assumes parent_equilibrium: "profiles_in_equilibrium resolution verification"
    and verification_poly: "polynomial_time_profile verification"
  shows "polynomial_time_profile resolution"
proof -
  obtain c d where c_nonneg: "0 \<le> c"
    and verification_bound:
      "\<forall>n. 0 \<le> verification n \<and>
        verification n \<le> c * (real n + 1) ^ d"
    using verification_poly unfolding polynomial_time_profile_def by blast
  have equal_profiles: "\<forall>n. resolution n = verification n"
    using parent_equilibrium unfolding profiles_in_equilibrium_def .
  show ?thesis
    unfolding polynomial_time_profile_def
  proof (rule exI[of _ c], rule exI[of _ d], rule conjI)
    show "0 \<le> c" by (rule c_nonneg)
  next
    show "\<forall>n. 0 \<le> resolution n \<and>
      resolution n \<le> c * (real n + 1) ^ d"
    proof
      fix n
      have equal_at_n: "resolution n = verification n"
        using equal_profiles by (rule spec)
      have verification_at_n:
        "0 \<le> verification n \<and>
          verification n \<le> c * (real n + 1) ^ d"
        using verification_bound by (rule spec)
      show "0 \<le> resolution n \<and>
        resolution n \<le> c * (real n + 1) ^ d"
      proof
        show "0 \<le> resolution n"
          using equal_at_n verification_at_n by simp
        show "resolution n \<le> c * (real n + 1) ^ d"
          using equal_at_n verification_at_n by simp
      qed
    qed
  qed
qed

end
