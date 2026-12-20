"""Finite models for the Phase 2 source-space audit.

Problem spaces and solution spaces are modeled as independent set-valued
operators, matching the Phase 1 abstraction. Their membership is not inferred
from a new required/obtained relation. These finite models are counterexample
search and regression tools, not general proofs.
"""
from __future__ import annotations

from dataclasses import dataclass
from fractions import Fraction
from typing import FrozenSet, Iterable


Pair = tuple[str, str]
Triple = tuple[str, str, str]


@dataclass(frozen=True, slots=True)
class FiniteAuditModel:
    problems: FrozenSet[str]
    solutions: FrozenSet[str]
    solves: FrozenSet[Pair]  # (solution, problem)
    subproblems: FrozenSet[Pair]  # (subproblem, containing problem)
    problem_spaces: FrozenSet[Triple]  # (target, supplied solution, member problem)
    solution_spaces: FrozenSet[Triple]  # (target, supplied solution, member solution)

    def __post_init__(self) -> None:
        for solution, problem in self.solves:
            if solution not in self.solutions or problem not in self.problems:
                raise ValueError("solves contains an element outside its carrier")
        for child, parent in self.subproblems:
            if child not in self.problems or parent not in self.problems:
                raise ValueError("subproblem relation contains an unknown problem")
        valid = self.valid_pairs()
        for target, supplied, member in self.problem_spaces:
            if target not in self.problems or member not in self.problems:
                raise ValueError("problem space contains an unknown problem")
            if supplied not in self.solutions:
                raise ValueError("problem space contains an unknown solution")
            if (target, supplied) not in valid:
                raise ValueError("problem space is defined for a non-solution pair")
            if (member, target) not in self.subproblems:
                raise ValueError("problem-space member is not a subproblem of its target")
        for target, supplied, member in self.solution_spaces:
            if target not in self.problems or member not in self.solutions:
                raise ValueError("solution space contains an unknown element")
            if supplied not in self.solutions:
                raise ValueError("solution space contains an unknown supplied solution")
            if (target, supplied) not in valid:
                raise ValueError("solution space is defined for a non-solution pair")

    def valid_pairs(self) -> FrozenSet[tuple[str, str]]:
        return frozenset((problem, solution) for solution, problem in self.solves)

    def _require_valid_pair(self, target: str, supplied: str) -> None:
        if (target, supplied) not in self.valid_pairs():
            raise ValueError("supplied solution does not solve target")

    def problem_space(self, target: str, supplied: str) -> FrozenSet[str]:
        self._require_valid_pair(target, supplied)
        return frozenset(
            member for problem, solution, member in self.problem_spaces
            if problem == target and solution == supplied
        )

    def solution_space(self, target: str, supplied: str) -> FrozenSet[str]:
        self._require_valid_pair(target, supplied)
        return frozenset(
            member for problem, solution, member in self.solution_spaces
            if problem == target and solution == supplied
        )

    def proposition_1_1_self_membership_holds(self) -> bool:
        """Check source Proposition 1.1 on every valid solved pair."""
        return all(
            solution in self.solution_space(problem, solution)
            for solution, problem in self.solves
        )

    def theorem_1_6_holds(self) -> bool:
        return all(
            target in self.problem_space(target, supplied)
            for target, supplied in self.valid_pairs()
        )

    def theorem_1_6_failure_witnesses(self) -> FrozenSet[tuple[str, str]]:
        return frozenset(
            (target, supplied)
            for target, supplied in self.valid_pairs()
            if target not in self.problem_space(target, supplied)
        )

    def global_nonmembership_assumption_holds(self) -> bool:
        return all(
            target not in self.problem_space(target, supplied)
            for target, supplied in self.valid_pairs()
        )

    def solved_problem_coverage_holds(self) -> bool:
        for problem in self.problems:
            if not any(solved_problem == problem for _, solved_problem in self.solves):
                continue
            covered = any(
                member == problem and (target, supplied) in self.valid_pairs()
                for target, supplied, member in self.problem_spaces
            )
            if not covered:
                return False
        return True

    def problem_to_solution_space_bridge_holds(self) -> bool:
        for target, supplied, member_problem in self.problem_spaces:
            for candidate, solved_problem in self.solves:
                if solved_problem == member_problem:
                    if candidate not in self.solution_space(target, supplied):
                        return False
        return True

    def problem_space_composition_holds(self) -> bool:
        for outer_target, outer_solution, middle in self.problem_spaces:
            for supplied, solved_problem in self.solves:
                if solved_problem != middle:
                    continue
                for target, solution, final_member in self.problem_spaces:
                    if target == middle and solution == supplied:
                        if final_member not in self.problem_space(
                            outer_target, outer_solution
                        ):
                            return False
        return True

    def solution_space_composition_holds(self) -> bool:
        """If x is in an outer S-space and solves y, then S_y(x) is included."""
        for outer_target, outer_solution, middle_solution in self.solution_spaces:
            outer_space = self.solution_space(outer_target, outer_solution)
            for solved_solution, middle_problem in self.solves:
                if solved_solution != middle_solution:
                    continue
                nested_space = self.solution_space(middle_problem, middle_solution)
                if not nested_space.issubset(outer_space):
                    return False
        return True

    def every_problem_space_member_is_solvable(self) -> bool:
        for target, supplied, member_problem in self.problem_spaces:
            if (target, supplied) not in self.valid_pairs():
                continue
            if not any(problem == member_problem for _, problem in self.solves):
                return False
        return True

    def proposition_1_2_hypotheses_hold(
        self, *, outer_target: str, outer_solution: str,
        middle_target: str, middle_solution: str,
    ) -> bool:
        self._require_valid_pair(outer_target, outer_solution)
        self._require_valid_pair(middle_target, middle_solution)
        return (
            middle_solution in self.solution_space(outer_target, outer_solution)
            and middle_target in self.problem_space(outer_target, outer_solution)
            and (middle_solution, middle_target) in self.solves
        )

    def proposition_1_2_problem_space_inclusion_holds(
        self, *, outer_target: str, outer_solution: str,
        middle_target: str, middle_solution: str,
    ) -> bool:
        return self.problem_space(middle_target, middle_solution).issubset(
            self.problem_space(outer_target, outer_solution)
        )

    def proposition_1_2_solution_space_inclusion_holds(
        self, *, outer_target: str, outer_solution: str,
        middle_target: str, middle_solution: str,
    ) -> bool:
        return self.solution_space(middle_target, middle_solution).issubset(
            self.solution_space(outer_target, outer_solution)
        )


@dataclass(frozen=True, slots=True)
class FiniteRelation:
    """Finite relation with orientation (subproblem, containing problem)."""

    elements: FrozenSet[str]
    relation: FrozenSet[Pair]

    def __post_init__(self) -> None:
        for left, right in self.relation:
            if left not in self.elements or right not in self.elements:
                raise ValueError("relation contains an element outside its carrier")

    def holds(self, left: str, right: str) -> bool:
        return (left, right) in self.relation

    def proper_subproblem(self, child: str, parent: str) -> bool:
        return child != parent and self.holds(child, parent)

    def reducible(self, problem: str) -> bool:
        return any(
            self.proper_subproblem(child, problem)
            and not any(self.proper_subproblem(grandchild, child)
                        for grandchild in self.elements)
            for child in self.elements
        )

    def irreducible(self, problem: str) -> bool:
        return all(
            any(self.proper_subproblem(grandchild, child)
                for grandchild in self.elements)
            for child in self.elements
            if self.proper_subproblem(child, problem)
        )

    def minimal_subproblem(self, candidate: str, parent: str) -> bool:
        return (
            self.proper_subproblem(candidate, parent)
            and all(
                self.holds(candidate, other)
                for other in self.elements
                if self.proper_subproblem(other, parent) and other != candidate
            )
        )

    def maximal_proper_subproblem(self, candidate: str, parent: str) -> bool:
        return (
            self.proper_subproblem(candidate, parent)
            and all(
                self.holds(other, candidate)
                for other in self.elements
                if self.proper_subproblem(other, parent) and other != candidate
            )
        )

    def is_reflexive(self) -> bool:
        return all(self.holds(x, x) for x in self.elements)

    def is_transitive(self) -> bool:
        return not any(
            self.holds(x, y) and self.holds(y, z) and not self.holds(x, z)
            for x in self.elements for y in self.elements for z in self.elements
        )

    def is_antisymmetric(self) -> bool:
        return all(
            not (self.holds(x, y) and self.holds(y, x)) or x == y
            for x in self.elements for y in self.elements
        )

    def is_total(self) -> bool:
        return all(
            self.holds(x, y) or self.holds(y, x)
            for x in self.elements for y in self.elements
        )


def mutual_providing(relation: Iterable[Pair], x: str, y: str) -> bool:
    pairs = set(relation)
    return (x, y) in pairs and (y, x) in pairs


def equivalence_class(relation: Iterable[Pair], representative: str,
                      carrier: Iterable[str]) -> FrozenSet[str]:
    pairs = set(relation)
    return frozenset(x for x in carrier if (x, representative) in pairs)


def growing_solution_space(index: int) -> FrozenSet[int]:
    """The finite set S_index = {0, ..., index} used by the entropy model."""
    if index < 0:
        raise ValueError("the finite solution-space index must be nonnegative")
    return frozenset(range(index + 1))


def entropy_for_index(index: int) -> Fraction:
    if index <= 0:
        raise ValueError("the reciprocal entropy requires a positive index")
    return Fraction(1, index)


def entropy_index_below(epsilon: Fraction) -> tuple[int, Fraction]:
    """Return a positive index whose exact reciprocal is below epsilon."""
    epsilon = Fraction(epsilon)
    if epsilon <= 0:
        raise ValueError("epsilon must be positive")
    index = epsilon.denominator // epsilon.numerator + 1
    return index, Fraction(1, index)


def theorem_1_6_mixed_countermodel() -> FiniteAuditModel:
    problems = frozenset({"A", "B"})
    solutions = frozenset({"xA", "xB"})
    solves = frozenset({("xA", "A"), ("xB", "B")})
    subproblems = frozenset({("A", "A"), ("A", "B"), ("B", "B")})
    problem_spaces = frozenset({("B", "xB", "A"), ("B", "xB", "B")})
    return FiniteAuditModel(
        problems, solutions, solves, subproblems, problem_spaces, frozenset()
    )


def uncovered_problem_countermodel() -> FiniteAuditModel:
    return FiniteAuditModel(
        problems=frozenset({"A"}),
        solutions=frozenset({"xA"}),
        solves=frozenset({("xA", "A")}),
        subproblems=frozenset({("A", "A")}),
        problem_spaces=frozenset(),
        solution_spaces=frozenset(),
    )


def proposition_1_2_countermodel() -> FiniteAuditModel:
    problems = frozenset({"A", "B", "C"})
    solutions = frozenset({"xA", "xB", "xC"})
    solves = frozenset({("xA", "A"), ("xB", "B"), ("xC", "C")})
    subproblems = frozenset({
        ("A", "A"), ("C", "A"),
        ("A", "B"), ("B", "B"), ("C", "B"),
        ("C", "C"),
    })
    problem_spaces = frozenset({
        ("A", "xA", "A"), ("A", "xA", "C"),
        ("B", "xB", "A"), ("B", "xB", "B"),
        ("C", "xC", "C"),
    })
    solution_spaces = frozenset({
        ("A", "xA", "xA"), ("A", "xA", "xC"),
        ("B", "xB", "xA"), ("B", "xB", "xB"),
        ("C", "xC", "xC"),
    })
    return FiniteAuditModel(
        problems, solutions, solves, subproblems, problem_spaces, solution_spaces
    )


def proposition_1_3_countermodel() -> FiniteAuditModel:
    problems = frozenset({"V", "Y"})
    solutions = frozenset({"u"})
    solves = frozenset({("u", "V")})
    subproblems = frozenset({("V", "V"), ("Y", "V"), ("Y", "Y")})
    problem_spaces = frozenset({("V", "u", "Y")})
    return FiniteAuditModel(
        problems, solutions, solves, subproblems, problem_spaces, frozenset()
    )


def theorem_1_6_mixed_countermodel_with_proposition_1_1() -> FiniteAuditModel:
    """Theorem 1.6 countermodel strengthened to satisfy source Proposition 1.1."""
    base = theorem_1_6_mixed_countermodel()
    return FiniteAuditModel(
        problems=base.problems,
        solutions=base.solutions,
        solves=base.solves,
        subproblems=base.subproblems,
        problem_spaces=base.problem_spaces,
        solution_spaces=frozenset({
            ("A", "xA", "xA"),
            ("B", "xB", "xB"),
        }),
    )


def proposition_1_3_countermodel_with_proposition_1_1() -> FiniteAuditModel:
    """Proposition 1.3 countermodel with S_V(U) = {U}, satisfying Proposition 1.1."""
    base = proposition_1_3_countermodel()
    return FiniteAuditModel(
        problems=base.problems,
        solutions=base.solutions,
        solves=base.solves,
        subproblems=base.subproblems,
        problem_spaces=base.problem_spaces,
        solution_spaces=frozenset({("V", "u", "u")}),
    )


def proposition_1_4_antisymmetry_countermodel() -> FiniteRelation:
    elements = frozenset({"V", "Y", "Z"})
    relation = frozenset({
        ("V", "V"), ("Y", "Y"), ("Z", "Z"),
        ("Y", "V"), ("Z", "V"), ("Y", "Z"), ("Z", "Y"),
    })
    return FiniteRelation(elements, relation)


def proposition_1_4_transitivity_countermodel() -> FiniteRelation:
    elements = frozenset({"V", "Y", "Z"})
    relation = frozenset({
        ("V", "V"), ("Y", "Y"), ("Z", "Z"),
        ("Z", "Y"), ("Y", "V"),
    })
    return FiniteRelation(elements, relation)


def enumerate_two_problem_space_interpretations() -> list[FiniteAuditModel]:
    """Exhaust all 16 problem-space assignments on two valid pairs and two problems."""
    problems = frozenset({"A", "B"})
    solutions = frozenset({"xA", "xB"})
    solves = frozenset({("xA", "A"), ("xB", "B")})
    subproblems = frozenset(
        (left, right) for left in problems for right in problems
    )
    possible: tuple[Triple, ...] = tuple(
        (target, supplied, required)
        for target, supplied in (("A", "xA"), ("B", "xB"))
        for required in ("A", "B")
    )
    models: list[FiniteAuditModel] = []
    for mask in range(1 << len(possible)):
        problem_spaces = frozenset(
            item for i, item in enumerate(possible) if mask & (1 << i)
        )
        models.append(FiniteAuditModel(
            problems, solutions, solves, subproblems,
            problem_spaces, frozenset()
        ))
    return models
