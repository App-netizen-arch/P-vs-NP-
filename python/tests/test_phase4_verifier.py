from __future__ import annotations

import unittest
from pathlib import Path
import sys

PYTHON_ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(PYTHON_ROOT))

from phase4.verifier_models import (  # noqa: E402
    PolynomialBound,
    audit_finite_domain,
    binary_candidate_aggregate_work,
    binary_words_up_to,
    contains_one_certificate,
    contains_one_language,
    make_contains_one_verifier,
)


class PolynomialBoundTests(unittest.TestCase):
    def test_bound_evaluates_input_length_polynomial(self) -> None:
        bound = PolynomialBound(3, 2)
        self.assertEqual(bound.at(4), 75)
        self.assertTrue(bound.covers(75, 4))
        self.assertFalse(bound.covers(76, 4))

    def test_invalid_bound_parameters_are_rejected(self) -> None:
        for args in ((-1, 2), (1, -1), (True, 1), (1, False)):
            with self.subTest(args=args), self.assertRaises(ValueError):
                PolynomialBound(*args)

    def test_negative_input_lengths_are_rejected(self) -> None:
        with self.assertRaises(ValueError):
            PolynomialBound(1, 1).at(-1)


class VerifierSemanticsTests(unittest.TestCase):
    def setUp(self) -> None:
        self.verifier = make_contains_one_verifier()

    def test_witness_for_yes_instance_is_accepted(self) -> None:
        instance = b"\x00\x00\x01\x00"
        certificate = contains_one_certificate(instance)
        self.assertIsNotNone(certificate)
        result = self.verifier.run(instance, certificate)
        self.assertTrue(result.accepted)
        self.assertTrue(result.certificate_length_within_bound)
        self.assertTrue(result.runtime_within_bound)

    def test_no_certificate_exists_for_no_instance_in_example(self) -> None:
        instance = b"\x00\x00\x00"
        candidates = binary_words_up_to(4)
        self.assertFalse(any(self.verifier.run(instance, cert).accepted
                             for cert in candidates))

    def test_oversized_certificate_is_rejected_before_runner(self) -> None:
        verifier = self.verifier
        instance = b"\x00"
        oversized = b"\x01" * (verifier.certificate_bound.at(len(instance)) + 1)
        result = verifier.run(instance, oversized)
        self.assertFalse(result.accepted)
        self.assertFalse(result.certificate_length_within_bound)
        self.assertTrue(result.runtime_within_bound)
        self.assertEqual(result.steps, 1)

    def test_finite_domain_soundness_completeness_and_runtime(self) -> None:
        instances = binary_words_up_to(4)
        certificates = binary_words_up_to(5)
        audit = audit_finite_domain(
            self.verifier, instances, certificates, contains_one_language
        )
        self.assertEqual(audit.inputs_checked, len(instances))
        self.assertEqual(audit.yes_instances + audit.no_instances, len(instances))
        self.assertEqual(audit.certificate_checks, len(instances) * len(certificates))
        self.assertTrue(audit.sound_on_samples)
        self.assertTrue(audit.complete_on_samples)
        self.assertTrue(audit.runtime_bound_holds_on_samples)

    def test_witness_constructor_is_complete_for_small_yes_instances(self) -> None:
        for instance in binary_words_up_to(5):
            certificate = contains_one_certificate(instance)
            if contains_one_language(instance):
                self.assertIsNotNone(certificate)
                result = self.verifier.run(instance, certificate)
                self.assertTrue(result.accepted)
            else:
                self.assertIsNone(certificate)


class AggregateCardinalityTests(unittest.TestCase):

    def test_binary_candidate_count_identity_across_sizes(self) -> None:
        for n in range(12):
            candidates = binary_words_up_to(n)
            work = binary_candidate_aggregate_work(n)
            expected = 2 ** (n + 1) - 1
            self.assertEqual(len(candidates), expected)
            self.assertEqual(len(set(candidates)), expected)
            self.assertEqual(work["candidate_count"], expected)
            self.assertEqual(work["aggregate_steps"], expected * (n + 1))

    def test_candidate_count_multiplies_per_certificate_cost(self) -> None:
        work = binary_candidate_aggregate_work(5)
        self.assertEqual(work["candidate_count"], 2**6 - 1)
        self.assertEqual(work["steps_per_candidate"], 6)
        self.assertEqual(work["aggregate_steps"], (2**6 - 1) * 6)
        self.assertGreater(work["aggregate_steps"], work["steps_per_candidate"])


if __name__ == "__main__":
    unittest.main()
