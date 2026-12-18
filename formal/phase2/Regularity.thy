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


text \<open>
A second, source-shaped reading enumerates the proper subproblems only, with
V serving as the upper bound in the displayed chain. The sequence is
non-increasing, as in Definition 1.9; distinctness is not silently assumed.
\<close>

definition regular_by_proper_subproblem_enumeration :: "'problem \<Rightarrow> bool" where
  "regular_by_proper_subproblem_enumeration v \<longleftrightarrow>
    (\<exists>f :: nat \<Rightarrow> 'problem.
      (\<forall>i. subproblem (f (Suc i)) (f i)) \<and>
      (\<forall>i. proper_subproblem (f i) v) \<and>
      (\<forall>x. proper_subproblem x v \<longrightarrow> (\<exists>i. f i = x)))"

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
proof
  show "regular_example_subproblem (RA 0) RTop \<and> RA 0 \<noteq> RTop"
    by simp
next
  show "\<forall>z. (regular_example_subproblem z RTop \<and> z \<noteq> RTop) \<and>
    z \<noteq> RA 0 \<longrightarrow> regular_example_subproblem z (RA 0)"
  proof (intro allI impI)
    fix z
    assume assm:
      "(regular_example_subproblem z RTop \<and> z \<noteq> RTop) \<and> z \<noteq> RA 0"
    show "regular_example_subproblem z (RA 0)"
      using assm by (cases z; simp)
  qed
qed

lemma regular_example_RA_has_maximal_proper_subproblem:
  "regular_example_order.maximal_proper_subproblem (RA (Suc n)) (RA n)"
  unfolding regular_example_order.maximal_proper_subproblem_def
    regular_example_order.proper_subproblem_def
proof
  show "regular_example_subproblem (RA (Suc n)) (RA n) \<and>
        RA (Suc n) \<noteq> RA n"
    by simp
next
  show "\<forall>z. (regular_example_subproblem z (RA n) \<and> z \<noteq> RA n) \<and>
    z \<noteq> RA (Suc n) \<longrightarrow>
    regular_example_subproblem z (RA (Suc n))"
  proof (intro allI impI)
    fix z
    assume assm:
      "(regular_example_subproblem z (RA n) \<and> z \<noteq> RA n) \<and>
       z \<noteq> RA (Suc n)"
    show "regular_example_subproblem z (RA (Suc n))"
    proof (cases z)
      case RTop
      then show ?thesis using assm by simp
    next
      case (RA m)
      have nm: "n \<le> m" using assm RA by simp
      have m_ne_n: "m \<noteq> n" using assm RA by simp
      have "Suc n \<le> m" using nm m_ne_n by arith
      then show ?thesis using RA by simp
    next
      case (RB m)
      then show ?thesis by simp
    qed
  qed
qed

lemma regular_example_RB_has_maximal_proper_subproblem:
  "regular_example_order.maximal_proper_subproblem (RB (Suc n)) (RB n)"
  unfolding regular_example_order.maximal_proper_subproblem_def
    regular_example_order.proper_subproblem_def
proof
  show "regular_example_subproblem (RB (Suc n)) (RB n) \<and>
        RB (Suc n) \<noteq> RB n"
    by simp
next
  show "\<forall>z. (regular_example_subproblem z (RB n) \<and> z \<noteq> RB n) \<and>
    z \<noteq> RB (Suc n) \<longrightarrow>
    regular_example_subproblem z (RB (Suc n))"
  proof (intro allI impI)
    fix z
    assume assm:
      "(regular_example_subproblem z (RB n) \<and> z \<noteq> RB n) \<and>
       z \<noteq> RB (Suc n)"
    show "regular_example_subproblem z (RB (Suc n))"
    proof (cases z)
      case RTop
      then show ?thesis using assm by simp
    next
      case (RA m)
      then show ?thesis using assm by simp
    next
      case (RB m)
      have nm: "n \<le> m" using assm RB by simp
      have m_ne_n: "m \<noteq> n" using assm RB by simp
      have "Suc n \<le> m" using nm m_ne_n by arith
      then show ?thesis using RB by simp
    qed
  qed
qed

lemma regular_example_every_subproblem_has_maximal_proper:
  "regular_example_order.every_subproblem_has_maximal_proper_subproblem RTop"
  unfolding regular_example_order.every_subproblem_has_maximal_proper_subproblem_def
proof (intro allI impI)
  fix x
  assume x_sub: "regular_example_subproblem x RTop"
  show "\<exists>y. regular_example_order.maximal_proper_subproblem y x"
  proof (cases x)
    case RTop
    then show ?thesis
      using regular_example_top_has_maximal_proper_subproblem by blast
  next
    case (RA n)
    then show ?thesis
      using regular_example_RA_has_maximal_proper_subproblem[of n] by blast
  next
    case (RB n)
    then show ?thesis
      using regular_example_RB_has_maximal_proper_subproblem[of n] by blast
  qed
qed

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
  have rb0_subproblem: "regular_example_subproblem (RB 0) RTop"
    by simp
  have rb0_covered: "\<exists>i. f i = RB 0"
    using covers[OF rb0_subproblem] .
  then obtain k where fk: "f k = RB 0" by blast
  have all_A_in_finite_prefix: "image RA UNIV \<subseteq> image f {..<k}"
  proof
    fix x
    assume xA: "x \<in> image RA UNIV"
    then obtain n where x_eq: "x = RA n" by auto
    have ra_subproblem: "regular_example_subproblem (RA n) RTop"
      by simp
    have ra_covered: "\<exists>i. f i = RA n"
      using covers[OF ra_subproblem] .
    then obtain m where fm: "f m = RA n" by blast
    show "x \<in> image f {..<k}"
    proof (cases "m < k")
      case True
      have m_in_prefix: "m \<in> {..<k}"
        using True by simp
      have fm_in_image: "f m \<in> image f {..<k}"
        by (rule imageI[OF m_in_prefix])
      show ?thesis
        using fm_in_image fm x_eq by simp
    next
      case False
      have km: "k \<le> m" using False by simp
      have down: "regular_example_subproblem (f m) (f k)"
        using regular_example_chain_down[where f=f and k=k and m=m]
          step km by blast
      have impossible: False using down fm fk by simp
      from impossible show ?thesis by blast
    qed
  qed
  have inj_RA: "inj_on RA (UNIV :: nat set)"
    by (auto simp: inj_on_def)
  have infinite_A: "infinite (image RA (UNIV :: nat set))"
  proof
    assume finite_A: "finite (image RA (UNIV :: nat set))"
    have finite_nat: "finite (UNIV :: nat set)"
      by (rule finite_imageD[OF finite_A inj_RA])
    then show False by simp
  qed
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
  using regular_example_every_subproblem_has_maximal_proper
    regular_example_RTop_is_not_regular
    regular_example_RTop_is_not_irregular
  by blast


lemma regular_example_no_proper_subproblem_enumeration:
  fixes f :: "nat \<Rightarrow> regular_example_problem"
  assumes step:
      "\<And>i. regular_example_subproblem (f (Suc i)) (f i)"
    and members:
      "\<And>i. regular_example_order.proper_subproblem (f i) RTop"
    and covers:
      "\<And>x. regular_example_order.proper_subproblem x RTop
        \<Longrightarrow> \<exists>i. f i = x"
  shows False
proof -
  let ?g = "\<lambda>i. if i = 0 then RTop else f (i - 1)"
  have g_step:
      "\<And>i. regular_example_subproblem (?g (Suc i)) (?g i)"
  proof -
    fix i
    show "regular_example_subproblem (?g (Suc i)) (?g i)"
    proof (cases i)
      case 0
      have "regular_example_subproblem (f 0) RTop"
        using members[of 0]
        by (simp add: regular_example_order.proper_subproblem_def)
      then show ?thesis by (simp add: 0)
    next
      case (Suc j)
      then show ?thesis using step[of j] by simp
    qed
  qed
  have g_covers_all:
      "\<And>x. regular_example_subproblem x RTop \<Longrightarrow>
        \<exists>i. ?g i = x"
  proof -
    fix x
    assume x_top: "regular_example_subproblem x RTop"
    show "\<exists>i. ?g i = x"
    proof (cases "x = RTop")
      case True
      have "?g 0 = x" using True by simp
      then show ?thesis by blast
    next
      case False
      have proper: "regular_example_order.proper_subproblem x RTop"
        using x_top False
        by (simp add: regular_example_order.proper_subproblem_def)
      obtain i where fi: "f i = x"
        using covers[OF proper] by blast
      show ?thesis
        by (rule exI[of _ "Suc i"]; simp add: fi)
    qed
  qed
  show False
    using regular_example_no_descending_enumeration[where f="?g"]
      g_step g_covers_all by blast
qed

lemma regular_example_RTop_not_regular_by_proper_subproblem_enumeration:
  "\<not> regular_example_order.regular_by_proper_subproblem_enumeration RTop"
  unfolding regular_example_order.regular_by_proper_subproblem_enumeration_def
  using regular_example_no_proper_subproblem_enumeration by blast


end
