"""Print a compact inventory of the Phase 2 countermodels."""
from __future__ import annotations

from pathlib import Path
import sys

PYTHON_ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(PYTHON_ROOT))

from phase2.audit_model import (
    enumerate_two_problem_required_relations,
    proposition_1_2_countermodel,
    proposition_1_4_antisymmetry_countermodel,
    proposition_1_4_transitivity_countermodel,
    theorem_1_6_mixed_countermodel,
    uncovered_problem_countermodel,
)


def run() -> None:
    theorem_model = theorem_1_6_mixed_countermodel()
    uncovered = uncovered_problem_countermodel()
    prop12 = proposition_1_2_countermodel()
    antisym = proposition_1_4_antisymmetry_countermodel()
    trans = proposition_1_4_transitivity_countermodel()
    models = enumerate_two_problem_required_relations()

    print("Theorem 1.6 mixed model:")
    print("  failures:", sorted(theorem_model.theorem_1_6_failure_witnesses()))
    print("  stronger global-failure premise:",
          theorem_model.global_nonmembership_assumption_holds())
    print("  solved-problem coverage:", theorem_model.solved_problem_coverage_holds())
    print("Coverage countermodel:", uncovered.solved_problem_coverage_holds())
    print("Proposition 1.2 inclusion:",
          prop12.proposition_1_2_problem_space_inclusion_holds(
              outer_target="B", outer_solution="xB",
              middle_target="A", middle_solution="xA"))
    print("Proposition 1.4 antisymmetry model:",
          "minimal=", antisym.minimal_subproblem("Y", "V"),
          "reducible=", antisym.reducible("V"),
          "antisymmetric=", antisym.is_antisymmetric())
    print("Proposition 1.4 transitivity model:",
          "minimal=", trans.minimal_subproblem("Y", "V"),
          "reducible=", trans.reducible("V"),
          "transitive=", trans.is_transitive())
    print("Exhaustive two-problem models:", len(models))
    print("  coverage without Theorem 1.6:",
          sum(m.solved_problem_coverage_holds() and not m.theorem_1_6_holds()
              for m in models))


if __name__ == "__main__":
    run()
