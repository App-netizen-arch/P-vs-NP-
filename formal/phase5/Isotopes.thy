theory Isotopes
  imports Compatibility
begin

text \<open>
Source: Agama, viXra:2412.0121 v1, Definitions 4.3-4.4,
printed p. 10. An isotope is a nonnegative real-valued assignment whose
subadditivity is required when a specified merger exists. These axioms
alone do not provide vector operations, scalar multiplication, symmetry,
or definiteness.
\<close>

locale p5_isotope_space =
  fixes carrier :: "'a set"
    and merger :: "'a \<Rightarrow> 'a \<Rightarrow> 'a \<Rightarrow> bool"
    and isotope :: "'a \<Rightarrow> real"
  assumes isotope_nonnegative:
      "\<And>x. x\<in>carrier \<Longrightarrow> 0 \<le> isotope x"
    and isotope_merger_subadditive:
      "\<And>x y z. x\<in>carrier \<Longrightarrow> y\<in>carrier
        \<Longrightarrow> merger x y z \<Longrightarrow>
          isotope z \<le> isotope x + isotope y"
begin

lemma isotope_values_are_nonnegative:
  assumes "x\<in>carrier"
  shows "0 \<le> isotope x"
  using isotope_nonnegative assms by blast

lemma isotope_subadditivity_only_for_defined_mergers:
  assumes "x\<in>carrier" "y\<in>carrier" "merger x y z"
  shows "isotope z \<le> isotope x + isotope y"
  using isotope_merger_subadditive assms by blast

end

text \<open>
The literal axioms allow the identically-zero assignment on any carrier
and merger relation. Thus they do not imply definiteness. Without a
vector-space structure and scalar operation, calling the assignment a
semi-norm requires additional definitions and assumptions.
\<close>

lemma p5_zero_assignment_satisfies_isotope_axioms:
  "(\<forall>x\<in>carrier. 0 \<le> (0::real))
   \<and> (\<forall>x y z. x\<in>carrier \<longrightarrow> y\<in>carrier
       \<longrightarrow> merger x y z \<longrightarrow> 0 \<le> (0::real) + 0)"
  by simp

definition p5_positive_ratio_bound ::
  "'a set \<Rightarrow> ('a \<Rightarrow> 'b) \<Rightarrow> ('a \<Rightarrow> real)
    \<Rightarrow> ('b \<Rightarrow> real) \<Rightarrow> bool"
where
  "p5_positive_ratio_bound domain f input_iso output_iso \<longleftrightarrow>
    (\<exists>c>0. \<forall>x\<in>domain.
      0 < input_iso x \<longrightarrow> output_iso (f x) \<le> c * input_iso x)"

definition p5_zero_preserving ::
  "'a set \<Rightarrow> ('a \<Rightarrow> 'b) \<Rightarrow> ('a \<Rightarrow> real)
    \<Rightarrow> ('b \<Rightarrow> real) \<Rightarrow> bool"
where
  "p5_zero_preserving domain f input_iso output_iso \<longleftrightarrow>
    (\<forall>x\<in>domain. input_iso x = 0 \<longrightarrow> output_iso (f x) = 0)"

definition p5_global_map_weight_bound ::
  "'a set \<Rightarrow> ('a \<Rightarrow> 'b) \<Rightarrow> ('a \<Rightarrow> real)
    \<Rightarrow> ('b \<Rightarrow> real) \<Rightarrow> bool"
where
  "p5_global_map_weight_bound domain f input_iso output_iso \<longleftrightarrow>
    (\<exists>c>0. \<forall>x\<in>domain.
      output_iso (f x) \<le> c * input_iso x)"

lemma p5_ratio_bound_plus_zero_preservation:
  assumes input_nonnegative:
      "\<forall>x\<in>domain. 0 \<le> input_iso x"
    and ratio_bound:
      "p5_positive_ratio_bound domain f input_iso output_iso"
    and zero_preserving:
      "p5_zero_preserving domain f input_iso output_iso"
  shows "p5_global_map_weight_bound domain f input_iso output_iso"
proof -
  obtain c where c_pos: "0 < c"
    and c_bound: "\<forall>x\<in>domain.
      0 < input_iso x \<longrightarrow> output_iso (f x) \<le> c * input_iso x"
    using ratio_bound unfolding p5_positive_ratio_bound_def by blast
  have global:
    "\<forall>x\<in>domain. output_iso (f x) \<le> c * input_iso x"
  proof
    fix x
    assume x_in: "x\<in>domain"
    have in_nonneg: "0 \<le> input_iso x"
      using input_nonnegative x_in by blast
    show "output_iso (f x) \<le> c * input_iso x"
    proof (cases "input_iso x = 0")
      case True
      then have "output_iso (f x) = 0"
        using zero_preserving x_in
        unfolding p5_zero_preserving_def by blast
      then show ?thesis using True by simp
    next
      case False
      with in_nonneg have "0 < input_iso x" by linarith
      then show ?thesis using c_bound x_in by blast
    qed
  qed
  show ?thesis
    unfolding p5_global_map_weight_bound_def
    using c_pos global by blast
qed

lemma p5_global_bound_implies_positive_ratio_bound:
  assumes global:
      "p5_global_map_weight_bound domain f input_iso output_iso"
  shows "p5_positive_ratio_bound domain f input_iso output_iso"
  using global unfolding p5_global_map_weight_bound_def
    p5_positive_ratio_bound_def by blast

datatype p5_zero_example = P5_Zero_Point

definition p5_zero_example_input_iso :: "p5_zero_example \<Rightarrow> real" where
  "p5_zero_example_input_iso x = 0"

definition p5_zero_example_output_iso :: "p5_zero_example \<Rightarrow> real" where
  "p5_zero_example_output_iso x = 1"

theorem p5_04_ratio_definition_omits_zero_inputs:
  "p5_positive_ratio_bound UNIV id p5_zero_example_input_iso
       p5_zero_example_output_iso
   \<and> \<not> p5_zero_preserving UNIV id p5_zero_example_input_iso
       p5_zero_example_output_iso
   \<and> \<not> p5_global_map_weight_bound UNIV id p5_zero_example_input_iso
       p5_zero_example_output_iso"
  by (auto simp: p5_positive_ratio_bound_def p5_zero_preserving_def
      p5_global_map_weight_bound_def p5_zero_example_input_iso_def
      p5_zero_example_output_iso_def)

end
