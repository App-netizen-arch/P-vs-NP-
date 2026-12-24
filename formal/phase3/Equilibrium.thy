theory Equilibrium
  imports Complexity_Sums
begin

text \\<open>
This theory audits the algebraic steps used in the source's Propositions 2.1,
2.2, 2.3, Theorems 2.5, 2.7, 2.8, and Corollary 2.1. Every decomposition or
uniform bound not supplied by the source is stated as a separate assumption.
\\<close>

section \\<open>Proposition 2.1: component costs in a finite sum\\<close>

lemma component_below_total_if_remainder_positive:
  fixes component remainder total :: real
  assumes decomposition: "total = component + remainder"
    and remainder_positive: "0 < remainder"
  shows "component < total"
  using decomposition remainder_positive by linarith

lemma component_at_most_total_if_remainder_nonnegative:
  fixes component remainder total :: real
  assumes decomposition: "total = component + remainder"
    and remainder_nonnegative: "0 ≤ remainder"
  shows "component ≤ total"
  using decomposition remainder_nonnegative by linarith

lemma finite_sum_equal_if_terms_equal:
  assumes finite_index: "finite I"
    and pointwise: "⋀i. i ∈ I ⟹ cr i = cv i"
  shows "(∑i∈I. cr i) = (∑i∈I. cv i)"
  using finite_index pointwise by (rule sum.cong) auto

section \\<open>Positive integer step costs cannot have a finite infinite sum\\<close>

lemma positive_step_prefix_sum_lower_bound:
  fixes c :: "nat ⇒ nat"
  assumes positive: "⋀i. 1 ≤ c i"
  shows "n ≤ (∑i<n. c i)"
proof -
  have "(∑i<n. (1::nat)) ≤ (∑i<n. c i)"
    by (rule sum_mono) (simp add: positive)
  then show ?thesis by simp
qed

lemma positive_step_prefix_sums_unbounded:
  fixes c :: "nat ⇒ nat"
  assumes positive: "⋀i. 1 ≤ c i"
  shows "∀B. ∃n. B < (∑i<n. c i)"
proof
  fix B
  have "Suc B ≤ (∑i<Suc B. c i)"
    by (rule positive_step_prefix_sum_lower_bound[OF positive])
  then show "∃n. B < (∑i<n. c i)" by (intro exI[of _ "Suc B"]) simp
qed

section \\<open>Proposition 2.2: the proper-subproblem reading\\<close>

text \\<open>
The next real-valued cost sequences are a countable countermodel to the
proper-subproblem conclusion of Proposition 2.2. Both positive series sum
to one. Every resolution term differs from every verification term, so the
cross-index hypothesis holds (in a stronger form) but no indexed proper
subproblem is in equilibrium. These are abstract real costs, not integer
machine-step counts.
\\<close>

definition p22_resolution_cost :: "nat ⇒ real" where
  "p22_resolution_cost i = (1/2::real) ^ Suc i"

definition p22_verification_cost :: "nat ⇒ real" where
  "p22_verification_cost i = (2/3::real) * (1/3) ^ i"

lemma p22_resolution_costs_sum_to_one:
  "(λi. p22_resolution_cost i) sums 1"
proof -
  have geometric: "(λi. (1/2::real)^i) sums 2"
    using geometric_sums[of "(1/2::real)"] by norm_num
  have divided: "(λi. (1/2::real)^i / 2) sums (2 / 2)"
    by (rule sums_divide[OF geometric])
  have same: "(λi. p22_resolution_cost i) = (λi. (1/2::real)^i / 2)"
    by (simp add: p22_resolution_cost_def power_Suc field_simps)
  show ?thesis using divided by (simp add: same)
qed

lemma p22_verification_costs_sum_to_one:
  "(λi. p22_verification_cost i) sums 1"
proof -
  have geometric: "(λi. (1/3::real)^i) sums (3/2)"
    using geometric_sums[of "(1/3::real)"] by norm_num
  have scaled: "(λi. (2/3::real) * (1/3::real)^i) sums
      ((2/3::real) * (3/2::real))"
    by (rule sums_mult[OF geometric])
  show ?thesis
    using scaled by (simp add: p22_verification_cost_def)
qed

lemma p22_resolution_total_is_one:
  "suminf p22_resolution_cost = 1"
  using sums_unique[OF p22_resolution_costs_sum_to_one] by simp

lemma p22_verification_total_is_one:
  "suminf p22_verification_cost = 1"
  using sums_unique[OF p22_verification_costs_sum_to_one] by simp

lemma p22_parent_costs_are_equal:
  "suminf p22_resolution_cost = suminf p22_verification_cost"
  by (simp add: p22_resolution_total_is_one p22_verification_total_is_one)

lemma p22_cross_index_costs_are_all_unequal:
  "p22_resolution_cost i ≠ p22_verification_cost j"
proof
  assume equal: "p22_resolution_cost i = p22_verification_cost j"
  have power_equality_real:
    "(3::real) ^ Suc j = 2 ^ Suc (Suc i)"
    using equal by (simp add: p22_resolution_cost_def
        p22_verification_cost_def field_simps)
  have power_equality_nat:
    "(3::nat) ^ Suc j = 2 ^ Suc (Suc i)"
    using power_equality_real by exact_mod_cast
  have odd_left: "odd ((3::nat) ^ Suc j)" by simp
  have even_right: "even (2 ^ Suc (Suc i))" by simp
  from power_equality_nat odd_left even_right show False by simp
qed

lemma p22_no_proper_pair_is_in_equilibrium:
  "∀i. p22_resolution_cost i ≠ p22_verification_cost i"
  using p22_cross_index_costs_are_all_unequal by blast

lemma proposition_2_2_proper_subproblem_countermodel:
  "p22_parent_costs_are_equal ∧
   (∀i j. i ≠ j ⟶ p22_resolution_cost i ≠ p22_verification_cost j) ∧
   (∀i. p22_resolution_cost i ≠ p22_verification_cost i)"
  using p22_parent_costs_are_equal p22_cross_index_costs_are_all_unequal
    p22_no_proper_pair_is_in_equilibrium by blast

text \\<open>
The source statement uses Q ≤ T and L ≤ U, not Q < T and L < U. If both
relations are reflexive and U solves T, the literal statement is immediate
by choosing Q=T and L=U. The nontrivial reading used in the proof is that a
proper indexed subproblem/subsolution is found. The countermodel above
addresses that nontrivial reading; the missing subsolution relation remains
a source-semantic obligation.
\\<close>

lemma proposition_2_2_literal_reflexive_reading:
  assumes subproblem_refl: "subproblem T T"
    and subsolution_refl: "subsolution U U"
    and solves: "solves U T"
    and parent_equilibrium: "Cr T U = Cv T U"
  shows "∃Q L. subproblem Q T ∧ subsolution L U ∧ solves L Q ∧ Cr Q L = Cv Q L"
  using subproblem_refl subsolution_refl solves parent_equilibrium by blast

section \\<open>Proposition 2.3: bottom-up equilibrium transfer\\<close>

lemma finite_proposition_2_3:
  assumes finite_subproblems: "finite I"
    and pairwise_equilibrium: "⋀i. i ∈ I ⟹ cr i = cv i"
    and resolution_decomposition: "parent_r = base_r + (∑i∈I. cr i)"
    and verification_decomposition: "parent_v = base_v + (∑i∈I. cv i)"
    and base_equilibrium: "base_r = base_v"
  shows "parent_r = parent_v"
proof -
  have sums_equal: "(∑i∈I. cr i) = (∑i∈I. cv i)"
    by (rule finite_sum_equal_if_terms_equal[OF finite_subproblems pairwise_equilibrium])
  show ?thesis
    using resolution_decomposition verification_decomposition
      base_equilibrium sums_equal by simp
qed

section \\<open>Theorem 2.5: polynomial transfer\\<close>

lemma theorem_2_5_profile_transfer_under_tail_equality:
  assumes head_poly: "polynomial_time_profile head"
    and tail_equals_head: "tail = head"
    and parent_decomposition: "parent = (λn. head n + tail n)"
  shows "polynomial_time_profile parent"
proof -
  have doubled: "polynomial_time_profile (λn. 2 * head n)"
    by (rule polynomial_profile_double[OF head_poly])
  show ?thesis using doubled tail_equals_head parent_decomposition by simp
qed

text \\<open>
Theorem 2.5's displayed proof uses the identity
Σ_{i≥2} Cr(T_i,K_i) = Cr(T_1,K_1). The order-theoretic definition of
regularity in Phase 2 does not itself imply this cost identity. The lemma
above is therefore explicitly conditional on the source's unproved tail
identity and on an input-size-indexed runtime profile.
\\<close>

section \\<open>Theorem 2.7: positive integer execution costs\\<close>

lemma finite_total_incompatible_with_infinitely_many_positive_step_costs:
  fixes c :: "nat ⇒ nat"
  assumes positive: "⋀i. 1 ≤ c i"
  shows "¬ (∃B. ∀n. (∑i<n. c i) ≤ B)"
  using positive_step_prefix_sums_unbounded[OF positive] by auto

text \\<open>
For genuine step counts, every terminating non-empty execution has a
positive integer cost. Infinitely many separately executed proper
subproblems then force unbounded partial sums. This gives a precise route
to an infinite total, but it requires a decomposition of the parent runtime
into those executions and an infinite family of distinct required subproblems.
The source instead argues that real-valued costs tend to zero and calls that
incompatible with solvability; no positive lower bound is stated there.
\\<close>

section \\<open>Theorem 2.8 and Corollary 2.1: extension under additive decomposition\\<close>

lemma one_step_equilibrium_extension:
  assumes child_equilibrium: "child_r = child_v"
    and layer_equilibrium: "layer_r = layer_v"
    and resolution_decomposition: "parent_r = child_r + layer_r"
    and verification_decomposition: "parent_v = child_v + layer_v"
  shows "parent_r = parent_v"
  using child_equilibrium layer_equilibrium resolution_decomposition
    verification_decomposition by simp

lemma finite_chain_equilibrium_extension:
  assumes finite_layers: "finite I"
    and base_equilibrium: "base_r = base_v"
    and every_layer_equilibrium: "⋀i. i ∈ I ⟹ r_layer i = v_layer i"
    and resolution_decomposition: "parent_r = base_r + (∑i∈I. r_layer i)"
    and verification_decomposition: "parent_v = base_v + (∑i∈I. v_layer i)"
  shows "parent_r = parent_v"
proof -
  have layers_equal: "(∑i∈I. r_layer i) = (∑i∈I. v_layer i)"
    by (rule finite_sum_equal_if_terms_equal[OF finite_layers every_layer_equilibrium])
  show ?thesis
    using base_equilibrium resolution_decomposition verification_decomposition
      layers_equal by simp
qed

lemma corollary_2_1_profile_transfer:
  assumes parent_equilibrium: "profiles_in_equilibrium resolution verification"
    and verification_poly: "polynomial_time_profile verification"
  shows "polynomial_time_profile resolution"
  using parent_equilibrium verification_poly
  unfolding profiles_in_equilibrium_def by simp

end
