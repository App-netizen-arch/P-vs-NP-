theory Furnishing_Transfer
  imports Problem_Model
begin

(*
  The source defines V <= Y by saying that providing a solution to Y
  "furnishes" a solution to V. Its prose does not specify a solution-transfer
  map or quantifiers. This theory gives one explicit candidate semantics,
  without identifying it with the primitive furnishes relation.
*)

locale solution_transfer_semantics =
  fixes solves :: "'solution => 'problem => bool"
    and transfers :: "'solution => 'problem => 'problem => 'solution => bool"
begin

definition furnishes_via_transfer ::
  "'problem => 'problem => bool"
where
  "furnishes_via_transfer Y V \<longleftrightarrow>
     (ALL X. solves X Y --> (EX T. transfers X Y V T & solves T V))"

definition transfer_subproblem_of ::
  "'problem => 'problem => bool"
where
  "transfer_subproblem_of V Y \<longleftrightarrow> furnishes_via_transfer Y V"

lemma furnishes_via_transfer_characterization:
  "furnishes_via_transfer Y V
   \<longleftrightarrow> (ALL X. solves X Y --> (EX T. transfers X Y V T & solves T V))"
  by (simp add: furnishes_via_transfer_def)

lemma furnishing_transfers_each_source_solution:
  assumes furnishes: "furnishes_via_transfer Y V"
      and source_solution: "solves X Y"
  obtains T where "transfers X Y V T" and "solves T V"
  using furnishes source_solution
  by (auto simp: furnishes_via_transfer_def)

lemma transfer_subproblem_has_target_solution:
  assumes subproblem: "transfer_subproblem_of V Y"
      and source_solution: "solves X Y"
  obtains T where "transfers X Y V T" and "solves T V"
  using assms by (auto simp: transfer_subproblem_of_def
      furnishes_via_transfer_def)

lemma transfer_furnishing_is_vacuous_without_source_solutions:
  assumes no_source_solution: "\<not> (EX X. solves X Y)"
  shows "furnishes_via_transfer Y V"
  using no_source_solution
  by (auto simp: furnishes_via_transfer_def)

end

end
