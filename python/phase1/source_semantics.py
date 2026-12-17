"""Finite executable interpretation of the manuscript's source-level vocabulary.

This module is a finite-model tool, not a complexity-theory proof system.
It records problem/solution types separately and treats the induced spaces as
set-valued data because the manuscript does not give a fully operational
membership construction for them.
"""
from __future__ import annotations

from dataclasses import dataclass
from fractions import Fraction
from typing import Generic, Hashable, Mapping, TypeVar

Problem = TypeVar("Problem", bound=Hashable)
Solution = TypeVar("Solution", bound=Hashable)


@dataclass(frozen=True)
class SourceSemanticsModel(Generic[Problem, Solution]):
    """A finite model of the source's abstract problem/solution vocabulary.

    solves contains (solution, problem) pairs.
    subproblems contains (subproblem, parent_problem) pairs.
    The space maps are keyed by (problem, solution).

    The model enforces the source-relevant typing and the implication
    member(P_Y(X), V) => V is a subproblem of Y. It intentionally does not
    impose Y in P_Y(X) or X in S_Y(X): these are separately stated claims
    (Theorem 1.6 and Proposition 1.1 in the manuscript).
    """

    problems: frozenset[Problem]
    solutions: frozenset[Solution]
    solves: frozenset[tuple[Solution, Problem]]
    subproblems: frozenset[tuple[Problem, Problem]]
    problem_spaces: Mapping[tuple[Problem, Solution], frozenset[Problem]]
    solution_spaces: Mapping[tuple[Problem, Solution], frozenset[Solution]]

    def consistency_errors(self) -> list[str]:
        errors: list[str] = []

        for solution, problem in self.solves:
            if solution not in self.solutions:
                errors.append(f"solves relation contains unknown solution: {solution!r}")
            if problem not in self.problems:
                errors.append(f"solves relation contains unknown problem: {problem!r}")

        for child, parent in self.subproblems:
            if child not in self.problems or parent not in self.problems:
                errors.append(
                    f"subproblem relation contains unknown problem pair: {(child, parent)!r}"
                )

        valid_pairs = {(problem, solution) for solution, problem in self.solves}

        for label, spaces in (
            ("problem_spaces", self.problem_spaces),
            ("solution_spaces", self.solution_spaces),
        ):
            for pair in spaces:
                if pair not in valid_pairs:
                    errors.append(
                        f"{label} contains a pair that is not in solves: {pair!r}"
                    )

        missing_problem_spaces = valid_pairs - set(self.problem_spaces)
        missing_solution_spaces = valid_pairs - set(self.solution_spaces)
        if missing_problem_spaces:
            errors.append(
                f"missing problem spaces for valid pairs: {sorted(map(repr, missing_problem_spaces))}"
            )
        if missing_solution_spaces:
            errors.append(
                f"missing solution spaces for valid pairs: {sorted(map(repr, missing_solution_spaces))}"
            )

        for (parent, _solution), members in self.problem_spaces.items():
            for member in members:
                if member not in self.problems:
                    errors.append(
                        f"problem space contains unknown problem {member!r} for {parent!r}"
                    )
                if (member, parent) not in self.subproblems:
                    errors.append(
                        f"problem-space member {member!r} is not recorded as a subproblem of {parent!r}"
                    )

        for (problem, _solution), members in self.solution_spaces.items():
            for member in members:
                if member not in self.solutions:
                    errors.append(
                        f"solution space contains unknown solution {member!r} for {problem!r}"
                    )

        return errors

    def is_valid_pair(self, problem: Problem, solution: Solution) -> bool:
        return (solution, problem) in self.solves

    def proposition_1_1_holds(self, problem: Problem, solution: Solution) -> bool:
        return solution in self.solution_spaces.get((problem, solution), frozenset())

    def theorem_1_6_holds(self, problem: Problem, solution: Solution) -> bool:
        return problem in self.problem_spaces.get((problem, solution), frozenset())

    def problem_space_complexity(self, problem: Problem, solution: Solution) -> int:
        """Finite-model cardinality C[P_Y(X)], not algorithmic time."""
        return len(self.problem_spaces[(problem, solution)])

    def solution_space_index(self, problem: Problem, solution: Solution) -> int:
        """Finite-model cardinality I[S_Y(X)]."""
        return len(self.solution_spaces[(problem, solution)])

    def solution_space_entropy(
        self, problem: Problem, solution: Solution
    ) -> Fraction | None:
        """Return 1/index exactly when the finite index is positive."""
        index = self.solution_space_index(problem, solution)
        return Fraction(1, index) if index > 0 else None


def empty_space_under_specification_model() -> SourceSemanticsModel[str, str]:
    """A valid finite model where both self-membership claims fail.

    It is a countermodel to the minimal formal interface, not a claim that
    the author's intended natural-language definitions are false.
    """
    return SourceSemanticsModel(
        problems=frozenset({"Y"}),
        solutions=frozenset({"X"}),
        solves=frozenset({("X", "Y")}),
        subproblems=frozenset(),
        problem_spaces={("Y", "X"): frozenset()},
        solution_spaces={("Y", "X"): frozenset()},
    )
