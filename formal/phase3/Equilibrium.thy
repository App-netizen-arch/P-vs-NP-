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

definition p22_resolution_cost :: "nat \<Rightarrow> real" where
  "p22_resolution_cost i = (1/2::real) ^ Suc i"

definition p22_verification_cost :: "nat \<Rightarrow> real" where
  "p22_verification_cost i = (2/3::real) * (1/3) ^ i"

lemma p22_resolution_costs_sum_to_one:
  "(\<lambda>i. p22_resolution_cost i) sums 1"
proof -
  have geometric: "(\<lambda>i. (1/2::real)^i) sums 2"
    using geometric_sums[of "(1/2::real)"] by simp
  have divided: "(\<lambda>i. (1/2::real)^i / 2) sums (2 / 2)"
    by (rule sums_divide[OF geometric])
  have same: "(\<lambda>i. p22_resolution_cost i) = (\<lambda>i. (1/2::real)^i / 2)"
    by (simp add: p22_resolution_cost_def power_Suc field_simps)
  show ?thesis using divided by (simp add: same)
qed

lemma p22_verification_costs_sum_to_one:
  "(\<lambda>i. p22_verification_cost i) sums 1"
proof -
  have geometric: "(\<lambda>i. (1/3::real)^i) sums (3/2)"
    using geometric_sums[of "(1/3::real)"] by simp
  have scaled: "(\<lambda>i. (2/3::real) * (1/3::real)^i) sums
      ((2/3::real) * (3/2::real))"
    by (rule sums_mult[OF geometric])
  show ?thesis
    using scaled by (simp add: p22_verification_cost_def)
qed

lemma p22_resolution_total_is_one:
  "suminf p22_resolution_cost = 1"
  using sums_unique[OF p22_resolution_costs_sum_to_one] by simp

lemma p22_verification_total_is_one:
  "suminf p22_verification_cost = 1"
  using sums_unique[OF p22_verification_costs_sum_to_one] by simp

lemma p22_parent_costs_are_equal:
  "suminf p22_resolution_cost = suminf p22_verification_cost"
  by (simp add: p22_resolution_total_is_one p22_verification_total_is_one)

lemma p22_cross_index_costs_are_all_unequal:
  "p22_resolution_cost i \<noteq> p22_verification_cost j"
proof
  assume equal: "p22_resolution_cost i = p22_verification_cost j"
  have power_equality_real:
    "(3::real) ^ Suc j = 2 ^ Suc (Suc i)"
    using equal by (simp add: p22_resolution_cost_def
        p22_verification_cost_def field_simps)
  have power_equality_nat:
    "(3::nat) ^ Suc j = 2 ^ Suc (Suc i)"
  proof -
    show ?thesis
      using power_equality_real by (exact_mod_cast)
  qed
  have odd_left: "odd ((3::nat) ^ Suc j)" by simp
  have even_right: "even (2 ^ Suc (Suc i))" by simp
  from power_equality_nat odd_left even_right show False by simp
qed

lemma p22_no_proper_pair_is_in_equilibrium:
  "\<forall>i. p22_resolution_cost i \<noteq> p22_verification_cost i"
  using p22_cross_index_costs_are_all_unequal by blast

lemma proposition_2_2_proper_subproblem_countermodel:
  "suminf p22_resolution_cost = suminf p22_verification_cost \<and>
   (\<forall>i j. i \<noteq> j \<longrightarrow> p22_resolution_cost i \<noteq> p22_verification_cost j) \<and>
   (\<forall>i. p22_resolution_cost i \<noteq> p22_verification_cost i)"
  using p22_parent_costs_are_equal p22_cross_index_costs_are_all_unequal
    p22_no_proper_pair_is_in_equilibrium by blast

text \<open>
The source statement uses Q \<le> T and L \<le> U, not Q < T and L < U. If both
relations are reflexive and U solves T, the literal statement is immediate
by choosing Q=T and L=U. The nontrivial reading used in the proof is that a
proper indexed subproblem/subsolution is found. The countermodel above
addresses that nontrivial reading; the missing subsolution relation remains
a source-semantic obligation.
\<close>

lemma proposition_2_2_literal_reflexive_reading:
  assumes subproblem_refl: "subproblem T T"
    and subsolution_refl: "subsolution U U"
    and solves: "solves U T"
    and parent_equilibrium: "Cr T U = Cv T U"
  shows "\<exists>Q L. subproblem Q T \<and> subsolution L U \<and> solves L Q \<and> Cr Q L = Cv Q L"
  using subproblem_refl subsolution_refl solves parent_equilibrium by blast

datatype p22_problem = P22_Parent | P22_Child nat
datatype p22_solution = P22_ParentSolution | P22_ChildSolution nat

fun p22_subproblem :: "p22_problem \<Rightarrow> p22_problem \<Rightarrow> bool" where
  "p22_subproblem P22_Parent P22_Parent = True"
| "p22_subproblem (P22_Child i) P22_Parent = True"
| "p22_subproblem (P22_Child j) (P22_Child i) = (i \<le> j)"
| "p22_subproblem _ _ = False"

fun p22_subsolution :: "p22_solution \<Rightarrow> p22_solution \<Rightarrow> bool" where
  "p22_subsolution P22_ParentSolution P22_ParentSolution = True"
| "p22_subsolution (P22_ChildSolution i) P22_ParentSolution = True"
| "p22_subsolution (P22_ChildSolution j) (P22_ChildSolution i) = (i \<le> j)"
| "p22_subsolution _ _ = False"

fun p22_solves :: "p22_solution \<Rightarrow> p22_problem \<Rightarrow> bool" where
  "p22_solves P22_ParentSolution P22_Parent = True"
| "p22_solves (P22_ChildSolution i) (P22_Child j) = (i = j)"
| "p22_solves _ _ = False"

fun p22_resolution_pair_cost :: "p22_problem \<Rightarrow> p22_solution \<Rightarrow> real" where
  "p22_resolution_pair_cost P22_Parent P22_ParentSolution = suminf p22_resolution_cost"
| "p22_resolution_pair_cost (P22_Child i) (P22_ChildSolution j) =
    (if i = j then p22_resolution_cost i else 0)"
| "p22_resolution_pair_cost _ _ = 0"

fun p22_verification_pair_cost :: "p22_problem \<Rightarrow> p22_solution \<Rightarrow> real" where
  "p22_verification_pair_cost P22_Parent P22_ParentSolution = suminf p22_verification_cost"
| "p22_verification_pair_cost (P22_Child i) (P22_ChildSolution j) =
    (if i = j then p22_verification_cost i else 0)"
| "p22_verification_pair_cost _ _ = 0"

definition p22_pair_in_equilibrium :: "p22_problem \<Rightarrow> p22_solution \<Rightarrow> bool" where
  "p22_pair_in_equilibrium T U \<longleftrightarrow>
    p22_solves U T \<and> p22_resolution_pair_cost T U = p22_verification_pair_cost T U"

lemma p22_child_sequence_is_descending:
  "p22_subproblem (P22_Child (Suc i)) (P22_Child i)"
  by simp

lemma p22_subsolution_sequence_is_descending:
  "p22_subsolution (P22_ChildSolution (Suc i)) (P22_ChildSolution i)"
  by simp

lemma p22_every_proper_subproblem_is_enumerated:
  assumes "p22_subproblem Q P22_Parent" "Q \<noteq> P22_Parent"
  shows "\<exists>i. Q = P22_Child i"
  using assms by (cases Q) auto

lemma p22_every_proper_subsolution_is_enumerated:
  assumes "p22_subsolution L P22_ParentSolution" "L \<noteq> P22_ParentSolution"
  shows "\<exists>i. L = P22_ChildSolution i"
  using assms by (cases L) auto

lemma p22_each_indexed_child_is_solved:
  "p22_solves (P22_ChildSolution i) (P22_Child i)"
  by simp

lemma p22_parent_pair_is_in_equilibrium:
  "p22_pair_in_equilibrium P22_Parent P22_ParentSolution"
  by (simp add: p22_pair_in_equilibrium_def
      p22_resolution_pair_cost.simps p22_verification_pair_cost.simps
      p22_parent_costs_are_equal)

lemma p22_no_proper_indexed_pair_is_in_equilibrium:
  "\<not> p22_pair_in_equilibrium (P22_Child i) (P22_ChildSolution i)"
  by (simp add: p22_pair_in_equilibrium_def
      p22_resolution_pair_cost.simps p22_verification_pair_cost.simps
      p22_cross_index_costs_are_all_unequal)

lemma p22_no_proper_subproblem_equilibrium:
  "\<not> (\<exists>Q L.
      p22_subproblem Q P22_Parent \<and> Q \<noteq> P22_Parent \<and>
      p22_subsolution L P22_ParentSolution \<and> L \<noteq> P22_ParentSolution \<and>
      p22_solves L Q \<and> p22_pair_in_equilibrium Q L)"
proof
  assume exists_pair:
    "\<exists>Q L. p22_subproblem Q P22_Parent \<and> Q \<noteq> P22_Parent \<and>
      p22_subsolution L P22_ParentSolution \<and> L \<noteq> P22_ParentSolution \<and>
      p22_solves L Q \<and> p22_pair_in_equilibrium Q L"
  then obtain Q L where q_sub: "p22_subproblem Q P22_Parent"
    and q_ne: "Q \<noteq> P22_Parent"
    and l_sub: "p22_subsolution L P22_ParentSolution"
    and l_ne: "L \<noteq> P22_ParentSolution"
    and solves: "p22_solves L Q"
    and equilibrium: "p22_pair_in_equilibrium Q L"
    by blast
  obtain i where q_eq: "Q = P22_Child i"
    using p22_every_proper_subproblem_is_enumerated[OF q_sub q_ne] by blast
  obtain j where l_eq: "L = P22_ChildSolution j"
    using p22_every_proper_subsolution_is_enumerated[OF l_sub l_ne] by blast
  have indices_equal: "i = j"
    using solves q_eq l_eq by simp
  have no_equilibrium:
    "\<not> p22_pair_in_equilibrium (P22_Child i) (P22_ChildSolution i)"
    by (rule p22_no_proper_indexed_pair_is_in_equilibrium)
  show False using equilibrium q_eq l_eq indices_equal no_equilibrium by simp
qed

lemma p22_no_nonparent_equilibrium:
  "\<not> (\<exists>Q L.
      p22_subproblem Q P22_Parent \<and>
      p22_subsolution L P22_ParentSolution \<and>
      p22_solves L Q \<and>
      p22_pair_in_equilibrium Q L \<and>
      (Q \<noteq> P22_Parent \<or> L \<noteq> P22_ParentSolution))"
proof
  assume exists_pair:
    "\<exists>Q L. p22_subproblem Q P22_Parent \<and>
      p22_subsolution L P22_ParentSolution \<and>
      p22_solves L Q \<and> p22_pair_in_equilibrium Q L \<and>
      (Q \<noteq> P22_Parent \<or> L \<noteq> P22_ParentSolution)"
  then obtain Q L where q_sub: "p22_subproblem Q P22_Parent"
    and l_sub: "p22_subsolution L P22_ParentSolution"
    and solves: "p22_solves L Q"
    and equilibrium: "p22_pair_in_equilibrium Q L"
    and nonparent: "Q \<noteq> P22_Parent \<or> L \<noteq> P22_ParentSolution"
    by blast
  show False
  proof (cases Q)
    case P22_Parent
    have l_eq: "L = P22_ParentSolution"
      using P22_Parent solves by (cases L) auto
    with nonparent P22_Parent show False by simp
  next
    case (P22_Child i)
    with solves obtain j where "L = P22_ChildSolution j" and "i = j"
      by (cases L) auto
    with equilibrium P22_Child show False
      by (simp add: p22_pair_in_equilibrium_def
          p22_resolution_pair_cost.simps p22_verification_pair_cost.simps
          p22_cross_index_costs_are_all_unequal)
  qed
qed

lemma p22_regular_chain_countermodel:
  "p22_pair_in_equilibrium P22_Parent P22_ParentSolution
   \<and> (\<forall>i. p22_subproblem (P22_Child (Suc i)) (P22_Child i))
   \<and> (\<forall>i. p22_subsolution (P22_ChildSolution (Suc i)) (P22_ChildSolution i))
   \<and> (\<forall>i. p22_solves (P22_ChildSolution i) (P22_Child i))
   \<and> (\<forall>i. \<not> p22_pair_in_equilibrium (P22_Child i) (P22_ChildSolution i))"
  using p22_parent_pair_is_in_equilibrium p22_child_sequence_is_descending
    p22_subsolution_sequence_is_descending p22_each_indexed_child_is_solved
    p22_no_proper_indexed_pair_is_in_equilibrium
  by blast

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
    using c_nonneg verification_bound equal_profiles by blast
qed

end
