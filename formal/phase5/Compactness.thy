theory Compactness
  imports Boundedness
begin

text \<open>
Source: Agama, viXra:2412.0121 v1, Definitions 3.2-3.3 and
Theorem 3.4, printed p. 9; compare viXra:2410.0112 v1, Definition 2.1.
The source's compactness is a finite cover by designated induced
subspaces. It is not defined through open covers of a topology, and
no continuity condition on maps is stated.
\<close>

definition p5_compact_by_induced_cover ::
  "'a set \<Rightarrow> 'a set set \<Rightarrow> bool"
where
  "p5_compact_by_induced_cover X basis \<longleftrightarrow>
    (\<exists>F. finite F \<and> F \<subseteq> basis \<and> X \<subseteq> \<Union>F)"

lemma p5_compact_cover_mono:
  assumes "p5_compact_by_induced_cover X basis" "Y \<subseteq> X"
  shows "p5_compact_by_induced_cover Y basis"
  using assms by (auto simp: p5_compact_by_induced_cover_def)

lemma p5_space_compact_in_its_own_single_cover:
  "p5_compact_by_induced_cover (UNIV :: 'a set) {UNIV}"
  by (auto simp: p5_compact_by_induced_cover_def)

text \<open>
Countermodel to Theorem 3.4 as stated. The domain is compact because its
cover family contains the domain itself. The target cover family contains
only {0}; the identity image is not compact in that target cover system.
Thus domain compactness alone does not imply that an arbitrary map has
compact image. A missing hypothesis must control images of the finitely
many covering pieces, or otherwise ensure a finite target induced cover.
\<close>

theorem p5_02_stability_theorem_countermodel:
  "p5_compact_by_induced_cover (UNIV :: nat set) {UNIV}
   \<and> \<not> p5_compact_by_induced_cover
      (id ` (UNIV :: nat set)) {{0}}"
proof
  show "p5_compact_by_induced_cover (UNIV :: nat set) {UNIV}"
    by (rule p5_space_compact_in_its_own_single_cover)
next
  show "\<not> p5_compact_by_induced_cover
      (id ` (UNIV :: nat set)) {{0}}"
  proof
    assume compact:
      "p5_compact_by_induced_cover (id ` (UNIV :: nat set)) {{0}}"
    then obtain F where finite_F: "finite F"
      and sub_F: "F \<subseteq> {{0}}"
      and cover: "id ` (UNIV :: nat set) \<subseteq> \<Union>F"
      unfolding p5_compact_by_induced_cover_def by blast
    have one_in_union: "1 \<in> \<Union>F"
      using cover by auto
    have union_subset: "\<Union>F \<subseteq> {0}"
      using sub_F by auto
    show False using one_in_union union_subset by auto
  qed
qed

end
