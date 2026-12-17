theory Subproblem_Relation
  imports Problem_Model
begin

(*
  Definition 1.1 of the 2024 target (printed p. 1) says that V is a
  subproblem of Y when providing a solution to Y furnishes a solution to V.
  The source does not specify a transformation on encodings or solutions,
  so subproblem is kept as a primitive typed relation.

  No reflexivity, transitivity, antisymmetry, or total-order axiom is added.
*)

definition all_subproblems_space ::
  "('problem => 'problem => bool) => 'problem => 'problem set" where
  "all_subproblems_space R y = {v. R v y}"

lemma all_subproblems_space_member_iff:
  "v : all_subproblems_space R y \<longleftrightarrow> R v y"
  by (auto simp: all_subproblems_space_def)

lemma self_member_all_subproblems_iff_reflexive:
  "y : all_subproblems_space R y \<longleftrightarrow> R y y"
  by (simp add: all_subproblems_space_member_iff)

context problem_model
begin

lemma proper_subproblem_iff:
  "proper_subproblem v y \<longleftrightarrow> subproblem v y & v ~= y"
  by (simp add: proper_subproblem_def)

lemma strict_subproblem_not_reflexive:
  "~ proper_subproblem y y"
  by (simp add: proper_subproblem_def)

lemma self_is_subproblem_iff:
  "y : all_subproblems_space subproblem y \<longleftrightarrow> subproblem y y"
  by (simp add: self_member_all_subproblems_iff_reflexive)

end

end
