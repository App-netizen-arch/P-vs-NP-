theory Foundational_Results
  imports Induced_Spaces Complex_Main
begin

section \<open>Abstract source-space audit\<close>

text \<open>
The Phase 1 model deliberately keeps P_Y(X) and S_Y(X) as abstract set-valued
operators. The source describes their members in natural language, but does
not give a unique operational membership predicate. This theory therefore
does not define either space from a new required/obtained relation.
\<close>

locale induced_space_audit =
  fixes solves :: "'solution \<Rightarrow> 'problem \<Rightarrow> bool"
    and subproblem :: "'problem \<Rightarrow> 'problem \<Rightarrow> bool"
    and problem_space :: "'problem \<Rightarrow> 'solution \<Rightarrow> 'problem set"
    and solution_space :: "'problem \<Rightarrow> 'solution \<Rightarrow> 'solution set"
  assumes problem_space_members_are_subproblems:
    "\<And>v y x. v \<in> problem_space y x \<Longrightarrow> subproblem v y"
begin

definition theorem_1_6_property :: bool where
  "theorem_1_6_property \<longleftrightarrow>
    (\<forall>y x. solves x y \<longrightarrow> y \<in> problem_space y x)"

definition global_nonmembership_assumption :: bool where
  "global_nonmembership_assumption \<longleftrightarrow>
    (\<forall>y x. solves x y \<longrightarrow> y \<notin> problem_space y x)"

definition solved_problem_coverage :: bool where
  "solved_problem_coverage \<longleftrightarrow>
    (\<forall>y. (\<exists>x. solves x y) \<longrightarrow>
      (\<exists>v u. solves u v \<and> y \<in> problem_space v u))"

definition problem_to_solution_space_bridge :: bool where
  "problem_to_solution_space_bridge \<longleftrightarrow>
    (\<forall>v u y x.
      y \<in> problem_space v u \<and> solves x y
      \<longrightarrow> x \<in> solution_space v u)"

definition problem_space_composition :: bool where
  "problem_space_composition \<longleftrightarrow>
    (\<forall>v u y x z.
      y \<in> problem_space v u \<and> solves x y \<and> z \<in> problem_space y x
      \<longrightarrow> z \<in> problem_space v u)"

definition solution_space_composition :: bool where
  "solution_space_composition \<longleftrightarrow>
    (\<forall>v u y x z.
      x \<in> solution_space v u \<and> solves x y \<and>
      z \<in> solution_space y x
      \<longrightarrow> z \<in> solution_space v u)"

definition every_problem_space_member_is_solvable :: bool where
  "every_problem_space_member_is_solvable \<longleftrightarrow>
    (\<forall>v u y. solves u v \<and> y \<in> problem_space v u
      \<longrightarrow> (\<exists>x. solves x y))"

lemma theorem_1_6_negation_is_existential:
  "\<not> theorem_1_6_property \<longleftrightarrow>
    (\<exists>y x. solves x y \<and> y \<notin> problem_space y x)"
  unfolding theorem_1_6_property_def by blast

lemma problem_space_inclusion_under_composition:
  assumes composition: "problem_space_composition"
    and outer_requires_middle: "y \<in> problem_space v u"
    and supplied_solves_middle: "solves x y"
  shows "problem_space y x \<subseteq> problem_space v u"
proof
  fix z
  assume z_member: "z \<in> problem_space y x"
  show "z \<in> problem_space v u"
    using composition outer_requires_middle supplied_solves_middle z_member
    unfolding problem_space_composition_def by blast
qed

lemma solution_space_inclusion_under_bridge_and_composition:
  assumes bridge: "problem_to_solution_space_bridge"
    and composition: "solution_space_composition"
    and outer_member: "y \<in> problem_space v u"
    and supplied_solves_middle: "solves x y"
  shows "solution_space y x \<subseteq> solution_space v u"
proof
  fix z
  assume z_member: "z \<in> solution_space y x"
  have x_member: "x \<in> solution_space v u"
    using bridge outer_member supplied_solves_middle
    unfolding problem_to_solution_space_bridge_def by blast
  show "z \<in> solution_space v u"
    using composition x_member supplied_solves_middle z_member
    unfolding solution_space_composition_def by blast
qed

lemma proposition_1_3_under_explicit_solvability_condition:
  assumes solvable: "every_problem_space_member_is_solvable"
    and outer_pair: "solves u v"
    and required: "y \<in> problem_space v u"
  shows "\<exists>x. solves x y"
  using solvable outer_pair required
  unfolding every_problem_space_member_is_solvable_def by blast

end

text \<open>
Proposition 1.1 on printed p. 1 states the self-membership property
Solves(X,Y) \<Longrightarrow> X \<in> S_Y(X). The Phase 1 abstract interface does not
hard-code this property, so it is added here as a separate strengthened locale.
This tests later countermodels against the earlier source proposition without
changing the minimal base semantics.
\<close>

locale induced_space_audit_with_proposition_1_1 =
  induced_space_audit solves subproblem problem_space solution_space
  for solves :: "'solution \<Rightarrow> 'problem \<Rightarrow> bool"
    and subproblem :: "'problem \<Rightarrow> 'problem \<Rightarrow> bool"
    and problem_space :: "'problem \<Rightarrow> 'solution \<Rightarrow> 'problem set"
    and solution_space :: "'problem \<Rightarrow> 'solution \<Rightarrow> 'solution set"
  +
  assumes proposition_1_1:
    "\<forall>y x. solves x y \<longrightarrow> x \<in> solution_space y x"
begin
end

section \<open>Theorem 1.6: abstract finite counterinterpretation\<close>

datatype phase2_problem = P_A | P_B
datatype phase2_solution = X_A | X_B

fun phase2_solves :: "phase2_solution \<Rightarrow> phase2_problem \<Rightarrow> bool" where
  "phase2_solves X_A P_A = True"
| "phase2_solves X_B P_B = True"
| "phase2_solves _ _ = False"

fun phase2_subproblem :: "phase2_problem \<Rightarrow> phase2_problem \<Rightarrow> bool" where
  "phase2_subproblem P_A P_A = True"
| "phase2_subproblem P_A P_B = True"
| "phase2_subproblem P_B P_B = True"
| "phase2_subproblem _ _ = False"

fun phase2_problem_space ::
  "phase2_problem \<Rightarrow> phase2_solution \<Rightarrow> phase2_problem set" where
  "phase2_problem_space P_A X_A = {}"
| "phase2_problem_space P_B X_B = {P_A, P_B}"
| "phase2_problem_space _ _ = {}"

definition phase2_solution_space ::
  "phase2_problem \<Rightarrow> phase2_solution \<Rightarrow> phase2_solution set" where
  "phase2_solution_space y x = {}"

interpretation phase2_model:
  induced_space_audit phase2_solves phase2_subproblem
    phase2_problem_space phase2_solution_space
proof
  fix v y x
  assume member: "v \<in> phase2_problem_space y x"
  show "phase2_subproblem v y"
    using member
    by (cases y; cases x; cases v;
        simp add: phase2_problem_space.simps phase2_subproblem.simps)
qed

definition phase2_solution_space_with_proposition_1_1 ::
  "phase2_problem \<Rightarrow> phase2_solution \<Rightarrow> phase2_solution set" where
  "phase2_solution_space_with_proposition_1_1 y x =
    (if phase2_solves x y then {x} else {})"

interpretation phase2_p11_model:
  induced_space_audit_with_proposition_1_1 phase2_solves phase2_subproblem
    phase2_problem_space phase2_solution_space_with_proposition_1_1
  by (unfold_locales, auto simp: phase2_problem_space.simps
      phase2_subproblem.simps phase2_solution_space_with_proposition_1_1_def)

lemma phase2_p11_proposition_1_1_holds:
  "\<forall>y x. phase2_solves x y \<longrightarrow>
    x \<in> phase2_solution_space_with_proposition_1_1 y x"
  by (auto simp: phase2_solution_space_with_proposition_1_1_def)

lemma phase2_p11_theorem_1_6_is_still_false:
  "\<not> phase2_p11_model.theorem_1_6_property"
proof -
  have solve_A: "phase2_solves X_A P_A" by simp
  have absent_A: "P_A \<notin> phase2_problem_space P_A X_A" by simp
  show ?thesis
    unfolding phase2_p11_model.theorem_1_6_property_def
    using solve_A absent_A by blast
qed

lemma phase2_p11_bridge_still_fails:
  "\<not> phase2_p11_model.problem_to_solution_space_bridge"
proof -
  have member_A: "P_A \<in> phase2_problem_space P_B X_B" by simp
  have solve_A: "phase2_solves X_A P_A" by simp
  have absent_XA:
    "X_A \<notin> phase2_solution_space_with_proposition_1_1 P_B X_B"
    by (simp add: phase2_solution_space_with_proposition_1_1_def)
  show ?thesis
    unfolding phase2_p11_model.problem_to_solution_space_bridge_def
    using member_A solve_A absent_XA by blast
qed

lemma phase2_theorem_1_6_is_false:
  "\<not> phase2_model.theorem_1_6_property"
proof -
  have solve_A: "phase2_solves X_A P_A" by simp
  have absent_A: "P_A \<notin> phase2_problem_space P_A X_A" by simp
  show ?thesis
    unfolding phase2_model.theorem_1_6_property_def
    using solve_A absent_A by blast
qed

lemma phase2_global_nonmembership_is_false:
  "\<not> phase2_model.global_nonmembership_assumption"
proof -
  have solve_B: "phase2_solves X_B P_B" by simp
  have member_B: "P_B \<in> phase2_problem_space P_B X_B" by simp
  show ?thesis
    unfolding phase2_model.global_nonmembership_assumption_def
    using solve_B member_B by blast
qed

lemma phase2_coverage_holds:
  "phase2_model.solved_problem_coverage"
  unfolding phase2_model.solved_problem_coverage_def
proof (intro allI impI)
  fix y
  assume solved: "\<exists>x. phase2_solves x y"
  show "\<exists>v u. phase2_solves u v \<and> y \<in> phase2_problem_space v u"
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

definition empty_problem_space ::
  "phase2_problem \<Rightarrow> phase2_solution \<Rightarrow> phase2_problem set" where
  "empty_problem_space y x = {}"

interpretation uncovered_model:
  induced_space_audit phase2_solves phase2_subproblem
    empty_problem_space phase2_solution_space
proof
  fix v y x
  assume "v \<in> empty_problem_space y x"
  then show "phase2_subproblem v y"
    by (simp add: empty_problem_space_def)
qed

lemma solved_problem_coverage_is_not_automatic:
  "\<not> uncovered_model.solved_problem_coverage"
proof -
  have solved_A: "\<exists>x. phase2_solves x P_A"
    by (rule exI[where x=X_A]; simp)
  have no_cover:
    "\<not> (\<exists>v u. phase2_solves u v \<and> P_A \<in> empty_problem_space v u)"
    by (simp add: empty_problem_space_def)
  show ?thesis
    unfolding uncovered_model.solved_problem_coverage_def
    using solved_A no_cover by blast
qed

lemma problem_to_solution_space_bridge_is_not_automatic:
  "\<not> phase2_model.problem_to_solution_space_bridge"
proof -
  have member_A: "P_A \<in> phase2_problem_space P_B X_B" by simp
  have solve_A: "phase2_solves X_A P_A" by simp
  have absent_XA: "X_A \<notin> phase2_solution_space P_B X_B"
    by (simp add: phase2_solution_space_def)
  show ?thesis
    unfolding phase2_model.problem_to_solution_space_bridge_def
    using member_A solve_A absent_XA by blast
qed

section \<open>Proposition 1.2: abstract spaces and non-inclusion\<close>

datatype embedding_problem = E_A | E_B | E_C
datatype embedding_solution = S_A | S_B | S_C

fun embedding_solves ::
  "embedding_solution \<Rightarrow> embedding_problem \<Rightarrow> bool" where
  "embedding_solves S_A E_A = True"
| "embedding_solves S_B E_B = True"
| "embedding_solves S_C E_C = True"
| "embedding_solves _ _ = False"

fun embedding_subproblem ::
  "embedding_problem \<Rightarrow> embedding_problem \<Rightarrow> bool" where
  "embedding_subproblem E_A E_A = True"
| "embedding_subproblem E_C E_A = True"
| "embedding_subproblem E_A E_B = True"
| "embedding_subproblem E_B E_B = True"
| "embedding_subproblem E_C E_B = True"
| "embedding_subproblem E_C E_C = True"
| "embedding_subproblem _ _ = False"

fun embedding_problem_space ::
  "embedding_problem \<Rightarrow> embedding_solution \<Rightarrow> embedding_problem set" where
  "embedding_problem_space E_A S_A = {E_A, E_C}"
| "embedding_problem_space E_B S_B = {E_A, E_B}"
| "embedding_problem_space E_C S_C = {E_C}"
| "embedding_problem_space _ _ = {}"

fun embedding_solution_space ::
  "embedding_problem \<Rightarrow> embedding_solution \<Rightarrow> embedding_solution set" where
  "embedding_solution_space E_A S_A = {S_A, S_C}"
| "embedding_solution_space E_B S_B = {S_A, S_B}"
| "embedding_solution_space E_C S_C = {S_C}"
| "embedding_solution_space _ _ = {}"

interpretation embedding_model:
  induced_space_audit embedding_solves embedding_subproblem
    embedding_problem_space embedding_solution_space
proof
  fix v y x
  assume member: "v \<in> embedding_problem_space y x"
  show "embedding_subproblem v y"
    using member
    by (cases y; cases x; cases v;
        simp add: embedding_problem_space.simps embedding_subproblem.simps)
qed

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
  "embedding_problem_space E_A S_A = {E_A, E_C}"
  by (simp add: embedding_problem_space.simps)

lemma embedding_right_problem_space:
  "embedding_problem_space E_B S_B = {E_A, E_B}"
  by (simp add: embedding_problem_space.simps)

lemma embedding_left_solution_space:
  "embedding_solution_space E_A S_A = {S_A, S_C}"
  by (simp add: embedding_solution_space.simps)

lemma embedding_right_solution_space:
  "embedding_solution_space E_B S_B = {S_A, S_B}"
  by (simp add: embedding_solution_space.simps)

lemma proposition_1_2_source_hypotheses_hold:
  "S_A \<in> embedding_solution_space E_B S_B \<and>
   E_A \<in> embedding_problem_space E_B S_B \<and>
   embedding_solves S_A E_A"
  by (simp add: embedding_right_solution_space embedding_right_problem_space)

lemma proposition_1_2_countermodel_satisfies_proposition_1_1:
  "\<forall>y x. embedding_solves x y \<longrightarrow>
    x \<in> embedding_solution_space y x"
proof (intro allI impI)
  fix y x
  assume solves: "embedding_solves x y"
  show "x \<in> embedding_solution_space y x"
    using solves
    by (cases y; cases x;
        simp add: embedding_solution_space.simps embedding_solves.simps)
qed

lemma proposition_1_2_problem_space_inclusion_fails:
  "\<not> (embedding_problem_space E_A S_A
       \<subseteq> embedding_problem_space E_B S_B)"
  using embedding_left_problem_space embedding_right_problem_space by auto

lemma proposition_1_2_solution_space_inclusion_fails:
  "\<not> (embedding_solution_space E_A S_A
       \<subseteq> embedding_solution_space E_B S_B)"
  using embedding_left_solution_space embedding_right_solution_space by auto

lemma embedding_problem_space_composition_fails:
  "\<not> embedding_model.problem_space_composition"
proof -
  have outer: "E_A \<in> embedding_problem_space E_B S_B" by simp
  have middle: "embedding_solves S_A E_A" by simp
  have inner: "E_C \<in> embedding_problem_space E_A S_A" by simp
  have missing: "E_C \<notin> embedding_problem_space E_B S_B" by simp
  show ?thesis
    unfolding embedding_model.problem_space_composition_def
    using outer middle inner missing by blast
qed

lemma embedding_solution_space_composition_fails:
  "\<not> embedding_model.solution_space_composition"
proof -
  have outer: "S_A \<in> embedding_solution_space E_B S_B" by simp
  have middle: "embedding_solves S_A E_A" by simp
  have inner: "S_C \<in> embedding_solution_space E_A S_A" by simp
  have missing: "S_C \<notin> embedding_solution_space E_B S_B" by simp
  show ?thesis
    unfolding embedding_model.solution_space_composition_def
    using outer middle inner missing by blast
qed

lemma inclusion_does_not_imply_proper_inclusion:
  "{0::nat} \<subseteq> {0} \<and> \<not> ({0::nat} \<noteq> {0})"
  by simp

section \<open>Proposition 1.3: required problem need not be solvable\<close>

datatype p13_problem = P13_V | P13_Y
datatype p13_solution = P13_U

fun p13_solves :: "p13_solution \<Rightarrow> p13_problem \<Rightarrow> bool" where
  "p13_solves P13_U P13_V = True"
| "p13_solves _ _ = False"

fun p13_subproblem :: "p13_problem \<Rightarrow> p13_problem \<Rightarrow> bool" where
  "p13_subproblem P13_V P13_V = True"
| "p13_subproblem P13_Y P13_V = True"
| "p13_subproblem P13_Y P13_Y = True"
| "p13_subproblem _ _ = False"

fun p13_problem_space ::
  "p13_problem \<Rightarrow> p13_solution \<Rightarrow> p13_problem set" where
  "p13_problem_space P13_V P13_U = {P13_Y}"
| "p13_problem_space _ _ = {}"

definition p13_solution_space ::
  "p13_problem \<Rightarrow> p13_solution \<Rightarrow> p13_solution set" where
  "p13_solution_space y x = {}"

interpretation p13_model:
  induced_space_audit p13_solves p13_subproblem
    p13_problem_space p13_solution_space
proof
  fix v y x
  assume member: "v \<in> p13_problem_space y x"
  show "p13_subproblem v y"
    using member by (cases y; cases x; cases v; simp add: p13_problem_space.simps p13_subproblem.simps)
qed

definition p13_solution_space_with_proposition_1_1 ::
  "p13_problem \<Rightarrow> p13_solution \<Rightarrow> p13_solution set" where
  "p13_solution_space_with_proposition_1_1 y x =
    (if p13_solves x y then {x} else {})"

interpretation p13_p11_model:
  induced_space_audit_with_proposition_1_1 p13_solves p13_subproblem
    p13_problem_space p13_solution_space_with_proposition_1_1
  by (unfold_locales, auto simp: p13_problem_space.simps
      p13_subproblem.simps p13_solution_space_with_proposition_1_1_def)

lemma p13_p11_proposition_1_1_holds:
  "\<forall>y x. p13_solves x y \<longrightarrow>
    x \<in> p13_solution_space_with_proposition_1_1 y x"
  by (auto simp: p13_solution_space_with_proposition_1_1_def)

lemma p13_p11_outer_solution_space_is_self:
  "p13_solution_space_with_proposition_1_1 P13_V P13_U = {P13_U}"
  by (simp add: p13_solution_space_with_proposition_1_1_def)

lemma proposition_1_3_failure_persists_with_proposition_1_1:
  "\<not> p13_p11_model.every_problem_space_member_is_solvable"
proof -
  have pair_solves: "p13_solves P13_U P13_V" by simp
  have member: "P13_Y \<in> p13_problem_space P13_V P13_U" by simp
  have no_solution: "\<not> (\<exists>x. p13_solves x P13_Y)" by simp
  show ?thesis
    unfolding p13_p11_model.every_problem_space_member_is_solvable_def
    using pair_solves member no_solution by blast
qed

lemma proposition_1_3_hypotheses_hold_but_conclusion_fails:
  "p13_solves P13_U P13_V \<and>
   P13_Y \<in> p13_problem_space P13_V P13_U \<and>
   \<not> (\<exists>x. p13_solves x P13_Y)"
  by (auto simp: p13_solves.simps p13_problem_space.simps)

lemma proposition_1_3_not_automatic:
  "\<not> p13_model.every_problem_space_member_is_solvable"
proof -
  have pair_solves: "p13_solves P13_U P13_V" by simp
  have member: "P13_Y \<in> p13_problem_space P13_V P13_U" by simp
  have no_solution: "\<not> (\<exists>x. p13_solves x P13_Y)" by simp
  show ?thesis
    unfolding p13_model.every_problem_space_member_is_solvable_def
    using pair_solves member no_solution by blast
qed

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
  have a_pos: "0 < real (Suc n)" by simp
  have ab_less: "real (Suc n) < real (Suc (Suc n))" by simp
  have inverse_order:
    "inverse (real (Suc (Suc n))) < inverse (real (Suc n))"
    using less_imp_inverse_less[OF ab_less a_pos] .
  show ?thesis
    using inverse_order
    by (simp add: growing_entropy_closed_form divide_inverse)
qed

text \<open>
The finite solution-space counterexample is not merely a positive decreasing
entropy sequence. Its underlying finite sets are strictly nested, their
cardinalities strictly increase, and the reciprocal entropy converges to zero.
\<close>

lemma growing_solution_space_strictly_nested:
  "growing_solution_space n \<subset> growing_solution_space (Suc n)"
  by (auto simp: growing_solution_space_def)

lemma growing_solution_space_card_strictly_increasing:
  "card (growing_solution_space n) <
    card (growing_solution_space (Suc n))"
  by (simp add: growing_solution_space_card)

lemma growing_entropy_tends_to_zero:
  "(\<lambda>n. growing_entropy n) \<longlonglongrightarrow> (0::real)"
proof -
  have entropy_eq:
    "(\<lambda>n. growing_entropy n) = (\<lambda>n. inverse (real (Suc n)))"
    by (rule ext) (simp add: growing_entropy_closed_form divide_inverse)
  show ?thesis
    unfolding entropy_eq
    by (rule LIMSEQ_inverse_real_of_nat)
qed

end
