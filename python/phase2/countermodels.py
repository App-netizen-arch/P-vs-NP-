"""Construct and display the first finite Phase 2 countermodels."""
from __future__ import annotations

try:
    from .audit_model import (
        embedding_countermodel,
        entropy,
        entropy_sequence_is_strictly_decreasing,
        theorem_1_6_mixed_countermodel,
        uncovered_solved_problem_countermodel,
    )
except ImportError:  # Support direct execution from the python/phase2 directory.
    from audit_model import (
        embedding_countermodel,
        entropy,
        entropy_sequence_is_strictly_decreasing,
        theorem_1_6_mixed_countermodel,
        uncovered_solved_problem_countermodel,
    )


def run() -> dict[str, object]:
    mixed = theorem_1_6_mixed_countermodel()
    uncovered = uncovered_solved_problem_countermodel()
    embedding = embedding_countermodel()
    left = embedding.solution_space("A", "xA")
    right = embedding.solution_space("B", "xB")
    return {
        "mixed_model_theorem_1_6": mixed.theorem_1_6_holds(),
        "mixed_model_coverage": mixed.solved_problem_coverage_holds(),
        "mixed_model_failed_pairs": sorted(mixed.failed_target_pairs()),
        "mixed_model_successful_pairs": sorted(mixed.successful_target_pairs()),
        "uncovered_model_coverage": uncovered.solved_problem_coverage_holds(),
        "embedding_left_solution_space": sorted(left),
        "embedding_right_solution_space": sorted(right),
        "shared_membership": bool(left.intersection(right)),
        "claimed_embedding_holds": left.issubset(right),
        "embedding_theorem_1_6_holds": embedding.theorem_1_6_holds(),
        "embedding_coverage_holds": embedding.solved_problem_coverage_holds(),
        "embedding_coherence_holds": embedding.required_problem_subproblem_coherence_holds(),
        "embedding_subproblem_order_laws": {
            "reflexive": embedding.subproblem_relation_is_reflexive(),
            "transitive": embedding.subproblem_relation_is_transitive(),
            "antisymmetric": embedding.subproblem_relation_is_antisymmetric(),
            "total": embedding.subproblem_relation_is_total(),
        },
        "required_relation_composition_holds": embedding.required_relation_composition_holds(),
        "proposition_1_2_hypotheses_hold": embedding.proposition_1_2_hypotheses_hold(
            "A", "xA", "B", "xB"
        ),
        "proposition_1_2_problem_space_inclusion_holds": (
            embedding.problem_space("A", "xA").issubset(
                embedding.problem_space("B", "xB")
            )
        ),
        "entropy_first_values": [str(entropy(n)) for n in range(6)],
        "entropy_strictly_decreases": entropy_sequence_is_strictly_decreasing(20),
    }


if __name__ == "__main__":
    for key, value in run().items():
        print(f"{key}: {value}")
