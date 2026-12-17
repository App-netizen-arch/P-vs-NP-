theory Phase1_Countermodels
  imports Induced_Spaces
begin

(*
  Finite under-specification witness.

  This is not claimed to be a counterexample to the author's intended
  mathematics. It demonstrates that the typed set-valued interface plus
  the minimal member(P_Y(X)) => subproblem(V,Y) condition does not by itself
  entail Proposition 1.1 or Theorem 1.6. To derive either claim, the source
  needs additional precise semantic conditions connecting the induced spaces
  to the solving process.
*)

datatype toy_problem = Toy_Y
datatype toy_solution = Toy_X

definition toy_solves :: "toy_solution => toy_problem => bool" where
  "toy_solves x y = True"

definition toy_subproblem :: "toy_problem => toy_problem => bool" where
  "toy_subproblem v y = False"

definition toy_solution_space ::
  "toy_problem => toy_solution => toy_solution set" where
  "toy_solution_space y x = {}"

definition toy_problem_space ::
  "toy_problem => toy_solution => toy_problem set" where
  "toy_problem_space y x = {}"

interpretation empty_space_model:
  induced_space_model toy_solves toy_subproblem toy_solution_space toy_problem_space
  by unfold_locales (simp add: toy_problem_space_def)

lemma toy_pair_is_a_solution_pair:
  "toy_solves Toy_X Toy_Y"
  by (simp add: toy_solves_def)

lemma proposition_1_1_not_forced_by_minimal_interface:
  "Toy_X \<notin> toy_solution_space Toy_Y Toy_X"
  by (simp add: toy_solution_space_def)

lemma theorem_1_6_not_forced_by_minimal_interface:
  "Toy_Y \<notin> toy_problem_space Toy_Y Toy_X"
  by (simp add: toy_problem_space_def)

end
