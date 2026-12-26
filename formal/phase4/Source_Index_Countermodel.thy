theory Source_Index_Countermodel
  imports NP_Bridge Induced_Spaces
begin

text \<open>
P4-06 is settled negatively as an inference from the source framework.
The source leaves its induced solution-space operator abstract. Even after
adding every assumption in source_polynomial_verifier_bridge, the induced
solution space can be infinite while the verifier has a constant-size
accepted witness and constant runtime.

This is a countermodel to deriving any finite, hence any polynomial,
cardinality bound from the Phase 4 bridge assumptions alone. It does not say
that every possible operational interpretation of the source space is
infinite; such an interpretation would need additional source semantics.
\<close>

datatype phase4_countermodel_problem = P4_Only_Problem

definition p4_cm_solves ::
  "certificate \<Rightarrow> phase4_countermodel_problem \<Rightarrow> bool"
where
  "p4_cm_solves x y = True"

definition p4_cm_encode_problem ::
  "phase4_countermodel_problem \<Rightarrow> input_instance"
where
  "p4_cm_encode_problem y = []"

definition p4_cm_encode_solution ::
  "certificate \<Rightarrow> certificate"
where
  "p4_cm_encode_solution x = x"

definition p4_cm_verifies :: verifier_relation where
  "p4_cm_verifies x w = True"

definition p4_cm_language :: decision_language where
  "p4_cm_language = UNIV"

definition p4_cm_verifier_runtime ::
  "input_instance \<Rightarrow> certificate \<Rightarrow> nat"
where
  "p4_cm_verifier_runtime x w = 1"

definition p4_cm_source_cost ::
  "phase4_countermodel_problem \<Rightarrow> certificate \<Rightarrow> real"
where
  "p4_cm_source_cost y x = 1"

interpretation phase4_countermodel:
  source_polynomial_verifier_bridge
    p4_cm_solves
    p4_cm_encode_problem
    p4_cm_encode_solution
    p4_cm_verifies
    p4_cm_language
    p4_cm_verifier_runtime
    p4_cm_source_cost
    1 0 1 0
proof
  show "\<And>y. p4_cm_encode_problem y \<in> p4_cm_language
      \<longleftrightarrow> (\<exists>x. p4_cm_solves x y)"
    by (simp add: p4_cm_encode_problem_def p4_cm_language_def
        p4_cm_solves_def)
next
  show "\<And>y w. p4_cm_verifies (p4_cm_encode_problem y) w
      \<Longrightarrow> (\<exists>x. p4_cm_solves x y \<and> p4_cm_encode_solution x = w)"
    by (auto simp: p4_cm_verifies_def p4_cm_solves_def
        p4_cm_encode_solution_def)
next
  show "\<And>y. (\<exists>x. p4_cm_solves x y)
      \<Longrightarrow> (\<exists>x. p4_cm_solves x y
        \<and> p4_cm_verifies (p4_cm_encode_problem y) (p4_cm_encode_solution x)
        \<and> length (p4_cm_encode_solution x)
          \<le> polynomial_bound_nat 1 0 (length (p4_cm_encode_problem y)))"
    by (rule exI[of _ "[]"])
      (simp add: p4_cm_solves_def p4_cm_verifies_def
        p4_cm_encode_problem_def p4_cm_encode_solution_def
        polynomial_bound_nat_def)
next
  show "\<And>y w. length w
      \<le> polynomial_bound_nat 1 0 (length (p4_cm_encode_problem y))
      \<Longrightarrow> p4_cm_verifier_runtime (p4_cm_encode_problem y) w
        \<le> polynomial_bound_nat 1 0 (length (p4_cm_encode_problem y))"
    by (simp add: p4_cm_verifier_runtime_def p4_cm_encode_problem_def
        polynomial_bound_nat_def)
next
  show "\<And>x y. p4_cm_solves x y
      \<Longrightarrow> p4_cm_source_cost y x
        = real (p4_cm_verifier_runtime (p4_cm_encode_problem y)
          (p4_cm_encode_solution x))"
    by (simp add: p4_cm_source_cost_def p4_cm_verifier_runtime_def)
qed

definition p4_cm_obtained ::
  "phase4_countermodel_problem \<Rightarrow> certificate
    \<Rightarrow> phase4_countermodel_problem \<Rightarrow> bool"
where
  "p4_cm_obtained y x v = True"

definition p4_cm_induced_solution_space ::
  "phase4_countermodel_problem \<Rightarrow> certificate \<Rightarrow> certificate set"
where
  "p4_cm_induced_solution_space y x =
    obtained_solution_space p4_cm_obtained p4_cm_solves y x"

lemma p4_cm_induced_solution_space_is_univ:
  "p4_cm_induced_solution_space P4_Only_Problem [] = UNIV"
  by (auto simp: p4_cm_induced_solution_space_def
      obtained_solution_space_def p4_cm_obtained_def p4_cm_solves_def)

lemma infinite_certificate_universe:
  "infinite (UNIV :: certificate set)"
proof
  assume finite_certificates: "finite (UNIV :: certificate set)"
  have finite_lengths: "finite (length ` (UNIV :: certificate set))"
    by (rule finite_imageI[OF finite_certificates])
  have surjective_length: "surj (length :: certificate => nat)"
  proof (unfold surj_def, intro allI)
    fix n :: nat
    have replicated_length:
      "length (replicate n (CHR ''0'') :: certificate) = n"
      by simp
    show "EX s::certificate. length s = n"
    proof (rule exI[where x = "replicate n (CHR ''0'')"])
      show "length (replicate n (CHR ''0'')) = n"
        using replicated_length by simp
    qed
  qed
  have lengths_are_all_naturals:
    "length ` (UNIV :: certificate set) = (UNIV :: nat set)"
    using surjective_length unfolding surj_def by auto
  have "finite (UNIV :: nat set)"
    using finite_lengths lengths_are_all_naturals by simp
  then show False by simp
qed

theorem p4_06_source_induced_space_can_be_infinite:
  "\<not> finite (p4_cm_induced_solution_space P4_Only_Problem [])"
proof -
  have "p4_cm_induced_solution_space P4_Only_Problem [] = UNIV"
    by (rule p4_cm_induced_solution_space_is_univ)
  moreover have "infinite (UNIV :: certificate set)"
    by (rule infinite_certificate_universe)
  ultimately show ?thesis
    by simp
qed

text \<open>
The countermodel satisfies the source-to-certificate representation, the
existential bounded-witness premise, the verifier-runtime premise, and the
source-cost/step-count premise. Its one chosen witness is the empty string,
and both declared cost bounds are constant 1. Nevertheless, the source
induced solution space is UNIV over all finite strings. Thus P4-06 cannot be
repaired by strengthening only the verifier's polynomial bound: a separate
restriction on the source's obtained-problem relation or induced-space
operator is necessary.
\<close>

end
