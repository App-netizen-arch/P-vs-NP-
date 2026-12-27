theory Resolution_Complexity
  imports Complex_Main
begin

text \<open>
Phase 3 reconstructs the source's pair-level resolution and verification
costs. The source calls them algorithmic times, but does not choose a machine,
encoding, input-size parameter, or optimization convention. Accordingly,
these are abstract non-negative real cost assignments. They are not yet
claimed to be costs of uniform Turing-machine algorithms.
\<close>

type_synonym runtime_profile = "nat \<Rightarrow> real"

definition polynomial_time_profile :: "runtime_profile \<Rightarrow> bool" where
  "polynomial_time_profile f \<longleftrightarrow>
    (\<exists>c d. 0 \<le> c \<and> (\<forall>n. 0 \<le> f n \<and> f n \<le> c * (real n + 1) ^ d))"

lemma polynomial_profile_double:
  assumes p: "polynomial_time_profile f"
  shows "polynomial_time_profile (\<lambda>n. 2 * f n)"
proof -
  obtain c d where c_nonneg: "0 \<le> c"
    and bounds: "\<forall>n. 0 \<le> f n \<and> f n \<le> c * (real n + 1) ^ d"
    using p unfolding polynomial_time_profile_def by blast
  show ?thesis
    unfolding polynomial_time_profile_def
  proof (rule exI[where x="2 * c"])
    show "\<exists>d. 0 \<le> 2 * c \<and>
      (\<forall>n. 0 \<le> 2 * f n \<and>
        2 * f n \<le> (2 * c) * (real n + 1) ^ d)"
    proof (rule exI[where x=d])
      show "0 \<le> 2 * c \<and>
        (\<forall>n. 0 \<le> 2 * f n \<and>
          2 * f n \<le> (2 * c) * (real n + 1) ^ d)"
      proof
        have two_nonnegative: "0 \<le> (2::real)" by simp
        show "0 \<le> 2 * c"
          by (rule mult_nonneg_nonneg[OF two_nonnegative c_nonneg])
      next
        show "\<forall>n. 0 \<le> 2 * f n \<and>
          2 * f n \<le> (2 * c) * (real n + 1) ^ d"
        proof
          fix n
          have f_nonneg: "0 \<le> f n" and f_bound:
            "f n \<le> c * (real n + 1) ^ d"
            using bounds by blast+
          have scaled: "2 * f n \<le> 2 * (c * (real n + 1) ^ d)"
          proof (rule mult_left_mono)
            show "f n \<le> c * (real n + 1) ^ d" by (rule f_bound)
            show "0 \<le> (2::real)" by simp
          qed
          have scaled_bound:
            "2 * f n \<le> (2 * c) * (real n + 1) ^ d"
            using scaled by (simp add: mult.assoc)
          show "0 \<le> 2 * f n \<and>
            2 * f n \<le> (2 * c) * (real n + 1) ^ d"
          proof
            have two_nonnegative: "0 \<le> (2::real)" by simp
            show "0 \<le> 2 * f n"
              by (rule mult_nonneg_nonneg[OF two_nonnegative f_nonneg])
          next
            show "2 * f n \<le> (2 * c) * (real n + 1) ^ d"
              by (rule scaled_bound)
          qed
        qed
      qed
    qed
  qed
qed

locale pair_time_complexity =
  fixes solves :: "'solution \<Rightarrow> 'problem \<Rightarrow> bool"
    and resolution_time :: "'problem \<Rightarrow> 'solution \<Rightarrow> real"
    and verification_time :: "'problem \<Rightarrow> 'solution \<Rightarrow> real"
  assumes resolution_cost_nonnegative:
      "solves L T \<Longrightarrow> 0 \<le> resolution_time T L"
    and verification_cost_nonnegative:
      "solves L T \<Longrightarrow> 0 \<le> verification_time T L"
begin

definition equilibrium_pair :: "'problem \<Rightarrow> 'solution \<Rightarrow> bool" where
  "equilibrium_pair T L \<longleftrightarrow> solves L T \<and> resolution_time T L = verification_time T L"

lemma equilibrium_pair_iff:
  "equilibrium_pair T L \<longleftrightarrow>
    solves L T \<and> resolution_time T L = verification_time T L"
  by (simp add: equilibrium_pair_def)

lemma equilibrium_is_symmetric_in_costs:
  assumes "equilibrium_pair T L"
  shows "verification_time T L = resolution_time T L"
  using assms by (simp add: equilibrium_pair_def)

end

text \<open>
Polynomial time is a property of a size-indexed family, not of a single
scalar Cr(T,L). The profile above deliberately makes the missing size
parameter explicit. Phase 4 must connect that parameter to encoded input
length and uniform algorithms.
\<close>

end
