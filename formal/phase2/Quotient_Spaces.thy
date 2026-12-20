theory Quotient_Spaces
  imports Separability
begin

section \<open>Conditional quotient construction\<close>

locale equivalence_class_quotient =
  fixes equivalent :: "'a \<Rightarrow> 'a \<Rightarrow> bool"
  assumes refl: "\<And>x. equivalent x x"
    and sym: "\<And>x y. equivalent x y \<Longrightarrow> equivalent y x"
    and trans:
      "\<And>x y z. equivalent x y \<Longrightarrow> equivalent y z \<Longrightarrow> equivalent x z"
begin

definition equivalence_class :: "'a \<Rightarrow> 'a set" where
  "equivalence_class x = {y. equivalent y x}"

definition quotient_set :: "'a set set" where
  "quotient_set = image equivalence_class UNIV"

lemma representative_in_its_class:
  "x \<in> equivalence_class x"
  using refl unfolding equivalence_class_def by blast

lemma class_member_iff:
  "y \<in> equivalence_class x \<longleftrightarrow> equivalent y x"
  by (simp add: equivalence_class_def)

lemma equivalent_representatives_have_equal_classes:
  assumes "equivalent x y"
  shows "equivalence_class x = equivalence_class y"
proof
  show "equivalence_class x \<subseteq> equivalence_class y"
  proof
    fix z
    assume "z \<in> equivalence_class x"
    then have zx: "equivalent z x"
      by (simp add: equivalence_class_def)
    have "equivalent z y" using trans[OF zx assms] .
    then show "z \<in> equivalence_class y"
      by (simp add: equivalence_class_def)
  qed
  show "equivalence_class y \<subseteq> equivalence_class x"
  proof
    fix z
    assume "z \<in> equivalence_class y"
    then have zy: "equivalent z y"
      by (simp add: equivalence_class_def)
    have yx: "equivalent y x" using sym[OF assms] .
    have "equivalent z x" using trans[OF zy yx] .
    then show "z \<in> equivalence_class x"
      by (simp add: equivalence_class_def)
  qed
qed

lemma equal_classes_imply_equivalent_representatives:
  assumes "equivalence_class x = equivalence_class y"
  shows "equivalent x y"
proof -
  have "x \<in> equivalence_class x"
    by (rule representative_in_its_class)
  then have "x \<in> equivalence_class y"
    using assms by simp
  then show ?thesis
    by (simp add: equivalence_class_def)
qed

lemma class_equality_iff:
  "equivalence_class x = equivalence_class y
   \<longleftrightarrow> equivalent x y"
  using equivalent_representatives_have_equal_classes
    equal_classes_imply_equivalent_representatives
  by blast

lemma overlapping_classes_are_equal:
  assumes "equivalence_class x \<inter> equivalence_class y \<noteq> {}"
  shows "equivalence_class x = equivalence_class y"
proof -
  obtain z where zx: "z \<in> equivalence_class x"
    and zy: "z \<in> equivalence_class y"
    using assms by blast
  have zx_rel: "equivalent z x"
    using zx by (simp add: equivalence_class_def)
  have zy_rel: "equivalent z y"
    using zy by (simp add: equivalence_class_def)
  have xz: "equivalent x z" using sym[OF zx_rel] .
  have xy: "equivalent x y" using trans[OF xz zy_rel] .
  show ?thesis using equivalent_representatives_have_equal_classes[OF xy] .
qed

lemma distinct_equivalence_classes_are_disjoint:
  assumes "\<not> equivalent x y"
  shows "equivalence_class x \<inter> equivalence_class y = {}"
  using overlapping_classes_are_equal[of x y] assms
    equal_classes_imply_equivalent_representatives[of x y]
  by blast

lemma quotient_contains_each_class:
  "equivalence_class x \<in> quotient_set"
  by (auto simp: quotient_set_def)

lemma quotient_covers_universe:
  "\<Union> quotient_set = UNIV"
proof
  show "\<Union> quotient_set \<subseteq> UNIV" by blast
  show "UNIV \<subseteq> \<Union> quotient_set"
  proof
    fix x
    have "x \<in> equivalence_class x"
      by (rule representative_in_its_class)
    moreover have "equivalence_class x \<in> quotient_set"
      by (rule quotient_contains_each_class)
    ultimately show "x \<in> \<Union> quotient_set" by blast
  qed
qed

end

text \<open>
For Definition 1.7, instantiate equivalent with problem_equivalent provides.
This quotient construction applies only if the underlying provides relation
is reflexive and transitive. Mutual providing is always symmetric, but those
two properties are not axioms in the source definition.
\<close>

end
