"""Phase 2 finite audits of Theorem 1.6's proof steps."""
from fractions import Fraction
import sys
import unittest
from pathlib import Path

PYTHON_ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(PYTHON_ROOT))

from phase2.audit_model import (  # noqa: E402
    embedding_countermodel,
    entropy,
    entropy_sequence_is_strictly_decreasing,
    entropy_tends_below_every_positive_bound,
    enumerate_two_problem_required_relations,
    shared_membership_does_not_imply_subset,
    theorem_1_6_mixed_countermodel,
    uncovered_solved_problem_countermodel,
)


class Phase2Theorem16AuditTests(unittest.TestCase):
    def test_theorem_1_6_has_a_finite_counterinterpretation(self):
        model = theorem_1_6_mixed_countermodel()
        self.assertFalse(model.theorem_1_6_holds())
        self.assertIn(("A", "xA"), model.failed_target_pairs())

    def test_pointwise_failure_does_not_mean_every_pair_fails(self):
        model = theorem_1_6_mixed_countermodel()
        self.assertIn(("A", "xA"), model.failed_target_pairs())
        self.assertIn(("B", "xB"), model.successful_target_pairs())

    def test_coverage_can_hold_even_when_theorem_1_6_fails(self):
        model = theorem_1_6_mixed_countermodel()
        self.assertTrue(model.solved_problem_coverage_holds())
        self.assertFalse(model.theorem_1_6_holds())

    def test_coverage_is_not_implied_by_the_base_semantics(self):
        model = uncovered_solved_problem_countermodel()
        self.assertFalse(model.solved_problem_coverage_holds())
        self.assertFalse(model.theorem_1_6_holds())

    def test_required_to_obtained_bridge_is_not_automatic(self):
        model = theorem_1_6_mixed_countermodel()
        no_obtained_relation = type(model)(
            problems=model.problems,
            solutions=model.solutions,
            solves=model.solves,
            required_for=model.required_for,
            obtained=frozenset(),
        )
        self.assertFalse(no_obtained_relation.required_to_obtained_bridge_holds())

    def test_solution_space_embedding_is_not_implied_by_a_shared_element(self):
        model = embedding_countermodel()
        left = model.solution_space("A", "xA")
        right = model.solution_space("B", "xB")
        self.assertIn("xA", left)
        self.assertIn("xA", right)
        self.assertEqual(left, frozenset({"xA", "xC"}))
        self.assertEqual(right, frozenset({"xA", "xB"}))
        self.assertFalse(left.issubset(right))
        self.assertTrue(
            shared_membership_does_not_imply_subset(left, right, "xA")
        )

    def test_embedding_model_satisfies_theorem_1_6_and_coverage(self):
        model = embedding_countermodel()
        self.assertTrue(model.theorem_1_6_holds())
        self.assertTrue(model.solved_problem_coverage_holds())
        self.assertTrue(model.required_problem_subproblem_coherence_holds())

    def test_embedding_subproblem_relation_is_a_total_partial_order(self):
        model = embedding_countermodel()
        self.assertTrue(model.subproblem_relation_is_reflexive())
        self.assertTrue(model.subproblem_relation_is_transitive())
        self.assertTrue(model.subproblem_relation_is_antisymmetric())
        self.assertTrue(model.subproblem_relation_is_total())

    def test_order_laws_do_not_force_required_relation_composition(self):
        model = embedding_countermodel()
        self.assertTrue(model.required_problem_subproblem_coherence_holds())
        self.assertFalse(model.required_relation_composition_holds())

    def test_proposition_1_2_hypotheses_do_not_entail_problem_space_inclusion(self):
        model = embedding_countermodel()
        self.assertTrue(
            model.proposition_1_2_hypotheses_hold(
                outer_target="A",
                outer_solution="xA",
                inner_target="B",
                inner_solution="xB",
            )
        )
        left = model.problem_space("A", "xA")
        right = model.problem_space("B", "xB")
        self.assertEqual(left, frozenset({"A", "C"}))
        self.assertEqual(right, frozenset({"A", "B"}))
        self.assertFalse(left.issubset(right))
        self.assertFalse(
            model.solution_space("A", "xA").issubset(
                model.solution_space("B", "xB")
            )
        )

    def test_inclusion_does_not_imply_proper_inclusion(self):
        left = frozenset({"x"})
        right = frozenset({"x"})
        self.assertTrue(left.issubset(right))
        self.assertFalse(left < right)

    def test_entropy_sequence_is_positive_and_strictly_decreasing(self):
        values = [entropy(n) for n in range(25)]
        self.assertTrue(all(value > 0 for value in values))
        self.assertTrue(entropy_sequence_is_strictly_decreasing(25))
        self.assertEqual(values[:5], [
            Fraction(1, 1), Fraction(1, 2), Fraction(1, 3),
            Fraction(1, 4), Fraction(1, 5),
        ])

    def test_entropy_values_can_be_arbitrarily_small(self):
        for epsilon in (
            Fraction(1, 2),
            Fraction(1, 10),
            Fraction(1, 1000),
            Fraction(1, 10**9),
        ):
            index, value = entropy_tends_below_every_positive_bound(epsilon)
            self.assertGreater(index, 0)
            self.assertGreater(value, 0)
            self.assertLess(value, epsilon)

    def test_entropy_rejects_nonpositive_bounds(self):
        with self.assertRaises(ValueError):
            entropy_tends_below_every_positive_bound(Fraction(0, 1))
        with self.assertRaises(ValueError):
            entropy_tends_below_every_positive_bound(Fraction(-1, 10))

    def test_tiny_relation_enumeration_is_exhaustive_for_its_carrier(self):
        models = enumerate_two_problem_required_relations()
        self.assertEqual(len(models), 16)
        self.assertTrue(any(
            model.solved_problem_coverage_holds()
            and not model.theorem_1_6_holds()
            for model in models
        ))
        self.assertTrue(any(model.theorem_1_6_holds() for model in models))


if __name__ == "__main__":
    unittest.main()
