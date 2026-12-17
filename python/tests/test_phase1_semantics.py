"""Tests for Phase 1's finite source and decision-language models."""
from fractions import Fraction
import sys
from pathlib import Path
import unittest

PYTHON_ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(PYTHON_ROOT))

from phase1.source_semantics import (  # noqa: E402
    SourceSemanticsModel,
    empty_space_under_specification_model,
)
from phase1.decision_languages import (  # noqa: E402
    certificate_represents_language_on_finite_domain,
    has_certificate,
    solutions_to_obtained_problems,
    source_decision_bridge_is_exact,
)


class SourceSemanticsTests(unittest.TestCase):
    def test_empty_space_model_is_structurally_valid(self):
        model = empty_space_under_specification_model()
        self.assertEqual(model.consistency_errors(), [])

    def test_problem_and_solution_domains_are_separate(self):
        model = empty_space_under_specification_model()
        self.assertIn("Y", model.problems)
        self.assertIn("X", model.solutions)
        self.assertNotIn("X", model.problems)
        self.assertNotIn("Y", model.solutions)

    def test_valid_solution_pair_is_recorded(self):
        model = empty_space_under_specification_model()
        self.assertTrue(model.is_valid_pair("Y", "X"))

    def test_proposition_1_1_is_not_assumed(self):
        model = empty_space_under_specification_model()
        self.assertFalse(model.proposition_1_1_holds("Y", "X"))

    def test_theorem_1_6_is_not_assumed(self):
        model = empty_space_under_specification_model()
        self.assertFalse(model.theorem_1_6_holds("Y", "X"))

    def test_problem_space_member_must_be_a_subproblem(self):
        model = SourceSemanticsModel(
            problems=frozenset({"Y", "V"}),
            solutions=frozenset({"X"}),
            solves=frozenset({("X", "Y")}),
            subproblems=frozenset(),
            problem_spaces={("Y", "X"): frozenset({"V"})},
            solution_spaces={("Y", "X"): frozenset()},
        )
        self.assertTrue(
            any("not recorded as a subproblem" in error
                for error in model.consistency_errors())
        )

    def test_spaces_require_a_valid_solving_pair(self):
        model = SourceSemanticsModel(
            problems=frozenset({"Y"}),
            solutions=frozenset({"X"}),
            solves=frozenset(),
            subproblems=frozenset(),
            problem_spaces={("Y", "X"): frozenset()},
            solution_spaces={("Y", "X"): frozenset()},
        )
        self.assertTrue(
            any("not in solves" in error for error in model.consistency_errors())
        )

    def test_problem_complexity_is_cardinality_not_running_time(self):
        model = SourceSemanticsModel(
            problems=frozenset({"Y", "V"}),
            solutions=frozenset({"X"}),
            solves=frozenset({("X", "Y")}),
            subproblems=frozenset({("V", "Y")}),
            problem_spaces={("Y", "X"): frozenset({"V"})},
            solution_spaces={("Y", "X"): frozenset({"X"})},
        )
        self.assertEqual(model.problem_space_complexity("Y", "X"), 1)

    def test_solution_index_and_entropy_use_positive_finite_index(self):
        model = SourceSemanticsModel(
            problems=frozenset({"Y"}),
            solutions=frozenset({"X", "W"}),
            solves=frozenset({("X", "Y")}),
            subproblems=frozenset(),
            problem_spaces={("Y", "X"): frozenset()},
            solution_spaces={("Y", "X"): frozenset({"X", "W"})},
        )
        self.assertEqual(model.solution_space_index("Y", "X"), 2)
        self.assertEqual(model.solution_space_entropy("Y", "X"), Fraction(1, 2))

    def test_entropy_is_undefined_for_empty_solution_space(self):
        model = empty_space_under_specification_model()
        self.assertIsNone(model.solution_space_entropy("Y", "X"))


class DecisionLanguageTests(unittest.TestCase):
    def test_yes_instance_has_a_verifying_certificate(self):
        verifier = lambda instance, cert: (instance, cert) == ("a", "witness-a")
        self.assertTrue(has_certificate(verifier, "a", {"witness-a"}))

    def test_no_instance_has_no_verifying_certificate_in_finite_model(self):
        verifier = lambda instance, cert: (instance, cert) == ("a", "witness-a")
        self.assertFalse(has_certificate(verifier, "b", {"witness-a"}))

    def test_finite_verifier_represents_language_exactly(self):
        language = frozenset({"a", "c"})
        instances = {"a", "b", "c"}
        certificates = {"wa", "wc"}
        verifier = lambda x, w: (x, w) in {("a", "wa"), ("c", "wc")}
        self.assertTrue(
            certificate_represents_language_on_finite_domain(
                language, instances, certificates, verifier
            )
        )

    def test_incorrect_verifier_fails_exactness_check(self):
        language = frozenset({"a"})
        instances = {"a", "b"}
        certificates = {"w"}
        verifier = lambda x, w: True
        self.assertFalse(
            certificate_represents_language_on_finite_domain(
                language, instances, certificates, verifier
            )
        )

    def test_solution_to_original_problem_is_in_derived_space_if_it_is_obtained(self):
        solves = frozenset({("X", "Y")})
        result = solutions_to_obtained_problems(
            frozenset({"Y"}), solves
        )
        self.assertIn("X", result)

    def test_solution_to_original_problem_is_not_automatically_in_derived_space(self):
        solves = frozenset({("X", "Y")})
        result = solutions_to_obtained_problems(
            frozenset(), solves
        )
        self.assertNotIn("X", result)


    def test_source_decision_bridge_accepts_exact_finite_representation(self):
        problems = {"Y", "N"}
        solutions = {"X"}
        solves = frozenset({("X", "Y")})
        problem_encodings = {"Y": "yes-input", "N": "no-input"}
        solution_encodings = {"X": "witness"}
        language = frozenset({"yes-input"})
        certificates = {"witness"}
        verifier = lambda instance, cert: (instance, cert) == ("yes-input", "witness")
        self.assertTrue(
            source_decision_bridge_is_exact(
                problems, solutions, solves, problem_encodings,
                solution_encodings, language, certificates, verifier
            )
        )

    def test_source_decision_bridge_rejects_language_mismatch(self):
        problems = {"Y", "N"}
        solutions = {"X"}
        solves = frozenset({("X", "Y")})
        problem_encodings = {"Y": "yes-input", "N": "no-input"}
        solution_encodings = {"X": "witness"}
        language = frozenset({"yes-input", "no-input"})
        certificates = {"witness"}
        verifier = lambda instance, cert: (instance, cert) == ("yes-input", "witness")
        self.assertFalse(
            source_decision_bridge_is_exact(
                problems, solutions, solves, problem_encodings,
                solution_encodings, language, certificates, verifier
            )
        )

    def test_source_decision_bridge_requires_total_encodings(self):
        self.assertFalse(
            source_decision_bridge_is_exact(
                {"Y"}, {"X"}, frozenset({("X", "Y")}),
                {}, {"X": "witness"}, frozenset({"yes-input"}),
                {"witness"}, lambda _instance, _cert: True
            )
        )


    def test_source_decision_bridge_rejects_unmapped_verifier_witness(self):
        problems = {"Y"}
        solutions = {"X"}
        solves = frozenset({("X", "Y")})
        problem_encodings = {"Y": "yes-input"}
        solution_encodings = {"X": "witness"}
        language = frozenset({"yes-input"})
        certificates = {"witness", "spurious"}
        verifier = lambda instance, cert: instance == "yes-input" and cert in certificates
        self.assertFalse(
            source_decision_bridge_is_exact(
                problems, solutions, solves, problem_encodings,
                solution_encodings, language, certificates, verifier
            )
        )



if __name__ == "__main__":
    unittest.main()
