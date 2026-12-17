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

(* Candidate direct reading of Definition 1.3 against Definition 1.1:
   interpret the "problems obtained" as the members of the induced problem
   space. The source does not explicitly state that identification. X is NOT
   inserted by definition; Proposition 1.1 is audited separately. *)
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

lemma target_problem_member_iff_required:
  "Y \<in> problem_space Y X \<longleftrightarrow> required_for Y X Y"
  by (simp add: problem_space_def)

lemma source_proposition_1_1_characterization:
  "X \<in> solution_space Y X \<longleftrightarrow>
     (\<exists>V. required_for Y X V \<and> solves X V)"
  by (auto simp: solution_space_def problem_space_def)

(* The exact witness condition is sufficient and necessary. It is stronger
   than merely knowing that X solves Y. *)
lemma source_proposition_1_1_under_witness:
  assumes witness: "\<exists>V. required_for Y X V \<and> solves X V"
  shows "X \<in> solution_space Y X"
  using witness
  by (auto simp: solution_space_def problem_space_def)

(* Under the direct interpretation, Theorem 1.6 would supply a sufficient
   witness for Proposition 1.1. This lemma is conditional: Theorem 1.6 is not
   assumed in the Phase 1 locale. *)
lemma source_proposition_1_1_if_target_is_required:
  assumes target_solution: "solves X Y"
      and target_required: "Y \<in> problem_space Y X"
  shows "X \<in> solution_space Y X"
  using target_solution target_required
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
