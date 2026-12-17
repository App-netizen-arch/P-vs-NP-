theory Solution_Model
  imports Problem_Model
begin

(*
  Definition 1.3 of the 2024 target (printed p. 1) says that S_Y(X) is the
  collection of solutions to problems obtained after providing X for Y.
  The relation identifying those "obtained problems" is not defined. The
  following parameterized construction makes that missing relation explicit.
*)

locale solution_model = problem_model +
  fixes solution_space :: "'problem => 'solution => 'solution set"
begin

definition solution_space_member ::
  "'problem => 'solution => 'solution => bool" where
  "solution_space_member y x t \<longleftrightarrow> t : solution_space y x"

definition proposition_1_1_statement ::
  "'problem => 'solution => bool" where
  "proposition_1_1_statement y x \<longleftrightarrow> x : solution_space y x"

lemma solution_space_member_iff:
  "solution_space_member y x t \<longleftrightarrow> t : solution_space y x"
  by (simp add: solution_space_member_def)

lemma proposition_1_1_statement_iff:
  "proposition_1_1_statement y x \<longleftrightarrow> x : solution_space y x"
  by (simp add: proposition_1_1_statement_def)

end

definition obtained_solution_space ::
  "('problem => 'solution => 'problem => bool) =>
   ('solution => 'problem => bool) =>
   'problem => 'solution => 'solution set" where
  "obtained_solution_space obtained solves y x =
    {t. EX v. obtained y x v & solves t v}"

lemma obtained_solution_space_member_iff:
  "t : obtained_solution_space obtained solves y x
   \<longleftrightarrow> (EX v. obtained y x v & solves t v)"
  by (auto simp: obtained_solution_space_def)

lemma self_solution_membership_condition:
  "x : obtained_solution_space obtained solves y x
   \<longleftrightarrow> (EX v. obtained y x v & solves x v)"
  by (auto simp: obtained_solution_space_def)

lemma self_solution_membership_if_original_problem_obtained:
  assumes "obtained y x y" and "solves x y"
  shows "x : obtained_solution_space obtained solves y x"
  using assms by (auto simp: obtained_solution_space_def)

end
