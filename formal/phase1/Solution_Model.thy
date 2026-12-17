theory Solution_Model
  imports Problem_Model
begin

context abstract_problem_model
begin

definition solutions_for :: "'problem \<Rightarrow> 'solution set" where
  "solutions_for Y = {X. solves X Y}"

lemma solution_membership_iff:
  "X \<in> solutions_for Y \<longleftrightarrow> solves X Y"
  by (simp add: solutions_for_def)

lemma solvable_iff_nonempty_solution_set:
  "solvable Y \<longleftrightarrow> solutions_for Y \<noteq> {}"
  by (auto simp: solvable_def solutions_for_def)

end

end
