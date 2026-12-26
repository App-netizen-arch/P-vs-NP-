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
  by (simp; linarith)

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



section \<open>Countable exact countermodel for Proposition 2.2\<close>

text \<open>
The source's hypothesis excludes equality only across different indices:
Cr(T_i,U_i) \<noteq> Cv(T_j,U_j) when i \<noteq> j. The following real-cost
sequences satisfy a stronger condition: every resolution term differs from
every verification term, while both countable sums are exactly one.
\<close>

definition p3_prop22_resolution :: "nat \<Rightarrow> real" where
  "p3_prop22_resolution n = (1/2::real) * (1/2)^n"

definition p3_prop22_verification :: "nat \<Rightarrow> real" where
  "p3_prop22_verification n = (2/3::real) * (1/3)^n"

lemma p3_half_geometric_summable:
  "summable (\<lambda>n::nat. (1/2::real)^n)"
  by (rule summable_geometric; simp)

lemma p3_third_geometric_summable:
  "summable (\<lambda>n::nat. (1/3::real)^n)"
  by (rule summable_geometric; simp)

lemma p3_prop22_resolution_sum:
  "suminf p3_prop22_resolution = 1"
proof -
  have geom:
    "suminf (\<lambda>n::nat. (1/2::real)^n) = (2::real)"
  proof -
    have "suminf (\<lambda>n::nat. (1/2::real)^n) =
        1 / (1 - (1/2::real))"
      by (rule suminf_geometric; simp)
    then show ?thesis by (simp add: field_simps)
  qed
  have "suminf p3_prop22_resolution =
      (1/2::real) * suminf (\<lambda>n::nat. (1/2::real)^n)"
    unfolding p3_prop22_resolution_def
    by (rule suminf_mult[OF p3_half_geometric_summable])
  also have "... = 1" using geom by simp
  finally show ?thesis .
qed

lemma p3_prop22_verification_sum:
  "suminf p3_prop22_verification = 1"
proof -
  have geom:
    "suminf (\<lambda>n::nat. (1/3::real)^n) = (3/2::real)"
  proof -
    have "suminf (\<lambda>n::nat. (1/3::real)^n) =
        1 / (1 - (1/3::real))"
      by (rule suminf_geometric; simp)
    then show ?thesis by (simp add: field_simps)
  qed
  have "suminf p3_prop22_verification =
      (2/3::real) * suminf (\<lambda>n::nat. (1/3::real)^n)"
    unfolding p3_prop22_verification_def
    by (rule suminf_mult[OF p3_third_geometric_summable])
  also have "... = 1" using geom by simp
  finally show ?thesis .
qed

lemma p3_prop22_all_cross_terms_unequal:
  "p3_prop22_resolution i \<noteq> p3_prop22_verification j"
proof
  assume equal:
    "p3_prop22_resolution i = p3_prop22_verification j"
  have real_power_equation:
    "(3::real)^(j+1) = (2::real)^(i+2)"
    using equal
    unfolding p3_prop22_resolution_def p3_prop22_verification_def
    by (simp add: field_simps power_add)
  have nat_power_equation:
    "(3::nat)^(j+1) = (2::nat)^(i+2)"
  proof -
    have cast_equation:
      "(of_nat ((3::nat)^(j+1))::real) = of_nat ((2::nat)^(i+2))"
      using real_power_equation by simp
    from cast_equation show ?thesis
      by (simp only: of_nat_eq_iff)
  qed
  have odd_three_power: "odd ((3::nat)^(j+1))"
    by (induction j) simp_all
  have even_two_power: "even ((2::nat)^(i+2))"
    by simp
  from nat_power_equation odd_three_power even_two_power
  show False by simp
qed

theorem proposition_2_2_proper_indexed_countermodel:
  "suminf p3_prop22_resolution = suminf p3_prop22_verification
   \<and> (\<forall>i j. p3_prop22_resolution i \<noteq> p3_prop22_verification j)"
proof (intro conjI)
  show "suminf p3_prop22_resolution = suminf p3_prop22_verification"
    using p3_prop22_resolution_sum p3_prop22_verification_sum by simp
  show "\<forall>i j. p3_prop22_resolution i \<noteq> p3_prop22_verification j"
    by (intro allI; rule p3_prop22_all_cross_terms_unequal)
qed


section \<open>Complete structural countermodel for Proposition 2.2\<close>

text \<open>
The preceding geometric-series argument is now instantiated in one explicit
problem/solution structure. The parent problem and parent solution each have
countably many proper descendants, enumerated by a regular chain. Each proper
subproblem has its matching proper subsolution, and conversely. The parent
resolution and verification costs both equal the corresponding countable
aggregate (one). Nevertheless, no solved proper pair is in equilibrium.
This is a structural countermodel with abstract positive real costs; it is
not an integer-step machine model.
\<close>

datatype p3_prop22_problem =
    P3_Prop22_Parent
  | P3_Prop22_Subproblem nat

datatype p3_prop22_solution =
    P3_Prop22_Parent_Solution
  | P3_Prop22_Subsolution nat

fun p3_prop22_problem_subproblem ::
  "p3_prop22_problem \<Rightarrow> p3_prop22_problem \<Rightarrow> bool" where
  "p3_prop22_problem_subproblem P3_Prop22_Parent P3_Prop22_Parent = True"
| "p3_prop22_problem_subproblem (P3_Prop22_Subproblem _) P3_Prop22_Parent = True"
| "p3_prop22_problem_subproblem
     (P3_Prop22_Subproblem n) (P3_Prop22_Subproblem m) = (m \<le> n)"
| "p3_prop22_problem_subproblem _ _ = False"

fun p3_prop22_solution_subsolution ::
  "p3_prop22_solution \<Rightarrow> p3_prop22_solution \<Rightarrow> bool" where
  "p3_prop22_solution_subsolution
     P3_Prop22_Parent_Solution P3_Prop22_Parent_Solution = True"
| "p3_prop22_solution_subsolution
     (P3_Prop22_Subsolution _) P3_Prop22_Parent_Solution = True"
| "p3_prop22_solution_subsolution
     (P3_Prop22_Subsolution n) (P3_Prop22_Subsolution m) = (m \<le> n)"
| "p3_prop22_solution_subsolution _ _ = False"

definition p3_prop22_problem_proper_subproblem ::
  "p3_prop22_problem \<Rightarrow> p3_prop22_problem \<Rightarrow> bool" where
  "p3_prop22_problem_proper_subproblem x y \<longleftrightarrow>
    p3_prop22_problem_subproblem x y \<and> x \<noteq> y"

definition p3_prop22_solution_proper_subsolution ::
  "p3_prop22_solution \<Rightarrow> p3_prop22_solution \<Rightarrow> bool" where
  "p3_prop22_solution_proper_subsolution x y \<longleftrightarrow>
    p3_prop22_solution_subsolution x y \<and> x \<noteq> y"

text \<open>
These definitions duplicate the source-shaped proper-descendant regularity
predicate from Phase 2 locally, so the dedicated Phase 3 session remains
independent of the separate scaffold session.
\<close>

definition p3_prop22_regular_problem :: "p3_prop22_problem \<Rightarrow> bool" where
  "p3_prop22_regular_problem v \<longleftrightarrow>
    (\<exists>f :: nat \<Rightarrow> p3_prop22_problem.
      (\<forall>i. p3_prop22_problem_subproblem (f (Suc i)) (f i)) \<and>
      (\<forall>i. p3_prop22_problem_proper_subproblem (f i) v) \<and>
      (\<forall>x. p3_prop22_problem_proper_subproblem x v
        \<longrightarrow> (\<exists>i. f i = x)))"

definition p3_prop22_regular_solution :: "p3_prop22_solution \<Rightarrow> bool" where
  "p3_prop22_regular_solution v \<longleftrightarrow>
    (\<exists>f :: nat \<Rightarrow> p3_prop22_solution.
      (\<forall>i. p3_prop22_solution_subsolution (f (Suc i)) (f i)) \<and>
      (\<forall>i. p3_prop22_solution_proper_subsolution (f i) v) \<and>
      (\<forall>x. p3_prop22_solution_proper_subsolution x v
        \<longrightarrow> (\<exists>i. f i = x)))"

fun p3_prop22_structural_solves ::
  "p3_prop22_solution \<Rightarrow> p3_prop22_problem \<Rightarrow> bool" where
  "p3_prop22_structural_solves
     P3_Prop22_Parent_Solution P3_Prop22_Parent = True"
| "p3_prop22_structural_solves
     (P3_Prop22_Subsolution i) (P3_Prop22_Subproblem j) = (i = j)"
| "p3_prop22_structural_solves _ _ = False"

fun p3_prop22_structural_resolution_cost ::
  "p3_prop22_problem \<Rightarrow> p3_prop22_solution \<Rightarrow> real" where
  "p3_prop22_structural_resolution_cost
     P3_Prop22_Parent P3_Prop22_Parent_Solution = 1"
| "p3_prop22_structural_resolution_cost
     (P3_Prop22_Subproblem i) (P3_Prop22_Subsolution j) =
       (if i = j then p3_prop22_resolution i else 0)"
| "p3_prop22_structural_resolution_cost _ _ = 0"

fun p3_prop22_structural_verification_cost ::
  "p3_prop22_problem \<Rightarrow> p3_prop22_solution \<Rightarrow> real" where
  "p3_prop22_structural_verification_cost
     P3_Prop22_Parent P3_Prop22_Parent_Solution = 1"
| "p3_prop22_structural_verification_cost
     (P3_Prop22_Subproblem i) (P3_Prop22_Subsolution j) =
       (if i = j then p3_prop22_verification i else 0)"
| "p3_prop22_structural_verification_cost _ _ = 0"

lemma p3_prop22_parent_problem_is_regular:
  "p3_prop22_regular_problem P3_Prop22_Parent"
proof -
  have chain:
    "\<forall>i. p3_prop22_problem_subproblem
      (P3_Prop22_Subproblem (Suc i)) (P3_Prop22_Subproblem i)"
    by simp
  have proper:
    "\<forall>i. p3_prop22_problem_proper_subproblem
      (P3_Prop22_Subproblem i) P3_Prop22_Parent"
    by (simp add: p3_prop22_problem_proper_subproblem_def)
  have covers:
    "\<forall>x. p3_prop22_problem_proper_subproblem x P3_Prop22_Parent
      \<longrightarrow> (\<exists>i. P3_Prop22_Subproblem i = x)"
  proof
    fix x
    show "p3_prop22_problem_proper_subproblem x P3_Prop22_Parent
      \<longrightarrow> (\<exists>i. P3_Prop22_Subproblem i = x)"
    proof
      assume px:
        "p3_prop22_problem_proper_subproblem x P3_Prop22_Parent"
      obtain n where x_eq: "x = P3_Prop22_Subproblem n"
        using px
        by (cases x; auto simp: p3_prop22_problem_proper_subproblem_def)
      show "\<exists>i. P3_Prop22_Subproblem i = x"
        using x_eq by blast
    qed
  qed
  show ?thesis
    unfolding p3_prop22_regular_problem_def
    using chain proper covers by blast
qed

lemma p3_prop22_parent_solution_is_regular:
  "p3_prop22_regular_solution P3_Prop22_Parent_Solution"
proof -
  have chain:
    "\<forall>i. p3_prop22_solution_subsolution
      (P3_Prop22_Subsolution (Suc i)) (P3_Prop22_Subsolution i)"
    by simp
  have proper:
    "\<forall>i. p3_prop22_solution_proper_subsolution
      (P3_Prop22_Subsolution i) P3_Prop22_Parent_Solution"
    by (simp add: p3_prop22_solution_proper_subsolution_def)
  have covers:
    "\<forall>x. p3_prop22_solution_proper_subsolution
      x P3_Prop22_Parent_Solution
      \<longrightarrow> (\<exists>i. P3_Prop22_Subsolution i = x)"
  proof
    fix x
    show "p3_prop22_solution_proper_subsolution
      x P3_Prop22_Parent_Solution
      \<longrightarrow> (\<exists>i. P3_Prop22_Subsolution i = x)"
    proof
      assume px:
        "p3_prop22_solution_proper_subsolution
          x P3_Prop22_Parent_Solution"
      obtain n where x_eq: "x = P3_Prop22_Subsolution n"
        using px
        by (cases x; auto simp: p3_prop22_solution_proper_subsolution_def)
      show "\<exists>i. P3_Prop22_Subsolution i = x"
        using x_eq by blast
    qed
  qed
  show ?thesis
    unfolding p3_prop22_regular_solution_def
    using chain proper covers by blast
qed

lemma p3_prop22_every_proper_subproblem_has_a_proper_subsolution:
  "\<forall>Q. p3_prop22_problem_proper_subproblem Q P3_Prop22_Parent
    \<longrightarrow> (\<exists>L.
      p3_prop22_solution_proper_subsolution
        L P3_Prop22_Parent_Solution
      \<and> p3_prop22_structural_solves L Q)"
proof
  fix Q
  show "p3_prop22_problem_proper_subproblem Q P3_Prop22_Parent
    \<longrightarrow> (\<exists>L.
      p3_prop22_solution_proper_subsolution
        L P3_Prop22_Parent_Solution
      \<and> p3_prop22_structural_solves L Q)"
  proof
    assume hQ:
      "p3_prop22_problem_proper_subproblem Q P3_Prop22_Parent"
    obtain i where Q_eq: "Q = P3_Prop22_Subproblem i"
      using hQ
      by (cases Q; auto simp: p3_prop22_problem_proper_subproblem_def)
    show "\<exists>L.
      p3_prop22_solution_proper_subsolution
        L P3_Prop22_Parent_Solution
      \<and> p3_prop22_structural_solves L Q"
      using Q_eq
      by (intro exI[of _ "P3_Prop22_Subsolution i"])
        (simp add: p3_prop22_solution_proper_subsolution_def)
  qed
qed

lemma p3_prop22_every_proper_subsolution_solves_a_proper_subproblem:
  "\<forall>L. p3_prop22_solution_proper_subsolution
      L P3_Prop22_Parent_Solution
    \<longrightarrow> (\<exists>Q.
      p3_prop22_problem_proper_subproblem Q P3_Prop22_Parent
      \<and> p3_prop22_structural_solves L Q)"
proof
  fix L
  show "p3_prop22_solution_proper_subsolution
      L P3_Prop22_Parent_Solution
    \<longrightarrow> (\<exists>Q.
      p3_prop22_problem_proper_subproblem Q P3_Prop22_Parent
      \<and> p3_prop22_structural_solves L Q)"
  proof
    assume hL:
      "p3_prop22_solution_proper_subsolution
        L P3_Prop22_Parent_Solution"
    obtain i where L_eq: "L = P3_Prop22_Subsolution i"
      using hL
      by (cases L; auto simp: p3_prop22_solution_proper_subsolution_def)
    show "\<exists>Q.
      p3_prop22_problem_proper_subproblem Q P3_Prop22_Parent
      \<and> p3_prop22_structural_solves L Q"
      using L_eq
      by (intro exI[of _ "P3_Prop22_Subproblem i"])
        (simp add: p3_prop22_problem_proper_subproblem_def)
  qed
qed

lemma p3_prop22_structural_resolution_aggregate:
  "suminf (\<lambda>i. p3_prop22_structural_resolution_cost
      (P3_Prop22_Subproblem i) (P3_Prop22_Subsolution i))
    = p3_prop22_structural_resolution_cost
        P3_Prop22_Parent P3_Prop22_Parent_Solution"
  using p3_prop22_resolution_sum
  by (simp add: p3_prop22_resolution_sum)

lemma p3_prop22_structural_verification_aggregate:
  "suminf (\<lambda>i. p3_prop22_structural_verification_cost
      (P3_Prop22_Subproblem i) (P3_Prop22_Subsolution i))
    = p3_prop22_structural_verification_cost
        P3_Prop22_Parent P3_Prop22_Parent_Solution"
  using p3_prop22_verification_sum
  by (simp add: p3_prop22_verification_sum)

lemma p3_prop22_parent_pair_is_in_equilibrium:
  "p3_prop22_structural_solves
      P3_Prop22_Parent_Solution P3_Prop22_Parent
   \<and> p3_prop22_structural_resolution_cost
      P3_Prop22_Parent P3_Prop22_Parent_Solution
     = p3_prop22_structural_verification_cost
      P3_Prop22_Parent P3_Prop22_Parent_Solution"
  by simp

lemma p3_prop22_no_proper_solved_pair_is_in_equilibrium:
  assumes proper_problem:
      "p3_prop22_problem_proper_subproblem Q P3_Prop22_Parent"
    and proper_solution:
      "p3_prop22_solution_proper_subsolution
        L P3_Prop22_Parent_Solution"
    and solves: "p3_prop22_structural_solves L Q"
  shows "p3_prop22_structural_resolution_cost Q L
       \<noteq> p3_prop22_structural_verification_cost Q L"
proof -
  obtain i where Q_eq: "Q = P3_Prop22_Subproblem i"
    using proper_problem
    by (cases Q;
        auto simp: p3_prop22_problem_proper_subproblem_def)
  obtain j where L_eq: "L = P3_Prop22_Subsolution j"
    using proper_solution
    by (cases L;
        auto simp: p3_prop22_solution_proper_subsolution_def)
  have indices_equal: "i = j"
    using solves Q_eq L_eq by simp
  have costs_differ:
    "p3_prop22_resolution i \<noteq> p3_prop22_verification j"
    by (rule p3_prop22_all_cross_terms_unequal)
  show ?thesis
    using costs_differ indices_equal
    by (simp add: Q_eq L_eq)
qed

theorem proposition_2_2_complete_structural_countermodel:
  "p3_prop22_regular_problem
      P3_Prop22_Parent
   \<and> p3_prop22_regular_solution
      P3_Prop22_Parent_Solution
   \<and> p3_prop22_structural_solves
      P3_Prop22_Parent_Solution P3_Prop22_Parent
   \<and> p3_prop22_structural_resolution_cost
      P3_Prop22_Parent P3_Prop22_Parent_Solution
     = p3_prop22_structural_verification_cost
      P3_Prop22_Parent P3_Prop22_Parent_Solution
   \<and> suminf (\<lambda>i. p3_prop22_structural_resolution_cost
        (P3_Prop22_Subproblem i) (P3_Prop22_Subsolution i))
      = p3_prop22_structural_resolution_cost
          P3_Prop22_Parent P3_Prop22_Parent_Solution
   \<and> suminf (\<lambda>i. p3_prop22_structural_verification_cost
        (P3_Prop22_Subproblem i) (P3_Prop22_Subsolution i))
      = p3_prop22_structural_verification_cost
          P3_Prop22_Parent P3_Prop22_Parent_Solution
   \<and> (\<forall>Q. p3_prop22_problem_proper_subproblem
        Q P3_Prop22_Parent
      \<longrightarrow> (\<exists>L. p3_prop22_solution_proper_subsolution
          L P3_Prop22_Parent_Solution
        \<and> p3_prop22_structural_solves L Q))
   \<and> (\<forall>L. p3_prop22_solution_proper_subsolution
        L P3_Prop22_Parent_Solution
      \<longrightarrow> (\<exists>Q. p3_prop22_problem_proper_subproblem
          Q P3_Prop22_Parent
        \<and> p3_prop22_structural_solves L Q))
   \<and> (\<forall>Q L. p3_prop22_problem_proper_subproblem
        Q P3_Prop22_Parent
      \<and> p3_prop22_solution_proper_subsolution
        L P3_Prop22_Parent_Solution
      \<and> p3_prop22_structural_solves L Q
      \<longrightarrow> p3_prop22_structural_resolution_cost Q L
        \<noteq> p3_prop22_structural_verification_cost Q L)"
proof (intro conjI)
  show "p3_prop22_regular_problem
      P3_Prop22_Parent"
    by (rule p3_prop22_parent_problem_is_regular)
  show "p3_prop22_regular_solution
      P3_Prop22_Parent_Solution"
    by (rule p3_prop22_parent_solution_is_regular)
  show "p3_prop22_structural_solves
      P3_Prop22_Parent_Solution P3_Prop22_Parent"
    by simp
  show "p3_prop22_structural_resolution_cost
      P3_Prop22_Parent P3_Prop22_Parent_Solution
    = p3_prop22_structural_verification_cost
      P3_Prop22_Parent P3_Prop22_Parent_Solution"
    by simp
  show "suminf (\<lambda>i. p3_prop22_structural_resolution_cost
      (P3_Prop22_Subproblem i) (P3_Prop22_Subsolution i))
    = p3_prop22_structural_resolution_cost
        P3_Prop22_Parent P3_Prop22_Parent_Solution"
    by (rule p3_prop22_structural_resolution_aggregate)
  show "suminf (\<lambda>i. p3_prop22_structural_verification_cost
      (P3_Prop22_Subproblem i) (P3_Prop22_Subsolution i))
    = p3_prop22_structural_verification_cost
        P3_Prop22_Parent P3_Prop22_Parent_Solution"
    by (rule p3_prop22_structural_verification_aggregate)
  show "\<forall>Q. p3_prop22_problem_proper_subproblem
      Q P3_Prop22_Parent
    \<longrightarrow> (\<exists>L. p3_prop22_solution_proper_subsolution
        L P3_Prop22_Parent_Solution
      \<and> p3_prop22_structural_solves L Q)"
    by (rule p3_prop22_every_proper_subproblem_has_a_proper_subsolution)
  show "\<forall>L. p3_prop22_solution_proper_subsolution
      L P3_Prop22_Parent_Solution
    \<longrightarrow> (\<exists>Q. p3_prop22_problem_proper_subproblem
        Q P3_Prop22_Parent
      \<and> p3_prop22_structural_solves L Q)"
    by (rule p3_prop22_every_proper_subsolution_solves_a_proper_subproblem)
  show "\<forall>Q L. p3_prop22_problem_proper_subproblem
      Q P3_Prop22_Parent
    \<and> p3_prop22_solution_proper_subsolution
      L P3_Prop22_Parent_Solution
    \<and> p3_prop22_structural_solves L Q
    \<longrightarrow> p3_prop22_structural_resolution_cost Q L
      \<noteq> p3_prop22_structural_verification_cost Q L"
    by (intro allI; rule impI; erule conjE; erule conjE;
        rule p3_prop22_no_proper_solved_pair_is_in_equilibrium)
qed

text \<open>
The theorem above packages the complete structural interpretation in a
single Isabelle statement: both sides have regular proper-descendant chains;
the parent pair is solved and has equal total costs; each proper subproblem
has a corresponding proper subsolution; the induced aggregates equal the
parent costs; and every solved proper pair has unequal costs. This closes
the structural-model gap noted in the second independent review, but does
not change the abstract-real-cost limitation or yield a P-versus-NP result.
\<close>


section \<open>Regularity does not imply the tail-cost identity in Theorem 2.5\<close>

text \<open>
The source's regularity condition is an ordering/enumeration condition. It
does not constrain the numerical cost assigned to each member of the chain.
This example has a regular chain enumerating every proper subproblem and a
positive summable cost sequence for which the tail is not the first term.
\<close>

definition p3_chain_subproblem :: "nat \<Rightarrow> nat \<Rightarrow> bool" where
  "p3_chain_subproblem x y \<longleftrightarrow> y \<le> x"

definition p3_chain_proper_subproblem :: "nat \<Rightarrow> nat \<Rightarrow> bool" where
  "p3_chain_proper_subproblem x y \<longleftrightarrow>
    p3_chain_subproblem x y \<and> x \<noteq> y"

definition p3_chain_enumeration :: "nat \<Rightarrow> nat" where
  "p3_chain_enumeration n = Suc n"

lemma p3_regular_chain_enumerates_all_proper_subproblems:
  "(\<forall>i. p3_chain_subproblem
      (p3_chain_enumeration (Suc i)) (p3_chain_enumeration i))
   \<and> (\<forall>i. p3_chain_proper_subproblem
      (p3_chain_enumeration i) 0)
   \<and> (\<forall>x. p3_chain_proper_subproblem x 0
      \<longrightarrow> (\<exists>i. p3_chain_enumeration i = x))"
proof (intro conjI)
  show "\<forall>i. p3_chain_subproblem
      (p3_chain_enumeration (Suc i)) (p3_chain_enumeration i)"
  proof
    fix i
    show "p3_chain_subproblem
        (p3_chain_enumeration (Suc i)) (p3_chain_enumeration i)"
      by (simp add: p3_chain_subproblem_def p3_chain_enumeration_def; arith)
  qed
  show "\<forall>i. p3_chain_proper_subproblem
      (p3_chain_enumeration i) 0"
    by (simp add: p3_chain_proper_subproblem_def
        p3_chain_subproblem_def p3_chain_enumeration_def)
  show "\<forall>x. p3_chain_proper_subproblem x 0
      \<longrightarrow> (\<exists>i. p3_chain_enumeration i = x)"
  proof
    fix x
    show "p3_chain_proper_subproblem x 0
        \<longrightarrow> (\<exists>i. p3_chain_enumeration i = x)"
    proof
      assume proper: "p3_chain_proper_subproblem x 0"
      have nonzero: "x \<noteq> 0"
        using proper by (simp add: p3_chain_proper_subproblem_def)
      then obtain i where x_eq: "x = Suc i" by (cases x) auto
      show "\<exists>i. p3_chain_enumeration i = x"
        using x_eq by (intro exI[of _ i]) (simp add: p3_chain_enumeration_def)
    qed
  qed
qed

lemma p3_chain_first_is_maximal_proper_subproblem:
  "p3_chain_proper_subproblem 1 0
   \<and> (\<forall>z. p3_chain_proper_subproblem z 0 \<and> z \<noteq> 1
       \<longrightarrow> p3_chain_subproblem z 1)"
proof (intro conjI)
  show "p3_chain_proper_subproblem 1 0"
    by (simp add: p3_chain_proper_subproblem_def p3_chain_subproblem_def)
  show "\<forall>z. p3_chain_proper_subproblem z 0 \<and> z \<noteq> 1
      \<longrightarrow> p3_chain_subproblem z 1"
  proof
    fix z
    show "p3_chain_proper_subproblem z 0 \<and> z \<noteq> 1
        \<longrightarrow> p3_chain_subproblem z 1"
    proof
      assume hz: "p3_chain_proper_subproblem z 0 \<and> z \<noteq> 1"
      have z_ne_0: "z \<noteq> 0"
        using hz by (simp add: p3_chain_proper_subproblem_def
            p3_chain_subproblem_def)
      have one_le_z: "1 \<le> z"
        using z_ne_0 by arith
      show "p3_chain_subproblem z 1"
        using one_le_z by (simp add: p3_chain_subproblem_def)
    qed
  qed
qed

definition p3_chain_cost :: "nat \<Rightarrow> real" where
  "p3_chain_cost n = (1/3::real) * (1/3)^n"

lemma p3_chain_cost_summable:
  "summable p3_chain_cost"
proof -
  show ?thesis
    unfolding p3_chain_cost_def
    by (rule summable_mult[OF p3_third_geometric_summable])
qed

lemma p3_chain_cost_total:
  "suminf p3_chain_cost = (1/2::real)"
proof -
  have geom:
    "suminf (\<lambda>n::nat. (1/3::real)^n) = (3/2::real)"
  proof -
    have "suminf (\<lambda>n::nat. (1/3::real)^n) =
        1 / (1 - (1/3::real))"
      by (rule suminf_geometric; simp)
    then show ?thesis by (simp add: field_simps)
  qed
  have "suminf p3_chain_cost =
      (1/3::real) * suminf (\<lambda>n::nat. (1/3::real)^n)"
    unfolding p3_chain_cost_def
    by (rule suminf_mult[OF p3_third_geometric_summable])
  also have "... = 1/2" using geom by simp
  finally show ?thesis .
qed

lemma p3_chain_tail_is_not_head:
  "suminf (\<lambda>n. p3_chain_cost (Suc n)) \<noteq> p3_chain_cost 0"
proof -
  have split:
    "suminf (\<lambda>n. p3_chain_cost (Suc n)) =
      suminf p3_chain_cost - p3_chain_cost 0"
    by (rule suminf_split_head[OF p3_chain_cost_summable])
  show ?thesis
    using split p3_chain_cost_total
    by (simp add: p3_chain_cost_def; linarith)
qed

theorem theorem_2_5_regular_order_countermodel:
  "(\<forall>i. p3_chain_subproblem
      (p3_chain_enumeration (Suc i)) (p3_chain_enumeration i))
   \<and> (\<forall>i. p3_chain_proper_subproblem
      (p3_chain_enumeration i) 0)
   \<and> (\<forall>x. p3_chain_proper_subproblem x 0
      \<longrightarrow> (\<exists>i. p3_chain_enumeration i = x))
   \<and> (p3_chain_proper_subproblem 1 0
       \<and> (\<forall>z. p3_chain_proper_subproblem z 0 \<and> z \<noteq> 1
           \<longrightarrow> p3_chain_subproblem z 1))
   \<and> summable p3_chain_cost
   \<and> suminf (\<lambda>n. p3_chain_cost (Suc n)) \<noteq> p3_chain_cost 0"
proof -
  have chain_abc:
    "(\<forall>i. p3_chain_subproblem
        (p3_chain_enumeration (Suc i)) (p3_chain_enumeration i))
     \<and> (\<forall>i. p3_chain_proper_subproblem
        (p3_chain_enumeration i) 0)
     \<and> (\<forall>x. p3_chain_proper_subproblem x 0
        \<longrightarrow> (\<exists>i. p3_chain_enumeration i = x))"
    by (rule p3_regular_chain_enumerates_all_proper_subproblems)
  have chain_a:
    "\<forall>i. p3_chain_subproblem
        (p3_chain_enumeration (Suc i)) (p3_chain_enumeration i)"
    by (rule conjunct1[OF chain_abc])
  have chain_bc:
    "(\<forall>i. p3_chain_proper_subproblem
        (p3_chain_enumeration i) 0)
     \<and> (\<forall>x. p3_chain_proper_subproblem x 0
        \<longrightarrow> (\<exists>i. p3_chain_enumeration i = x))"
    by (rule conjunct2[OF chain_abc])
  have chain_b:
    "\<forall>i. p3_chain_proper_subproblem (p3_chain_enumeration i) 0"
    by (rule conjunct1[OF chain_bc])
  have chain_c:
    "\<forall>x. p3_chain_proper_subproblem x 0
      \<longrightarrow> (\<exists>i. p3_chain_enumeration i = x)"
    by (rule conjunct2[OF chain_bc])
  show ?thesis
  proof (intro conjI)
    show "\<forall>i. p3_chain_subproblem
        (p3_chain_enumeration (Suc i)) (p3_chain_enumeration i)"
      by (rule chain_a)
    show "\<forall>i. p3_chain_proper_subproblem (p3_chain_enumeration i) 0"
      by (rule chain_b)
    show "\<forall>x. p3_chain_proper_subproblem x 0
        \<longrightarrow> (\<exists>i. p3_chain_enumeration i = x)"
      by (rule chain_c)
    show "p3_chain_proper_subproblem 1 0"
      by (rule conjunct1[OF p3_chain_first_is_maximal_proper_subproblem])
    show "\<forall>z. p3_chain_proper_subproblem z 0 \<and> z \<noteq> 1
        \<longrightarrow> p3_chain_subproblem z 1"
      by (rule conjunct2[OF p3_chain_first_is_maximal_proper_subproblem])
    show "summable p3_chain_cost"
      by (rule p3_chain_cost_summable)
    show "suminf (\<lambda>n. p3_chain_cost (Suc n)) \<noteq> p3_chain_cost 0"
      by (rule p3_chain_tail_is_not_head)
  qed
qed

text \<open>
This countermodel refutes the inference "by regularity" that the tail sum
equals the maximal-subproblem cost. It does not, by itself, refute every
possible strengthened version of Theorem 2.5. A polynomial-time conclusion
needs an additional cost recurrence (and a common size-indexed uniform
runtime model); those assumptions are not consequences of the order chain.
\<close>


section \<open>Theorem 2.7: the stated irreducibility definition is vacuous without proper subproblems\<close>

datatype p3_isolated_problem = P3_Isolated

fun p3_isolated_subproblem ::
  "p3_isolated_problem \<Rightarrow> p3_isolated_problem \<Rightarrow> bool" where
  "p3_isolated_subproblem P3_Isolated P3_Isolated = True"

definition p3_isolated_proper_subproblem ::
  "p3_isolated_problem \<Rightarrow> p3_isolated_problem \<Rightarrow> bool" where
  "p3_isolated_proper_subproblem y x \<longleftrightarrow>
    p3_isolated_subproblem y x \<and> y \<noteq> x"

definition p3_isolated_irreducible :: "p3_isolated_problem \<Rightarrow> bool" where
  "p3_isolated_irreducible x \<longleftrightarrow>
    (\<forall>y. p3_isolated_proper_subproblem y x
      \<longrightarrow> (\<exists>z. p3_isolated_proper_subproblem z y))"

definition p3_isolated_solvable :: "p3_isolated_problem \<Rightarrow> bool" where
  "p3_isolated_solvable x \<longleftrightarrow> True"

definition p3_isolated_resolution_steps ::
  "p3_isolated_problem \<Rightarrow> nat" where
  "p3_isolated_resolution_steps x = 1"

lemma p3_isolated_proper_subproblem_false [simp]:
  "p3_isolated_proper_subproblem y P3_Isolated = False"
  by (cases y; simp add: p3_isolated_proper_subproblem_def)

lemma p3_isolated_irreducible_holds:
  "p3_isolated_irreducible P3_Isolated"
  unfolding p3_isolated_irreducible_def by simp

lemma p3_isolated_no_proper_subproblem:
  "\<not> (\<exists>y. p3_isolated_proper_subproblem y P3_Isolated)"
  by simp

theorem theorem_2_7_vacuous_irreducibility_countermodel:
  "p3_isolated_irreducible P3_Isolated
   \<and> p3_isolated_solvable P3_Isolated
   \<and> p3_isolated_resolution_steps P3_Isolated = 1
   \<and> \<not> (\<exists>y. p3_isolated_proper_subproblem y P3_Isolated)"
  using p3_isolated_irreducible_holds p3_isolated_no_proper_subproblem
  by (simp add: p3_isolated_solvable_def p3_isolated_resolution_steps_def)

lemma distinct_integer_step_jobs_have_unbounded_prefix_cost:
  fixes jobs :: "nat \<Rightarrow> 'a" and steps :: "'a \<Rightarrow> nat"
  assumes distinct_jobs: "inj jobs"
    and positive_steps: "\<And>i. 1 \<le> steps (jobs i)"
  shows "\<forall>B. \<exists>n. B < (\<Sum>i<n. steps (jobs i))"
proof -
  have positive_costs: "\<And>i. 1 \<le> steps (jobs i)"
    by (rule positive_steps)
  show ?thesis
    by (rule positive_step_prefix_sums_unbounded[OF positive_costs])
qed

text \<open>
Theorem 2.7 can be recovered under stronger operational premises: there must
be an infinite sequence of distinct proper subproblems, each separately
requiring at least one integer machine step, and parent resolution time must
include their costs. The existing prefix-sum theorem proves unboundedness
under exactly those cost premises. The source's irreducibility definition
alone does not supply the initial proper subproblem or the required
operational decomposition.
\<close>

end
