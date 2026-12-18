theory Solution_Space_Interpretations
  imports Induced_Spaces
begin

(*
  Definition 1.3 uses the phrase "problems obtained as a result" of providing
  X for Y. The target does not explicitly identify that collection with the
  required-problem collection P_Y(X). The obtained relation is therefore an
  explicit parameter, not an additional axiom of abstract_problem_model.
*)

context abstract_problem_model
begin

definition obtained_solution_space ::
  "('problem => 'solution => 'problem => bool) =>
   'problem => 'solution => 'solution set"
where
  "obtained_solution_space obtained Y X =
     {T. EX V. obtained Y X V & solves T V}"

lemma obtained_solution_space_membership_iff:
  "T \<in> obtained_solution_space obtained Y X
   \<longleftrightarrow> (EX V. obtained Y X V & solves T V)"
  by (auto simp: obtained_solution_space_def)

lemma proposition_1_1_under_obtained_interpretation:
  "X \<in> obtained_solution_space obtained Y X
   \<longleftrightarrow> (EX V. obtained Y X V & solves X V)"
  by (auto simp: obtained_solution_space_def)

lemma proposition_1_1_if_target_problem_is_obtained:
  assumes target_is_solved: "solves X Y"
      and target_is_obtained: "obtained Y X Y"
  shows "X \<in> obtained_solution_space obtained Y X"
  using target_is_obtained target_is_solved
  by (auto simp: obtained_solution_space_def)

lemma direct_identification_equates_solution_spaces:
  assumes direct_reading:
    "\<And>V. obtained Y X V \<longleftrightarrow> required_for Y X V"
  shows "obtained_solution_space obtained Y X = solution_space Y X"
  using direct_reading
  by (auto simp: obtained_solution_space_def solution_space_def
      problem_space_def)

lemma proposition_1_1_under_direct_reading:
  assumes direct_reading:
      "\<And>V. obtained Y X V \<longleftrightarrow> required_for Y X V"
  shows
    "X \<in> obtained_solution_space obtained Y X
     \<longleftrightarrow> (EX V. required_for Y X V & solves X V)"
  using direct_reading
  by (auto simp: obtained_solution_space_def)

lemma proposition_1_1_from_target_membership_under_direct_reading:
  assumes target_is_solved: "solves X Y"
      and target_is_required:
        "required_for Y X Y"
      and direct_reading:
        "\<And>V. obtained Y X V \<longleftrightarrow> required_for Y X V"
  shows "X \<in> obtained_solution_space obtained Y X"
  using target_is_solved target_is_required direct_reading
  by (auto simp: obtained_solution_space_def)


(* The later proof of Theorem 1.6 uses only this one-way bridge at the
   particular problem Y: if Y is required in P_Y(X), then Y is among the
   problems whose solutions are collected in S_Y(X). The reverse implication
   is not needed for that inference. *)
lemma required_solution_space_subset_obtained_solution_space:
  assumes required_to_obtained:
    "\<And>V. required_for Y X V \<Longrightarrow> obtained Y X V"
  shows "solution_space Y X \<subseteq> obtained_solution_space obtained Y X"
  using required_to_obtained
  by (auto simp: solution_space_def problem_space_def
      obtained_solution_space_def)

lemma proposition_1_1_from_target_requirement_and_one_way_bridge:
  assumes target_is_solved: "solves X Y"
      and target_is_required: "required_for Y X Y"
      and required_to_obtained:
        "\<And>V. required_for Y X V \<Longrightarrow> obtained Y X V"
  shows "X \<in> obtained_solution_space obtained Y X"
proof -
  have direct_membership: "X \<in> solution_space Y X"
    using target_is_solved target_is_required
    by (auto simp: solution_space_def problem_space_def)
  have inclusion:
    "solution_space Y X \<subseteq> obtained_solution_space obtained Y X"
    using required_to_obtained
    by (auto simp: solution_space_def problem_space_def
        obtained_solution_space_def)
  show ?thesis using direct_membership inclusion by blast
qed

end

end
