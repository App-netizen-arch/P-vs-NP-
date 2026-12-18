"""Exhaustive enumeration of tiny required-relation structures."""
from __future__ import annotations

from phase2.audit_model import enumerate_two_problem_required_relations


def run() -> list[dict[str, object]]:
    models = enumerate_two_problem_required_relations()
    return [
        {
            "required_for": sorted(model.required_for),
            "theorem_1_6": model.theorem_1_6_holds(),
            "coverage": model.solved_problem_coverage_holds(),
            "bridge": model.required_to_obtained_bridge_holds(),
        }
        for model in models
    ]


if __name__ == "__main__":
    for index, model in enumerate(run()):
        print(index, model)
