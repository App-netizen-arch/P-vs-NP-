theory Reducibility
  imports Main
begin

section \<open>Source definitions and conditional result\<close>

locale structural_problem_order =
  fixes subproblem :: "'problem \<Rightarrow> 'problem \<Rightarrow> bool"
begin

definition proper_subproblem :: "'problem \<Rightarrow> 'problem \<Rightarrow> bool" where
  "proper_subproblem x y \<longleftrightarrow> subproblem x y \<and> x \<noteq> y"

definition reducible :: "'problem \<Rightarrow> bool" where
  "reducible v \<longleftrightarrow>
    (\<exists>y. proper_subproblem y v \<and> (\<nexists>z. proper_subproblem z y))"

definition irreducible :: "'problem \<Rightarrow> bool" where
  "irreducible v \<longleftrightarrow>
    (\<forall>y. proper_subproblem y v \<longrightarrow> (\<exists>z. proper_subproblem z y))"

definition maximal_proper_subproblem ::
  "'problem \<Rightarrow> 'problem \<Rightarrow> bool" where
  "maximal_proper_subproblem y v \<longleftrightarrow>
    proper_subproblem y v \<and>
    (\<forall>z. proper_subproblem z v \<and> z \<noteq> y \<longrightarrow> subproblem z y)"

definition minimal_subproblem ::
  "'problem \<Rightarrow> 'problem \<Rightarrow> bool" where
  "minimal_subproblem y v \<longleftrightarrow>
    proper_subproblem y v \<and>
    (\<forall>z. proper_subproblem z v \<and> z \<noteq> y \<longrightarrow> subproblem y z)"

lemma reducible_iff_not_irreducible:
  "reducible v \<longleftrightarrow> \<not> irreducible v"
  unfolding reducible_def irreducible_def
  by blast

lemma minimal_subproblem_has_no_proper_subproblem_under_order_laws:
  assumes trans:
      "\<And>a b c. subproblem a b \<Longrightarrow> subproblem b c \<Longrightarrow> subproblem a c"
    and antisym:
      "\<And>a b. subproblem a b \<Longrightarrow> subproblem b a \<Longrightarrow> a = b"
    and minimal: "minimal_subproblem y v"
  shows "\<not> (\<exists>z. proper_subproblem z y)"
proof
  assume ex: "\<exists>z. proper_subproblem z y"
  then obtain z where zy: "subproblem z y" and z_ne_y: "z \<noteq> y"
    unfolding proper_subproblem_def by blast
  have yv: "subproblem y v" and y_ne_v: "y \<noteq> v"
    using minimal unfolding minimal_subproblem_def proper_subproblem_def
    by blast+
  have zv: "subproblem z v" using trans[OF zy yv] .
  have z_ne_v: "z \<noteq> v"
  proof
    assume z_eq_v: "z = v"
    have "subproblem v y" using zy z_eq_v by simp
    then have "v = y" using antisym[OF yv] by blast
    with y_ne_v show False by simp
  qed
  have zproper: "proper_subproblem z v"
    using zv z_ne_v by (simp add: proper_subproblem_def)
  have yz: "subproblem y z"
    using minimal zproper z_ne_y
    unfolding minimal_subproblem_def by blast
  have "y = z" using antisym[OF yz zy] .
  with z_ne_y show False by contradiction
qed

lemma proposition_1_4_under_transitivity_and_antisymmetry:
  assumes trans:
      "\<And>a b c. subproblem a b \<Longrightarrow> subproblem b c \<Longrightarrow> subproblem a c"
    and antisym:
      "\<And>a b. subproblem a b \<Longrightarrow> subproblem b a \<Longrightarrow> a = b"
    and minimal: "minimal_subproblem y v"
  shows "reducible v"
proof -
  have proper: "proper_subproblem y v"
    using minimal unfolding minimal_subproblem_def by blast
  have none: "\<nexists>z. proper_subproblem z y"
    using minimal_subproblem_has_no_proper_subproblem_under_order_laws
      [OF trans antisym minimal] .
  show ?thesis
    unfolding reducible_def using proper none by blast
qed

end

section \<open>Countermodel when antisymmetry is absent\<close>

datatype p14_problem = P14_V | P14_Y | P14_Z

definition p14_preorder :: "p14_problem \<Rightarrow> p14_problem \<Rightarrow> bool" where
  "p14_preorder x y \<longleftrightarrow>
    x = y \<or>
    (x = P14_Y \<and> y = P14_V) \<or>
    (x = P14_Z \<and> y = P14_V) \<or>
    (x = P14_Y \<and> y = P14_Z) \<or>
    (x = P14_Z \<and> y = P14_Y)"

interpretation p14_model: structural_problem_order p14_preorder .

lemma p14_preorder_reflexive: "p14_preorder x x"
  by (simp add: p14_preorder_def)

lemma p14_preorder_transitive:
  assumes "p14_preorder x y" "p14_preorder y z"
  shows "p14_preorder x z"
  using assms by (cases x; cases y; cases z; auto simp: p14_preorder_def)

lemma p14_preorder_not_antisymmetric:
  "p14_preorder P14_Y P14_Z \<and>
   p14_preorder P14_Z P14_Y \<and> P14_Y \<noteq> P14_Z"
  by (simp add: p14_preorder_def)

lemma p14_countermodel_has_minimal_subproblem:
  "p14_model.minimal_subproblem P14_Y P14_V"
  unfolding p14_model.minimal_subproblem_def
    p14_model.proper_subproblem_def
  by (auto simp: p14_preorder_def)

lemma p14_countermodel_y_has_proper_subproblem:
  "p14_model.proper_subproblem P14_Z P14_Y"
  by (simp add: p14_model.proper_subproblem_def p14_preorder_def)

lemma p14_countermodel_v_is_not_reducible:
  "\<not> p14_model.reducible P14_V"
  unfolding p14_model.reducible_def p14_model.proper_subproblem_def
  by (auto simp: p14_preorder_def)

section \<open>Countermodel when transitivity is absent\<close>

definition p14_nontransitive_relation ::
  "p14_problem \<Rightarrow> p14_problem \<Rightarrow> bool" where
  "p14_nontransitive_relation x y \<longleftrightarrow>
    x = y \<or>
    (x = P14_Z \<and> y = P14_Y) \<or>
    (x = P14_Y \<and> y = P14_V)"

interpretation p14_nontransitive_model:
  structural_problem_order p14_nontransitive_relation .

lemma p14_nontransitivity_witness:
  "p14_nontransitive_relation P14_Z P14_Y \<and>
   p14_nontransitive_relation P14_Y P14_V \<and>
   \<not> p14_nontransitive_relation P14_Z P14_V"
  by (simp add: p14_nontransitive_relation_def)

lemma p14_nontransitive_minimal_subproblem:
  "p14_nontransitive_model.minimal_subproblem P14_Y P14_V"
  unfolding p14_nontransitive_model.minimal_subproblem_def
    p14_nontransitive_model.proper_subproblem_def
  by (auto simp: p14_nontransitive_relation_def)

lemma p14_nontransitive_v_not_reducible:
  "\<not> p14_nontransitive_model.reducible P14_V"
  unfolding p14_nontransitive_model.reducible_def
    p14_nontransitive_model.proper_subproblem_def
  by (auto simp: p14_nontransitive_relation_def)

end
