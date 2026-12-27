theory Map_Bounds
  imports Isotopes
begin

text \<open>
Source: Agama, viXra:2412.0121 v1, Definition 4.5 and Proposition 4.1,
printed p. 11. Definition 4.5 bounds the ratio only when the input
isotope is nonzero. Proposition 4.1 states an inequality for all inputs.
The omitted zero-isotope inputs require a separate zero-preservation
condition.
\<close>

lemma p5_proposition_4_1_corrected_characterization:
  assumes input_nonnegative:
      "\<forall>x\<in>domain. 0 \<le> input_iso x"
    and output_nonnegative:
      "\<forall>x\<in>domain. 0 \<le> output_iso (f x)"
  shows "p5_global_map_weight_bound domain f input_iso output_iso
    \<longleftrightarrow>
    (p5_positive_ratio_bound domain f input_iso output_iso
      \<and> p5_zero_preserving domain f input_iso output_iso)"
proof
  assume global: "p5_global_map_weight_bound domain f input_iso output_iso"
  have ratio:
    "p5_positive_ratio_bound domain f input_iso output_iso"
    by (rule p5_global_bound_implies_positive_ratio_bound[OF global])
  obtain c where c_pos: "0 < c"
    and c_bound: "\<forall>x\<in>domain.
      output_iso (f x) \<le> c * input_iso x"
    using global unfolding p5_global_map_weight_bound_def by blast
  have zero:
    "p5_zero_preserving domain f input_iso output_iso"
  proof (unfold p5_zero_preserving_def, intro ballI impI)
    fix x
    assume x_in: "x\<in>domain" and x_zero: "input_iso x = 0"
    have out_nonneg: "0 \<le> output_iso (f x)"
      using output_nonnegative x_in by blast
    have out_le: "output_iso (f x) \<le> 0"
      using c_bound x_in x_zero by simp
    show "output_iso (f x) = 0"
      using out_nonneg out_le by linarith
  qed
  show "p5_positive_ratio_bound domain f input_iso output_iso
      \<and> p5_zero_preserving domain f input_iso output_iso"
    using ratio zero by blast
next
  assume rhs:
    "p5_positive_ratio_bound domain f input_iso output_iso
      \<and> p5_zero_preserving domain f input_iso output_iso"
  show "p5_global_map_weight_bound domain f input_iso output_iso"
    by (rule p5_ratio_bound_plus_zero_preservation[OF input_nonnegative
        rhs(1) rhs(2)])
qed

text \<open>
The bounded-map predicate and the isotope-ratio predicate are different.
Local finite-image conditions do not imply a finite total image, and
neither condition by itself supplies an estimate between two isotope
assignments.
\<close>

lemma p5_map_bound_does_not_imply_finite_total_image:
  "p5_bounded_map (UNIV :: nat set) {U. finite U} id
   \<and> \<not> finite (id ` (UNIV :: nat set))"
  by (rule p5_local_bounded_map_can_have_infinite_range)

end
