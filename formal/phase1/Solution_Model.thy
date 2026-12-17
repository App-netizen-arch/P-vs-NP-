theory Solution_Model
  imports Problem_Model
begin

context abstract_problem_model
begin

definition solutions_for :: "'problem ⇒ 'solution set" where
  "solutions_for Y = {X. solves X Y}"

lemma solution_membership_iff:
  "X ∈ solutions_for Y ⟷ solves X Y"
  by (simp add: solutions_for_def)

lemma solvable_iff_nonempty_solution_set:
  "solvable Y ⟷ solutions_for Y ≠ {}"
  by (auto simp: solvable_def solutions_for_def)

end

end
