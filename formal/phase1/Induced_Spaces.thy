theory Induced_Spaces
  imports Solution_Model Subproblem_Relation
begin

context abstract_problem_model
begin

(* required_for Y X V records that V is among the problems to be solved in
   order to provide solution X for target problem Y. *)
definition problem_space ::
  "'problem \<Rightarrow> 'solution \<Rightarrow> 'problem set"
where
  "problem_space Y X = {V. required_for Y X V}"

(* Direct reading of Definition 1.3 against Definition 1.1:
   the solutions are solutions to members of the induced problem space.
   X is NOT inserted by definition; Proposition 1.1 is audited separately. *)
definition solution_space ::
  "'problem \<Rightarrow> 'solution \<Rightarrow> 'solution set"
where
  "solution_space Y X =
     {T. \<exists>V. V \<in> problem_space Y X \<and> solves T V}"

lemma problem_space_membership_iff:
  "V \<in> problem_space Y X \<longleftrightarrow> required_for Y X V"
  by (simp add: problem_space_def)

lemma solution_space_membership_iff:
  "T \<in> solution_space Y X \<longleftrightarrow>
     (\<exists>V. required_for Y X V \<and> solves T V)"
  by (auto simp: solution_space_def problem_space_def)

lemma source_proposition_1_1_characterization:
  "X \<in> solution_space Y X \<longleftrightarrow>
     (\<exists>V. required_for Y X V \<and> solves X V)"
  by (auto simp: solution_space_def problem_space_def)

(* Proposition 1.1 is derivable under the explicit witness condition below.
   Merely knowing that X solves Y does not supply this witness. *)
lemma source_proposition_1_1_under_witness:
  assumes target_solution: "solves X Y"
    and witness: "\<exists>V. required_for Y X V \<and> solves X V"
  shows "X \<in> solution_space Y X"
  using witness
  by (auto simp: solution_space_def problem_space_def)

end

context coherent_problem_model
begin

lemma induced_problem_space_subset_subproblems:
  "problem_space Y X \<subseteq> subproblems_of Y"
  using required_problem_furnishes_subproblem
  by (auto simp: problem_space_def subproblems_of_def subproblem_of_def)

end

end
