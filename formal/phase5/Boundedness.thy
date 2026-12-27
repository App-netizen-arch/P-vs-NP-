theory Boundedness
  imports Main
begin

text \<open>
Source locator: Agama, viXra:2412.0121 v1, Definition 3.1 and
Proposition 3.1, printed p. 9. A problem/solution space is called bounded
when its cardinality is finite. This is a cardinality definition, not a
metric or topological boundedness definition.
\<close>

definition p5_bounded_problem_space :: "'a set \<Rightarrow> bool" where
  "p5_bounded_problem_space P \<longleftrightarrow> finite P"

definition p5_bounded_solution_space :: "'a set \<Rightarrow> bool" where
  "p5_bounded_solution_space S \<longleftrightarrow> finite S"

lemma p5_problem_space_bounded_iff_finite:
  "p5_bounded_problem_space P \<longleftrightarrow> finite P"
  by (simp add: p5_bounded_problem_space_def)

lemma p5_solution_space_bounded_iff_finite:
  "p5_bounded_solution_space S \<longleftrightarrow> finite S"
  by (simp add: p5_bounded_solution_space_def)

lemma p5_boundedness_is_inherited_by_subspaces:
  assumes "p5_bounded_problem_space P" "Q \<subseteq> P"
  shows "p5_bounded_problem_space Q"
  using assms by (auto simp: p5_bounded_problem_space_def)

text \<open>
Definition 1.8 (printed p. 3) calls a problem reducible when it has a
proper subproblem with no proper subproblem. Definition 1.8 calls it
irreducible when every proper subproblem has a proper subproblem.
The latter is vacuously true when there are no proper subproblems.
\<close>

definition p5_irreducible ::
  "'a set \<Rightarrow> ('a \<Rightarrow> 'a \<Rightarrow> bool) \<Rightarrow> 'a \<Rightarrow> bool"
where
  "p5_irreducible P proper v \<longleftrightarrow>
    (\<forall>u. proper u v \<longrightarrow> (\<exists>w. proper w u))"

definition p5_reducible_in ::
  "'a set \<Rightarrow> ('a \<Rightarrow> 'a \<Rightarrow> bool) \<Rightarrow> bool"
where
  "p5_reducible_in P proper \<longleftrightarrow>
    (\<exists>v\<in>P. \<exists>u\<in>P. proper u v \<and>
      (\<forall>w\<in>P. \<not> proper w u))"

datatype p5_isolated_problem = P5_Isolated_Problem

definition p5_isolated_proper_subproblem ::
  "p5_isolated_problem \<Rightarrow> p5_isolated_problem \<Rightarrow> bool"
where
  "p5_isolated_proper_subproblem u v \<longleftrightarrow> False"

theorem p5_01_proposition_3_1_countermodel:
  "p5_bounded_problem_space {P5_Isolated_Problem}
   \<and> (\<forall>v\<in>{P5_Isolated_Problem}.
       p5_irreducible {P5_Isolated_Problem} p5_isolated_proper_subproblem v)
   \<and> \<not> p5_reducible_in {P5_Isolated_Problem}
       p5_isolated_proper_subproblem"
  by (simp add: p5_bounded_problem_space_def p5_irreducible_def
      p5_reducible_in_def p5_isolated_proper_subproblem_def)

text \<open>
P5-01 decision: Proposition 3.1 is not derivable from finite cardinality
and the literal Definition 1.8 alone. The singleton model above is finite;
its sole element is irreducible vacuously, and it contains no reducible
problem. To recover the proposed conclusion, an additional existence
assumption is needed: at least one member must have a proper subproblem,
and the descent argument must ensure a terminal proper subproblem (or an
equivalent well-founded/minimal-element premise).
\<close>

end
