"""Executable finite models for the Phase 1 abstract semantics.

The implementation deliberately keeps:
* the abstract solves relation,
* the source's "furnishes a solution" subproblem relation, and
* membership in the induced problem space

as separate relations. No implication between the latter two is assumed
unless a model explicitly satisfies the coherence condition.

The solution space is interpreted directly as solutions to required problems.
The supplied solution is not inserted by fiat: Proposition 1.1 is tested as
a separate claim.
"""
from __future__ import annotations

from dataclasses import dataclass
from typing import Callable, FrozenSet


@dataclass(frozen=True, slots=True)
class Problem:
    name: str


@dataclass(frozen=True, slots=True)
class Solution:
    name: str


@dataclass(frozen=True, slots=True)
class EncodedInput:
    value: str


@dataclass(frozen=True, slots=True)
class Certificate:
    value: str


Verifier = Callable[[EncodedInput, Certificate], bool]


@dataclass(frozen=True, slots=True)
class DecisionLanguage:
    """A decision language is a set of encoded inputs, not an abstract problem."""

    yes_instances: FrozenSet[EncodedInput]

    def accepts(self, item: EncodedInput) -> bool:
        return item in self.yes_instances


@dataclass(frozen=True, slots=True)
class FiniteProblemModel:
    """A finite interpretation of the source's abstract problem vocabulary.

    Relation conventions:
      solves: (solution, problem)
      furnishes: (parent_problem, furnished_subproblem)
      required_for: (target_problem, target_solution, required_problem)
    """

    problems: FrozenSet[Problem]
    solutions: FrozenSet[Solution]
    solves: FrozenSet[tuple[Solution, Problem]]
    furnishes: FrozenSet[tuple[Problem, Problem]]
    required_for: FrozenSet[tuple[Problem, Solution, Problem]]

    def __post_init__(self) -> None:
        for solution, problem in self.solves:
            if solution not in self.solutions or problem not in self.problems:
                raise ValueError("solves contains an element outside its carrier")
        for parent, child in self.furnishes:
            if parent not in self.problems or child not in self.problems:
                raise ValueError("furnishes contains an element outside the problem carrier")
        for target, solution, required in self.required_for:
            if (
                target not in self.problems
                or solution not in self.solutions
                or required not in self.problems
            ):
                raise ValueError("required_for contains an element outside its carrier")

    def solves_problem(self, solution: Solution, problem: Problem) -> bool:
        return (solution, problem) in self.solves

    def valid_pair(self, problem: Problem, solution: Solution) -> bool:
        return self.solves_problem(solution, problem)

    def _require_valid_pair(self, problem: Problem, solution: Solution) -> None:
        if not self.valid_pair(problem, solution):
            raise ValueError("the supplied solution does not solve the target problem")

    def problem_space(self, problem: Problem, solution: Solution) -> FrozenSet[Problem]:
        """P_Y(X): problems recorded as required to provide X for Y."""
        self._require_valid_pair(problem, solution)
        return frozenset(
            required
            for target, supplied, required in self.required_for
            if target == problem and supplied == solution
        )

    def solution_space(self, problem: Problem, solution: Solution) -> FrozenSet[Solution]:
        """S_Y(X): solutions to problems in P_Y(X); X is not inserted."""
        required = self.problem_space(problem, solution)
        return frozenset(
            candidate
            for candidate, solved_problem in self.solves
            if solved_problem in required
        )

    def provided_solution_has_space_witness(
        self, problem: Problem, solution: Solution
    ) -> bool:
        """Whether X itself solves at least one problem in the induced space."""
        return solution in self.solution_space(problem, solution)

    def is_subproblem(self, candidate: Problem, target: Problem) -> bool:
        """V ≤ Y means a solution to Y furnishes a solution to V."""
        return (target, candidate) in self.furnishes

    def is_proper_subproblem(self, candidate: Problem, target: Problem) -> bool:
        return self.is_subproblem(candidate, target) and candidate != target

    def required_problems_not_declared_subproblems(
        self, problem: Problem, solution: Solution
    ) -> FrozenSet[Problem]:
        """Expose, rather than hide, missing coherence between two source relations."""
        required = self.problem_space(problem, solution)
        return frozenset(
            item for item in required if not self.is_subproblem(item, problem)
        )

    def is_coherent_for(self, problem: Problem, solution: Solution) -> bool:
        return not self.required_problems_not_declared_subproblems(problem, solution)


def verifier_accepts(
    verifier: Verifier, item: EncodedInput, certificate: Certificate
) -> bool:
    """Evaluate a verifier relation; no runtime or NP bound is implied."""
    return bool(verifier(item, certificate))

def solution_space_from_obtained(
    problem: Problem,
    solution: Solution,
    obtained: FrozenSet[tuple[Problem, Solution, Problem]],
    solves: FrozenSet[tuple[Solution, Problem]],
) -> FrozenSet[Solution]:
    """Construct Definition 1.3 from a separate finite obtained-problem relation.

    The source does not explicitly identify the problems "obtained" in
    Definition 1.3 with the required problems in P_Y(X). This helper keeps
    that relation independent. Callers may test the direct identification by
    passing triples corresponding to required_for.

    Only valid target/solution pairs are accepted, matching
    FiniteProblemModel.problem_space and solution_space.
    """
    if (solution, problem) not in solves:
        raise ValueError("the supplied solution does not solve the target problem")
    return frozenset(
        candidate
        for candidate, obtained_problem in solves
        if (problem, solution, obtained_problem) in obtained
    )


def furnishes_via_transfer(
    parent: Problem,
    child: Problem,
    solves: FrozenSet[tuple[Solution, Problem]],
    transfers: FrozenSet[tuple[Solution, Problem, Problem, Solution]],
) -> bool:
    """One explicit candidate reading of "a solution to parent furnishes a
    solution to child".

    For every solution of parent, the transfer relation must supply a target
    solution of child. The source prose does not fix these quantifiers or
    define a transfer witness, so this function is not identified with the
    primitive FiniteProblemModel.furnishes relation. With no source solutions,
    the universal condition is vacuously true.
    """
    source_solutions = {
        solution for solution, solved_problem in solves
        if solved_problem == parent
    }
    return all(
        any(
            source == solution
            and source_problem == parent
            and target_problem == child
            and (target_solution, child) in solves
            for source, source_problem, target_problem, target_solution in transfers
        )
        for solution in source_solutions
    )

