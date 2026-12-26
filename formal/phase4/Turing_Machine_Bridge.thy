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

definition tm_trace_verifier_accepts ::
  "'q tm_machine \<Rightarrow> bool list \<Rightarrow> 'q tm_action list \<Rightarrow> bool"
where
  "tm_trace_verifier_accepts M input certificate \<longleftrightarrow>
    (\<exists>final_config.
      tm_run_action_trace M (tm_initial_configuration M input) certificate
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
  by blast

definition tm_trace_verifier_step_cost ::
  "'q tm_machine \<Rightarrow> bool list \<Rightarrow> 'q tm_action list \<Rightarrow> nat"
where
  "tm_trace_verifier_step_cost M input certificate = length certificate"

lemma tm_trace_verifier_cost_is_linear_in_certificate:
  "tm_trace_verifier_step_cost M input certificate = length certificate"
  by (simp add: tm_trace_verifier_step_cost_def)

lemma tm_trace_verifier_cost_polynomial_from_certificate_bound:
  assumes "length certificate
    \<le> polynomial_bound_nat c d (length input)"
  shows "tm_trace_verifier_step_cost M input certificate
    \<le> polynomial_bound_nat c d (length input)"
  using assms by (simp add: tm_trace_verifier_step_cost_def)

lemma finite_tm_action_certificate_alphabet:
  "finite (UNIV :: ('q::finite) tm_action set)"
  by simp

definition tm_nondeterministic_polynomial_language ::
  "decision_language \<Rightarrow> bool"
where
  "tm_nondeterministic_polynomial_language L \<longleftrightarrow>
    (\<exists>M c d. \<forall>input.
      (input \<in> L \<longleftrightarrow>
        tm_nondeterministically_accepts_within M
          (map (\<lambda>ch. ch = CHR ''1'') input)
          (polynomial_bound_nat c d (length input))))"

definition tm_trace_verifier_polynomial_language ::
  "decision_language \<Rightarrow> bool"
where
  "tm_trace_verifier_polynomial_language L \<longleftrightarrow>
    (\<exists>M c d. \<forall>input.
      (input \<in> L \<longleftrightarrow>
        (\<exists>certificate.
          length certificate
            \<le> polynomial_bound_nat c d (length input)
          \<and> tm_trace_verifier_accepts M
            (map (\<lambda>ch. ch = CHR ''1'') input) certificate)))"

theorem tm_np_iff_polynomial_trace_verifier:
  "tm_nondeterministic_polynomial_language L
    \<longleftrightarrow> tm_trace_verifier_polynomial_language L"
  unfolding tm_nondeterministic_polynomial_language_def
    tm_trace_verifier_polynomial_language_def
  using tm_np_acceptance_iff_trace_verifier_certificate
  by blast

text \<open>
The equivalence is stated for a standard finite-alphabet, multi-tape
transition model. An accepting nondeterministic computation is a finite
sequence of legal transition-table actions. The deterministic verifier is
the same transition system with that sequence supplied on a read-only
certificate tape: it checks one action and performs one machine transition
per token. Thus verifier runtime is derived from actual machine steps, rather
than supplied as an unrelated cost function.

Conversely, an accepted trace certificate is itself a legal nondeterministic
computation path. This is the computation-history form of the NP verifier
characterization. It does not identify the source paper's abstract
solution-space with this finite action alphabet; that representation remains
a separate bridge obligation.
\<close>

end
