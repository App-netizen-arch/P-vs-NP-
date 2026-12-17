theory Phase1_Examples
  imports Induced_Spaces
begin

datatype demo_problem = Whole_Problem | Component_Problem | Unrelated_Problem
datatype demo_solution = Whole_Answer | Component_Answer

fun demo_solves :: "demo_solution \<Rightarrow> demo_problem \<Rightarrow> bool" where
  "demo_solves Whole_Answer Whole_Problem = True"
| "demo_solves Component_Answer Component_Problem = True"
| "demo_solves _ _ = False"

fun demo_furnishes :: "demo_problem \<Rightarrow> demo_problem \<Rightarrow> bool" where
  "demo_furnishes Whole_Problem Component_Problem = True"
| "demo_furnishes _ _ = False"

fun demo_required_for ::
  "demo_problem \<Rightarrow> demo_solution \<Rightarrow> demo_problem \<Rightarrow> bool"
where
  "demo_required_for Whole_Problem Whole_Answer Component_Problem = True"
| "demo_required_for _ _ _ = False"

interpretation demo: abstract_problem_model
  demo_solves demo_furnishes demo_required_for
  by unfold_locales

lemma demo_problem_space:
  "demo.problem_space Whole_Problem Whole_Answer = {Component_Problem}"
proof (rule set_eqI)
  fix V
  show "V \<in> demo.problem_space Whole_Problem Whole_Answer \<longleftrightarrow>
        V \<in> {Component_Problem}"
    by (cases V) (simp_all add: demo.problem_space_def)
qed

lemma demo_solution_space:
  "demo.solution_space Whole_Problem Whole_Answer = {Component_Answer}"
proof (rule set_eqI)
  fix T
  show "T \<in> demo.solution_space Whole_Problem Whole_Answer \<longleftrightarrow>
        T \<in> {Component_Answer}"
    by (cases T) (simp_all add: demo.solution_space_def demo_problem_space)
qed

lemma demo_whole_answer_solves_target:
  "demo_solves Whole_Answer Whole_Problem"
  by simp

(* Counterinterpretation to the inference that X solves Y alone implies
   X belongs to the solution set of the required subproblems of Y. *)
lemma demo_proposition_1_1_not_entailed:
  "Whole_Answer \<notin> demo.solution_space Whole_Problem Whole_Answer"
  by (simp add: demo.solution_space_def demo.problem_space_def
      split: demo_problem.splits)

lemma demo_component_is_subproblem:
  "demo.subproblem_of Component_Problem Whole_Problem"
  by (simp add: demo.subproblem_of_def)

lemma demo_subproblem_relation_is_not_reflexive:
  "\<not> demo.subproblem_of Whole_Problem Whole_Problem"
  by (simp add: demo.subproblem_of_def)

end
