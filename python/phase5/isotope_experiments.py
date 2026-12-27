"""Finite audit models for isotope and isotope-map definitions.

The source's ratio definition ranges only over positive input-isotope
values. A bound on all inputs additionally requires zero preservation.
Finite tests are illustrations, not universal analytic proofs.
"""
from __future__ import annotations

from collections.abc import Callable, Iterable
from typing import TypeVar

T = TypeVar("T")
U = TypeVar("U")


def isotope_axioms_hold(
    carrier: set[T],
    isotope: Callable[[T], float],
    mergers: Iterable[tuple[T, T, T]],
) -> bool:
    """Check nonnegativity and merger-conditional subadditivity on a finite model."""
    if any(isotope(item) < 0 for item in carrier):
        return False
    for left, right, parent in mergers:
        if left in carrier and right in carrier and isotope(parent) > isotope(left) + isotope(right):
            return False
    return True


def positive_ratio_bound_holds(
    domain: set[T],
    function: Callable[[T], U],
    input_isotope: Callable[[T], float],
    output_isotope: Callable[[U], float],
    coefficient: float,
) -> bool:
    """Check Iso(f(x)) <= c Iso(x) only where Iso(x) is positive."""
    if coefficient <= 0:
        return False
    return all(
        output_isotope(function(item)) <= coefficient * input_isotope(item)
        for item in domain
        if input_isotope(item) > 0
    )


def zero_preserving(
    domain: set[T],
    function: Callable[[T], U],
    input_isotope: Callable[[T], float],
    output_isotope: Callable[[U], float],
) -> bool:
    return all(
        output_isotope(function(item)) == 0
        for item in domain
        if input_isotope(item) == 0
    )


def global_map_weight_bound_holds(
    domain: set[T],
    function: Callable[[T], U],
    input_isotope: Callable[[T], float],
    output_isotope: Callable[[U], float],
    coefficient: float,
) -> bool:
    if coefficient <= 0:
        return False
    return all(
        output_isotope(function(item)) <= coefficient * input_isotope(item)
        for item in domain
    )


def corrected_map_bound_characterization(
    domain: set[T],
    function: Callable[[T], U],
    input_isotope: Callable[[T], float],
    output_isotope: Callable[[U], float],
    coefficient: float,
) -> bool:
    """Test ratio bound + zero preservation iff the global inequality."""
    for item in domain:
        if input_isotope(item) < 0 or output_isotope(function(item)) < 0:
            raise ValueError("isotope values must be non-negative")
    ratio = positive_ratio_bound_holds(
        domain, function, input_isotope, output_isotope, coefficient
    )
    zero = zero_preserving(domain, function, input_isotope, output_isotope)
    global_bound = global_map_weight_bound_holds(
        domain, function, input_isotope, output_isotope, coefficient
    )
    return global_bound == (ratio and zero)


def zero_isotope_countermodel() -> dict[str, bool]:
    """The ratio condition is vacuous at zero while the all-input bound fails."""
    domain = {"z"}
    identity = lambda value: value
    input_iso = lambda _value: 0.0
    output_iso = lambda _value: 1.0
    return {
        "positive_ratio_bound": positive_ratio_bound_holds(
            domain, identity, input_iso, output_iso, 1.0
        ),
        "zero_preserving": zero_preserving(
            domain, identity, input_iso, output_iso
        ),
        "global_bound": global_map_weight_bound_holds(
            domain, identity, input_iso, output_iso, 1.0
        ),
    }
