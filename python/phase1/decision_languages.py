"""Finite semantic helpers for conventional decision languages and certificates.

This layer is intentionally separate from the source's abstract Problem and
Solution types. It models language membership and certificate relations only;
it does not model encodings' lengths, machine execution, or polynomial time.
"""
from __future__ import annotations

from collections.abc import Callable, Iterable
from typing import Mapping, TypeVar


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

def source_decision_bridge_is_exact(
    problems: Iterable[Problem],
    solutions: Iterable[Solution],
    solves: frozenset[tuple[Solution, Problem]],
    problem_encodings: Mapping[Problem, Instance],
    solution_encodings: Mapping[Solution, Certificate],
    language: frozenset[Instance],
    certificates: Iterable[Certificate],
    verifier: Verifier,
) -> bool:
    """Check a proposed source-to-language bridge on a finite test domain.

    For every source problem, this checks agreement among (i) existence of a
    source solution, (ii) membership of its encoding in the proposed language,
    and (iii) existence of a verifier-accepted certificate in the supplied
    finite certificate pool. It also checks that each encoded source solution
    verifies its corresponding problem.

    This is an executable finite-domain audit only. It does not establish a
    general representation theorem, an encoding-length bound, or polynomial
    verifier runtime. The source paper supplies none of the maps or bridge
    conditions; callers must provide them explicitly.
    """
    problem_values = tuple(problems)
    solution_values = tuple(solutions)
    certificate_values = tuple(certificates)

    if any(problem not in problem_encodings for problem in problem_values):
        return False
    if any(solution not in solution_encodings for solution in solution_values):
        return False

    for problem in problem_values:
        encoded_problem = problem_encodings[problem]
        source_has_solution = any(
            (solution, problem) in solves for solution in solution_values
        )
        language_accepts = encoded_problem in language
        verifier_accepts = any(
            verifier(encoded_problem, certificate)
            for certificate in certificate_values
        )

        if not (source_has_solution == language_accepts == verifier_accepts):
            return False

        for solution in solution_values:
            if (solution, problem) in solves and not verifier(
                encoded_problem, solution_encodings[solution]
            ):
                return False

        # Soundness on the supplied finite certificate pool: an accepted
        # certificate must be the encoding of at least one source solution.
        for certificate in certificate_values:
            if verifier(encoded_problem, certificate) and not any(
                (solution, problem) in solves
                and solution_encodings[solution] == certificate
                for solution in solution_values
            ):
                return False

    return True

