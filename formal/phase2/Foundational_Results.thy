theory Foundational_Results
  imports Solution_Space_Interpretations Complex_Main
begin

section \<open>Source-shaped predicates for Theorem 1.6\<close>

context abstract_problem_model
begin

definition theorem_1_6_property :: bool where
  "theorem_1_6_property \<longleftrightarrow>
    (\<forall>Y X. solves X Y \<longrightarrow> required_for Y X Y)"

(* This is the coverage premise asserted in the proof when it says that a
   solved problem must occur in some induced problem space. *)
definition solved_problem_coverage :: bool where
  "solved_problem_coverage \<longleftrightarrow>
    (\<forall>Y. (\<exists>X. solves X Y) \<longrightarrow>
      (\<exists>V U. solves U V \<and> required_for V U Y))"

definition global_nonmembership_assumption :: bool where
  "global_nonmembership_assumption \<longleftrightarrow>
    (\<forall>Y X. solves X Y \<longrightarrow> \<not> required_for Y X Y)"

definition required_to_obtained_bridge ::
  "('problem \<Rightarrow> 'solution \<Rightarrow> 'problem \<Rightarrow> bool) \<Rightarrow> bool"
where
  "required_to_obtained_bridge obtained \<longleftrightarrow>
    (\<forall>V U Z. required_for V U Z \<longrightarrow> obtained V U Z)"

end

context abstract_problem_model
begin

(* This composition property is precisely what would make induced problem
   spaces nest when Y is required in P_V(U) and X solves Y. It is not a
   consequence of the Phase 1 base locale. *)
definition required_relation_composition :: bool where
  "required_relation_composition \<longleftrightarrow>
    (\<forall>V U Y X Z.
      required_for V U Y \<and> solves X Y \<and> required_for Y X Z
      \<longrightarrow> required_for V U Z)"

lemma problem_space_inclusion_from_required_composition:
  assumes composition: "required_relation_composition"
      and outer_requires_middle: "required_for V U Y"
      and supplied_solves_middle: "solves X Y"
  shows "problem_space Y X \<subseteq> problem_space V U"
  using composition outer_requires_middle supplied_solves_middle
  by (auto simp: required_relation_composition_def problem_space_def)

lemma solution_space_inclusion_from_required_composition:
  assumes composition: "required_relation_composition"
      and outer_requires_middle: "required_for V U Y"
      and supplied_solves_middle: "solves X Y"
  shows "solution_space Y X \<subseteq> solution_space V U"
  using problem_space_inclusion_from_required_composition[
      OF composition outer_requires_middle supplied_solves_middle]
  by (auto simp: solution_space_def)

end

section \<open>Finite model: pointwise failure is not global failure\<close>

datatype phase2_problem = P_A | P_B
datatype phase2_solution = X_A | X_B

fun phase2_solves :: "phase2_solution \<Rightarrow> phase2_problem \<Rightarrow> bool" where
  "phase2_solves X_A P_A = True"
| "phase2_solves X_B P_B = True"
| "phase2_solves _ _ = False"

fun phase2_furnishes :: "phase2_problem \<Rightarrow> phase2_problem \<Rightarrow> bool" where
  "phase2_furnishes _ _ = False"

(* A is required in the B-context; B is required in both contexts.
   Therefore A fails self-membership, B satisfies it, and both solved
   problems occur in at least one induced problem space. *)
fun phase2_required_for ::
  "phase2_problem \<Rightarrow> phase2_solution \<Rightarrow> phase2_problem \<Rightarrow> bool"
where
  "phase2_required_for P_A X_A P_B = True"
| "phase2_required_for P_B X_B P_A = True"
| "phase2_required_for P_B X_B P_B = True"
| "phase2_required_for _ _ _ = False"

interpretation phase2_model: abstract_problem_model
  phase2_solves phase2_furnishes phase2_required_for
  by unfold_locales

lemma phase2_counterexample_to_theorem_1_6:
  "phase2_solves X_A P_A \<and> \<not> phase2_required_for P_A X_A P_A"
  by simp

lemma phase2_other_pair_satisfies_self_membership:
  "phase2_solves X_B P_B \<and> phase2_required_for P_B X_B P_B"
  by simp

lemma phase2_theorem_1_6_property_is_false:
  "\<not> phase2_model.theorem_1_6_property"
proof -
  have bad: "phase2_solves X_A P_A \<and>
      \<not> phase2_required_for P_A X_A P_A"
    by simp
  show ?thesis
    unfolding phase2_model.theorem_1_6_property_def
    using bad by blast
qed

lemma phase2_global_nonmembership_assumption_is_false:
  "\<not> phase2_model.global_nonmembership_assumption"
  unfolding phase2_model.global_nonmembership_assumption_def
  using phase2_other_pair_satisfies_self_membership by blast

lemma phase2_coverage_holds:
  "phase2_model.solved_problem_coverage"
proof -
  have covers_A:
    "\<exists>V U. phase2_solves U V \<and> phase2_required_for V U P_A"
    by (intro exI[of _ P_B] exI[of _ X_B]; simp)
  have covers_B:
    "\<exists>V U. phase2_solves U V \<and> phase2_required_for V U P_B"
    by (intro exI[of _ P_B] exI[of _ X_B]; simp)
  show ?thesis
    unfolding phase2_model.solved_problem_coverage_def
    using covers_A covers_B
    by (intro allI impI; case_tac Y; blast)
qed

(* The model has a counterexample to the universal theorem but does not
   satisfy the stronger assumption that every solved pair fails. Thus the
   negation of a universally quantified theorem cannot be replaced with
   universal failure at every later iteration. *)

section \<open>Coverage is an independent premise\<close>

fun no_required_problem ::
  "phase2_problem \<Rightarrow> phase2_solution \<Rightarrow> phase2_problem \<Rightarrow> bool"
where
  "no_required_problem _ _ _ = False"

interpretation uncovered_model: abstract_problem_model
  phase2_solves phase2_furnishes no_required_problem
  by unfold_locales

lemma solved_problem_need_not_be_covered:
  "phase2_solves X_A P_A \<and>
   \<not> uncovered_model.solved_problem_coverage"
proof -
  have solved_A: "\<exists>X. phase2_solves X P_A" by (intro exI[of _ X_A]; simp)
  have no_cover_A:
    "\<not> (\<exists>V U. phase2_solves U V \<and> no_required_problem V U P_A)"
    by (simp add: phase2_solves.simps no_required_problem.simps)
  have not_covered:
    "\<not> uncovered_model.solved_problem_coverage"
    unfolding uncovered_model.solved_problem_coverage_def
    using solved_A no_cover_A by blast
  show ?thesis using phase2_solves.simps not_covered by blast
qed

lemma coverage_is_not_implied_by_base_locale:
  "\<not> uncovered_model.solved_problem_coverage"
  using solved_problem_need_not_be_covered by blast

section \<open>The required-to-obtained bridge is not automatic\<close>

lemma required_to_obtained_is_not_a_base_axiom:
  "\<not> phase2_model.required_to_obtained_bridge (\<lambda>_ _ _. False)"
proof -
  have required: "phase2_required_for P_A X_A P_B" by simp
  show ?thesis
    unfolding phase2_model.required_to_obtained_bridge_def
    using required by blast
qed

section \<open>A common element does not establish solution-space inclusion\<close>

datatype embedding_problem = E_A | E_B | E_C
datatype embedding_solution = S_A | S_B | S_C

fun embedding_solves :: "embedding_solution \<Rightarrow> embedding_problem \<Rightarrow> bool" where
  "embedding_solves S_A E_A = True"
| "embedding_solves S_B E_B = True"
| "embedding_solves S_C E_C = True"
| "embedding_solves _ _ = False"

fun embedding_required_for ::
  "embedding_problem \<Rightarrow> embedding_solution \<Rightarrow> embedding_problem \<Rightarrow> bool"
where
  "embedding_required_for E_A S_A E_A = True"
| "embedding_required_for E_A S_A E_C = True"
| "embedding_required_for E_B S_B E_A = True"
| "embedding_required_for E_B S_B E_B = True"
| "embedding_required_for E_C S_C E_C = True"
| "embedding_required_for _ _ _ = False"

fun embedding_furnishes ::
  "embedding_problem \<Rightarrow> embedding_problem \<Rightarrow> bool"
where
  "embedding_furnishes E_A E_A = True"
| "embedding_furnishes E_A E_C = True"
| "embedding_furnishes E_B E_A = True"
| "embedding_furnishes E_B E_B = True"
| "embedding_furnishes E_B E_C = True"
| "embedding_furnishes E_C E_C = True"
| "embedding_furnishes _ _ = False"

interpretation embedding_model: abstract_problem_model
  embedding_solves embedding_furnishes embedding_required_for
  by unfold_locales

(* This model also satisfies the optional Phase 1 coherence locale:
   every required problem is furnished by its target problem. *)
interpretation embedding_coherent_model: coherent_problem_model
  embedding_solves embedding_furnishes embedding_required_for
  by unfold_locales (auto split: embedding_problem.splits
      embedding_solution.splits simp: embedding_furnishes.simps
      embedding_required_for.simps)

lemma embedding_left_problem_space:
  "embedding_model.problem_space E_A S_A = {E_A, E_C}"
proof (rule set_eqI)
  fix Z
  show "Z \<in> embedding_model.problem_space E_A S_A
        \<longleftrightarrow> Z \<in> {E_A, E_C}"
    by (cases Z) (simp_all add: embedding_model.problem_space_def)
qed

lemma embedding_right_problem_space:
  "embedding_model.problem_space E_B S_B = {E_A, E_B}"
proof (rule set_eqI)
  fix Z
  show "Z \<in> embedding_model.problem_space E_B S_B
        \<longleftrightarrow> Z \<in> {E_A, E_B}"
    by (cases Z) (simp_all add: embedding_model.problem_space_def)
qed

lemma embedding_left_space:
  "embedding_model.solution_space E_A S_A = {S_A, S_C}"
  by (auto simp: embedding_model.solution_space_def
      embedding_model.problem_space_def
      embedding_solves.simps embedding_required_for.simps)

lemma embedding_right_space:
  "embedding_model.solution_space E_B S_B = {S_A, S_B}"
  by (auto simp: embedding_model.solution_space_def
      embedding_model.problem_space_def
      embedding_solves.simps embedding_required_for.simps)

lemma embedding_theorem_1_6_holds:
  "embedding_model.theorem_1_6_property"
  unfolding embedding_model.theorem_1_6_property_def
  by (auto simp: embedding_solves.simps embedding_required_for.simps)

lemma embedding_coverage_holds:
  "embedding_model.solved_problem_coverage"
  unfolding embedding_model.solved_problem_coverage_def
  by (auto simp: embedding_solves.simps embedding_required_for.simps)

lemma embedding_subproblem_relation_is_reflexive:
  "\<forall>Y. embedding_model.subproblem_of Y Y"
  by (auto simp: embedding_model.subproblem_of_def
      embedding_furnishes.simps)

lemma embedding_subproblem_relation_is_transitive:
  "\<forall>X Y Z.
    embedding_model.subproblem_of X Y \<and>
    embedding_model.subproblem_of Y Z
    \<longrightarrow> embedding_model.subproblem_of X Z"
  by (auto simp: embedding_model.subproblem_of_def
      embedding_furnishes.simps)

lemma embedding_subproblem_relation_is_antisymmetric:
  "\<forall>X Y.
    embedding_model.subproblem_of X Y \<and>
    embedding_model.subproblem_of Y X \<longrightarrow> X = Y"
  by (auto simp: embedding_model.subproblem_of_def
      embedding_furnishes.simps)

lemma embedding_subproblem_relation_is_total:
  "\<forall>X Y. embedding_model.subproblem_of X Y
    \<or> embedding_model.subproblem_of Y X"
  by (auto simp: embedding_model.subproblem_of_def
      embedding_furnishes.simps)

lemma embedding_required_relation_composition_fails:
  "\<not> embedding_model.required_relation_composition"
proof -
  have outer: "embedding_required_for E_B S_B E_A" by simp
  have middle: "embedding_solves S_A E_A" by simp
  have inner: "embedding_required_for E_A S_A E_C" by simp
  have missing: "\<not> embedding_required_for E_B S_B E_C" by simp
  show ?thesis
    unfolding embedding_model.required_relation_composition_def
    using outer middle inner missing by blast
qed


lemma both_spaces_contain_common_solution:
  "S_A \<in> embedding_model.solution_space E_A S_A \<and>
   S_A \<in> embedding_model.solution_space E_B S_B"
  by (simp add: embedding_left_space embedding_right_space)

lemma shared_member_does_not_imply_solution_space_inclusion:
  "\<not> (embedding_model.solution_space E_A S_A
       \<subseteq> embedding_model.solution_space E_B S_B)"
  using embedding_left_space embedding_right_space by auto

lemma theorem_1_6_iteration_hypotheses_hold:
  "S_A \<in> embedding_model.solution_space E_A S_A \<and>
   S_A \<in> embedding_model.solution_space E_B S_B \<and>
   E_A \<in> embedding_model.problem_space E_B S_B \<and>
   embedding_solves S_A E_A"
  by (simp add: embedding_left_space embedding_right_space
      embedding_right_problem_space)

lemma theorem_1_6_iteration_embedding_still_fails:
  "\<not> (embedding_model.solution_space E_A S_A
       \<subseteq> embedding_model.solution_space E_B S_B)"
  using embedding_left_space embedding_right_space by auto

lemma proposition_1_2_hypotheses_hold_under_coherence:
  "S_A \<in> embedding_model.solution_space E_B S_B \<and>
   E_A \<in> embedding_model.problem_space E_B S_B \<and>
   embedding_solves S_A E_A"
  by (simp add: embedding_right_space embedding_right_problem_space)

lemma proposition_1_2_problem_space_inclusion_fails:
  "\<not> (embedding_model.problem_space E_A S_A
       \<subseteq> embedding_model.problem_space E_B S_B)"
  using embedding_left_problem_space embedding_right_problem_space by auto

lemma inclusion_does_not_imply_proper_inclusion:
  "({0::nat} \<subseteq> {0}) \<and> \<not> ({0} \<noteq> {0})"
  by simp

 \<not> ({0} \<noteq> {0})"
  by simp

section \<open>A strictly decreasing positive entropy sequence exists\<close>

(* These finite solution spaces form a strictly ascending chain. Their
   reciprocals of cardinalities form a strictly decreasing positive sequence. *)
definition growing_solution_space :: "nat \<Rightarrow> nat set" where
  "growing_solution_space n = {k. k \<le> n}"

lemma growing_solution_space_card:
  "card (growing_solution_space n) = Suc n"
proof (induction n)
  case 0
  then show ?case by (simp add: growing_solution_space_def)
next
  case (Suc n)
  have insert_eq:
    "growing_solution_space (Suc n) =
      insert (Suc n) (growing_solution_space n)"
    by (auto simp: growing_solution_space_def)
  have fresh: "Suc n \<notin> growing_solution_space n"
    by (auto simp: growing_solution_space_def)
  show ?case using insert_eq fresh Suc.IH by simp
qed

lemma growing_solution_spaces_are_nested:
  "growing_solution_space n \<subseteq> growing_solution_space (Suc n)"
  by (auto simp: growing_solution_space_def)

lemma growing_solution_spaces_are_distinct:
  "growing_solution_space n \<noteq> growing_solution_space (Suc n)"
proof
  assume equal:
    "growing_solution_space n = growing_solution_space (Suc n)"
  have "Suc n \<in> growing_solution_space (Suc n)"
    by (simp add: growing_solution_space_def)
  then have "Suc n \<in> growing_solution_space n"
    using equal by simp
  then show False by (simp add: growing_solution_space_def)
qed

definition growing_entropy :: "nat \<Rightarrow> real" where
  "growing_entropy n =
    1 / real (card (growing_solution_space n))"

lemma growing_entropy_closed_form:
  "growing_entropy n = 1 / real (Suc n)"
  by (simp add: growing_entropy_def growing_solution_space_card)

lemma growing_entropy_is_positive:
  "0 < growing_entropy n"
  by (simp add: growing_entropy_closed_form; positivity)

lemma growing_entropy_strictly_decreases:
  "growing_entropy (Suc n) < growing_entropy n"
  by (simp add: growing_entropy_closed_form; nlinarith)

end
