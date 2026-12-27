from __future__ import annotations

import unittest
from pathlib import Path
import sys

PYTHON_ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(PYTHON_ROOT))

from phase5.map_models import (  # noqa: E402
    bounded_map_on_subspaces,
    compatibility_without_merger_example,
    induced_cover_compact,
    is_compatible,
)
from phase5.isotope_experiments import (  # noqa: E402
    corrected_map_bound_characterization,
    global_map_weight_bound_holds,
    isotope_axioms_hold,
    positive_ratio_bound_holds,
    zero_isotope_countermodel,
    zero_preserving,
)


class InducedCoverTests(unittest.TestCase):
    def test_finite_induced_cover_is_covered(self) -> None:
        self.assertTrue(induced_cover_compact({1, 2}, [{1}, {2}, {3}]))

    def test_missing_cover_piece_is_not_compact(self) -> None:
        self.assertFalse(induced_cover_compact({1, 2}, [{1}]))

    def test_empty_space_has_empty_finite_subcover(self) -> None:
        self.assertTrue(induced_cover_compact(set(), []))

    def test_bounded_map_is_local_to_tested_subspaces(self) -> None:
        self.assertTrue(
            bounded_map_on_subspaces(
                {0, 1, 2}, [{0, 1}, {2}, set()], lambda value: value
            )
        )


class CompatibilityAndMergerTests(unittest.TestCase):
    def test_compatibility_does_not_imply_merger(self) -> None:
        compatible, merger = compatibility_without_merger_example()
        self.assertTrue(compatible)
        self.assertFalse(merger)

    def test_common_space_definition(self) -> None:
        self.assertTrue(is_compatible([{1, 2}, {3}], 1, 2))
        self.assertFalse(is_compatible([{1}, {2}], 1, 2))


class IsotopeTests(unittest.TestCase):
    def test_zero_isotope_satisfies_literal_isotope_axioms(self) -> None:
        carrier = {"a", "b", "c"}
        self.assertTrue(isotope_axioms_hold(carrier, lambda _x: 0.0, [("a", "b", "c")]))

    def test_zero_input_is_omitted_from_ratio_but_not_global_bound(self) -> None:
        model = zero_isotope_countermodel()
        self.assertTrue(model["positive_ratio_bound"])
        self.assertFalse(model["zero_preserving"])
        self.assertFalse(model["global_bound"])

    def test_positive_ratio_plus_zero_preservation_yields_global_bound(self) -> None:
        domain = {"a", "b"}
        function = lambda value: value
        input_iso = lambda value: 0.0 if value == "a" else 2.0
        output_iso = lambda value: 0.0 if value == "a" else 5.0
        coefficient = 3.0
        self.assertTrue(positive_ratio_bound_holds(
            domain, function, input_iso, output_iso, coefficient
        ))
        self.assertTrue(zero_preserving(domain, function, input_iso, output_iso))
        self.assertTrue(global_map_weight_bound_holds(
            domain, function, input_iso, output_iso, coefficient
        ))
        self.assertTrue(corrected_map_bound_characterization(
            domain, function, input_iso, output_iso, coefficient
        ))

    def test_characterization_detects_missing_zero_preservation(self) -> None:
        domain = {"z"}
        self.assertTrue(corrected_map_bound_characterization(
            domain, lambda value: value, lambda _x: 0.0,
            lambda _x: 1.0, 1.0
        ))


if __name__ == "__main__":
    unittest.main()
