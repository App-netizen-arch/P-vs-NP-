theory NP_Bridge
  imports Complex_Main Decision_Language_Bridge Verifier_Model
begin

text \<open>
The source paper's abstract solutions are not certificates by definition.
This locale states the additional encoding assumptions needed to connect them
to a conventional verifier. The existence of one bounded accepted source
witness is separated from the stronger and generally unjustified claim that
every abstract source solution is short.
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
  assumes language_is_source_solvability:
      "\<And>y. encode_problem y \<in> language \<longleftrightarrow> (\<exists>x. solves x y)"
    and accepted_certificate_has_source_solution:
      "\<And>y w. verifies (encode_problem y) w \<Longrightarrow>
        (\<exists>x. solves x y \<and> encode_solution x = w)"
    and solvable_problem_has_bounded_accepted_certificate:
      "\<And>y. (\<exists>x. solves x y) \<Longrightarrow>
        (\<exists>x. solves x y
          \<and> verifies (encode_problem y) (encode_solution x)
          \<and> length (encode_solution x) \<le>
            polynomial_bound_nat certificate_coefficient certificate_degree
              (length (encode_problem y)))"
    and verifier_runtime_polynomial:
      "\<And>y w. length w \<le>
        polynomial_bound_nat certificate_coefficient certificate_degree
          (length (encode_problem y))
        \<Longrightarrow> verifier_runtime (encode_problem y) w \<le>
          polynomial_bound_nat time_coefficient time_degree
            (length (encode_problem y))"
    and source_cost_matches_verifier_steps:
      "\<And>x y. solves x y \<Longrightarrow>
        source_verification_cost y x =
          real (verifier_runtime (encode_problem y) (encode_solution x))"
begin

lemma encoded_yes_instance_iff_bounded_certificate:
  "encode_problem y \<in> language \<longleftrightarrow>
    (\<exists>w. verifies (encode_problem y) w
      \<and> length w \<le>
        polynomial_bound_nat certificate_coefficient certificate_degree
          (length (encode_problem y)))"
proof
  assume yes_instance: "encode_problem y \<in> language"
  have solvable: "\<exists>x. solves x y"
    using yes_instance language_is_source_solvability by blast
  obtain x where x_solves: "solves x y"
      and x_accepted:
        "verifies (encode_problem y) (encode_solution x)"
      and x_bounded:
        "length (encode_solution x) \<le>
          polynomial_bound_nat certificate_coefficient certificate_degree
            (length (encode_problem y))"
    using solvable_problem_has_bounded_accepted_certificate[OF solvable]
    by blast
  show "\<exists>w. verifies (encode_problem y) w
      \<and> length w \<le>
        polynomial_bound_nat certificate_coefficient certificate_degree
          (length (encode_problem y))"
    using x_accepted x_bounded by blast
next
  assume bounded_certificate:
    "\<exists>w. verifies (encode_problem y) w
      \<and> length w \<le>
        polynomial_bound_nat certificate_coefficient certificate_degree
          (length (encode_problem y))"
  then obtain w where accepted: "verifies (encode_problem y) w"
    by blast
  obtain x where x_solves: "solves x y" and encoded: "encode_solution x = w"
    using accepted_certificate_has_source_solution[OF accepted] by blast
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
  have solvable: "\<exists>x. solves x y"
    using yes_instance language_is_source_solvability by blast
  obtain x where x_solves: "solves x y"
      and x_accepted:
        "verifies (encode_problem y) (encode_solution x)"
      and x_bounded:
        "length (encode_solution x) \<le>
          polynomial_bound_nat certificate_coefficient certificate_degree
            (length (encode_problem y))"
    using solvable_problem_has_bounded_accepted_certificate[OF solvable]
    by blast
  have runtime_bound:
    "verifier_runtime (encode_problem y) (encode_solution x) \<le>
      polynomial_bound_nat time_coefficient time_degree
        (length (encode_problem y))"
    using verifier_runtime_polynomial[OF x_bounded] .
  show ?thesis using x_accepted x_bounded runtime_bound by blast
qed

lemma accepted_encoded_certificate_has_source_solution:
  assumes accepted: "verifies (encode_problem y) w"
  shows "\<exists>x. solves x y \<and> encode_solution x = w"
  using accepted_certificate_has_source_solution accepted by blast

lemma bounded_accepted_encoded_certificate_has_polynomial_runtime:
  assumes accepted: "verifies (encode_problem y) w"
    and bounded:
      "length w \<le>
        polynomial_bound_nat certificate_coefficient certificate_degree
          (length (encode_problem y))"
  shows "verifier_runtime (encode_problem y) w \<le>
    polynomial_bound_nat time_coefficient time_degree
      (length (encode_problem y))"
  using verifier_runtime_polynomial[OF bounded] .

lemma source_pair_verification_cost_is_polynomial:
  assumes solves: "solves x y"
    and bounded:
      "length (encode_solution x) \<le>
        polynomial_bound_nat certificate_coefficient certificate_degree
          (length (encode_problem y))"
  shows "source_verification_cost y x \<le>
    real (polynomial_bound_nat time_coefficient time_degree
      (length (encode_problem y)))"
proof -
  have runtime_bound:
    "verifier_runtime (encode_problem y) (encode_solution x) \<le>
      polynomial_bound_nat time_coefficient time_degree
        (length (encode_problem y))"
    using verifier_runtime_polynomial[OF bounded] .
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
