"""Independent regression tests for Phase 2 abstract-space countermodels."""
from contextlib import redirect_stdout
from fractions import Fraction
from io import StringIO
from pathlib import Path
import sys
import unittest

PYTHON_ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(PYTHON_ROOT))

from phase2.audit_model import (  # noqa: E402
    FiniteRelation,
    entropy_for_index,
    entropy_index_below,
    growing_solution_space,
    enumerate_two_problem_space_interpretations,
    equivalence_class,
    mutual_providing,
    proposition_1_2_countermodel,
    proposition_1_3_countermodel,
    proposition_1_4_antisymmetry_countermodel,
    proposition_1_4_transitivity_countermodel,
    theorem_1_6_mixed_countermodel,
    theorem_1_6_mixed_countermodel_with_proposition_1_1,
    proposition_1_3_countermodel_with_proposition_1_1,
    uncovered_problem_countermodel,
) 
from phase2.countermodels import run as run_countermodel_inventory  # noqa: E402


class Theorem16AuditTests(unittest.TestCase):
    def test_problem_space_members_must_be_subproblems(self):
        from phase2.audit_model import FiniteAuditModel
        with self.assertRaises(ValueError):
            FiniteAuditModel(
                problems=frozenset({"A", "B"}),
                solutions=frozenset({"xA"}),
                solves=frozenset({("xA", "A")}),
                subproblems=frozenset({("A", "A")}),
                problem_spaces=frozenset({("A", "xA", "B")}),
                solution_spaces=frozenset(),
            )

    def test_negation_of_universal_theorem_is_not_global_failure(self):
        model = theorem_1_6_mixed_countermodel()
        self.assertEqual(
            model.theorem_1_6_failure_witnesses(),
            frozenset({("A", "xA")}),
        )
        self.assertFalse(model.theorem_1_6_holds())
        self.assertFalse(model.global_nonmembership_assumption_holds())

    def test_theorem_1_6_failure_persists_when_proposition_1_1_is_satisfied(self):
        model = theorem_1_6_mixed_countermodel_with_proposition_1_1()
        self.assertTrue(model.proposition_1_1_self_membership_holds())
        self.assertFalse(model.theorem_1_6_holds())
        self.assertEqual(
            model.theorem_1_6_failure_witnesses(),
            frozenset({("A", "xA")}),
        )
        self.assertFalse(model.problem_to_solution_space_bridge_holds())

    def test_mixed_model_still_satisfies_solved_problem_coverage(self):
        self.assertTrue(theorem_1_6_mixed_countermodel().solved_problem_coverage_holds())

    def test_solved_problem_coverage_is_an_independent_condition(self):
        model = uncovered_problem_countermodel()
        self.assertIn(("xA", "A"), model.solves)
        self.assertFalse(model.solved_problem_coverage_holds())

    def test_required_to_obtained_bridge_is_not_automatic(self):
        model = theorem_1_6_mixed_countermodel()
        self.assertIn("A", model.problem_space("B", "xB"))
        self.assertIn(("xA", "A"), model.solves)
        self.assertNotIn("xA", model.solution_space("B", "xB"))
        self.assertFalse(model.problem_to_solution_space_bridge_holds())

    def test_problem_space_composition_is_not_automatic(self):
        model = proposition_1_2_countermodel()
        self.assertFalse(model.problem_space_composition_holds())

    def test_spaces_reject_pairs_that_are_not_solutions(self):
        model = theorem_1_6_mixed_countermodel()
        with self.assertRaises(ValueError):
            model.problem_space("A", "xB")


class Proposition12And13Tests(unittest.TestCase):
    def test_proposition_1_2_hypotheses_do_not_imply_problem_space_inclusion(self):
        model = proposition_1_2_countermodel()
        self.assertTrue(model.proposition_1_2_hypotheses_hold(
            outer_target="B", outer_solution="xB",
            middle_target="A", middle_solution="xA",
        ))
        self.assertEqual(model.problem_space("A", "xA"), frozenset({"A", "C"}))
        self.assertEqual(model.problem_space("B", "xB"), frozenset({"A", "B"}))
        self.assertFalse(model.proposition_1_2_problem_space_inclusion_holds(
            outer_target="B", outer_solution="xB",
            middle_target="A", middle_solution="xA",
        ))

    def test_common_solution_member_does_not_imply_solution_space_inclusion(self):
        model = proposition_1_2_countermodel()
        self.assertIn("xA", model.solution_space("A", "xA"))
        self.assertIn("xA", model.solution_space("B", "xB"))
        self.assertFalse(model.proposition_1_2_solution_space_inclusion_holds(
            outer_target="B", outer_solution="xB",
            middle_target="A", middle_solution="xA",
        ))

    def test_solution_space_composition_is_not_automatic(self):
        model = proposition_1_2_countermodel()
        self.assertIn("xA", model.solution_space("B", "xB"))
        self.assertIn(("xA", "A"), model.solves)
        self.assertIn("xC", model.solution_space("A", "xA"))
        self.assertNotIn("xC", model.solution_space("B", "xB"))
        self.assertFalse(model.solution_space_composition_holds())

    def test_proposition_1_2_countermodel_has_coherent_total_subproblem_order(self):
        model = proposition_1_2_countermodel()
        order = FiniteRelation(
            elements=frozenset({"A", "B", "C"}),
            relation=frozenset({
                ("A", "A"), ("B", "B"), ("C", "C"),
                ("C", "A"), ("A", "B"), ("C", "B"),
            }),
        )
        self.assertTrue(order.is_reflexive())
        self.assertTrue(order.is_transitive())
        self.assertTrue(order.is_antisymmetric())
        self.assertTrue(order.is_total())
        self.assertTrue(all(
            order.holds(member, target)
            for target, _solution, member in model.problem_spaces
        ))
        self.assertFalse(model.problem_space_composition_holds())

    def test_non_strict_inclusion_does_not_establish_proper_inclusion(self):
        left = frozenset({"shared"})
        right = frozenset({"shared"})
        self.assertTrue(left.issubset(right))
        self.assertFalse(left < right)

    def test_proposition_1_2_countermodel_already_satisfies_proposition_1_1(self):
        self.assertTrue(
            proposition_1_2_countermodel().proposition_1_1_self_membership_holds()
        )

    def test_proposition_1_3_failure_persists_when_proposition_1_1_is_satisfied(self):
        model = proposition_1_3_countermodel_with_proposition_1_1()
        self.assertTrue(model.proposition_1_1_self_membership_holds())
        self.assertEqual(model.solution_space("V", "u"), frozenset({"u"}))
        self.assertIn("Y", model.problem_space("V", "u"))
        self.assertFalse(any(problem == "Y" for _, problem in model.solves))
        self.assertFalse(model.every_problem_space_member_is_solvable())

    def test_proposition_1_3_required_problem_can_be_unsolvable(self):
        model = proposition_1_3_countermodel()
        self.assertIn(("u", "V"), model.solves)
        self.assertIn("Y", model.problem_space("V", "u"))
        self.assertFalse(any(problem == "Y" for _, problem in model.solves))
        self.assertFalse(model.every_problem_space_member_is_solvable())


class OrderAndEquivalenceTests(unittest.TestCase):
    def test_reducibility_and_irreducibility_are_complements(self):
        relation = FiniteRelation(
            elements=frozenset({"V", "Y", "Z"}),
            relation=frozenset({
                ("V", "V"), ("Y", "Y"), ("Z", "Z"),
                ("Y", "V"), ("Z", "Y"),
            }),
        )
        for problem in relation.elements:
            self.assertNotEqual(relation.reducible(problem), relation.irreducible(problem))

    def test_proposition_1_4_fails_without_antisymmetry(self):
        model = proposition_1_4_antisymmetry_countermodel()
        self.assertTrue(model.is_reflexive())
        self.assertTrue(model.is_transitive())
        self.assertFalse(model.is_antisymmetric())
        self.assertTrue(model.minimal_subproblem("Y", "V"))
        self.assertTrue(model.proper_subproblem("Z", "Y"))
        self.assertFalse(model.reducible("V"))

    def test_proposition_1_4_fails_without_transitivity(self):
        model = proposition_1_4_transitivity_countermodel()
        self.assertTrue(model.is_reflexive())
        self.assertFalse(model.is_transitive())
        self.assertTrue(model.is_antisymmetric())
        self.assertTrue(model.minimal_subproblem("Y", "V"))
        self.assertTrue(model.proper_subproblem("Z", "Y"))
        self.assertFalse(model.reducible("V"))

    def test_mutual_providing_is_symmetric_but_need_not_be_reflexive(self):
        no_edges = frozenset()
        self.assertFalse(mutual_providing(no_edges, "A", "A"))
        relation = frozenset({("A", "B"), ("B", "A")})
        self.assertTrue(mutual_providing(relation, "A", "B"))
        self.assertTrue(mutual_providing(relation, "B", "A"))

    def test_mutual_providing_need_not_be_transitive(self):
        relation = frozenset({
            ("A", "B"), ("B", "A"),
            ("B", "C"), ("C", "B"),
        })
        self.assertTrue(mutual_providing(relation, "A", "B"))
        self.assertTrue(mutual_providing(relation, "B", "C"))
        self.assertFalse(mutual_providing(relation, "A", "C"))

    def test_equivalence_classes_overlap_only_equal_for_equivalence_relation(self):
        carrier = {"A", "B", "C"}
        equivalence = frozenset({
            ("A", "A"), ("B", "B"), ("C", "C"),
            ("A", "B"), ("B", "A"),
        })
        class_a = equivalence_class(equivalence, "A", carrier)
        class_b = equivalence_class(equivalence, "B", carrier)
        class_c = equivalence_class(equivalence, "C", carrier)
        self.assertEqual(class_a, frozenset({"A", "B"}))
        self.assertEqual(class_a, class_b)
        self.assertEqual(class_a & class_c, frozenset())


class CountermodelInventoryTests(unittest.TestCase):
    def test_countermodel_inventory_script_executes(self):
        output = StringIO()
        with redirect_stdout(output):
            run_countermodel_inventory()
        rendered = output.getvalue()
        self.assertIn("Theorem 1.6 companion satisfies Proposition 1.1:", rendered)
        self.assertIn("Proposition 1.3 companion satisfies Proposition 1.1:", rendered)


class EntropyAndEnumerationTests(unittest.TestCase):
    def test_growing_solution_spaces_are_finite_and_strictly_nested(self):
        for index in range(20):
            current = growing_solution_space(index)
            following = growing_solution_space(index + 1)
            self.assertEqual(len(current), index + 1)
            self.assertTrue(current < following)
            self.assertEqual(
                entropy_for_index(index + 1),
                Fraction(1, len(current)),
            )

    def test_growing_solution_space_rejects_negative_index(self):
        with self.assertRaises(ValueError):
            growing_solution_space(-1)

    def test_reciprocal_entropy_requires_positive_index(self):
        self.assertEqual(entropy_for_index(4), Fraction(1, 4))
        with self.assertRaises(ValueError):
            entropy_for_index(0)

    def test_positive_entropy_can_strictly_decrease(self):
        values = [entropy_for_index(n + 1) for n in range(20)]
        self.assertTrue(all(value > 0 for value in values))
        self.assertTrue(all(a > b for a, b in zip(values, values[1:])))

    def test_entropy_can_be_below_arbitrary_positive_rational_bound(self):
        bounds = (
            Fraction(1, 2), Fraction(1, 10),
            Fraction(1, 1000), Fraction(1, 10**12),
        )
        for epsilon in bounds:
            index, value = entropy_index_below(epsilon)
            self.assertGreater(index, 0)
            self.assertGreater(value, 0)
            self.assertLess(value, epsilon)

    def test_entropy_bound_rejects_nonpositive_epsilon(self):
        with self.assertRaises(ValueError):
            entropy_index_below(Fraction(0))
        with self.assertRaises(ValueError):
            entropy_index_below(Fraction(-1, 10))

    def test_two_problem_space_enumeration_is_exhaustive(self):
        models = enumerate_two_problem_space_interpretations()
        self.assertEqual(len(models), 16)
        self.assertTrue(any(m.solved_problem_coverage_holds() and not m.theorem_1_6_holds()
                            for m in models))
        self.assertTrue(any(m.theorem_1_6_holds() for m in models))


if __name__ == "__main__":
    unittest.main()
