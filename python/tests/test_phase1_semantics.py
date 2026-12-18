"""Tests for the Phase 1 typed semantic model."""
import sys
import unittest
from pathlib import Path

PYTHON_ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(PYTHON_ROOT))

from phase1_semantics import (  # noqa: E402
    Certificate,
    DecisionLanguage,
    EncodedInput,
    FiniteProblemModel,
    Problem,
    Solution,
    verifier_accepts,
    solution_space_from_obtained,
    furnishes_via_transfer,
)


class Phase1SemanticsTests(unittest.TestCase):
    def setUp(self):
        self.whole = Problem("whole")
        self.component = Problem("component")
        self.unrelated = Problem("unrelated")
        self.whole_answer = Solution("whole-answer")
        self.component_answer = Solution("component-answer")
        self.model = FiniteProblemModel(
            problems=frozenset({self.whole, self.component, self.unrelated}),
            solutions=frozenset({self.whole_answer, self.component_answer}),
            solves=frozenset({
                (self.whole_answer, self.whole),
                (self.component_answer, self.component),
            }),
            furnishes=frozenset({(self.whole, self.component)}),
            required_for=frozenset({
                (self.whole, self.whole_answer, self.component),
            }),
        )

    def test_problem_space_contains_exact_required_problem(self):
        self.assertEqual(
            self.model.problem_space(self.whole, self.whole_answer),
            frozenset({self.component}),
        )

    def test_provided_solution_is_not_automatically_in_solution_space(self):
        self.assertFalse(
            self.model.provided_solution_has_space_witness(
                self.whole, self.whole_answer
            )
        )
        self.assertNotIn(
            self.whole_answer,
            self.model.solution_space(self.whole, self.whole_answer),
        )

    def test_solution_space_contains_solutions_to_required_problems(self):
        self.assertEqual(
            self.model.solution_space(self.whole, self.whole_answer),
            frozenset({self.component_answer}),
        )

    def test_provided_solution_enters_space_if_it_solves_a_required_problem(self):
        model_with_witness = FiniteProblemModel(
            problems=self.model.problems,
            solutions=self.model.solutions,
            solves=self.model.solves | frozenset({
                (self.whole_answer, self.component),
            }),
            furnishes=self.model.furnishes,
            required_for=self.model.required_for,
        )
        self.assertTrue(
            model_with_witness.provided_solution_has_space_witness(
                self.whole, self.whole_answer
            )
        )

    def test_subproblem_orientation_matches_source_notation(self):
        self.assertTrue(self.model.is_subproblem(self.component, self.whole))
        self.assertFalse(self.model.is_subproblem(self.whole, self.component))

    def test_proper_subproblem_excludes_equality(self):
        self.assertFalse(self.model.is_proper_subproblem(self.whole, self.whole))
        self.assertTrue(self.model.is_proper_subproblem(self.component, self.whole))

    def test_induced_spaces_require_a_valid_problem_solution_pair(self):
        with self.assertRaises(ValueError):
            self.model.problem_space(self.whole, self.component_answer)

    def test_coherent_example_has_no_required_non_subproblems(self):
        self.assertTrue(self.model.is_coherent_for(self.whole, self.whole_answer))
        self.assertEqual(
            self.model.required_problems_not_declared_subproblems(
                self.whole, self.whole_answer
            ),
            frozenset(),
        )

    def test_coherence_is_not_silently_assumed(self):
        noncoherent = FiniteProblemModel(
            problems=self.model.problems,
            solutions=self.model.solutions,
            solves=self.model.solves,
            furnishes=frozenset(),
            required_for=self.model.required_for,
        )
        self.assertFalse(noncoherent.is_coherent_for(self.whole, self.whole_answer))
        self.assertEqual(
            noncoherent.required_problems_not_declared_subproblems(
                self.whole, self.whole_answer
            ),
            frozenset({self.component}),
        )

    def test_decision_language_is_a_set_of_encoded_inputs(self):
        yes = EncodedInput("yes-instance")
        no = EncodedInput("no-instance")
        language = DecisionLanguage(frozenset({yes}))
        self.assertTrue(language.accepts(yes))
        self.assertFalse(language.accepts(no))
        self.assertNotIsInstance(yes, Problem)

    def test_certificates_have_a_distinct_python_type(self):
        item = EncodedInput("x")
        certificate = Certificate("witness")
        self.assertNotIsInstance(certificate, EncodedInput)
        self.assertNotIsInstance(item, Certificate)

    def test_verifier_relation_consumes_input_and_certificate(self):
        item = EncodedInput("x")
        witness = Certificate("proof")
        accepts_proof = lambda x, c: x.value == "x" and c.value == "proof"
        self.assertTrue(verifier_accepts(accepts_proof, item, witness))


    def test_direct_obtained_interpretation_matches_required_problem_space(self):
        obtained = frozenset({
            (self.whole, self.whole_answer, self.component),
        })
        self.assertEqual(
            solution_space_from_obtained(
                self.whole, self.whole_answer, obtained, self.model.solves
            ),
            self.model.solution_space(self.whole, self.whole_answer),
        )

    def test_obtained_relation_can_differ_from_required_problem_relation(self):
        obtained = frozenset({
            (self.whole, self.whole_answer, self.unrelated),
        })
        self.assertEqual(
            solution_space_from_obtained(
                self.whole, self.whole_answer, obtained, self.model.solves
            ),
            frozenset(),
        )
        self.assertNotEqual(
            solution_space_from_obtained(
                self.whole, self.whole_answer, obtained, self.model.solves
            ),
            self.model.solution_space(self.whole, self.whole_answer),
        )

    def test_obtained_space_requires_a_valid_target_solution_pair(self):
        with self.assertRaises(ValueError):
            solution_space_from_obtained(
                self.whole,
                self.component_answer,
                frozenset(),
                self.model.solves,
            )

    def test_proposition_1_1_follows_if_target_problem_is_required(self):
        model = FiniteProblemModel(
            problems=self.model.problems,
            solutions=self.model.solutions,
            solves=self.model.solves,
            furnishes=self.model.furnishes,
            required_for=frozenset({
                (self.whole, self.whole_answer, self.whole),
            }),
        )
        self.assertTrue(
            model.provided_solution_has_space_witness(
                self.whole, self.whole_answer
            )
        )

    def test_required_problems_may_be_a_proper_subset_of_obtained_problems(self):
        unrelated_answer = Solution("unrelated-answer")
        solves = self.model.solves | frozenset({
            (unrelated_answer, self.unrelated),
        })
        obtained = frozenset({
            (self.whole, self.whole_answer, self.component),
            (self.whole, self.whole_answer, self.unrelated),
        })
        direct_space = self.model.solution_space(
            self.whole, self.whole_answer
        )
        obtained_space = solution_space_from_obtained(
            self.whole, self.whole_answer, obtained, solves
        )
        self.assertEqual(direct_space, frozenset({self.component_answer}))
        self.assertEqual(
            obtained_space,
            frozenset({self.component_answer, unrelated_answer}),
        )
        self.assertTrue(direct_space.issubset(obtained_space))

    def test_transfer_candidate_supplies_a_solution_to_child(self):
        transfers = frozenset({
            (
                self.whole_answer,
                self.whole,
                self.component,
                self.component_answer,
            ),
        })
        self.assertTrue(
            furnishes_via_transfer(
                self.whole, self.component, self.model.solves, transfers
            )
        )

    def test_transfer_candidate_requires_a_witness_for_each_source_solution(self):
        second_answer = Solution("second-whole-answer")
        solves = self.model.solves | frozenset({
            (second_answer, self.whole),
        })
        transfers = frozenset({
            (
                self.whole_answer,
                self.whole,
                self.component,
                self.component_answer,
            ),
        })
        self.assertFalse(
            furnishes_via_transfer(
                self.whole, self.component, solves, transfers
            )
        )

    def test_transfer_candidate_rejects_a_target_not_solved_by_witness(self):
        transfers = frozenset({
            (
                self.whole_answer,
                self.whole,
                self.component,
                self.whole_answer,
            ),
        })
        self.assertFalse(
            furnishes_via_transfer(
                self.whole, self.component, self.model.solves, transfers
            )
        )

    def test_transfer_candidate_is_vacuous_without_source_solutions(self):
        self.assertTrue(
            furnishes_via_transfer(
                self.unrelated, self.component, self.model.solves, frozenset()
            )
        )

    def test_primitive_furnishes_is_not_silently_identified_with_transfer(self):
        self.assertTrue(
            self.model.is_subproblem(self.component, self.whole)
        )
        self.assertFalse(
            furnishes_via_transfer(
                self.whole, self.component, self.model.solves, frozenset()
            )
        )



if __name__ == "__main__":
    unittest.main()
