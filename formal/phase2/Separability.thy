theory Separability
  imports Main
begin

section \<open>Definition 1.7: mutual problem-solvability\<close>

definition problem_equivalent ::
  "('problem \<Rightarrow> 'problem \<Rightarrow> bool) \<Rightarrow>
   'problem \<Rightarrow> 'problem \<Rightarrow> bool" where
  "problem_equivalent provides x y \<longleftrightarrow>
    provides x y \<and> provides y x"

lemma problem_equivalent_symmetric:
  "problem_equivalent provides x y \<longleftrightarrow>
   problem_equivalent provides y x"
  by (simp add: problem_equivalent_def conj_commute)

lemma problem_equivalent_reflexive_iff:
  "problem_equivalent provides x x \<longleftrightarrow> provides x x"
  by (simp add: problem_equivalent_def)

lemma problem_equivalent_transitive_if_provides_transitive:
  assumes trans:
    "\<And>a b c. provides a b \<Longrightarrow> provides b c \<Longrightarrow> provides a c"
    and xy: "problem_equivalent provides x y"
    and yz: "problem_equivalent provides y z"
  shows "problem_equivalent provides x z"
  using assms unfolding problem_equivalent_def by blast

lemma problem_equivalent_is_equivalence_if_provides_is_preorder:
  assumes refl: "\<And>x. provides x x"
    and trans:
      "\<And>x y z. provides x y \<Longrightarrow> provides y z \<Longrightarrow> provides x z"
  shows
    "(\<forall>x. problem_equivalent provides x x) \<and>
     (\<forall>x y. problem_equivalent provides x y \<longleftrightarrow>
       problem_equivalent provides y x) \<and>
     (\<forall>x y z. problem_equivalent provides x y \<and>
       problem_equivalent provides y z \<longrightarrow>
       problem_equivalent provides x z)"
  using refl trans
  by (auto simp: problem_equivalent_def)

section \<open>Countermodels for missing equivalence axioms\<close>

datatype eq_demo_problem = EqA | EqB | EqC

definition no_provides ::
  "eq_demo_problem \<Rightarrow> eq_demo_problem \<Rightarrow> bool" where
  "no_provides _ _ \<longleftrightarrow> False"

lemma mutual_provides_need_not_be_reflexive:
  "\<not> problem_equivalent no_provides EqA EqA"
  by (simp add: problem_equivalent_def no_provides_def)

definition chain_provides ::
  "eq_demo_problem \<Rightarrow> eq_demo_problem \<Rightarrow> bool" where
  "chain_provides x y \<longleftrightarrow>
    (x = EqA \<and> y = EqB) \<or>
    (x = EqB \<and> y = EqA) \<or>
    (x = EqB \<and> y = EqC) \<or>
    (x = EqC \<and> y = EqB)"

lemma mutual_provides_AB:
  "problem_equivalent chain_provides EqA EqB"
  by (simp add: problem_equivalent_def chain_provides_def)

lemma mutual_provides_BC:
  "problem_equivalent chain_provides EqB EqC"
  by (simp add: problem_equivalent_def chain_provides_def)

lemma mutual_provides_AC_fails:
  "\<not> problem_equivalent chain_provides EqA EqC"
  by (simp add: problem_equivalent_def chain_provides_def)

lemma mutual_provides_need_not_be_transitive:
  "\<not> (\<forall>x y z.
    problem_equivalent chain_provides x y \<and>
    problem_equivalent chain_provides y z \<longrightarrow>
    problem_equivalent chain_provides x z)"
  using mutual_provides_AB mutual_provides_BC mutual_provides_AC_fails
  by blast

end
