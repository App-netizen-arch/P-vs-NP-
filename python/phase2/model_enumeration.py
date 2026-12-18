"""Exhaustive enumeration of the tiny two-problem Phase 2 relation space."""
from __future__ import annotations

try:
    from .audit_model import enumerate_two_problem_required_relations
except ImportError:  # Support direct execution from the python/phase2 directory.
    from audit_model import enumerate_two_problem_required_relations


def run() -> dict[str, object]:
    models = enumerate_two_problem_required_relations()
    coverage_without_theorem = [
        model for model in models
        if model.solved_problem_coverage_holds() and not model.theorem_1_6_holds()
    ]
    theorem_models = [model for model in models if model.theorem_1_6_holds()]
    return {
        "enumerated_models": len(models),
        "models_with_coverage_but_not_theorem_1_6": len(coverage_without_theorem),
        "models_satisfying_theorem_1_6": len(theorem_models),
        "example_required_for": (
            sorted(coverage_without_theorem[0].required_for)
            if coverage_without_theorem else []
        ),
    }


if __name__ == "__main__":
    for key, value in run().items():
        print(f"{key}: {value}")
