theory Verification_Complexity
  imports Resolution_Complexity
begin

text \<open>
Resolution and verification are represented by distinct cost functions.
The source's equality Cr(T,U) = Cv(T,U) is pointwise for a fixed pair. It
does not identify the algorithms, their encodings, or their behavior on
alternative solutions.
\<close>

definition pair_costs_in_equilibrium :: "real \<Rightarrow> real \<Rightarrow> bool" where
  "pair_costs_in_equilibrium cr cv \<longleftrightarrow> cr = cv"

definition profiles_in_equilibrium :: "runtime_profile \<Rightarrow> runtime_profile \<Rightarrow> bool" where
  "profiles_in_equilibrium cr cv \<longleftrightarrow> (\<forall>n. cr n = cv n)"

lemma profile_equilibrium_implies_each_size_equilibrium:
  assumes "profiles_in_equilibrium cr cv"
  shows "cr n = cv n"
  using assms by (simp add: profiles_in_equilibrium_def)

lemma pair_equilibrium_is_not_profile_equilibrium:
  "pair_costs_in_equilibrium 3 3 \<and>
   \<not> profiles_in_equilibrium (\<lambda>n. 3) (\<lambda>n. 3 + real n)"
  unfolding pair_costs_in_equilibrium_def profiles_in_equilibrium_def
  by (intro conjI; rule exI[of _ 1]; norm_num)

text \<open>
A scalar equality at one abstract pair is therefore weaker than equality of
runtime profiles for every input length. No asymptotic conclusion follows
from pair equilibrium alone.
\<close>

end
