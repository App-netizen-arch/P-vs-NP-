theory Induced_Spaces
  imports Solution_Model Subproblem_Relation Complex_Main
begin

(*
  Definitions 1.1-1.5 (printed pp. 1-2).

  P_Y(X) and S_Y(X) are modelled as set-valued operators. The source says
  that members of P_Y(X) are subproblems of Y; this is recorded as the one
  membership invariant used by Proposition 1.2's proof. We do not assume
  Y : P_Y(X) (Theorem 1.6), nor X : S_Y(X) (Proposition 1.1). They remain
  separately testable claims.

  Complexity and index are cardinalities, not running times. The source
  does not define how infinite cardinalities are converted into real numbers
  for its entropy expression. The finite-cardinality interface below
  returns None outside its justified domain.
*)

definition finite_cardinality :: "'a set => nat option" where
  "finite_cardinality A =
    (if finite A then Some (card A) else None)"

definition reciprocal_entropy :: "'a set => real option" where
  "reciprocal_entropy A =
    (if finite A \<and> card A > 0
     then Some (inverse (real (card A)))
     else None)"

lemma finite_cardinality_finite:
  assumes "finite A"
  shows "finite_cardinality A = Some (card A)"
  using assms by (simp add: finite_cardinality_def)

lemma finite_cardinality_infinite:
  assumes "\<not> finite A"
  shows "finite_cardinality A = None"
  using assms by (simp add: finite_cardinality_def)

lemma reciprocal_entropy_defined_iff:
  "reciprocal_entropy A \<noteq> None \<longleftrightarrow> finite A \<and> card A > 0"
  by (auto simp: reciprocal_entropy_def)

lemma reciprocal_entropy_requires_finite_positive_index:
  assumes "reciprocal_entropy A = Some e"
  shows "finite A \<and> card A > 0"
  using assms by (auto simp: reciprocal_entropy_def)

locale induced_space_model = solution_model +
  fixes problem_space :: "'problem => 'solution => 'problem set"
  assumes problem_space_members_are_subproblems:
    "v \<in> problem_space y x \<Longrightarrow> subproblem v y"
begin

definition problem_space_member ::
  "'problem => 'solution => 'problem => bool" where
  "problem_space_member y x v \<longleftrightarrow> v \<in> problem_space y x"

definition problem_space_complexity ::
  "'problem => 'solution => nat option" where
  "problem_space_complexity y x =
    finite_cardinality (problem_space y x)"

definition solution_space_index ::
  "'problem => 'solution => nat option" where
  "solution_space_index y x =
    finite_cardinality (solution_space y x)"

definition solution_space_entropy ::
  "'problem => 'solution => real option" where
  "solution_space_entropy y x =
    reciprocal_entropy (solution_space y x)"

definition theorem_1_6_statement ::
  "'problem => 'solution => bool" where
  "theorem_1_6_statement y x \<longleftrightarrow> y \<in> problem_space y x"

lemma problem_space_member_iff:
  "problem_space_member y x v \<longleftrightarrow> v \<in> problem_space y x"
  by (simp add: problem_space_member_def)

lemma problem_space_member_is_subproblem:
  assumes "v \<in> problem_space y x"
  shows "subproblem v y"
  using assms problem_space_members_are_subproblems by blast

lemma problem_space_complexity_finite:
  assumes "finite (problem_space y x)"
  shows "problem_space_complexity y x =
    Some (card (problem_space y x))"
  using assms by (simp add: problem_space_complexity_def finite_cardinality_def)

lemma solution_space_index_finite:
  assumes "finite (solution_space y x)"
  shows "solution_space_index y x =
    Some (card (solution_space y x))"
  using assms by (simp add: solution_space_index_def finite_cardinality_def)

lemma solution_space_entropy_domain:
  assumes "solution_space_entropy y x = Some e"
  shows "finite (solution_space y x) \<and> card (solution_space y x) > 0"
  using assms
  by (simp add: solution_space_entropy_def reciprocal_entropy_defined_iff)

lemma theorem_1_6_is_a_separate_claim:
  "theorem_1_6_statement y x \<longleftrightarrow> y \<in> problem_space y x"
  by (simp add: theorem_1_6_statement_def)

end

end
