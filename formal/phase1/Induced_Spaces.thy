theory Induced_Spaces
  imports Solution_Model Subproblem_Relation
begin

context abstract_problem_model
begin

(* required_for Y X V records that V is among the problems to be solved in
   order to provide solution X to problem Y. *)
definition problem_space ::
  "'problem ⇒ 'solution ⇒ 'problem set"
where
  "problem_space Y X = {V. required_for Y X V}"

(* The explicit insertion of X records Proposition 1.1, which the source
   states follows directly from Definition 1.3. The remaining members are
   solutions to problems in the induced problem space. *)
definition solution_space ::
  "'problem ⇒ 'solution ⇒ 'solution set"
where
  "solution_space Y X =
     insert X {T. ∃V. V ∈ problem_space Y X ∧ solves T V}"

lemma problem_space_membership_iff:
  "V ∈ problem_space Y X ⟷ required_for Y X V"
  by (simp add: problem_space_def)

lemma solution_space_membership_iff:
  "T ∈ solution_space Y X ⟷
     T = X ∨ (∃V. required_for Y X V ∧ solves T V)"
  by (auto simp: solution_space_def problem_space_def)

lemma source_proposition_1_1:
  assumes "solves X Y"
  shows "X ∈ solution_space Y X"
  by (simp add: solution_space_def)

end

context coherent_problem_model
begin

lemma induced_problem_space_subset_subproblems:
  "problem_space Y X ⊆ subproblems_of Y"
  using required_problem_furnishes_subproblem
  by (auto simp: problem_space_def subproblems_of_def subproblem_of_def)

end

end
