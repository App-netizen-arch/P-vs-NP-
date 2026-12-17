theory Subproblem_Relation
  imports Problem_Model
begin

(*
  Definition 1.1 (printed p. 1) says that V is a subproblem of Y when
  providing a solution to Y furnishes a solution to V. The source does not
  specify a transformation on encodings or solutions, so subproblem is kept
  as a primitive typed relation in problem_model.

  No reflexivity, transitivity, antisymmetry, or total-order axiom is added
  here. Those properties must be justified from the author's definitions
  before they can be used in later arguments.
*)

context problem_model
begin

lemma proper_subproblem_iff:
  "proper_subproblem v y \<longleftrightarrow> subproblem v y \<and> v \<noteq> y"
  by (simp add: proper_subproblem_def)

lemma strict_subproblem_not_reflexive:
  "\<not> proper_subproblem y y"
  by (simp add: proper_subproblem_def)

end

end
