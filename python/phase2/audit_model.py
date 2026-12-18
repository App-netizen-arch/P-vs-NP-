"""Finite semantic tools for auditing the proof of Theorem 1.6.

These finite structures are counterinterpretations to proposed logical
inferences. They do not prove unrestricted statements about all mathematical
models; the Isabelle theory records the same witnesses formally.
"""
from __future__ import annotations

from dataclasses import dataclass
from fractions import Fraction
from typing import FrozenSet


@dataclass(frozen=True, slots=True)
class FiniteAuditModel:
    problems: FrozenSet[str]
    solutions: FrozenSet[str]
    solves: FrozenSet[tuple[str, str]]
    required_for: FrozenSet[tuple[str, str, str]]
    obtained: FrozenSet[tuple[str, str, str]] = frozenset()
    # Relation orientation: (target_problem, furnished_subproblem).
    furnishes: FrozenSet[tuple[str, str]] = frozenset()

    def __post_init__(self) -> None:
        for solution, problem in self.solves:
            if solution not in self.solutions or problem not in self.problems:
                raise ValueError("solves contains an element outside its carrier")
        for target, solution, required in self.required_for | self.obtained:
            if (
                target not in self.problems
                or solution not in self.solutions
                or required not in self.problems
            ):
                raise ValueError("induced relation contains an element outside its carrier")
        for parent, child in self.furnishes:
            if parent not in self.problems or child not in self.problems:
                raise ValueError("furnishes contains an element outside the problem carrier")

    def valid_pairs(self) -> FrozenSet[tuple[str, str]]:
        """Return (target problem, supplied solution) pairs."""
        return frozenset((problem, solution) for solution, problem in self.solves)

    def problem_space(self, target: str, supplied: str) -> FrozenSet[str]:
        if (target, supplied) not in self.valid_pairs():
            raise ValueError("supplied solution does not solve target")
        return frozenset(
            required
            for problem, solution, required in self.required_for
            if problem == target and solution == supplied
        )

    def solution_space(
        self, target: str, supplied: str, *, use_obtained: bool = False
    ) -> FrozenSet[str]:
        if (target, supplied) not in self.valid_pairs():
            raise ValueError("supplied solution does not solve target")
        relation = self.obtained if use_obtained else self.required_for
        induced = frozenset(
            required
            for problem, solution, required in relation
            if problem == target and solution == supplied
        )
        return frozenset(
            candidate
            for candidate, solved_problem in self.solves
            if solved_problem in induced
        )

    def theorem_1_6_holds(self) -> bool:
        """Check the universal statement: every solved Y is in P_Y(X)."""
        return all(
            (target, supplied, target) in self.required_for
            for target, supplied in self.valid_pairs()
        )

    def solved_problem_coverage_holds(self) -> bool:
        """Check that every solved problem occurs in at least one valid P_V(U)."""
        for problem in self.problems:
            is_solved = any(
                solved_problem == problem for _, solved_problem in self.solves
            )
            if not is_solved:
                continue
            covered = any(
                required == problem and (supplied, target) in self.solves
                for target, supplied, required in self.required_for
            )
            if not covered:
                return False
        return True

    def required_to_obtained_bridge_holds(self) -> bool:
        """Check the global one-way relation used by the Phase 1 conditional lemma."""
        return self.required_for.issubset(self.obtained)

    def required_problem_subproblem_coherence_holds(self) -> bool:
        """Check that every required problem is furnished by its target."""
        return all(
            (target, required) in self.furnishes
            for target, _solution, required in self.required_for
        )

    def is_subproblem(self, child: str, parent: str) -> bool:
        """V <= Y iff furnishing a solution to Y furnishes one to V."""
        return (parent, child) in self.furnishes

    def subproblem_relation_is_reflexive(self) -> bool:
        return all(self.is_subproblem(problem, problem) for problem in self.problems)

    def subproblem_relation_is_transitive(self) -> bool:
        return all(
            not (
                self.is_subproblem(first, middle)
                and self.is_subproblem(middle, last)
            ) or self.is_subproblem(first, last)
            for first in self.problems
            for middle in self.problems
            for last in self.problems
        )

    def subproblem_relation_is_antisymmetric(self) -> bool:
        return all(
            not (
                self.is_subproblem(first, second)
                and self.is_subproblem(second, first)
            ) or first == second
            for first in self.problems
            for second in self.problems
        )

    def subproblem_relation_is_total(self) -> bool:
        return all(
            self.is_subproblem(first, second)
            or self.is_subproblem(second, first)
            for first in self.problems
            for second in self.problems
        )

    def required_relation_composition_holds(self) -> bool:
        """Check the closure needed for induced problem-space nesting."""
        for outer, outer_solution, middle in self.required_for:
            for inner, middle_solution, child in self.required_for:
                if (
                    inner == middle
                    and (middle_solution, middle) in self.solves
                    and (outer, outer_solution, child) not in self.required_for
                ):
                    return False
        return True

    def proposition_1_2_hypotheses_hold(
        self, outer_target: str, outer_solution: str,
        inner_target: str, inner_solution: str,
    ) -> bool:
        """Check X∈S_V(U), Y∈P_V(U), and X solves Y.

        This is the hypothesis set of the source's Proposition 1.2, with
        (Y,X)=(outer_target,outer_solution) and (V,U)=(inner_target,inner_solution).
        """
        return (
            outer_solution in self.solution_space(inner_target, inner_solution)
            and outer_target in self.problem_space(inner_target, inner_solution)
            and (outer_solution, outer_target) in self.solves
        )

    def failed_target_pairs(self) -> FrozenSet[tuple[str, str]]:
        return frozenset(
            (target, supplied)
            for target, supplied in self.valid_pairs()
            if (target, supplied, target) not in self.required_for
        )

    def successful_target_pairs(self) -> FrozenSet[tuple[str, str]]:
        return frozenset(
            (target, supplied)
            for target, supplied in self.valid_pairs()
            if (target, supplied, target) in self.required_for
        )


def shared_membership_does_not_imply_subset(
    left: FrozenSet[str], right: FrozenSet[str], common: str
) -> bool:
    """True exactly when common membership holds but the proposed inclusion fails."""
    return common in left and common in right and not left.issubset(right)


def is_proper_subset(left: FrozenSet[str], right: FrozenSet[str]) -> bool:
    return left < right


def entropy(index: int) -> Fraction:
    """Exact positive rational 1/(index+1), used as a finite-index entropy model."""
    if not isinstance(index, int) or isinstance(index, bool) or index < 0:
        raise ValueError("index must be a non-negative integer")
    return Fraction(1, index + 1)


def entropy_sequence_is_strictly_decreasing(length: int) -> bool:
    if length < 2:
        raise ValueError("length must be at least two")
    values = [entropy(n) for n in range(length)]
    return all(later < earlier for earlier, later in zip(values, values[1:]))


def entropy_index_below(epsilon: Fraction) -> int:
    """Return n with 0 < 1/(n+1) < epsilon, using exact rational arithmetic."""
    epsilon = Fraction(epsilon)
    if epsilon <= 0:
        raise ValueError("epsilon must be positive")
    # For epsilon=p/q, floor(q/p)+1 is strictly larger than q/p.
    return epsilon.denominator // epsilon.numerator


def entropy_tends_below_every_positive_bound(
    epsilon: Fraction,
) -> tuple[int, Fraction]:
    index = entropy_index_below(epsilon)
    value = entropy(index)
    if not (0 < value < epsilon):
        raise AssertionError("internal bound construction failed")
    return index, value


def theorem_1_6_mixed_countermodel() -> FiniteAuditModel:
    """A solved target fails self-membership while another target satisfies it.

    Both solved problems are nevertheless covered by some induced problem
    space. This distinguishes a local failure from the much stronger
    assumption that every solved target pair fails.
    """
    relation = frozenset({
        ("A", "xA", "B"),
        ("B", "xB", "A"),
        ("B", "xB", "B"),
    })
    return FiniteAuditModel(
        problems=frozenset({"A", "B"}),
        solutions=frozenset({"xA", "xB"}),
        solves=frozenset({("xA", "A"), ("xB", "B")}),
        required_for=relation,
        obtained=relation,
    )


def uncovered_solved_problem_countermodel() -> FiniteAuditModel:
    """A solved problem that occurs in no induced problem space."""
    return FiniteAuditModel(
        problems=frozenset({"A", "B"}),
        solutions=frozenset({"xA", "xB"}),
        solves=frozenset({("xA", "A"), ("xB", "B")}),
        required_for=frozenset(),
        obtained=frozenset(),
    )


def embedding_countermodel() -> FiniteAuditModel:
    """Theorem 1.6 and coherence hold, but Proposition 1.2's inclusion fails.

    P_A(xA)={A,C}, P_B(xB)={A,B};
    S_A(xA)={xA,xC}, S_B(xB)={xA,xB}.
    Thus xA belongs to both spaces, while neither the problem-space nor
    solution-space inclusion from the first context to the second holds.
    The furnished relation makes every required problem a subproblem.
    """
    relation = frozenset({
        ("A", "xA", "A"),
        ("A", "xA", "C"),
        ("B", "xB", "A"),
        ("B", "xB", "B"),
        ("C", "xC", "C"),
    })
    furnishes = frozenset({
        ("A", "A"),
        ("A", "C"),
        ("B", "A"),
        ("B", "B"),
        ("B", "C"),
        ("C", "C"),
    })
    return FiniteAuditModel(
        problems=frozenset({"A", "B", "C"}),
        solutions=frozenset({"xA", "xB", "xC"}),
        solves=frozenset({
            ("xA", "A"),
            ("xB", "B"),
            ("xC", "C"),
        }),
        required_for=relation,
        obtained=relation,
        furnishes=furnishes,
    )


def enumerate_two_problem_required_relations() -> list[FiniteAuditModel]:
    """Exhaust all 16 required_for relations on two valid target/solution pairs.

    Each target has one designated solution and each context may require either
    problem. This is a complete enumeration for this deliberately small
    carrier, not an unrestricted proof.
    """
    problems = ("A", "B")
    solutions = ("xA", "xB")
    solves = frozenset({("xA", "A"), ("xB", "B")})
    atoms = tuple(
        (target, supplied, required)
        for target, supplied in zip(problems, solutions)
        for required in problems
    )
    models: list[FiniteAuditModel] = []
    for mask in range(1 << len(atoms)):
        required = frozenset(
            atom for bit, atom in enumerate(atoms) if mask & (1 << bit)
        )
        models.append(
            FiniteAuditModel(
                problems=frozenset(problems),
                solutions=frozenset(solutions),
                solves=solves,
                required_for=required,
                obtained=required,
            )
        )
    return models
