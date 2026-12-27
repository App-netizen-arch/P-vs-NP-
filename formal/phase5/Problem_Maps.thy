theory Problem_Maps
  imports Compactness
begin

text \<open>
Source: Agama, viXra:2412.0121 v1, Definition 3.2, printed p. 9.
A bounded map sends each bounded subspace of its domain to a finite
subset of the codomain. This is a local condition on the tested subspaces.
\<close>

definition p5_bounded_map ::
  "'a set \<Rightarrow> 'a set set \<Rightarrow> ('a \<Rightarrow> 'b) \<Rightarrow> bool"
where
  "p5_bounded_map domain bounded_subspaces f \<longleftrightarrow>
    (\<forall>U\<in>bounded_subspaces.
      U \<subseteq> domain \<longrightarrow> finite (f ` U))"

lemma p5_finite_range_implies_bounded_map:
  assumes "finite (f ` domain)"
  shows "p5_bounded_map domain bounded_subspaces f"
  using assms by (auto simp: p5_bounded_map_def intro: finite_subset)

lemma p5_identity_is_bounded_on_finite_subspaces:
  "p5_bounded_map (UNIV :: nat set) {U. finite U} id"
  by (auto simp: p5_bounded_map_def)

lemma p5_local_bounded_map_can_have_infinite_range:
  "p5_bounded_map (UNIV :: nat set) {U. finite U} id
   \<and> \<not> finite (id ` (UNIV :: nat set))"
  using p5_identity_is_bounded_on_finite_subspaces by simp

text \<open>
The converse of the finite-range implication fails. The identity map on
the natural numbers sends every finite subspace to a finite set, so it is
bounded in the source's local sense, while its total range is infinite.
This distinction matters when moving from local boundedness to a claim
about the whole image.
\<close>

end
