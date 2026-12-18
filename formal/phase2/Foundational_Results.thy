theory Foundational_Results
  imports Complex_Main
begin

section \<open>Generic source semantics and conditional dependencies\<close>

locale induced_space_audit =
  fixes solves :: "'solution \<Rightarrow> 'problem \<Rightarrow> bool"
    and required_for :: "'problem \<Rightarrow> 'solution \<Rightarrow> 'problem \<Rightarrow> bool"
    and obtained :: "'problem \<Rightarrow> 'solution \<Rightarrow> 'problem \<Rightarrow> bool"
begin

definition problem_space ::
  "'problem \<Rightarrow> 'solution \<Rightarrow> 'problem set" where
  "problem_space y x = {v. required_for y x v}"

definition direct_solution_space ::
  "'problem \<Rightarrow> 'solution \<Rightarrow> 'solution set" where
  "direct_solution_space y x =
    {t. \<exists>v. required_for y x v \<and> solves t v}"

definition obtained_solution_space ::
  "'problem \<Rightarrow> 'solution \<Rightarrow> 'solution set" where
  "obtained_solution_space y x =
    {t. \<exists>v. obtained y x v \<and> solves t v}"

definition theorem_1_6_property :: bool where
  "theorem_1_6_property \<longleftrightarrow>
    (\<forall>y x. solves x y \<longrightarrow> required_for y x y)"

definition global_nonmembership_assumption :: bool where
  "global_nonmembership_assumption \<longleftrightarrow>
    (\<forall>y x. solves x y \<longrightarrow> \<not> required_for y x y)"

definition solved_problem_coverage :: bool where
  "solved_problem_coverage \<longleftrightarrow>
    (\<forall>y. (\<exists>x. solves x y) \<longrightarrow>
      (\<exists>v u. solves u v \<and> required_for v u y))"

definition required_to_obtained_bridge :: bool where
  "required_to_obtained_bridge \<longleftrightarrow>
    (\<forall>v u z. required_for v u z \<longrightarrow> obtained v u z)"

definition required_relation_composition :: bool where
  "required_relation_composition \<longleftrightarrow>
    (\<forall>v u y x z.
      required_for v u y \<and> solves x y \<and> required_for y x z
      \<longrightarrow> required_for v u z)"

definition every_required_problem_is_solvable :: bool where
  "every_required_problem_is_solvable \<longleftrightarrow>
    (\<forall>v u y. solves u v \<and> required_for v u y
      \<longrightarrow> (\<exists>x. solves x y))"

lemma theorem_1_6_negation_is_existential:
  "\<not> theorem_1_6_property \<longleftrightarrow>
    (\<exists>y x. solves x y \<and> \<not> required_for y x y)"
  unfolding theorem_1_6_property_def by blast

lemma problem_space_inclusion_under_composition:
  assumes composition: "required_relation_composition"
    and outer_requires_middle: "required_for v u y"
    and supplied_solves_middle: "solves x y"
  shows "problem_space y x \<subseteq> problem_space v u"
  using composition outer_requires_middle supplied_solves_middle
  unfolding required_relation_composition_def problem_space_def
  by blast

lemma direct_solution_space_inclusion_under_composition_and_bridge:
  assumes composition: "required_relation_composition"
    and bridge: "required_to_obtained_bridge"
    and outer_requires_middle: "required_for v u y"
    and supplied_solves_middle: "solves x y"
  shows "direct_solution_space y x \<subseteq> obtained_solution_space v u"
  using composition bridge outer_requires_middle supplied_solves_middle
  unfolding required_relation_composition_def
    required_to_obtained_bridge_def
    direct_solution_space_def obtained_solution_space_def
  by blast

lemma proposition_1_3_under_explicit_solvability_condition:
  assumes solvable: "every_required_problem_is_solvable"
    and outer_pair: "solves u v"
    and required: "required_for v u y"
  shows "\<exists>x. solves x y"
  using solvable outer_pair required
  unfolding every_required_problem_is_solvable_def
  by blast

end

section \<open>Theorem 1.6: its negation and counterinterpretations\<close>

datatype phase2_problem = P_A | P_B
datatype phase2_solution = X_A | X_B

fun phase2_solves :: "phase2_solution \<Rightarrow> phase2_problem \<Rightarrow> bool" where
  "phase2_solves X_A P_A = True"
| "phase2_solves X_B P_B = True"
| "phase2_solves _ _ = False"

fun phase2_required_for ::
  "phase2_problem \<Rightarrow> phase2_solution \<Rightarrow> phase2_problem \<Rightarrow> bool" where
  "phase2_required_for P_A X_A P_B = True"
| "phase2_required_for P_B X_B P_A = True"
| "phase2_required_for P_B X_B P_B = True"
| "phase2_required_for _ _ _ = False"

fun phase2_obtained ::
  "phase2_problem \<Rightarrow> phase2_solution \<Rightarrow> phase2_problem \<Rightarrow> bool" where
  "phase2_obtained _ _ _ = False"

interpretation phase2_model:
  induced_space_audit phase2_solves phase2_required_for phase2_obtained .

lemma phase2_theorem_1_6_is_false:
  "\<not> phase2_model.theorem_1_6_property"
proof -
  assume h: "phase2_model.theorem_1_6_property"
  have hA: "phase2_solves X_A P_A \<longrightarrow> phase2_required_for P_A X_A P_A"
    using h unfolding phase2_model.theorem_1_6_property_def by blast
  have solve_A: "phase2_solves X_A P_A" by simp
  have not_required_A: "\<not> phase2_required_for P_A X_A P_A" by simp
  show False using hA solve_A not_required_A by blast
qed

lemma phase2_global_nonmembership_is_false:
  "\<not> phase2_model.global_nonmembership_assumption"
proof -
  assume h: "phase2_model.global_nonmembership_assumption"
  have hB: "phase2_solves X_B P_B \<longrightarrow> \<not> phase2_required_for P_B X_B P_B"
    using h unfolding phase2_model.global_nonmembership_assumption_def by blast
  have solve_B: "phase2_solves X_B P_B" by simp
  have required_B: "phase2_required_for P_B X_B P_B" by simp
  show False using hB solve_B required_B by blast
qed

lemma phase2_coverage_holds:
  "phase2_model.solved_problem_coverage"
  unfolding phase2_model.solved_problem_coverage_def
proof (intro allI impI)
  fix y
  assume solved: "\<exists>x. phase2_solves x y"
  show "\<exists>v u. phase2_solves u v \<and> phase2_required_for v u y"
  proof (cases y)
    case P_A
    then show ?thesis
      by (intro exI[of _ P_B] exI[of _ X_B]; simp)
  next
    case P_B
    then show ?thesis
      by (intro exI[of _ P_B] exI[of _ X_B]; simp)
  qed
qed

lemma negated_universal_theorem_is_not_global_nonmembership:
  "\<not> phase2_model.theorem_1_6_property \<and>
   \<not> phase2_model.global_nonmembership_assumption"
  using phase2_theorem_1_6_is_false
    phase2_global_nonmembership_is_false by blast

definition no_required_problem ::
  "phase2_problem \<Rightarrow> phase2_solution \<Rightarrow> phase2_problem \<Rightarrow> bool" where
  "no_required_problem _ _ _ \<longleftrightarrow> False"

interpretation uncovered_model:
  induced_space_audit phase2_solves no_required_problem phase2_obtained .

lemma solved_problem_coverage_is_not_automatic:
  "\<not> uncovered_model.solved_problem_coverage"
proof -
  assume h: "uncovered_model.solved_problem_coverage"
  have hA:
    "(\<exists>x. phase2_solves x P_A) \<longrightarrow>
     (\<exists>v u. phase2_solves u v \<and> no_required_problem v u P_A)"
    using h unfolding uncovered_model.solved_problem_coverage_def by blast
  have solved_A: "\<exists>x. phase2_solves x P_A"
    by (intro exI[of _ X_A]; simp)
  have no_cover:
    "\<not> (\<exists>v u. phase2_solves u v \<and> no_required_problem v u P_A)"
    by (simp add: no_required_problem_def)
  show False using hA solved_A no_cover by blast
qed

lemma required_to_obtained_bridge_is_not_automatic:
  "\<not> phase2_model.required_to_obtained_bridge"
proof -
  assume h: "phase2_model.required_to_obtained_bridge"
  have hB:
    "phase2_required_for P_B X_B P_A \<longrightarrow> phase2_obtained P_B X_B P_A"
    using h unfolding phase2_model.required_to_obtained_bridge_def by blast
  have required_B: "phase2_required_for P_B X_B P_A" by simp
  have not_obtained_B: "\<not> phase2_obtained P_B X_B P_A" by simp
  show False using hB required_B not_obtained_B by blast
qed

section \<open>Proposition 1.2: shared membership is not set inclusion\<close>

datatype embedding_problem = E_A | E_B | E_C
datatype embedding_solution = S_A | S_B | S_C

fun embedding_solves ::
  "embedding_solution \<Rightarrow> embedding_problem \<Rightarrow> bool" where
  "embedding_solves S_A E_A = True"
| "embedding_solves S_B E_B = True"
| "embedding_solves S_C E_C = True"
| "embedding_solves _ _ = False"

fun embedding_required_for ::
  "embedding_problem \<Rightarrow> embedding_solution \<Rightarrow> embedding_problem \<Rightarrow> bool" where
  "embedding_required_for E_A S_A E_A = True"
| "embedding_required_for E_A S_A E_C = True"
| "embedding_required_for E_B S_B E_A = True"
| "embedding_required_for E_B S_B E_B = True"
| "embedding_required_for E_C S_C E_C = True"
| "embedding_required_for _ _ _ = False"

fun embedding_subproblem ::
  "embedding_problem \<Rightarrow> embedding_problem \<Rightarrow> bool" where
  "embedding_subproblem E_A E_A = True"
| "embedding_subproblem E_C E_A = True"
| "embedding_subproblem E_A E_B = True"
| "embedding_subproblem E_B E_B = True"
| "embedding_subproblem E_C E_B = True"
| "embedding_subproblem E_C E_C = True"
| "embedding_subproblem _ _ = False"


definition embedding_obtained ::
  "embedding_problem \<Rightarrow> embedding_solution \<Rightarrow> embedding_problem \<Rightarrow> bool" where
  "embedding_obtained = embedding_required_for"

interpretation embedding_model:
  induced_space_audit embedding_solves embedding_required_for embedding_obtained .

lemma embedding_required_members_are_subproblems:
  "embedding_required_for y x v \<Longrightarrow> embedding_subproblem v y"
  by (cases y; cases x; cases v; simp_all)

lemma embedding_subproblem_reflexive:
  "embedding_subproblem x x"
  by (cases x; simp)

lemma embedding_subproblem_transitive:
  assumes "embedding_subproblem x y" "embedding_subproblem y z"
  shows "embedding_subproblem x z"
  using assms by (cases x; cases y; cases z; simp_all)

lemma embedding_subproblem_antisymmetric:
  assumes "embedding_subproblem x y" "embedding_subproblem y x"
  shows "x = y"
  using assms by (cases x; cases y; simp_all)

lemma embedding_subproblem_total:
  "embedding_subproblem x y \<or> embedding_subproblem y x"
  by (cases x; cases y; simp_all)


lemma embedding_left_problem_space:
  "embedding_model.problem_space E_A S_A = {E_A, E_C}"
  by (rule set_eqI; case_tac x; simp_all add: embedding_model.problem_space_def)

lemma embedding_right_problem_space:
  "embedding_model.problem_space E_B S_B = {E_A, E_B}"
  by (rule set_eqI; case_tac x; simp_all add: embedding_model.problem_space_def)

lemma embedding_left_solution_space:
  "embedding_model.direct_solution_space E_A S_A = {S_A, S_C}"
proof -
  have SA: "S_A \<in> embedding_model.direct_solution_space E_A S_A"
  proof -
    show ?thesis
      unfolding embedding_model.direct_solution_space_def
      by (simp only: mem_Collect_eq; rule exI[where x=E_A]; simp)
  qed
  have SC: "S_C \<in> embedding_model.direct_solution_space E_A S_A"
  proof -
    show ?thesis
      unfolding embedding_model.direct_solution_space_def
      by (simp only: mem_Collect_eq; rule exI[where x=E_C]; simp)
  qed
  have sub: "embedding_model.direct_solution_space E_A S_A \<subseteq> {S_A, S_C}"
  proof
    fix t
    assume t_mem: "t \<in> embedding_model.direct_solution_space E_A S_A"
    then obtain v where req: "embedding_required_for E_A S_A v"
      and sol: "embedding_solves t v"
      unfolding embedding_model.direct_solution_space_def by blast
    show "t \<in> {S_A, S_C}"
      using req sol by (cases t; cases v; simp add: embedding_required_for.simps embedding_solves.simps)
  qed
  have sup: "{S_A, S_C} \<subseteq> embedding_model.direct_solution_space E_A S_A"
    using SA SC by auto
  show ?thesis using sub sup by blast
qed

lemma embedding_right_solution_space:
  "embedding_model.direct_solution_space E_B S_B = {S_A, S_B}"
proof -
  have SA: "S_A \<in> embedding_model.direct_solution_space E_B S_B"
  proof -
    show ?thesis
      unfolding embedding_model.direct_solution_space_def
      by (simp only: mem_Collect_eq; rule exI[where x=E_A]; simp)
  qed
  have SB: "S_B \<in> embedding_model.direct_solution_space E_B S_B"
  proof -
    show ?thesis
      unfolding embedding_model.direct_solution_space_def
      by (simp only: mem_Collect_eq; rule exI[where x=E_B]; simp)
  qed
  have sub: "embedding_model.direct_solution_space E_B S_B \<subseteq> {S_A, S_B}"
  proof
    fix t
    assume t_mem: "t \<in> embedding_model.direct_solution_space E_B S_B"
    then obtain v where req: "embedding_required_for E_B S_B v"
      and sol: "embedding_solves t v"
      unfolding embedding_model.direct_solution_space_def by blast
    show "t \<in> {S_A, S_B}"
      using req sol by (cases t; cases v; simp add: embedding_required_for.simps embedding_solves.simps)
  qed
  have sup: "{S_A, S_B} \<subseteq> embedding_model.direct_solution_space E_B S_B"
    using SA SB by auto
  show ?thesis using sub sup by blast
qed

lemma proposition_1_2_source_hypotheses_hold:
  "S_A \<in> embedding_model.direct_solution_space E_B S_B \<and>
   E_A \<in> embedding_model.problem_space E_B S_B \<and>
   embedding_solves S_A E_A"
  by (simp add: embedding_right_solution_space
      embedding_right_problem_space embedding_model.direct_solution_space_def
      embedding_model.problem_space_def embedding_solves.simps
      embedding_required_for.simps)

lemma proposition_1_2_problem_space_inclusion_fails:
  "\<not> (embedding_model.problem_space E_A S_A
       \<subseteq> embedding_model.problem_space E_B S_B)"
  using embedding_left_problem_space embedding_right_problem_space by auto

lemma proposition_1_2_solution_space_inclusion_fails:
  "\<not> (embedding_model.direct_solution_space E_A S_A
       \<subseteq> embedding_model.direct_solution_space E_B S_B)"
  using embedding_left_solution_space embedding_right_solution_space by auto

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

lemma inclusion_does_not_imply_proper_inclusion:
  "{0::nat} \<subseteq> {0} \<and> \<not> ({0::nat} \<noteq> {0})"
  by simp

section \<open>Proposition 1.3: required does not imply solvable\<close>

datatype p13_problem = P13_V | P13_Y
datatype p13_solution = P13_U

fun p13_solves :: "p13_solution \<Rightarrow> p13_problem \<Rightarrow> bool" where
  "p13_solves P13_U P13_V = True"
| "p13_solves _ _ = False"

fun p13_required ::
  "p13_problem \<Rightarrow> p13_solution \<Rightarrow> p13_problem \<Rightarrow> bool" where
  "p13_required P13_V P13_U P13_Y = True"
| "p13_required _ _ _ = False"

lemma proposition_1_3_hypotheses_hold_but_conclusion_fails:
  "p13_solves P13_U P13_V \<and>
   p13_required P13_V P13_U P13_Y \<and>
   \<not> (\<exists>x. p13_solves x P13_Y)"
  by (auto simp: p13_solves.simps p13_required.simps)

section \<open>A positive strictly decreasing entropy sequence exists\<close>

definition growing_solution_space :: "nat \<Rightarrow> nat set" where
  "growing_solution_space n = {..<Suc n}"

lemma growing_solution_space_card:
  "card (growing_solution_space n) = Suc n"
  by (simp add: growing_solution_space_def)

definition growing_entropy :: "nat \<Rightarrow> real" where
  "growing_entropy n =
    1 / real (card (growing_solution_space n))"

lemma growing_entropy_closed_form:
  "growing_entropy n = 1 / real (Suc n)"
  by (simp add: growing_entropy_def growing_solution_space_card)

lemma growing_entropy_positive:
  "0 < growing_entropy n"
  unfolding growing_entropy_closed_form
  by (rule divide_pos_pos; simp)

lemma growing_entropy_strictly_decreasing:
  "growing_entropy (Suc n) < growing_entropy n"
proof -
  let ?a = "real (Suc n)"
  let ?b = "real (Suc (Suc n))"
  have a_pos: "0 < ?a" by simp
  have b_pos: "0 < ?b" by simp
  have ab_less: "?a < ?b" by simp
  have diff_pos: "0 < ?b - ?a" using ab_less by simp
  have product_pos: "0 < ?a * ?b"
    by (rule mult_pos; simp add: a_pos b_pos)
  have inverse_difference:
    "1 / ?a - 1 / ?b = (?b - ?a) / (?a * ?b)"
    using a_pos b_pos by (field_simp; ring)
  have difference_positive: "0 < 1 / ?a - 1 / ?b"
    using inverse_difference
      divide_pos_pos[OF diff_pos product_pos] by simp
  have reciprocal_order: "1 / ?b < 1 / ?a"
    using difference_positive by (simp add: less_iff_diff_less_0)
  show ?thesis
    using reciprocal_order
    by (simp add: growing_entropy_closed_form)
qed

end
