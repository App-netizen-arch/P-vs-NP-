theory Verifier_Model
  imports Decision_Language_Model Certificate_Bounds
begin

text \<open>
The verifier characterization is separate from the paper's abstract
problem/solution semantics. A verifier is a deterministic Boolean relation
on an encoded input and a certificate. Its runtime is a separate natural
number cost function. Completeness, soundness, certificate length, and
runtime bounds are stated independently.
\<close>

definition polynomially_verifiable_language :: "decision_language \<Rightarrow> bool" where
  "polynomially_verifiable_language L \<longleftrightarrow>
    (\<exists>V::verifier_relation.
      \<exists>runtime::input_instance \<Rightarrow> certificate \<Rightarrow> nat.
      \<exists>cert_c cert_d time_c time_d.
        (\<forall>x w. V x w \<longrightarrow> x \<in> L) \<and>
        (\<forall>x. x \<in> L \<longrightarrow>
          (\<exists>w. V x w \<and>
            length w \<le> polynomial_bound_nat cert_c cert_d (length x))) \<and>
        1 \<le> time_c \<and>
        (\<forall>x w. length w \<le>
            polynomial_bound_nat cert_c cert_d (length x)
          \<longrightarrow> runtime x w \<le>
            polynomial_bound_nat time_c time_d (length x)))"

locale polynomial_verifier_spec =
  fixes language :: decision_language
    and verifies :: verifier_relation
    and runtime :: "input_instance \<Rightarrow> certificate \<Rightarrow> nat"
    and certificate_coefficient :: nat
    and certificate_degree :: nat
    and time_coefficient :: nat
    and time_degree :: nat
  assumes verifier_sound:
      "\<And>x w. verifies x w \<Longrightarrow> x \<in> language"
    and verifier_complete:
      "\<And>x. x \<in> language \<Longrightarrow>
        (\<exists>w. verifies x w \<and>
          length w \<le>
            polynomial_bound_nat certificate_coefficient certificate_degree
              (length x))"
    and time_coefficient_positive: "1 \<le> time_coefficient"
    and verifier_runtime_polynomial:
      "\<And>x w. length w \<le>
          polynomial_bound_nat certificate_coefficient certificate_degree
            (length x)
        \<Longrightarrow> runtime x w \<le>
          polynomial_bound_nat time_coefficient time_degree (length x)"
begin

lemma language_membership_iff_bounded_certificate:
  "x \<in> language \<longleftrightarrow>
    (\<exists>w. verifies x w \<and>
      length w \<le>
        polynomial_bound_nat certificate_coefficient certificate_degree
          (length x))"
  using verifier_sound verifier_complete by blast

lemma no_certificate_for_no_instance:
  assumes "x \<notin> language"
  shows "\<not> (\<exists>w. verifies x w)"
  using assms verifier_sound by blast

lemma polynomial_verifier_establishes_verifier_characterization:
  "polynomially_verifiable_language language"
  unfolding polynomially_verifiable_language_def
  using verifier_sound verifier_complete time_coefficient_positive
    verifier_runtime_polynomial
  by blast

end

end
