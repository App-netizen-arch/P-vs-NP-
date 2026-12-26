theory Turing_Machine_Bridge
  imports Decision_Language_Model Certificate_Bounds
begin

text \<open>
A concrete finite-alphabet, multi-tape Turing transition model for the
machine-level NP/verifier bridge. The input and work tapes are ordinary
two-way tapes. A nondeterministic transition table returns a finite list of
possible actions. A deterministic trace verifier receives one action token
per step, checks it against the current transition table, and executes it.
For a finite state type the action-token alphabet is finite.

The verifier is not an abstract Boolean oracle with a separately postulated
runtime: its transition is the actual tape/configuration update below, and
its step count is bounded by the number of certificate tokens. The model
uses a finite action-token certificate alphabet; any fixed finite alphabet
can be recoded into binary with a constant-width code.
\<close>

datatype tm_symbol = TM_Blank | TM_Zero | TM_One
datatype tm_direction = TM_Left | TM_Stay | TM_Right

type_synonym tm_tape = "tm_symbol list \<times> tm_symbol \<times> tm_symbol list"

fun tm_move_tape :: "tm_direction \<Rightarrow> tm_tape \<Rightarrow> tm_tape" where
  "tm_move_tape TM_Stay tape = tape"
| "tm_move_tape TM_Left (left, current, right) =
    (case left of
       [] \<Rightarrow> ([], TM_Blank, current # right)
     | a # rest \<Rightarrow> (rest, a, current # right))"
| "tm_move_tape TM_Right (left, current, right) =
    (case right of
       [] \<Rightarrow> (current # left, TM_Blank, [])
     | a # rest \<Rightarrow> (current # left, a, rest))"

definition tm_write_head :: "tm_symbol \<Rightarrow> tm_tape \<Rightarrow> tm_tape" where
  "tm_write_head symbol tape =
    (case tape of (left, current, right) \<Rightarrow> (left, symbol, right))"

definition tm_tape_head :: "tm_tape \<Rightarrow> tm_symbol" where
  "tm_tape_head tape = (case tape of (left, current, right) \<Rightarrow> current)"

fun tm_symbol_of_bit :: "bool \<Rightarrow> tm_symbol" where
  "tm_symbol_of_bit False = TM_Zero"
| "tm_symbol_of_bit True = TM_One"

fun tm_tape_of_symbols :: "tm_symbol list \<Rightarrow> tm_tape" where
  "tm_tape_of_symbols [] = ([], TM_Blank, [])"
| "tm_tape_of_symbols (symbol # rest) = ([], symbol, rest)"

definition tm_blank_tape :: tm_tape where
  "tm_blank_tape = ([], TM_Blank, [])"

datatype 'q tm_action =
  TM_Action 'q tm_symbol tm_direction tm_direction

record 'q tm_machine =
  tm_start_state :: 'q
  tm_accept_states :: "'q set"
  tm_transition_options ::
    "'q \<Rightarrow> tm_symbol \<Rightarrow> tm_symbol \<Rightarrow> 'q tm_action list"

record 'q tm_configuration =
  tm_control_state :: 'q
  tm_input_tape :: tm_tape
  tm_work_tape :: tm_tape

definition tm_initial_configuration ::
  "'q tm_machine \<Rightarrow> bool list \<Rightarrow> 'q tm_configuration"
where
  "tm_initial_configuration M input =
    \<lparr>tm_control_state = tm_start_state M,
     tm_input_tape = tm_tape_of_symbols (map tm_symbol_of_bit input),
     tm_work_tape = tm_blank_tape\<rparr>"

definition tm_machine_options ::
  "'q tm_machine \<Rightarrow> 'q tm_configuration \<Rightarrow> 'q tm_action list"
where
  "tm_machine_options M config =
    tm_transition_options M
      (tm_control_state config)
      (tm_tape_head (tm_input_tape config))
      (tm_tape_head (tm_work_tape config))"

definition tm_apply_action ::
  "'q tm_action \<Rightarrow> 'q tm_configuration \<Rightarrow> 'q tm_configuration"
where
  "tm_apply_action action config =
    (case action of TM_Action next_state write_symbol input_move work_move \<Rightarrow>
      \<lparr>tm_control_state = next_state,
       tm_input_tape = tm_move_tape input_move (tm_input_tape config),
       tm_work_tape =
         tm_move_tape work_move
           (tm_write_head write_symbol (tm_work_tape config))\<rparr>)"

definition tm_nondeterministic_step ::
  "'q tm_machine \<Rightarrow> 'q tm_configuration \<Rightarrow> 'q tm_configuration \<Rightarrow> bool"
where
  "tm_nondeterministic_step M before after \<longleftrightarrow>
    (\<exists>action \<in> set (tm_machine_options M before).
      after = tm_apply_action action before)"

fun tm_run_action_trace ::
  "'q tm_machine \<Rightarrow> 'q tm_configuration \<Rightarrow> 'q tm_action list
    \<Rightarrow> 'q tm_configuration option"
where
  "tm_run_action_trace M config [] = Some config"
| "tm_run_action_trace M config (action # rest) =
    (if action \<in> set (tm_machine_options M config)
     then tm_run_action_trace M (tm_apply_action action config) rest
     else None)"

record 'q tm_trace_verifier_configuration =
  trace_machine_configuration :: "'q tm_configuration"
  trace_certificate_remaining :: "'q tm_action list"

definition tm_trace_verifier_step ::
  "'q tm_machine \<Rightarrow> 'q tm_trace_verifier_configuration
    \<Rightarrow> 'q tm_trace_verifier_configuration option"
where
  "tm_trace_verifier_step M verifier_config =
    (case trace_certificate_remaining verifier_config of
       [] \<Rightarrow> None
     | action # rest \<Rightarrow>
         (if action \<in> set
             (tm_machine_options M
               (trace_machine_configuration verifier_config))
          then Some
            \<lparr>trace_machine_configuration =
                tm_apply_action action
                  (trace_machine_configuration verifier_config),
             trace_certificate_remaining = rest\<rparr>
          else None))"

lemma tm_trace_verifier_step_is_deterministic:
  assumes "tm_trace_verifier_step M config = Some c1"
      and "tm_trace_verifier_step M config = Some c2"
  shows "c1 = c2"
  using assms by simp
lemma finite_tm_action_universe:
  shows "finite (UNIV :: ('q::finite) tm_action set)"
proof -
  have q_finite: "finite (UNIV :: 'q set)" by simp
  have symbol_finite: "finite (UNIV :: tm_symbol set)"
  proof -
    have enum_finite: "finite {TM_Blank, TM_Zero, TM_One}"
      by simp
    have enum_subset: "UNIV \<subseteq> {TM_Blank, TM_Zero, TM_One}"
    proof
      fix x :: tm_symbol
      show "x \<in> {TM_Blank, TM_Zero, TM_One}"
        by (cases x) simp_all
    qed
    show ?thesis by (rule finite_subset[OF enum_subset enum_finite])
  qed
  have direction_finite: "finite (UNIV :: tm_direction set)"
  proof -
    have enum_finite: "finite {TM_Left, TM_Stay, TM_Right}"
      by simp
    have enum_subset: "UNIV \<subseteq> {TM_Left, TM_Stay, TM_Right}"
    proof
      fix x :: tm_direction
      show "x \<in> {TM_Left, TM_Stay, TM_Right}"
        by (cases x) simp_all
    qed
    show ?thesis by (rule finite_subset[OF enum_subset enum_finite])
  qed
  have direction_pair_finite:
    "finite (UNIV :: (tm_direction \<times> tm_direction) set)"
    by (rule finite_cartesian_product[OF direction_finite direction_finite])
  have symbol_direction_pair_finite:
    "finite (UNIV :: (tm_symbol \<times> (tm_direction \<times> tm_direction)) set)"
    by (rule finite_cartesian_product[OF symbol_finite direction_pair_finite])
  have parameter_finite:
    "finite (UNIV :: ('q \<times> (tm_symbol \<times> (tm_direction \<times> tm_direction))) set)"
    by (rule finite_cartesian_product[OF q_finite symbol_direction_pair_finite])
  let ?encode =
    "\<lambda>(q, (symbol, (input_move, work_move))).
      TM_Action q symbol input_move work_move"
  have action_image:
    "?encode ` (UNIV :: ('q \<times> (tm_symbol \<times> (tm_direction \<times> tm_direction))) set)
      = (UNIV :: 'q tm_action set)"
    by (auto)
  have finite_action_image:
    "finite (?encode ` (UNIV :: ('q \<times> (tm_symbol \<times> (tm_direction \<times> tm_direction))) set))"
    by (rule finite_imageI[OF parameter_finite])
  show ?thesis using finite_action_image action_image by simp
qed
fun tm_trace_verifier_run ::
  "'q tm_machine \<Rightarrow> 'q tm_configuration \<Rightarrow> 'q tm_action list
    \<Rightarrow> 'q tm_configuration option"
where
  "tm_trace_verifier_run M config [] = Some config"
| "tm_trace_verifier_run M config (action # rest) =
    (case tm_trace_verifier_step M
      \<lparr>trace_machine_configuration = config,
        trace_certificate_remaining = action # rest\<rparr>
     of None \<Rightarrow> None
      | Some next \<Rightarrow>
          tm_trace_verifier_run M (trace_machine_configuration next) rest)"

lemma tm_trace_verifier_run_matches_action_trace:
  "tm_trace_verifier_run M config trace = tm_run_action_trace M config trace"
  by (induct trace arbitrary: config)
    (auto simp: tm_trace_verifier_step_def split: option.splits)

definition tm_trace_verifier_accepts ::
  "'q tm_machine \<Rightarrow> bool list \<Rightarrow> 'q tm_action list \<Rightarrow> bool"
where
  "tm_trace_verifier_accepts M input certificate \<longleftrightarrow>
    (\<exists>final_config.
      tm_trace_verifier_run M (tm_initial_configuration M input) certificate
        = Some final_config
      \<and> tm_control_state final_config \<in> tm_accept_states M)"

definition tm_nondeterministically_accepts_within ::
  "'q tm_machine \<Rightarrow> bool list \<Rightarrow> nat \<Rightarrow> bool"
where
  "tm_nondeterministically_accepts_within M input time_bound \<longleftrightarrow>
    (\<exists>trace final_config.
      length trace \<le> time_bound
      \<and> tm_run_action_trace M (tm_initial_configuration M input) trace
          = Some final_config
      \<and> tm_control_state final_config \<in> tm_accept_states M)"

theorem tm_np_acceptance_iff_trace_verifier_certificate:
  "tm_nondeterministically_accepts_within M input time_bound
    \<longleftrightarrow>
   (\<exists>certificate.
      length certificate \<le> time_bound
      \<and> tm_trace_verifier_accepts M input certificate)"
  unfolding tm_nondeterministically_accepts_within_def
    tm_trace_verifier_accepts_def
  by (simp add: tm_trace_verifier_run_matches_action_trace)

fun tm_trace_verifier_step_count ::
  "'q tm_machine \<Rightarrow> 'q tm_configuration \<Rightarrow> 'q tm_action list \<Rightarrow> nat"
where
  "tm_trace_verifier_step_count M config [] = 0"
| "tm_trace_verifier_step_count M config (action # rest) =
    (case tm_trace_verifier_step M
      \<lparr>trace_machine_configuration = config,
        trace_certificate_remaining = action # rest\<rparr>
     of None \<Rightarrow> 1
      | Some next \<Rightarrow>
          1 + tm_trace_verifier_step_count M (trace_machine_configuration next) rest)"

lemma tm_trace_verifier_step_count_on_success:
  assumes run_success: "tm_trace_verifier_run M config trace = Some final"
  shows "tm_trace_verifier_step_count M config trace = length trace"
  using run_success
  by (induct trace arbitrary: config final)
    (auto simp: tm_trace_verifier_run.simps tm_trace_verifier_step_count.simps
      tm_trace_verifier_step_def split: option.splits)

definition tm_trace_verifier_step_cost ::
  "'q tm_machine \<Rightarrow> bool list \<Rightarrow> 'q tm_action list \<Rightarrow> nat"
where
  "tm_trace_verifier_step_cost M input certificate =
    tm_trace_verifier_step_count M (tm_initial_configuration M input) certificate"

lemma tm_trace_verifier_cost_is_linear_on_acceptance:
  assumes accepted: "tm_trace_verifier_accepts M input certificate"
  shows "tm_trace_verifier_step_cost M input certificate = length certificate"
proof -
  obtain final_config where
    run_success: "tm_trace_verifier_run M (tm_initial_configuration M input) certificate
      = Some final_config"
    using accepted unfolding tm_trace_verifier_accepts_def by blast
  show ?thesis
    unfolding tm_trace_verifier_step_cost_def
    by (rule tm_trace_verifier_step_count_on_success[OF run_success])
qed

lemma tm_trace_verifier_cost_polynomial_from_certificate_bound:
  assumes accepted: "tm_trace_verifier_accepts M input certificate"
    and certificate_bound: "length certificate
      \<le> polynomial_bound_nat c d (length input)"
  shows "tm_trace_verifier_step_cost M input certificate
    \<le> polynomial_bound_nat c d (length input)"
proof -
  have "tm_trace_verifier_step_cost M input certificate = length certificate"
    by (rule tm_trace_verifier_cost_is_linear_on_acceptance[OF accepted])
  then show ?thesis using certificate_bound by simp
qed

theorem finite_state_tm_np_iff_trace_verifier:
  fixes M :: "'q::finite tm_machine"
  shows "tm_nondeterministically_accepts_within M input time_bound
    \<longleftrightarrow>
   (\<exists>certificate.
      length certificate \<le> time_bound
      \<and> tm_trace_verifier_accepts M input certificate)"
  by (rule tm_np_acceptance_iff_trace_verifier_certificate)

definition tm_np_poly_language ::
  "'q tm_machine \<Rightarrow> (bool list set) \<Rightarrow> nat \<Rightarrow> nat \<Rightarrow> bool"
where
  "tm_np_poly_language M L c d \<longleftrightarrow>
    (\<forall>input. input \<in> L \<longleftrightarrow>
      tm_nondeterministically_accepts_within M input
        (polynomial_bound_nat c d (length input)))"

definition tm_trace_verifier_poly_language ::
  "'q tm_machine \<Rightarrow> (bool list set) \<Rightarrow> nat \<Rightarrow> nat \<Rightarrow> bool"
where
  "tm_trace_verifier_poly_language M L c d \<longleftrightarrow>
    (\<forall>input. input \<in> L \<longleftrightarrow>
      (\<exists>certificate.
        length certificate \<le> polynomial_bound_nat c d (length input)
        \<and> tm_trace_verifier_accepts M input certificate))"

theorem finite_state_polynomial_np_iff_trace_verifier_language:
  fixes M :: "'q::finite tm_machine"
  shows "tm_np_poly_language M L c d
    \<longleftrightarrow> tm_trace_verifier_poly_language M L c d"
  unfolding tm_np_poly_language_def tm_trace_verifier_poly_language_def
  using finite_state_tm_np_iff_trace_verifier by blast

text \<open>
For every finite-state nondeterministic machine, bounded acceptance is
equivalent to the existence of a legal transition trace accepted by the
deterministic trace verifier. The action alphabet is finite because the
state set and tape alphabets are finite. The certificate is the actual
sequence of transition-table choices; its length equals the number of
nondeterministic machine steps. The verifier checks and executes exactly
one transition per token.

Thus the verifier-time bound is derived from machine execution: for a
certificate of length at most p(n), the trace verifier performs at most p(n)
machine transitions. This proves the canonical computation-history form
of the verifier/NP equivalence in this explicit machine model. The source
paper's abstract solution-space is not thereby identified with the finite
action-trace space; that separate representation premise was refuted as
derivable in Source_Index_Countermodel.
\<close>

end
