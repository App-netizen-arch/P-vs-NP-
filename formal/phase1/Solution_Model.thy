theory Solution_Model
  imports Problem_Model
begin

(*
  Definition 1.3 (printed p. 1) describes S_Y(X) verbally as a collection
  of solutions to problems obtained after providing X as a solution to Y.
  The paper does not give an explicit construction of those "obtained
  problems" or a relation that computes membership. The set-valued operator
  below records the source object without pretending that its membership rule
  has been fully specified.
*)

locale solution_model = problem_model +
  fixes solution_space :: "'problem => 'solution => 'solution set"
begin

definition solution_space_member ::
  "'problem => 'solution => 'solution => bool" where
  "solution_space_member y x t \<longleftrightarrow> t \<in> solution_space y x"

definition proposition_1_1_statement ::
  "'problem => 'solution => bool" where
  "proposition_1_1_statement y x \<longleftrightarrow> x \<in> solution_space y x"

lemma solution_space_member_iff:
  "solution_space_member y x t \<longleftrightarrow> t \<in> solution_space y x"
  by (simp add: solution_space_member_def)

lemma proposition_1_1_statement_iff:
  "proposition_1_1_statement y x \<longleftrightarrow> x \<in> solution_space y x"
  by (simp add: proposition_1_1_statement_def)

end

end
