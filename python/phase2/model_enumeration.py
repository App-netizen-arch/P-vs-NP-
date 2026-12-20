"""Exhaustive enumeration of tiny abstract problem-space assignments."""
from __future__ import annotations

from pathlib import Path
import sys

PYTHON_ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(PYTHON_ROOT))

from phase2.audit_model import enumerate_two_problem_space_interpretations  # noqa: E402


def run() -> list[dict[str, object]]:
    models = enumerate_two_problem_space_interpretations()
    return [
        {
            "problem_spaces": sorted(model.problem_spaces),
            "theorem_1_6": model.theorem_1_6_holds(),
            "coverage": model.solved_problem_coverage_holds(),
            "problem_to_solution_space_bridge": model.problem_to_solution_space_bridge_holds(),
        }
        for model in models
    ]


if __name__ == "__main__":
    for index, model in enumerate(run()):
        print(index, model)
