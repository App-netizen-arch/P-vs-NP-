"""Print a compact inventory of the Phase 2 abstract-space countermodels."""
from __future__ import annotations

from pathlib import Path
import sys

PYTHON_ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(PYTHON_ROOT))

from phase2.audit_model import (  # noqa: E402
    FiniteRelation,
    enumerate_two_problem_space_interpretations,
    proposition_1_2_countermodel,
    proposition_1_3_countermodel,
    proposition_1_4_antisymmetry_countermodel,
    proposition_1_4_transitivity_countermodel,
    theorem_1_6_mixed_countermodel,
    theorem_1_6_mixed_countermodel_with_proposition_1_1,
    proposition_1_3_countermodel_with_proposition_1_1,
    uncovered_problem_countermodel,
)


def run() -> None:
    theorem_model = theorem_1_6_mixed_countermodel()
    theorem_p11 = theorem_1_6_mixed_countermodel_with_proposition_1_1()
    uncovered = uncovered_problem_countermodel()
    prop12 = proposition_1_2_countermodel()
    prop13 = proposition_1_3_countermodel()
    prop13_p11 = proposition_1_3_countermodel_with_proposition_1_1()
    antisym = proposition_1_4_antisymmetry_countermodel()
    trans = proposition_1_4_transitivity_countermodel()
    models = enumerate_two_problem_space_interpretations()
    order = FiniteRelation(prop12.problems, prop12.subproblems)

    print("Theorem 1.6 mixed abstract-space model:")
    print("  failure witnesses:", sorted(theorem_model.theorem_1_6_failure_witnesses()))
    print("  stronger global-failure premise:",
          theorem_model.global_nonmembership_assumption_holds())
    print("  solved-problem coverage:", theorem_model.solved_problem_coverage_holds())
    print("  required-to-obtained bridge:", theorem_model.problem_to_solution_space_bridge_holds())
    print("Theorem 1.6 companion satisfies Proposition 1.1:",
          theorem_p11.proposition_1_1_self_membership_holds())
    print("  Theorem 1.6 still fails:", not theorem_p11.theorem_1_6_holds())
    print("  Bridge still fails:", not theorem_p11.problem_to_solution_space_bridge_holds())
    print("Coverage countermodel:", uncovered.solved_problem_coverage_holds())
    print("Proposition 1.2 hypotheses:",
          prop12.proposition_1_2_hypotheses_hold(
              outer_target="B", outer_solution="xB",
              middle_target="A", middle_solution="xA"))
    print("Proposition 1.2 problem-space inclusion:",
          prop12.proposition_1_2_problem_space_inclusion_holds(
              outer_target="B", outer_solution="xB",
              middle_target="A", middle_solution="xA"))
    print("Proposition 1.2 coherent total order:",
          order.is_reflexive(), order.is_transitive(),
          order.is_antisymmetric(), order.is_total())
    print("Proposition 1.2 space composition:", prop12.problem_space_composition_holds())
    print("Proposition 1.3 required problem solvable:", prop13.every_problem_space_member_is_solvable())
    print("Proposition 1.3 companion satisfies Proposition 1.1:",
          prop13_p11.proposition_1_1_self_membership_holds())
    print("  S_V(U):", sorted(prop13_p11.solution_space("V", "u")))
    print("  Required Y remains unsolvable:",
          not any(problem == "Y" for _, problem in prop13_p11.solves))
    print("Proposition 1.4 antisymmetry model:",
          "minimal=", antisym.minimal_subproblem("Y", "V"),
          "reducible=", antisym.reducible("V"),
          "antisymmetric=", antisym.is_antisymmetric())
    print("Proposition 1.4 transitivity model:",
          "minimal=", trans.minimal_subproblem("Y", "V"),
          "reducible=", trans.reducible("V"),
          "transitive=", trans.is_transitive())
    print("Exhaustive two-problem space interpretations:", len(models))
    print("  coverage without Theorem 1.6:",
          sum(m.solved_problem_coverage_holds() and not m.theorem_1_6_holds()
              for m in models))


if __name__ == "__main__":
    run()
