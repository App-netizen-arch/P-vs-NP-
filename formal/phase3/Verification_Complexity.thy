theory Verification_Complexity
  imports Resolution_Complexity
begin

text \\<open>
Resolution and verification are represented by distinct cost functions.
The source's equality Cr(T,U) = Cv(T,U) is pointwise for a fixed pair. It
does not identify the algorithms, their encodings, or their behavior on
alternative solutions.
\\<close>

definition pair_costs_in_equilibrium :: "real ⇒ real ⇒ bool" where
  "pair_costs_in_equilibrium cr cv ⟷ cr = cv"

definition profiles_in_equilibrium :: "runtime_profile ⇒ runtime_profile ⇒ bool" where
  "profiles_in_equilibrium cr cv ⟷ (∀n. cr n = cv n)"

lemma profile_equilibrium_implies_each_size_equilibrium:
  assumes "profiles_in_equilibrium cr cv"
  shows "cr n = cv n"
  using assms by (simp add: profiles_in_equilibrium_def)

lemma pair_equilibrium_is_not_profile_equilibrium:
  "pair_costs_in_equilibrium 3 3 ∧
   ¬ profiles_in_equilibrium (λn. 3) (λn. 3 + real n)"
  by (simp add: pair_costs_in_equilibrium_def profiles_in_equilibrium_def)

text \\<open>
A scalar equality at one abstract pair is therefore weaker than equality of
runtime profiles for every input length. No asymptotic conclusion follows
from pair equilibrium alone.
\\<close>

end
