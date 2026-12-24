theory Resolution_Complexity
  imports Complex_Main
begin

text \\<open>
Phase 3 reconstructs the source's pair-level resolution and verification
costs. The source calls them algorithmic times, but does not choose a machine,
encoding, input-size parameter, or optimization convention. Accordingly,
these are abstract non-negative real cost assignments. They are not yet
claimed to be costs of uniform Turing-machine algorithms.
\\<close>

type_synonym runtime_profile = "nat ⇒ real"

definition polynomial_time_profile :: "runtime_profile ⇒ bool" where
  "polynomial_time_profile f ⟷
    (∃c d. 0 ≤ c ∧ (∀n. 0 ≤ f n ∧ f n ≤ c * (real n + 1) ^ d))"

lemma polynomial_profile_double:
  assumes p: "polynomial_time_profile f"
  shows "polynomial_time_profile (λn. 2 * f n)"
proof -
  obtain c d where c_nonneg: "0 ≤ c"
    and bounds: "∀n. 0 ≤ f n ∧ f n ≤ c * (real n + 1) ^ d"
    using p unfolding polynomial_time_profile_def by blast
  show ?thesis
    unfolding polynomial_time_profile_def
  proof (intro exI[of _ "2 * c"] exI[of _ d] conjI allI)
    show "0 ≤ 2 * c" using c_nonneg by positivity
  next
    fix n
    have f_nonneg: "0 ≤ f n" and f_bound: "f n ≤ c * (real n + 1) ^ d"
      using bounds by blast+
    have size_nonneg: "0 ≤ real n + 1" by simp
    have power_nonneg: "0 ≤ (real n + 1) ^ d"
      using size_nonneg by positivity
    show "0 ≤ 2 * f n ∧ 2 * f n ≤ (2 * c) * (real n + 1) ^ d"
      using f_nonneg f_bound c_nonneg power_nonneg by nlinarith
  qed
qed

locale pair_time_complexity =
  fixes solves :: "'solution ⇒ 'problem ⇒ bool"
    and resolution_time :: "'problem ⇒ 'solution ⇒ real"
    and verification_time :: "'problem ⇒ 'solution ⇒ real"
  assumes resolution_cost_nonnegative:
      "solves L T ⟹ 0 ≤ resolution_time T L"
    and verification_cost_nonnegative:
      "solves L T ⟹ 0 ≤ verification_time T L"
begin

definition equilibrium_pair :: "'problem ⇒ 'solution ⇒ bool" where
  "equilibrium_pair T L ⟷ solves L T ∧ resolution_time T L = verification_time T L"

lemma equilibrium_pair_iff:
  "equilibrium_pair T L ⟷
    solves L T ∧ resolution_time T L = verification_time T L"
  by (simp add: equilibrium_pair_def)

lemma equilibrium_is_symmetric_in_costs:
  assumes "equilibrium_pair T L"
  shows "verification_time T L = resolution_time T L"
  using assms by (simp add: equilibrium_pair_def)

end

text \\<open>
Polynomial time is a property of a size-indexed family, not of a single
scalar Cr(T,L). The profile above deliberately makes the missing size
parameter explicit. Phase 4 must connect that parameter to encoded input
length and uniform algorithms.
\\<close>

end
