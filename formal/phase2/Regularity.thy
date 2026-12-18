theory Regularity
  imports Reducibility
begin

locale regular_problem_order = structural_problem_order subproblem
  for subproblem :: "'problem \<Rightarrow> 'problem \<Rightarrow> bool"
begin

definition regular_problem :: "'problem \<Rightarrow> bool" where
  "regular_problem v \<longleftrightarrow>
    (\<exists>f :: nat \<Rightarrow> 'problem.
      (\<forall>i. subproblem (f (Suc i)) (f i)) \<and>
      (\<forall>i. subproblem (f i) v) \<and>
      (\<forall>x. subproblem x v \<longrightarrow> (\<exists>i. f i = x)))"

definition irregular_problem :: "'problem \<Rightarrow> bool" where
  "irregular_problem v \<longleftrightarrow>
    (\<exists>x y. subproblem x v \<and> subproblem y v \<and>
      \<not> subproblem x y \<and> \<not> subproblem y x)"

definition every_subproblem_has_maximal_proper_subproblem ::
  "'problem \<Rightarrow> bool" where
  "every_subproblem_has_maximal_proper_subproblem v \<longleftrightarrow>
    (\<forall>x. subproblem x v \<longrightarrow>
      (\<exists>y. maximal_proper_subproblem y x))"

end

section \<open>Countermodel to Theorem 1.11, even for a total order\<close>

datatype regular_example_problem = RTop | RA nat | RB nat

fun regular_example_subproblem ::
  "regular_example_problem \<Rightarrow> regular_example_problem \<Rightarrow> bool" where
  "regular_example_subproblem RTop RTop = True"
| "regular_example_subproblem (RA _) RTop = True"
| "regular_example_subproblem (RB _) RTop = True"
| "regular_example_subproblem (RA n) (RA m) = (m \<le> n)"
| "regular_example_subproblem (RB n) (RB m) = (m \<le> n)"
| "regular_example_subproblem (RB _) (RA _) = True"
| "regular_example_subproblem _ _ = False"

interpretation regular_example_order:
  regular_problem_order regular_example_subproblem .

lemma regular_example_reflexive:
  "regular_example_subproblem x x"
  by (cases x; simp)

lemma regular_example_transitive:
  assumes "regular_example_subproblem x y"
    and "regular_example_subproblem y z"
  shows "regular_example_subproblem x z"
  using assms by (cases x; cases y; cases z; auto intro: le_trans)

lemma regular_example_antisymmetric:
  assumes "regular_example_subproblem x y"
    and "regular_example_subproblem y x"
  shows "x = y"
  using assms by (cases x; cases y; auto intro: le_antisym)

lemma regular_example_total:
  "regular_example_subproblem x y \<or> regular_example_subproblem y x"
  by (cases x; cases y; auto; arith)

lemma regular_example_top_has_maximal_proper_subproblem:
  "regular_example_order.maximal_proper_subproblem (RA 0) RTop"
  unfolding regular_example_order.maximal_proper_subproblem_def
    regular_example_order.proper_subproblem_def
  by (auto simp: regular_example_subproblem.simps
      split: regular_example_problem.splits; arith)

lemma regular_example_RA_has_maximal_proper_subproblem:
  "regular_example_order.maximal_proper_subproblem (RA (Suc n)) (RA n)"
  unfolding regular_example_order.maximal_proper_subproblem_def
    regular_example_order.proper_subproblem_def
  by (auto simp: regular_example_subproblem.simps
      split: regular_example_problem.splits; arith)

lemma regular_example_RB_has_maximal_proper_subproblem:
  "regular_example_order.maximal_proper_subproblem (RB (Suc n)) (RB n)"
  unfolding regular_example_order.maximal_proper_subproblem_def
    regular_example_order.proper_subproblem_def
  by (auto simp: regular_example_subproblem.simps
      split: regular_example_problem.splits; arith)

lemma regular_example_every_subproblem_has_maximal_proper:
  "regular_example_order.every_subproblem_has_maximal_proper_subproblem RTop"
  unfolding regular_example_order.every_subproblem_has_maximal_proper_subproblem_def
  by (auto split: regular_example_problem.splits
      intro: regular_example_top_has_maximal_proper_subproblem
        regular_example_RA_has_maximal_proper_subproblem
        regular_example_RB_has_maximal_proper_subproblem)

lemma regular_example_chain_down:
  fixes f :: "nat \<Rightarrow> regular_example_problem"
  assumes step:
      "\<And>i. regular_example_subproblem (f (Suc i)) (f i)"
    and k_le_m: "k \<le> m"
  shows "regular_example_subproblem (f m) (f k)"
proof -
  obtain d where m_eq: "m = k + d"
    using k_le_m by (meson le_iff_add)
  have chain: "\<And>k d. regular_example_subproblem (f (k + d)) (f k)"
  proof -
    fix k d
    show "regular_example_subproblem (f (k + d)) (f k)"
    proof (induction d)
      case 0
      show ?case using regular_example_reflexive by simp
    next
      case (Suc d)
      have next_step:
        "regular_example_subproblem (f (Suc (k + d))) (f (k + d))"
        using step[of "k + d"] by simp
      show ?case
        using regular_example_transitive[OF next_step Suc.IH] by simp
    qed
  qed
  show ?thesis using chain[of k d] m_eq by simp
qed

lemma regular_example_no_descending_enumeration:
  fixes f :: "nat \<Rightarrow> regular_example_problem"
  assumes step:
      "\<And>i. regular_example_subproblem (f (Suc i)) (f i)"
    and covers:
      "\<And>x. regular_example_subproblem x RTop \<Longrightarrow> \<exists>i. f i = x"
  shows False
proof -
  obtain k where fk: "f k = RB 0"
    using covers by auto
  have all_A_in_finite_prefix: "image RA UNIV \<subseteq> image f {..<k}"
  proof
    fix x
    assume xA: "x \<in> image RA UNIV"
    then obtain n where x_eq: "x = RA n" by auto
    obtain m where fm: "f m = RA n"
      using covers[of "RA n"] by simp
    show "x \<in> image f {..<k}"
    proof (cases "m < k")
      case True
      then show ?thesis using x_eq fm by auto
    next
      case False
      have km: "k \<le> m" using False by simp
      have down: "regular_example_subproblem (f m) (f k)"
        using regular_example_chain_down[OF step km] .
      have contradiction: False using down fm fk by simp
      then show ?thesis by contradiction
    qed
  qed
  have infinite_A: "infinite (image RA UNIV)" by simp
  have finite_prefix: "finite (image f {..<k})" by simp
  have "finite (image RA UNIV)"
    using finite_subset[OF all_A_in_finite_prefix finite_prefix] .
  with infinite_A show False by contradiction
qed

lemma regular_example_RTop_is_not_regular:
  "\<not> regular_example_order.regular_problem RTop"
  unfolding regular_example_order.regular_problem_def
  using regular_example_no_descending_enumeration by blast

lemma regular_example_RTop_is_not_irregular:
  "\<not> regular_example_order.irregular_problem RTop"
  unfolding regular_example_order.irregular_problem_def
  using regular_example_total by blast

lemma theorem_1_11_countermodel:
  "regular_example_order.every_subproblem_has_maximal_proper_subproblem RTop
   \<and> \<not> regular_example_order.regular_problem RTop
   \<and> \<not> regular_example_order.irregular_problem RTop"
  using regular_example_every_subproblem_has_maximal
    regular_example_RTop_is_not_regular
    regular_example_RTop_is_not_irregular
  by blast

end
