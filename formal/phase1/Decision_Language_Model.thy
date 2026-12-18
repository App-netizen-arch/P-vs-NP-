theory Decision_Language_Model
  imports Main
begin

(* Standard decision-complexity objects are deliberately separate from the
   abstract problem/solution carriers used by problem_semantics. *)

datatype encoded_input = Encoded_Input string
datatype certificate = Certificate string

type_synonym decision_language = "encoded_input set"
type_synonym verifier_relation = "encoded_input \<Rightarrow> certificate \<Rightarrow> bool"

definition is_yes_instance ::
  "decision_language \<Rightarrow> encoded_input \<Rightarrow> bool"
where
  "is_yes_instance L x \<longleftrightarrow> x \<in> L"

definition verifier_accepts ::
  "verifier_relation \<Rightarrow> encoded_input \<Rightarrow> certificate \<Rightarrow> bool"
where
  "verifier_accepts V x c \<longleftrightarrow> V x c"

lemma yes_instance_iff_membership:
  "is_yes_instance L x \<longleftrightarrow> x \<in> L"
  by (simp add: is_yes_instance_def)

lemma verifier_acceptance_iff:
  "verifier_accepts V x c \<longleftrightarrow> V x c"
  by (simp add: verifier_accepts_def)

(* No polynomial-time, completeness, soundness, or NP condition is asserted
   here. Those obligations belong to the verifier bridge in Phase 4. *)

end
