"""Finite models for the Phase 2 source-argument audit.

These routines check finite interpretations and exact rational examples. They
are countermodel search and regression tools, not proofs about arbitrary or
asymptotic structures.
"""
from __future__ import annotations

from dataclasses import dataclass
from fractions import Fraction
from itertools import combinations
from typing import FrozenSet, Iterable


Triple = tuple[str, str, str]
Pair = tuple[str, str]


@dataclass(frozen=True, slots=True)
class FiniteAuditModel:
    problems: FrozenSet[str]
    solutions: FrozenSet[str]
    solves: FrozenSet[Pair]  # (solution, problem)
    required_for: FrozenSet[Triple]  # (target, supplied solution, required problem)
    obtained: FrozenSet[Triple] = frozenset()

    def __post_init__(self) -> None:
        for solution, problem in self.solves:
            if solution not in self.solutions or problem not in self.problems:
                raise ValueError("solves contains an element outside its carrier")
        for target, solution, required in self.required_for | self.obtained:
            if target not in self.problems or required not in self.problems:
                raise ValueError("induced relation contains an unknown problem")
            if solution not in self.solutions:
                raise ValueError("induced relation contains an unknown solution")

    def valid_pairs(self) -> FrozenSet[tuple[str, str]]:
        """Return (target problem, supplied solution) pairs."""
        return frozenset((problem, solution) for solution, problem in self.solves)

    def _require_valid_pair(self, target: str, supplied: str) -> None:
        if (target, supplied) not in self.valid_pairs():
            raise ValueError("supplied solution does not solve target")

    def problem_space(self, target: str, supplied: str) -> FrozenSet[str]:
        self._require_valid_pair(target, supplied)
        return frozenset(
            required
            for problem, solution, required in self.required_for
            if problem == target and solution == supplied
        )

    def solution_space(
        self, target: str, supplied: str, *, use_obtained: bool = False
    ) -> FrozenSet[str]:
        self._require_valid_pair(target, supplied)
        relation = self.obtained if use_obtained else self.required_for
        induced = {
            required
            for problem, solution, required in relation
            if problem == target and solution == supplied
        }
        return frozenset(
            candidate
            for candidate, solved_problem in self.solves
            if solved_problem in induced
        )

    def theorem_1_6_holds(self) -> bool:
        """Every valid solution pair has its target in its own induced space."""
        return all(
            (target, supplied, target) in self.required_for
            for target, supplied in self.valid_pairs()
        )

    def theorem_1_6_failure_witnesses(self) -> FrozenSet[tuple[str, str]]:
        return frozenset(
            (target, supplied)
            for target, supplied in self.valid_pairs()
            if (target, supplied, target) not in self.required_for
        )

    def global_nonmembership_assumption_holds(self) -> bool:
        """The stronger assumption that every solved pair fails self-membership."""
        return not any(
            (target, supplied, target) in self.required_for
            for target, supplied in self.valid_pairs()
        )

    def solved_problem_coverage_holds(self) -> bool:
        """Every solved target occurs as a required item in some valid context."""
        for problem in self.problems:
            if not any(solved_problem == problem for _, solved_problem in self.solves):
                continue
            covered = any(
                required == problem and (supplied, target) in self.solves
                for target, supplied, required in self.required_for
            )
            if not covered:
                return False
        return True

    def required_to_obtained_bridge_holds(self) -> bool:
        return self.required_for.issubset(self.obtained)

    def required_relation_composition_holds(self) -> bool:
        """Check Q(v,u,y) & solves(x,y) & Q(y,x,z) => Q(v,u,z)."""
        for outer_target, outer_solution, middle in self.required_for:
            if (outer_solution, outer_target) not in self.solves:
                continue
            for supplied, solved_problem in self.solves:
                if solved_problem != middle:
                    continue
                for target, solution, final_required in self.required_for:
                    if target == middle and solution == supplied:
                        if (outer_target, outer_solution, final_required) not in self.required_for:
                            return False
        return True

    def proposition_1_2_hypotheses_hold(
        self, *, outer_target: str, outer_solution: str,
        middle_target: str, middle_solution: str,
    ) -> bool:
        """X in S_V(U), Y in P_V(U), and X solves Y."""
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
        return all(
            self.holds(x, y) and self.holds(y, z) and not self.holds(x, z)
            for x in self.elements for y in self.elements for z in self.elements
        ) is False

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
    required = frozenset({
        ("B", "xB", "A"),
        ("B", "xB", "B"),
        ("A", "xA", "B"),
    })
    return FiniteAuditModel(problems, solutions, solves, required)


def uncovered_problem_countermodel() -> FiniteAuditModel:
    return FiniteAuditModel(
        problems=frozenset({"A"}),
        solutions=frozenset({"xA"}),
        solves=frozenset({("xA", "A")}),
        required_for=frozenset(),
    )


def proposition_1_2_countermodel() -> FiniteAuditModel:
    problems = frozenset({"A", "B", "C"})
    solutions = frozenset({"xA", "xB", "xC"})
    solves = frozenset({("xA", "A"), ("xB", "B"), ("xC", "C")})
    required = frozenset({
        ("A", "xA", "A"),
        ("A", "xA", "C"),
        ("B", "xB", "A"),
        ("B", "xB", "B"),
        ("C", "xC", "C"),
    })
    return FiniteAuditModel(problems, solutions, solves, required, required)


def proposition_1_3_countermodel() -> tuple[
    FrozenSet[str], FrozenSet[str], FrozenSet[Pair], Triple
]:
    """Solved V has required Y, but Y has no solution in this finite model."""
    problems = frozenset({"V", "Y"})
    solutions = frozenset({"u"})
    solves = frozenset({("u", "V")})
    required = ("V", "u", "Y")
    return problems, solutions, solves, required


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


def enumerate_two_problem_required_relations() -> list[FiniteAuditModel]:
    """Exhaust all 16 relations on 2x2 valid target/solution contexts."""
    problems = frozenset({"A", "B"})
    solutions = frozenset({"xA", "xB"})
    solves = frozenset({("xA", "A"), ("xB", "B")})
    possible: tuple[Triple, ...] = tuple(
        (target, supplied, required)
        for target, supplied in (("A", "xA"), ("B", "xB"))
        for required in ("A", "B")
    )
    models: list[FiniteAuditModel] = []
    for mask in range(1 << len(possible)):
        required = frozenset(
            item for i, item in enumerate(possible) if mask & (1 << i)
        )
        models.append(FiniteAuditModel(problems, solutions, solves, required))
    return models
