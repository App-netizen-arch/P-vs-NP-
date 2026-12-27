"""Reproducible exact-arithmetic experiments for Phase 3.

Run from the repository root with:
    python -m python.phase3.sum_experiments
or directly with:
    python python/phase3/sum_experiments.py
"""
from __future__ import annotations

from fractions import Fraction

try:
    from .complexity_models import (
        finite_proposition_22_algebraic_countermodel,
        geometric_prop22_countermodel,
        positive_integer_prefix_costs,
    )
except ImportError:  # direct script execution
    from complexity_models import (
        finite_proposition_22_algebraic_countermodel,
        geometric_prop22_countermodel,
        positive_integer_prefix_costs,
    )


def run() -> dict[str, object]:
    algebraic = finite_proposition_22_algebraic_countermodel()
    geometric = geometric_prop22_countermodel(prefix=40)
    integer_runtime_prefix = positive_integer_prefix_costs(lambda _i: 1, 100)

    assert algebraic["resolution_total"] == algebraic["verification_total"]
    assert algebraic["cross_condition"] is True
    assert algebraic["no_diagonal_equilibrium"] is True
    assert geometric["cross_inequalities_checked"] is True
    assert geometric["diagonal_inequalities_checked"] is True
    assert geometric["resolution_limit"] == Fraction(1)
    assert geometric["verification_limit"] == Fraction(1)
    assert integer_runtime_prefix == 100

    return {
        "finite_algebraic_countermodel": algebraic,
        "countable_geometric_pattern": geometric,
        "positive_integer_runtime_prefix_sum": integer_runtime_prefix,
    }


if __name__ == "__main__":
    for label, result in run().items():
        print(f"{label}: {result}")
