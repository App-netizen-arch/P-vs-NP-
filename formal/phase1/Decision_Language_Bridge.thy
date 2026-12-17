theory Decision_Language_Bridge
  imports Decision_Language_Model Problem_Model
begin

(*
  Conditional bridge from the paper's abstract problem/solution types to a
  conventional encoded decision language.

  Every assumption below is additional representation data. The target paper
  does not define these encoders, a language, or a verifier.
*)

locale source_decision_bridge =
  fixes solves :: "'solution => 'problem => bool"
    and encode_problem :: "'problem => input_instance"
    and encode_solution :: "'solution => certificate"
    and verifies :: verifier_relation
    and language :: decision_language
  assumes solves_iff_encoded_verifier:
      "solves x y \\<longleftrightarrow> verifies (encode_problem y) (encode_solution x)"
    and verifier_witness_has_source_solution:
      "verifies (encode_problem y) w
       --> (EX x. solves x y & encode_solution x = w)"
    and language_is_source_solvability:
      "encode_problem y : language \\<longleftrightarrow> (EX x. solves x y)"
begin

lemma source_solution_iff_verifier_certificate:
  "(EX x. solves x y) \\<longleftrightarrow> (EX w. verifies (encode_problem y) w)"
  using solves_iff_encoded_verifier verifier_witness_has_source_solution
  by blast

lemma language_membership_iff_verifier_certificate:
  "encode_problem y : language
   \\<longleftrightarrow> (EX w. verifies (encode_problem y) w)"
  using language_is_source_solvability
    source_solution_iff_verifier_certificate
  by blast

end

end
