theory Subproblem_Relation
  imports Problem_Model
begin

context abstract_problem_model
begin

(* furnishes Y V means: providing a solution to Y furnishes a solution to V.
   The source notation V ≤ Y is represented by subproblem_of V Y. *)
definition subproblem_of :: "'problem ⇒ 'problem ⇒ bool" where
  "subproblem_of V Y ⟷ furnishes Y V"

definition proper_subproblem_of :: "'problem ⇒ 'problem ⇒ bool" where
  "proper_subproblem_of V Y ⟷ subproblem_of V Y ∧ V ≠ Y"

definition subproblems_of :: "'problem ⇒ 'problem set" where
  "subproblems_of Y = {V. subproblem_of V Y}"

definition proper_subproblems_of :: "'problem ⇒ 'problem set" where
  "proper_subproblems_of Y = {V. proper_subproblem_of V Y}"

lemma proper_subproblem_is_subproblem:
  "proper_subproblem_of V Y ⟹ subproblem_of V Y"
  by (simp add: proper_subproblem_of_def)

lemma proper_subproblem_is_unequal:
  "proper_subproblem_of V Y ⟹ V ≠ Y"
  by (simp add: proper_subproblem_of_def)

lemma subproblem_orientation:
  "subproblem_of V Y ⟷ furnishes Y V"
  by (simp add: subproblem_of_def)

(* Reflexivity, transitivity, antisymmetry, and totality are intentionally
   not axioms of this Phase 1 locale. Their use in later source arguments
   must be audited rather than silently assumed. *)

end

end
