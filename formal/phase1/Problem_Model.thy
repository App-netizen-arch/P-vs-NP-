theory Problem_Model
  imports Main
begin

(* An abstract problem and its possible solutions are separate, uninterpreted
   types. No encoding as a language is built into this carrier. *)

locale abstract_problem_model =
  fixes solves :: "'solution \<Rightarrow> 'problem \<Rightarrow> bool"
    and furnishes :: "'problem \<Rightarrow> 'problem \<Rightarrow> bool"
    and required_for :: "'problem \<Rightarrow> 'solution \<Rightarrow> 'problem \<Rightarrow> bool"
begin

definition solvable :: "'problem \<Rightarrow> bool" where
  "solvable Y \<longleftrightarrow> (\<exists>X. solves X Y)"

definition valid_problem_solution_pair ::
  "'problem \<Rightarrow> 'solution \<Rightarrow> bool"
where
  "valid_problem_solution_pair Y X \<longleftrightarrow> solves X Y"

end

(* Optional coherence strengthening. The base locale does not assume that a
   problem listed as required for a particular solution is automatically a
   subproblem under the separate furnishes relation. *)
locale coherent_problem_model = abstract_problem_model +
  assumes required_problem_furnishes_subproblem:
    "\<And>Y X V. required_for Y X V \<Longrightarrow> furnishes Y V"

end
