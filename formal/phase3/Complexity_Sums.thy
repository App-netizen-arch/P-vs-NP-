theory Complexity_Sums
  imports Verification_Complexity
begin

text \<open>
The source's aggregate formulas use nested sums over problem and solution
spaces. Its prose says each problem has a solution in the solution space,
but the displayed summation does not unambiguously restrict the inner index
to solutions that solve that problem. We formalize both readings:
(1) the solved-pair index set, and (2) the full Cartesian product.
\<close>

definition solved_pairs :: "'problem set \<Rightarrow> 'solution set \<Rightarrow>
    ('solution \<Rightarrow> 'problem \<Rightarrow> bool) \<Rightarrow> ('problem \<times> 'solution) set" where
  "solved_pairs P S solves =
    {(T,L). T \<in> P \<and> L \<in> S \<and> solves L T}"

definition resolution_aggregate :: "('problem \<Rightarrow> 'solution \<Rightarrow> real) \<Rightarrow>
    ('problem \<times> 'solution) set \<Rightarrow> real" where
  "resolution_aggregate Cr pairs = (\<Sum>p\<in>pairs. case p of (T,L) \<Rightarrow> Cr T L)"

definition verification_aggregate :: "('problem \<Rightarrow> 'solution \<Rightarrow> real) \<Rightarrow>
    ('problem \<times> 'solution) set \<Rightarrow> real" where
  "verification_aggregate Cv pairs = (\<Sum>p\<in>pairs. case p of (T,L) \<Rightarrow> Cv T L)"

lemma solved_pairs_subset_cartesian:
  "solved_pairs P S solves \<subseteq> P \<times> S"
  by (auto simp: solved_pairs_def)

lemma aggregate_equality_on_solved_pairs:
  assumes finite_pairs: "finite pairs"
    and pointwise: "\<And>T L. (T,L) \<in> pairs \<Longrightarrow> Cr T L = Cv T L"
  shows "resolution_aggregate Cr pairs = verification_aggregate Cv pairs"
  unfolding resolution_aggregate_def verification_aggregate_def
proof (rule sum.cong)
  show "pairs = pairs" by simp
next
  fix p
  assume p_mem: "p \<in> pairs"
  obtain T L where p_eq: "p = (T,L)" by (cases p)
  show "(case p of (T,L) \<Rightarrow> Cr T L) = (case p of (T,L) \<Rightarrow> Cv T L)"
    using pointwise[of T L] p_mem p_eq by simp
qed

lemma proposition_2_4_solved_pair_reading:
  assumes finite_pairs: "finite (solved_pairs P S solves)"
    and pointwise:
      "\<And>T L. (T,L) \<in> solved_pairs P S solves \<Longrightarrow> Cr T L = Cv T L"
  shows "resolution_aggregate Cr (solved_pairs P S solves) =
         verification_aggregate Cv (solved_pairs P S solves)"
  by (rule aggregate_equality_on_solved_pairs[OF finite_pairs pointwise])

section \<open>Countermodel to the unrestricted Cartesian-product reading\<close>

datatype phase3_toy_problem = P3_A | P3_B

datatype phase3_toy_solution = P3_L0 | P3_L1

fun phase3_toy_solves :: "phase3_toy_solution \<Rightarrow> phase3_toy_problem \<Rightarrow> bool" where
  "phase3_toy_solves P3_L0 P3_A = True"
| "phase3_toy_solves P3_L1 P3_B = True"
| "phase3_toy_solves _ _ = False"

fun phase3_toy_resolution :: "phase3_toy_problem \<Rightarrow> phase3_toy_solution \<Rightarrow> real" where
  "phase3_toy_resolution P3_A P3_L0 = 1"
| "phase3_toy_resolution P3_A P3_L1 = 2"
| "phase3_toy_resolution P3_B P3_L0 = 4"
| "phase3_toy_resolution P3_B P3_L1 = 1"

fun phase3_toy_verification :: "phase3_toy_problem \<Rightarrow> phase3_toy_solution \<Rightarrow> real" where
  "phase3_toy_verification P3_A P3_L0 = 1"
| "phase3_toy_verification P3_A P3_L1 = 3"
| "phase3_toy_verification P3_B P3_L0 = 5"
| "phase3_toy_verification P3_B P3_L1 = 1"

definition phase3_toy_solved_pairs ::
  "(phase3_toy_problem \<times> phase3_toy_solution) set" where
  "phase3_toy_solved_pairs = {(P3_A,P3_L0), (P3_B,P3_L1)}"

definition phase3_toy_all_pairs ::
  "(phase3_toy_problem \<times> phase3_toy_solution) set" where
  "phase3_toy_all_pairs =
    {(P3_A,P3_L0), (P3_A,P3_L1), (P3_B,P3_L0), (P3_B,P3_L1)}"

fun phase3_toy_solution_witness :: "phase3_toy_problem \<Rightarrow> phase3_toy_solution" where
  "phase3_toy_solution_witness P3_A = P3_L0"
| "phase3_toy_solution_witness P3_B = P3_L1"

fun phase3_toy_problem_witness :: "phase3_toy_solution \<Rightarrow> phase3_toy_problem" where
  "phase3_toy_problem_witness P3_L0 = P3_A"
| "phase3_toy_problem_witness P3_L1 = P3_B"

lemma phase3_toy_every_problem_has_a_solution:
  "\<forall>T. phase3_toy_solves (phase3_toy_solution_witness T) T"
proof
  fix T
  show "phase3_toy_solves (phase3_toy_solution_witness T) T"
    by (cases T; simp add: phase3_toy_solution_witness.simps phase3_toy_solves.simps)
qed

lemma phase3_toy_every_solution_solves_a_problem:
  "\<forall>L. phase3_toy_solves L (phase3_toy_problem_witness L)"
proof
  fix L
  show "phase3_toy_solves L (phase3_toy_problem_witness L)"
    by (cases L; simp add: phase3_toy_problem_witness.simps phase3_toy_solves.simps)
qed

lemma phase3_toy_solved_pair_inventory:
  "phase3_toy_solved_pairs = {(P3_A,P3_L0), (P3_B,P3_L1)}"
  by (simp add: phase3_toy_solved_pairs_def)

lemma phase3_toy_pairwise_equality_on_solved_pairs:
  "\<forall>T::phase3_toy_problem. \<forall>L::phase3_toy_solution.
    (T,L) \<in> phase3_toy_solved_pairs \<longrightarrow>
    phase3_toy_resolution T L = phase3_toy_verification T L"
  by (auto simp: phase3_toy_solved_pair_inventory)

lemma phase3_toy_solved_pair_aggregates_equal:
  "resolution_aggregate phase3_toy_resolution phase3_toy_solved_pairs =
   verification_aggregate phase3_toy_verification phase3_toy_solved_pairs"
  by (simp add: resolution_aggregate_def verification_aggregate_def
      phase3_toy_solved_pair_inventory)

lemma phase3_toy_cartesian_aggregates_differ:
  "resolution_aggregate phase3_toy_resolution phase3_toy_all_pairs \<noteq>
   verification_aggregate phase3_toy_verification phase3_toy_all_pairs"
  by (simp add: resolution_aggregate_def verification_aggregate_def
      phase3_toy_all_pairs_def)

lemma proposition_2_4_requires_matching_index_set:
  "(\<forall>T::phase3_toy_problem. \<forall>L::phase3_toy_solution.
      (T,L) \<in> phase3_toy_solved_pairs \<longrightarrow>
      phase3_toy_resolution T L = phase3_toy_verification T L)
   \<and> resolution_aggregate phase3_toy_resolution phase3_toy_solved_pairs =
       verification_aggregate phase3_toy_verification phase3_toy_solved_pairs
   \<and> resolution_aggregate phase3_toy_resolution phase3_toy_all_pairs \<noteq>
       verification_aggregate phase3_toy_verification phase3_toy_all_pairs"
proof
  show "\<forall>T::phase3_toy_problem. \<forall>L::phase3_toy_solution.
      (T,L) \<in> phase3_toy_solved_pairs \<longrightarrow>
      phase3_toy_resolution T L = phase3_toy_verification T L"
    by (rule phase3_toy_pairwise_equality_on_solved_pairs)
  show "resolution_aggregate phase3_toy_resolution phase3_toy_solved_pairs =
        verification_aggregate phase3_toy_verification phase3_toy_solved_pairs
        \<and> resolution_aggregate phase3_toy_resolution phase3_toy_all_pairs \<noteq>
        verification_aggregate phase3_toy_verification phase3_toy_all_pairs"
  proof
    show "resolution_aggregate phase3_toy_resolution phase3_toy_solved_pairs =
          verification_aggregate phase3_toy_verification phase3_toy_solved_pairs"
      by (rule phase3_toy_solved_pair_aggregates_equal)
    show "resolution_aggregate phase3_toy_resolution phase3_toy_all_pairs \<noteq>
          verification_aggregate phase3_toy_verification phase3_toy_all_pairs"
      by (rule phase3_toy_cartesian_aggregates_differ)
  qed
qed

end
