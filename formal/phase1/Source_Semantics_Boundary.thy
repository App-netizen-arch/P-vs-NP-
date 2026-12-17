theory Source_Semantics_Boundary
  imports Problem_Model
begin

(*
  Phase 1 source-semantics boundary.

  The target's Definitions 1.1 and 1.3 describe their induced spaces by
  natural-language predicates ("problems to be solved" and "problems
  obtained"). This theory exposes those predicates as parameters rather than
  inventing membership rules for them.
*)

locale source_induced_space =
  fixes solves :: "'solution => 'problem => bool"
    and subproblem :: "'problem => 'problem => bool"
    and required_for :: "'problem => 'problem => 'solution => bool"
    and obtained :: "'problem => 'solution => 'problem => bool"
begin

definition source_problem_space ::
  "'problem => 'solution => 'problem set" where
  "source_problem_space y x = {v. required_for v y x}"

definition source_solution_space ::
  "'problem => 'solution => 'solution set" where
  "source_solution_space y x = {t. EX v. obtained y x v & solves t v}"

lemma source_problem_space_member_iff:
  "v : source_problem_space y x \\<longleftrightarrow> required_for v y x"
  by (auto simp: source_problem_space_def)

lemma source_solution_space_member_iff:
  "t : source_solution_space y x \\<longleftrightarrow> (EX v. obtained y x v & solves t v)"
  by (auto simp: source_solution_space_def)

lemma theorem_1_6_exact_missing_condition:
  "y : source_problem_space y x \\<longleftrightarrow> required_for y y x"
  by (simp add: source_problem_space_member_iff)

lemma proposition_1_1_exact_missing_condition:
  "x : source_solution_space y x
   \\<longleftrightarrow> (EX v. obtained y x v & solves x v)"
  by (simp add: source_solution_space_member_iff)

lemma proposition_1_1_if_original_problem_is_obtained:
  assumes "obtained y x y" and "solves x y"
  shows "x : source_solution_space y x"
  using assms by (auto simp: source_solution_space_def)

lemma problem_space_member_implies_subproblem_under_refinement:
  assumes "v : source_problem_space y x"
    and "required_for v y x --> subproblem v y"
  shows "subproblem v y"
  using assms source_problem_space_member_iff by blast

end

end
