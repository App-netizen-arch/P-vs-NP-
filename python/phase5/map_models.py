"""Finite audit models for the Phase 5 induced-map definitions.

These functions check finite supplied sets only. They do not decide the
source's universal or asymptotic claims for arbitrary infinite spaces.
"""
from __future__ import annotations

from collections.abc import Callable, Iterable
from itertools import combinations
from typing import TypeVar

T = TypeVar("T")
U = TypeVar("U")
V = TypeVar("V")


def induced_cover_compact(space: set[T], basis: Iterable[set[T]]) -> bool:
    """Whether a finite supplied family has a finite subcover of space."""
    members = tuple(frozenset(item) for item in basis)
    if not space:
        return True
    for size in range(1, len(members) + 1):
        for choice in combinations(members, size):
            covered: set[T] = set()
            for item in choice:
                covered.update(item)
            if space <= covered:
                return True
    return False


def bounded_map_on_subspaces(
    domain: set[T],
    bounded_subspaces: Iterable[set[T]],
    function: Callable[[T], U],
) -> bool:
    """Check the local finite-image condition on finite supplied subspaces."""
    for subspace in bounded_subspaces:
        if subspace <= domain:
            image = {function(item) for item in subspace}
            if not isinstance(image, set):  # defensive invariant
                return False
    return True


def is_compatible(
    induced_spaces: Iterable[set[T]], left: T, right: T
) -> bool:
    """Source compatibility: two points belong to a common induced space."""
    return any(left in space and right in space for space in induced_spaces)


def has_merger(
    carrier: set[T],
    proper_subproblem: Callable[[T, T], bool],
    left: T,
    right: T,
) -> bool:
    """A parent whose exact set of proper subproblems is {left, right}."""
    if left == right or left not in carrier or right not in carrier:
        return False
    for parent in carrier:
        proper = {item for item in carrier if proper_subproblem(item, parent)}
        if proper == {left, right}:
            return True
    return False


def compatibility_without_merger_example() -> tuple[bool, bool]:
    """Finite witness: common-space compatibility without a merger."""
    carrier = {"A", "B"}
    spaces = [carrier]
    no_proper_relation = lambda _child, _parent: False
    return (
        is_compatible(spaces, "A", "B"),
        has_merger(carrier, no_proper_relation, "A", "B"),
    )
