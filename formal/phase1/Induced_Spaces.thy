theory Induced_Spaces
  imports Solution_Model Subproblem_Relation Complex_Main
begin

(*
  Definitions 1.1-1.5 (printed pp. 1-2).

  The induced-space operators remain explicit parameters. The only structural
  invariant imposed on P_Y(X) is that each member is a subproblem of Y.
  Proposition 1.1 (X in S_Y(X)) and Theorem 1.6 (Y in P_Y(X)) are not added
  as axioms.

  Complexity and index are set cardinalities, not running-time functions.
  Since Isabelle's real numbers do not represent arbitrary infinite
  cardinalities, reciprocal entropy is defined only for finite, nonempty
  solution spaces.
*)

definition finite_cardinality :: "'a set => nat option" where
  "finite_cardinality A =
    (if finite A then Some (card A) else None)"

definition reciprocal_entropy :: "'a set => real option" where
  "reciprocal_entropy A =
    (if finite A & card A > 0
     then Some (inverse (real (card A)))
     else None)"

lemma finite_cardinality_finite:
  assumes "finite A"
  shows "finite_cardinality A = Some (card A)"
  using assms by (simp add: finite_cardinality_def)

lemma finite_cardinality_infinite:
  assumes "~ finite A"
  shows "finite_cardinality A = None"
  using assms by (simp add: finite_cardinality_def)

lemma reciprocal_entropy_defined_iff:
  "reciprocal_entropy A ~= None \<longleftrightarrow> finite A & card A > 0"
  by (auto simp: reciprocal_entropy_def)

lemma reciprocal_entropy_requires_finite_positive_index:
  assumes "reciprocal_entropy A = Some e"
  shows "finite A & card A > 0"
  using assms by (auto simp: reciprocal_entropy_def split: if_splits)

locale induced_space_model =
  fixes solves :: "'solution => 'problem => bool"
    and subproblem :: "'problem => 'problem => bool"
    and problem_space :: "'problem => 'solution => 'problem set"
    and solution_space :: "'problem => 'solution => 'solution set"
  assumes problem_space_members_are_subproblems:
    "v : problem_space y x ==> subproblem v y"
begin

definition problem_space_member ::
  "'problem => 'solution => 'problem => bool" where
  "problem_space_member y x v \<longleftrightarrow> v : problem_space y x"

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

definition proposition_1_1_statement ::
  "'problem => 'solution => bool" where
  "proposition_1_1_statement y x \<longleftrightarrow> x : solution_space y x"

definition theorem_1_6_statement ::
  "'problem => 'solution => bool" where
  "theorem_1_6_statement y x \<longleftrightarrow> y : problem_space y x"

lemma problem_space_member_iff:
  "problem_space_member y x v \<longleftrightarrow> v : problem_space y x"
  by (simp add: problem_space_member_def)

lemma problem_space_member_is_subproblem:
  assumes "v : problem_space y x"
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
  shows "finite (solution_space y x) & card (solution_space y x) > 0"
  using assms by (auto simp: solution_space_entropy_def reciprocal_entropy_def split: if_splits)

lemma proposition_1_1_is_separate_membership_claim:
  "proposition_1_1_statement y x \<longleftrightarrow> x : solution_space y x"
  by (simp add: proposition_1_1_statement_def)

lemma theorem_1_6_is_separate_membership_claim:
  "theorem_1_6_statement y x \<longleftrightarrow> y : problem_space y x"
  by (simp add: theorem_1_6_statement_def)

lemma theorem_1_6_under_all_subproblems_interpretation:
  assumes "problem_space y x = all_subproblems_space subproblem y"
  shows "theorem_1_6_statement y x \<longleftrightarrow> subproblem y y"
  using assms by (simp add: theorem_1_6_statement_def all_subproblems_space_member_iff)

end

end
