theory Problem_Model
  imports Main
begin

(*
  Phase 1 source-level model.
  Problems and solutions are different abstract types. The source does not
  identify a problem with its input string, or a solution with a certificate.

  solves x y means that x is a solution to problem y. This is a semantic
  relation only: no algorithm, encoding, running-time bound, or uniformity
  property is built into it.
*)

locale problem_model =
  fixes solves :: "'solution => 'problem => bool"
    and subproblem :: "'problem => 'problem => bool"
begin

definition valid_solution_pair :: "'solution => 'problem => bool" where
  "valid_solution_pair x y \<longleftrightarrow> solves x y"

definition proper_subproblem :: "'problem => 'problem => bool" where
  "proper_subproblem v y \<longleftrightarrow> subproblem v y \<and> v \<noteq> y"

lemma valid_solution_pair_iff:
  "valid_solution_pair x y \<longleftrightarrow> solves x y"
  by (simp add: valid_solution_pair_def)

lemma proper_subproblem_imp_subproblem:
  assumes "proper_subproblem v y"
  shows "subproblem v y"
  using assms by (simp add: proper_subproblem_def)

lemma proper_subproblem_neq:
  assumes "proper_subproblem v y"
  shows "v \<noteq> y"
  using assms by (simp add: proper_subproblem_def)

lemma proper_subproblem_irrefl:
  "\<not> proper_subproblem y y"
  by (simp add: proper_subproblem_def)

end

end
