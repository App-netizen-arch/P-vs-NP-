from __future__ import annotations

import unittest
from fractions import Fraction
from pathlib import Path
import sys

PYTHON_ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(PYTHON_ROOT))

from phase3.complexity_models import (  # noqa: E402
    FiniteComplexityModel,
    aggregate_on_cartesian_product,
    aggregate_on_solved_pairs,
    finite_proposition_22_algebraic_countermodel,
    geometric_prop22_countermodel,
    polynomial_bound_holds_on_samples,
    positive_integer_prefix_costs,
    strict_component_below_total,
    two_level_equilibrium_extension,
    regular_chain_cost_identity_countermodel,
    vacuous_irreducibility_countermodel,
)


class PairAndAggregateTests(unittest.TestCase):
    def test_aggregate_equality_on_same_solved_pair_set(self) -> None:
        model = FiniteComplexityModel(
            problems=frozenset({"A", "B"}),
            solutions=frozenset({"L0", "L1"}),
            solves=frozenset({("L0", "A"), ("L1", "B")}),
            resolution={
                ("A", "L0"): 1, ("A", "L1"): 2,
                ("B", "L0"): 4, ("B", "L1"): 1,
            },
            verification={
                ("A", "L0"): 1, ("A", "L1"): 3,
                ("B", "L0"): 5, ("B", "L1"): 1,
            },
        )
        self.assertTrue(model.all_solved_pairs_are_in_equilibrium())
        self.assertEqual(model.aggregate_resolution(model.solved_pairs), 2)
        self.assertEqual(model.aggregate_verification(model.solved_pairs), 2)
        self.assertTrue(model.aggregate_equilibrium_on(model.solved_pairs))

    def test_cartesian_aggregate_not_implied_by_solved_pair_equality(self) -> None:
        problems = ["A", "B"]
        solutions = ["L0", "L1"]
        solves = lambda solution, problem: (solution, problem) in {
            ("L0", "A"), ("L1", "B")
        }
        cr = lambda problem, solution: {
            ("A", "L0"): 1, ("A", "L1"): 2,
            ("B", "L0"): 4, ("B", "L1"): 1,
        }[(problem, solution)]
        cv = lambda problem, solution: {
            ("A", "L0"): 1, ("A", "L1"): 3,
            ("B", "L0"): 5, ("B", "L1"): 1,
        }[(problem, solution)]
        solved_cr = aggregate_on_solved_pairs(problems, solutions, solves, cr)
        solved_cv = aggregate_on_solved_pairs(problems, solutions, solves, cv)
        all_cr = aggregate_on_cartesian_product(problems, solutions, cr)
        all_cv = aggregate_on_cartesian_product(problems, solutions, cv)
        self.assertEqual((solved_cr, solved_cv), (2, 2))
        self.assertEqual((all_cr, all_cv), (8, 10))
        self.assertNotEqual(all_cr, all_cv)

    def test_strict_component_inequality_needs_positive_remainder(self) -> None:
        self.assertTrue(strict_component_below_total(Fraction(3), Fraction(2)))
        self.assertFalse(strict_component_below_total(Fraction(3), Fraction(0)))
        with self.assertRaises(ValueError):
            strict_component_below_total(Fraction(3), Fraction(-1))


class TransferAndSeriesTests(unittest.TestCase):
    def test_proposition_22_finite_algebraic_countermodel(self) -> None:
        result = finite_proposition_22_algebraic_countermodel()
        self.assertEqual(result["resolution_total"], result["verification_total"])
        self.assertTrue(result["cross_condition"])
        self.assertTrue(result["no_diagonal_equilibrium"])

    def test_proposition_22_countable_geometric_cost_pattern(self) -> None:
        result = geometric_prop22_countermodel(prefix=80)
        self.assertTrue(result["cross_inequalities_checked"])
        self.assertTrue(result["diagonal_inequalities_checked"])
        self.assertEqual(result["resolution_limit"], Fraction(1))
        self.assertEqual(result["verification_limit"], Fraction(1))
        self.assertEqual(result["resolution_tail"], Fraction(1, 2**80))
        self.assertEqual(result["verification_tail"], Fraction(1, 3**80))

    def test_positive_integer_step_costs_force_unbounded_prefixes(self) -> None:
        count = 250
        self.assertEqual(positive_integer_prefix_costs(lambda _i: 1, count), count)
        self.assertEqual(positive_integer_prefix_costs(lambda i: i + 1, count),
                         count * (count + 1) // 2)
        with self.assertRaises(ValueError):
            positive_integer_prefix_costs(lambda _i: 0, count)

    def test_additive_equilibrium_extension_requires_layer_equilibrium(self) -> None:
        parent_r, parent_v = two_level_equilibrium_extension(4, 4, 7, 7)
        self.assertEqual(parent_r, parent_v)
        parent_r, parent_v = two_level_equilibrium_extension(4, 4, 7, 8)
        self.assertNotEqual(parent_r, parent_v)

    def test_polynomial_bound_checker_is_only_a_finite_sample_check(self) -> None:
        self.assertTrue(polynomial_bound_holds_on_samples(
            lambda n: 3 * (n + 1) ** 2,
            coefficient=3, degree=2, input_sizes=range(100),
        ))
        self.assertFalse(polynomial_bound_holds_on_samples(
            lambda n: 2 ** n,
            coefficient=100, degree=2, input_sizes=range(20),
        ))


    def test_regularity_does_not_force_theorem_2_5_tail_identity(self) -> None:
        result = regular_chain_cost_identity_countermodel()
        self.assertEqual(result["head_cost"], Fraction(1, 3))
        self.assertEqual(result["tail_cost"], Fraction(1, 6))
        self.assertEqual(result["total_cost"], Fraction(1, 2))
        self.assertFalse(result["tail_equals_head"])
        self.assertTrue(result["positive_terms"])
        self.assertTrue(result["summable"])

    def test_theorem_2_7_irreducibility_is_vacuous_without_proper_subproblems(self) -> None:
        result = vacuous_irreducibility_countermodel()
        self.assertEqual(result["proper_subproblem_count"], 0)
        self.assertTrue(result["irreducible"])
        self.assertTrue(result["solvable"])
        self.assertEqual(result["resolution_steps"], 1)
        self.assertFalse(result["theorem_2_7_disjunction_holds"])


if __name__ == "__main__":
    unittest.main()
