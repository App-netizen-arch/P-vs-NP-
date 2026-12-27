"""Finite executable models for Phase 3 complexity claims.

These models check finite instances and exact rational examples. They do not
turn finite observations into proofs about arbitrary algorithms or asymptotic
runtime families.
"""
from __future__ import annotations

from dataclasses import dataclass
from fractions import Fraction
from typing import Callable, Hashable, Iterable, Mapping, TypeVar

Problem = TypeVar("Problem", bound=Hashable)
Solution = TypeVar("Solution", bound=Hashable)
Pair = tuple[Problem, Solution]


@dataclass(frozen=True, slots=True)
class FiniteComplexityModel:
    """A finite problem/solution space and two costs on its pairs.

    The solves relation uses (solution, problem) orientation. Cost maps use
    (problem, solution) keys. Costs are non-negative exact integers in this
    finite model, representing counted steps rather than asymptotic classes.
    """

    problems: frozenset[Hashable]
    solutions: frozenset[Hashable]
    solves: frozenset[tuple[Hashable, Hashable]]
    resolution: Mapping[Pair, int]
    verification: Mapping[Pair, int]

    def __post_init__(self) -> None:
        if any(solution not in self.solutions or problem not in self.problems
               for solution, problem in self.solves):
            raise ValueError("solves contains an element outside its carrier")
        for costs in (self.resolution, self.verification):
            for (problem, solution), cost in costs.items():
                if problem not in self.problems or solution not in self.solutions:
                    raise ValueError("cost map contains a pair outside its carrier")
                if not isinstance(cost, int) or isinstance(cost, bool) or cost < 0:
                    raise ValueError("step costs must be non-negative integers")

    @property
    def cartesian_pairs(self) -> frozenset[Pair]:
        return frozenset((problem, solution)
                         for problem in self.problems
                         for solution in self.solutions)

    @property
    def solved_pairs(self) -> frozenset[Pair]:
        return frozenset((problem, solution)
                         for solution, problem in self.solves)

    def pair_is_in_equilibrium(self, problem: Hashable, solution: Hashable) -> bool:
        return self.resolution[(problem, solution)] == self.verification[(problem, solution)]

    def aggregate_resolution(self, pairs: Iterable[Pair]) -> int:
        return sum(self.resolution[pair] for pair in pairs)

    def aggregate_verification(self, pairs: Iterable[Pair]) -> int:
        return sum(self.verification[pair] for pair in pairs)

    def aggregate_equilibrium_on(self, pairs: Iterable[Pair]) -> bool:
        frozen_pairs = tuple(pairs)
        return (self.aggregate_resolution(frozen_pairs)
                == self.aggregate_verification(frozen_pairs))

    def all_solved_pairs_are_in_equilibrium(self) -> bool:
        return all(self.pair_is_in_equilibrium(problem, solution)
                   for problem, solution in self.solved_pairs)


def strict_component_below_total(component: Fraction, remainder: Fraction) -> bool:
    """Check the exact condition needed for a strict component inequality."""
    if remainder < 0:
        raise ValueError("a remainder cost cannot be negative")
    return component < component + remainder


def positive_integer_prefix_costs(cost: Callable[[int], int], count: int) -> int:
    """Return a finite prefix sum, requiring at least one step per item."""
    if count < 0:
        raise ValueError("count must be non-negative")
    values = [cost(index) for index in range(count)]
    if any(not isinstance(value, int) or isinstance(value, bool) or value < 1
           for value in values):
        raise ValueError("each terminating non-empty execution must cost >= 1 step")
    total = sum(values)
    if total < count:
        raise AssertionError("positive integer prefix lower bound violated")
    return total


def resolution_geometric_cost(index: int) -> Fraction:
    """a_i = 1 / 2^(i+1), with exact infinite sum 1."""
    if index < 0:
        raise ValueError("index must be non-negative")
    return Fraction(1, 2 ** (index + 1))


def verification_geometric_cost(index: int) -> Fraction:
    """b_i = 2 / 3^(i+1), with exact infinite sum 1."""
    if index < 0:
        raise ValueError("index must be non-negative")
    return Fraction(2, 3 ** (index + 1))


def geometric_prop22_countermodel(prefix: int = 100) -> dict[str, object]:
    """Exact-rational checks for the proper-subproblem reading of Prop. 2.2.

    The two infinite geometric series both sum to one. Their terms are
    pairwise unequal across the two sequences (a power of 3 cannot equal a
    power of 2), so no matching index is in equilibrium. The finite loop is
    a regression check of the arithmetic pattern; the closed-form series
    identities are stated separately in the Isabelle theory and report.
    """
    if prefix < 1:
        raise ValueError("prefix must be positive")
    resolution = [resolution_geometric_cost(i) for i in range(prefix)]
    verification = [verification_geometric_cost(i) for i in range(prefix)]
    cross_inequalities = all(a != b for a in resolution for b in verification)
    diagonal_inequalities = all(resolution[i] != verification[i]
                                for i in range(prefix))
    resolution_partial = sum(resolution, Fraction(0))
    verification_partial = sum(verification, Fraction(0))
    resolution_tail = Fraction(1, 2 ** prefix)
    verification_tail = Fraction(1, 3 ** prefix)
    return {
        "prefix": prefix,
        "cross_inequalities_checked": cross_inequalities,
        "diagonal_inequalities_checked": diagonal_inequalities,
        "resolution_partial_sum": resolution_partial,
        "verification_partial_sum": verification_partial,
        "resolution_tail": resolution_tail,
        "verification_tail": verification_tail,
        "resolution_limit": resolution_partial + resolution_tail,
        "verification_limit": verification_partial + verification_tail,
        "no_diagonal_equilibrium": diagonal_inequalities,
    }


def polynomial_bound_holds_on_samples(
    profile: Callable[[int], int], *, coefficient: int, degree: int,
    input_sizes: Iterable[int],
) -> bool:
    """Check a proposed polynomial bound only on supplied finite samples.

    This function deliberately does not label finite sampling as an
    asymptotic proof. An Isabelle proof or a mathematical argument is needed
    to establish the bound for every input size.
    """
    if coefficient < 0 or degree < 0:
        raise ValueError("polynomial coefficient and degree must be non-negative")
    for size in input_sizes:
        if size < 0:
            raise ValueError("input sizes must be non-negative")
        value = profile(size)
        if value < 0 or value > coefficient * (size + 1) ** degree:
            return False
    return True


def finite_proposition_22_algebraic_countermodel() -> dict[str, object]:
    """A two-index witness to the failed algebraic inference in Prop. 2.2."""
    cr = (1, 4)
    cv = (2, 3)
    cross_condition = cr[0] != cv[1] and cr[1] != cv[0]
    no_diagonal_equilibrium = all(cr[i] != cv[i] for i in range(2))
    return {
        "resolution_components": cr,
        "verification_components": cv,
        "resolution_total": sum(cr),
        "verification_total": sum(cv),
        "cross_condition": cross_condition,
        "no_diagonal_equilibrium": no_diagonal_equilibrium,
    }


def two_level_equilibrium_extension(
    child_resolution: int,
    child_verification: int,
    layer_resolution: int,
    layer_verification: int,
) -> tuple[int, int]:
    """Return parent costs under explicit additive decomposition."""
    values = (child_resolution, child_verification,
              layer_resolution, layer_verification)
    if any(value < 0 for value in values):
        raise ValueError("costs must be non-negative")
    return (child_resolution + layer_resolution,
            child_verification + layer_verification)


def aggregate_on_solved_pairs(
    problems: Iterable[Problem],
    solutions: Iterable[Solution],
    solves: Callable[[Solution, Problem], bool],
    cost: Callable[[Problem, Solution], int],
) -> int:
    """Aggregate one term for each pair satisfying the solving relation."""
    return sum(cost(problem, solution)
               for problem in problems
               for solution in solutions
               if solves(solution, problem))


def aggregate_on_cartesian_product(
    problems: Iterable[Problem],
    solutions: Iterable[Solution],
    cost: Callable[[Problem, Solution], int],
) -> int:
    """Aggregate over every pair, whether or not the solution solves it."""
    return sum(cost(problem, solution)
               for problem in problems
               for solution in solutions)



def regular_chain_cost_identity_countermodel() -> dict[str, object]:
    """Exact geometric chain where the tail sum is not the first term.

    The chain order is independent of these costs. For c_n = 3^(-(n+1)),
    the full sum is 1/2, the first term is 1/3, and the tail from the
    second term onward is 1/6.
    """
    head = Fraction(1, 3)
    tail = Fraction(1, 6)
    total = Fraction(1, 2)
    return {
        "head_cost": head,
        "tail_cost": tail,
        "total_cost": total,
        "tail_equals_head": tail == head,
        "positive_terms": True,
        "summable": True,
    }


def vacuous_irreducibility_countermodel() -> dict[str, object]:
    """One solved problem with no proper subproblems.

    Under the source definition, irreducibility quantifies over proper
    subproblems. The universal condition is therefore true on an empty
    proper-subproblem set, despite the problem having finite resolution cost.
    """
    problems = frozenset({"X"})
    subproblem_relation = frozenset({("X", "X")})
    proper_subproblems = frozenset(
        child for child, parent in subproblem_relation
        if parent == "X" and child != parent
    )
    irreducible = all(
        any((grandchild, child) in subproblem_relation
            and grandchild != child for grandchild in problems)
        for child in proper_subproblems
    )
    solvable = True
    resolution_steps = 1
    return {
        "problem_count": len(problems),
        "proper_subproblem_count": len(proper_subproblems),
        "irreducible": irreducible,
        "solvable": solvable,
        "resolution_steps": resolution_steps,
        "theorem_2_7_disjunction_holds": (
            resolution_steps == float("inf") or not solvable
        ),
    }
