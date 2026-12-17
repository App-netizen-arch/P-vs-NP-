theory Decision_Language_Model
  imports Main
begin

(*
  A separate conventional decision-problem vocabulary.

  An input instance is an encoded string. A decision problem is a language
  L of yes-instances. A certificate is also represented as a string, but it
  is not identified with the source paper's generic "solution" type.
  verifies is a relation, not an algorithm with a measured running time.

  Polynomial certificate length and polynomial verifier time are deliberately
  deferred; this theory is only the semantic layer.
*)

type_synonym input_instance = string
type_synonym decision_language = "input_instance set"
type_synonym certificate = string
type_synonym verifier_relation =
  "input_instance => certificate => bool"

definition yes_instance ::
  "decision_language => input_instance => bool" where
  "yes_instance L x \<longleftrightarrow> x \<in> L"

definition has_verifying_certificate ::
  "verifier_relation => input_instance => certificate set => bool" where
  "has_verifying_certificate V x W \<longleftrightarrow> (EX w : W. V x w)"

locale certificate_representation =
  fixes L :: decision_language
    and verifies :: verifier_relation
  assumes exact_representation:
    "ALL x. (x \<in> L) \<longleftrightarrow> (EX w. verifies x w)"
begin

lemma yes_instance_has_certificate:
  assumes "yes_instance L x"
  obtains w where "verifies x w"
  using assms exact_representation
  by (auto simp: yes_instance_def)

lemma no_instance_has_no_certificate:
  assumes "x \<notin> L"
  shows "\<not> (EX w. verifies x w)"
  using assms exact_representation by blast

lemma verifier_relation_represents_language:
  "x \<in> L \<longleftrightarrow> (EX w. verifies x w)"
  using exact_representation by blast

end

end
