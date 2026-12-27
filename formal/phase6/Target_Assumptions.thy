theory Target_Assumptions
  imports Map_Bounds NP_Bridge Source_Index_Countermodel
begin

text \<open>
Source locator: Agama, viXra:2412.0121 v1, Section 5.1, printed p. 12.
The source moves from an NP verifier to pairwise/aggregate cost claims,
then to finite induced indices, a surjective map, isotope bounds, and a
polynomial resolution-cost conclusion. The definitions below name the
additional bridge statements needed at each transition. They are not
silently assumed to follow from NP membership.
\<close>

definition p6_finite_index_obligation :: "'a set \<Rightarrow> bool" where
  "p6_finite_index_obligation W \<longleftrightarrow> finite W"

definition p6_aggregate_identity_obligation ::
  "('a \<Rightarrow> nat) \<Rightarrow> 'a set \<Rightarrow> nat \<Rightarrow> bool"
where
  "p6_aggregate_identity_obligation cost W parent \<longleftrightarrow>
    (\<Sum>w\<in>W. cost w) = parent"

definition p6_surjection_obligation ::
  "('a \<Rightarrow> 'b) \<Rightarrow> bool"
where
  "p6_surjection_obligation f \<longleftrightarrow> surj f"

definition p6_isotope_cost_identification ::
  "('a \<Rightarrow> real) \<Rightarrow> ('a \<Rightarrow> nat) \<Rightarrow> bool"
where
  "p6_isotope_cost_identification isotope cost \<longleftrightarrow>
    (\<forall>x. isotope x = real (cost x))"

definition p6_uniform_deterministic_decider_obligation ::
  "decision_language \<Rightarrow>
    (input_instance \<Rightarrow> bool) \<Rightarrow>
    (input_instance \<Rightarrow> nat) \<Rightarrow> nat \<Rightarrow> nat \<Rightarrow> bool"
where
  "p6_uniform_deterministic_decider_obligation L decide steps c d \<longleftrightarrow>
    (\<forall>x. decide x \<longleftrightarrow> x \<in> L)
    \<and> (\<forall>x. steps x \<le> polynomial_bound_nat c d (length x))"

text \<open>
The final deterministic-decider obligation is stated separately from
polynomial verifiability. It must be witnessed by an actual uniform
deterministic algorithm model, with correctness and a runtime bound for
every encoded input. A certificate verifier is not itself such a decider.
The boolean predicate here records the correctness and bound requirements;
the existence of an executable machine realizing them remains a separate
proof obligation.
\<close>

definition p6_has_polynomial_decider_certificate ::
  "decision_language \<Rightarrow> bool"
where
  "p6_has_polynomial_decider_certificate L \<longleftrightarrow>
    (\<exists>decide steps c d.
      p6_uniform_deterministic_decider_obligation L decide steps c d)"

lemma p6_polynomial_decider_certificate_expands:
  "p6_has_polynomial_decider_certificate L \<longleftrightarrow>
    (\<exists>decide steps c d.
      (\<forall>x. decide x \<longleftrightarrow> x \<in> L)
      \<and> (\<forall>x. steps x \<le> polynomial_bound_nat c d (length x)))"
  by (simp add: p6_has_polynomial_decider_certificate_def
      p6_uniform_deterministic_decider_obligation_def)

text \<open>
The obligations are logically independent data. In particular, Phase 4's
source-index countermodel establishes that the verifier bridge premises do
not imply finiteness of the abstract induced solution space. Phase 5 also
separates finite-cover compactness, local bounded maps, and isotope transfer.
This theory records the target proof requirements without adding them as
axioms or claiming that the source established them.
\<close>

lemma p6_target_decider_certificate_is_an_explicit_extra_predicate:
  "p6_has_polynomial_decider_certificate L
    \<longleftrightarrow> (\<exists>decide steps c d.
      p6_uniform_deterministic_decider_obligation L decide steps c d)"
  by (simp add: p6_has_polynomial_decider_certificate_def)

end
