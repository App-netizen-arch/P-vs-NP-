theory NP_Bridge
  imports Decision_Language_Bridge Verifier_Model
begin

text \<open>
The source paper's abstract solutions are not certificates by definition.
The following locale states the additional encoding and cost assumptions
needed to connect them to a conventional verifier. In particular, the
certificate-length and runtime bounds are explicit hypotheses rather than
consequences of the abstract solves relation.
\<close>

locale source_polynomial_verifier_bridge =
  fixes solves :: "'solution \<Rightarrow> 'problem \<Rightarrow> bool"
    and encode_problem :: "'problem \<Rightarrow> input_instance"
    and encode_solution :: "'solution \<Rightarrow> certificate"
    and verifies :: verifier_relation
    and language :: decision_language
    and verifier_runtime ::
      "input_instance \<Rightarrow> certificate \<Rightarrow> nat"
    and source_verification_cost :: "'problem \<Rightarrow> 'solution \<Rightarrow> real"
    and certificate_coefficient :: nat
    and certificate_degree :: nat
    and time_coefficient :: nat
    and time_degree :: nat
  assumes solves_iff_encoded_verifier:
      "\<And>x y. solves x y \<longleftrightarrow>
        verifies (encode_problem y) (encode_solution x)"
    and verifier_witness_has_source_solution:
      "\<And>y w. verifies (encode_problem y) w \<Longrightarrow>
        (\<exists>x. solves x y \<and> encode_solution x = w)"
    and language_is_source_solvability:
      "\<And>y. encode_problem y \<in> language \<longleftrightarrow>
        (\<exists>x. solves x y)"
    and source_solution_certificate_length_bound:
      "\<And>x y. solves x y \<Longrightarrow>
        length (encode_solution x) \<le>
          polynomial_bound_nat certificate_coefficient certificate_degree
            (length (encode_problem y))"
    and source_solution_verifier_runtime_bound:
      "\<And>x y. solves x y \<Longrightarrow>
        verifier_runtime (encode_problem y) (encode_solution x) \<le>
          polynomial_bound_nat time_coefficient time_degree
            (length (encode_problem y))"
    and source_cost_matches_verifier_steps:
      "\<And>x y. solves x y \<Longrightarrow>
        source_verification_cost y x =
          real (verifier_runtime (encode_problem y) (encode_solution x))"
begin

lemma encoded_yes_instance_iff_bounded_certificate:
  "encode_problem y \<in> language \<longleftrightarrow>
    (\<exists>w. verifies (encode_problem y) w \<and>
      length w \<le>
        polynomial_bound_nat certificate_coefficient certificate_degree
          (length (encode_problem y)))"
proof
  assume "encode_problem y \<in> language"
  then obtain x where x_solves: "solves x y"
    using language_is_source_solvability by blast
  have verifies: "verifies (encode_problem y) (encode_solution x)"
    using solves_iff_encoded_verifier x_solves by blast
  have length_bound:
    "length (encode_solution x) \<le>
      polynomial_bound_nat certificate_coefficient certificate_degree
        (length (encode_problem y))"
    using source_solution_certificate_length_bound x_solves by blast
  show "\<exists>w. verifies (encode_problem y) w \<and>
      length w \<le>
        polynomial_bound_nat certificate_coefficient certificate_degree
          (length (encode_problem y))"
    using verifies length_bound by blast
next
  assume "\<exists>w. verifies (encode_problem y) w \<and>
      length w \<le>
        polynomial_bound_nat certificate_coefficient certificate_degree
          (length (encode_problem y))"
  then obtain w where accepted: "verifies (encode_problem y) w"
    by blast
  obtain x where x_solves: "solves x y"
    using verifier_witness_has_source_solution[OF accepted] by blast
  show "encode_problem y \<in> language"
    using language_is_source_solvability x_solves by blast
qed

lemma encoded_yes_instance_has_fast_bounded_certificate:
  assumes yes_instance: "encode_problem y \<in> language"
  shows "\<exists>w. verifies (encode_problem y) w
      \<and> length w \<le>
        polynomial_bound_nat certificate_coefficient certificate_degree
          (length (encode_problem y))
      \<and> verifier_runtime (encode_problem y) w \<le>
        polynomial_bound_nat time_coefficient time_degree
          (length (encode_problem y))"
proof -
  obtain x where x_solves: "solves x y"
    using yes_instance language_is_source_solvability by blast
  have verifies: "verifies (encode_problem y) (encode_solution x)"
    using solves_iff_encoded_verifier x_solves by blast
  have cert_bound:
    "length (encode_solution x) \<le>
      polynomial_bound_nat certificate_coefficient certificate_degree
        (length (encode_problem y))"
    using source_solution_certificate_length_bound x_solves by blast
  have runtime_bound:
    "verifier_runtime (encode_problem y) (encode_solution x) \<le>
      polynomial_bound_nat time_coefficient time_degree
        (length (encode_problem y))"
    using source_solution_verifier_runtime_bound x_solves by blast
  show ?thesis using verifies cert_bound runtime_bound by blast
qed

lemma accepted_encoded_certificate_has_source_solution:
  assumes accepted: "verifies (encode_problem y) w"
  shows "\<exists>x. solves x y \<and> encode_solution x = w"
  using verifier_witness_has_source_solution accepted by blast

lemma accepted_encoded_certificate_has_polynomial_runtime:
  assumes accepted: "verifies (encode_problem y) w"
  shows "verifier_runtime (encode_problem y) w \<le>
    polynomial_bound_nat time_coefficient time_degree
      (length (encode_problem y))"
proof -
  obtain x where x_solves: "solves x y" and encoded: "encode_solution x = w"
    using accepted_encoded_certificate_has_source_solution[OF accepted] by blast
  have bound:
    "verifier_runtime (encode_problem y) (encode_solution x) \<le>
      polynomial_bound_nat time_coefficient time_degree
        (length (encode_problem y))"
    using source_solution_verifier_runtime_bound x_solves by blast
  show ?thesis using bound encoded by simp
qed

lemma source_pair_verification_cost_is_polynomial:
  assumes solves: "solves x y"
  shows "source_verification_cost y x \<le>
    real (polynomial_bound_nat time_coefficient time_degree
      (length (encode_problem y)))"
proof -
  have runtime_bound:
    "verifier_runtime (encode_problem y) (encode_solution x) \<le>
      polynomial_bound_nat time_coefficient time_degree
        (length (encode_problem y))"
    using source_solution_verifier_runtime_bound solves by blast
  have real_bound:
    "real (verifier_runtime (encode_problem y) (encode_solution x)) \<le>
      real (polynomial_bound_nat time_coefficient time_degree
        (length (encode_problem y)))"
    by (rule of_nat_mono[OF runtime_bound])
  show ?thesis
    using source_cost_matches_verifier_steps[OF solves] real_bound by simp
qed

end

end
