"""Finite semantic helpers for conventional decision languages and certificates.

This layer is intentionally separate from the source's abstract Problem and
Solution types. It models language membership and certificate relations only;
it does not model encodings' lengths, machine execution, or polynomial time.
"""
from __future__ import annotations

from collections.abc import Callable, Iterable
from typing import TypeVar


Instance = str
Certificate = str
Verifier = Callable[[Instance, Certificate], bool]
Problem = TypeVar("Problem")
Solution = TypeVar("Solution")


def is_yes_instance(language: frozenset[Instance], instance: Instance) -> bool:
    return instance in language


def has_certificate(
    verifier: Verifier,
    instance: Instance,
    certificates: Iterable[Certificate],
) -> bool:
    return any(verifier(instance, certificate) for certificate in certificates)


def certificate_represents_language_on_finite_domain(
    language: frozenset[Instance],
    instances: Iterable[Instance],
    certificates: Iterable[Certificate],
    verifier: Verifier,
) -> bool:
    """Check exact yes/no representation on a finite test domain.

    Passing this finite check is not a proof of correctness for all strings,
    and says nothing about verifier running time or certificate length.
    """
    certificate_pool = tuple(certificates)
    return all(
        (instance in language)
        == has_certificate(verifier, instance, certificate_pool)
        for instance in instances
    )


def solutions_to_obtained_problems(
    obtained_problems: frozenset[Problem],
    solves: frozenset[tuple[Solution, Problem]],
) -> frozenset[Solution]:
    """Finite analogue of Definition 1.3, given an explicit obtained-problem relation.

    The source text does not define which problems are 'obtained'. The caller
    must supply that set; this function does not infer it from solves.
    """
    return frozenset(
        solution
        for solution, problem in solves
        if problem in obtained_problems
    )
