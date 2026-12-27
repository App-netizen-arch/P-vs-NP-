theory Compatibility
  imports Problem_Maps
begin

text \<open>
Source: Agama, viXra:2412.0121 v1, Definitions 4.1-4.2,
printed p. 10. Compatibility means co-membership in a common induced
space. A merger is a stronger existence condition: a common parent in
that space with exactly the two specified maximal proper subproblems.
Compatibility alone does not provide such a merger.
\<close>

definition p5_compatible ::
  "'a set set \<Rightarrow> 'a \<Rightarrow> 'a \<Rightarrow> bool"
where
  "p5_compatible spaces x y \<longleftrightarrow>
    (\<exists>S\<in>spaces. x\<in>S \<and> y\<in>S)"

definition p5_merger_witness ::
  "'a set \<Rightarrow> ('a \<Rightarrow> 'a \<Rightarrow> bool)
    \<Rightarrow> 'a \<Rightarrow> 'a \<Rightarrow> 'a \<Rightarrow> bool"
where
  "p5_merger_witness carrier proper x y parent \<longleftrightarrow>
    x\<in>carrier \<and> y\<in>carrier \<and> parent\<in>carrier
    \<and> x\<noteq>y \<and> proper x parent \<and> proper y parent
    \<and> (\<forall>z\<in>carrier. proper z parent \<longrightarrow>
         (z=x \<or> z=y))"

lemma p5_merger_is_symmetric:
  "p5_merger_witness carrier proper x y parent
   \<longleftrightarrow> p5_merger_witness carrier proper y x parent"
  by (auto simp: p5_merger_witness_def)

datatype p5_compatible_problem = P5_A | P5_B

definition p5_common_space :: "p5_compatible_problem set set" where
  "p5_common_space = {{P5_A, P5_B}}"

definition p5_no_proper_relation ::
  "p5_compatible_problem \<Rightarrow> p5_compatible_problem \<Rightarrow> bool"
where
  "p5_no_proper_relation x y \<longleftrightarrow> False"

theorem p5_03_compatibility_does_not_imply_merger:
  "p5_compatible p5_common_space P5_A P5_B
   \<and> \<not> (\<exists>parent. p5_merger_witness
      {P5_A, P5_B} p5_no_proper_relation P5_A P5_B parent)"
  by (auto simp: p5_compatible_def p5_common_space_def
      p5_merger_witness_def p5_no_proper_relation_def)

end
