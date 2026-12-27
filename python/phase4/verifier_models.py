"""Executable finite models for the Phase 4 NP-verifier bridge.

The step counter is an explicit abstract cost supplied by the example model.
It is not Python wall-clock timing and does not certify a Turing-machine bound.
"""

from __future__ import annotations

from dataclasses import dataclass
from itertools import product
from typing import Callable, Iterable


@dataclass(frozen=True)
class PolynomialBound:
    """The natural-number bound c * (n + 1)**d."""

    coefficient: int
    degree: int

    def __post_init__(self) -> None:
        for name, value in (("coefficient", self.coefficient), ("degree", self.degree)):
            if not isinstance(value, int) or isinstance(value, bool) or value < 0:
                raise ValueError(f"{name} must be a non-negative integer")

    def at(self, input_length: int) -> int:
        if not isinstance(input_length, int) or isinstance(input_length, bool):
            raise TypeError("input_length must be an integer")
        if input_length < 0:
            raise ValueError("input_length must be non-negative")
        return self.coefficient * (input_length + 1) ** self.degree

    def covers(self, value: int, input_length: int) -> bool:
        if not isinstance(value, int) or isinstance(value, bool) or value < 0:
            raise ValueError("value must be a non-negative integer")
        return value <= self.at(input_length)


@dataclass(frozen=True)
class VerificationRun:
    accepted: bool
    steps: int
    certificate_length_within_bound: bool
    runtime_within_bound: bool


Runner = Callable[[bytes, bytes], tuple[bool, int]]


@dataclass(frozen=True)
class VerifierSpec:
    """A deterministic verifier relation with explicit polynomial bounds.

    The runner returns (accepted, abstract_steps). It must be deterministic.
    For an oversized certificate, this model rejects before calling the runner.
    The declared runtime bound is measured as a function of input length and
    applies to all certificates within the declared length bound.
    """

    runner: Runner
    certificate_bound: PolynomialBound
    runtime_bound: PolynomialBound

    def run(self, instance: bytes, certificate: bytes) -> VerificationRun:
        if not isinstance(instance, bytes):
            raise TypeError("instance must be bytes")
        if not isinstance(certificate, bytes):
            raise TypeError("certificate must be bytes")

        length_ok = len(certificate) <= self.certificate_bound.at(len(instance))
        if not length_ok:
            # The model charges one abstract step for the length guard.
            steps = 1
            return VerificationRun(
                accepted=False,
                steps=steps,
                certificate_length_within_bound=False,
                runtime_within_bound=steps <= self.runtime_bound.at(len(instance)),
            )

        accepted, steps = self.runner(instance, certificate)
        if not isinstance(accepted, bool):
            raise TypeError("runner acceptance result must be bool")
        if not isinstance(steps, int) or isinstance(steps, bool) or steps < 0:
            raise ValueError("runner steps must be a non-negative integer")

        return VerificationRun(
            accepted=accepted,
            steps=steps,
            certificate_length_within_bound=True,
            runtime_within_bound=steps <= self.runtime_bound.at(len(instance)),
        )


def contains_one_language(instance: bytes) -> bool:
    """The example language contains exactly byte strings with a 0x01 byte."""
    if not isinstance(instance, bytes):
        raise TypeError("instance must be bytes")
    return b"\x01" in instance


def contains_one_certificate(instance: bytes) -> bytes | None:
    """Encode a witness index i as i copies of 0x01 followed by 0x00."""
    if not isinstance(instance, bytes):
        raise TypeError("instance must be bytes")
    index = instance.find(b"\x01")
    if index < 0:
        return None
    return b"\x01" * index + b"\x00"


def _contains_one_runner(instance: bytes, certificate: bytes) -> tuple[bool, int]:
    # The certificate is unary: 1^i 0. Its length is i+1.
    syntactically_valid = bool(certificate) and certificate[-1] == 0
    syntactically_valid = syntactically_valid and all(
        symbol == 1 for symbol in certificate[:-1]
    )
    index = len(certificate) - 1 if syntactically_valid else -1
    accepted = (
        syntactically_valid
        and index < len(instance)
        and instance[index] == 1
    )
    # This is an explicit abstract step model, not measured Python runtime.
    abstract_steps = len(instance) + len(certificate) + 1
    return accepted, abstract_steps


def make_contains_one_verifier() -> VerifierSpec:
    """Return a verifier with |w| <= n+1 and steps <= 3(n+1)^2."""
    return VerifierSpec(
        runner=_contains_one_runner,
        certificate_bound=PolynomialBound(coefficient=1, degree=1),
        runtime_bound=PolynomialBound(coefficient=3, degree=2),
    )


def binary_words_up_to(max_length: int) -> tuple[bytes, ...]:
    """Enumerate every binary word of length at most max_length."""
    if not isinstance(max_length, int) or isinstance(max_length, bool):
        raise TypeError("max_length must be an integer")
    if max_length < 0:
        raise ValueError("max_length must be non-negative")
    return tuple(
        bytes(bits)
        for length in range(max_length + 1)
        for bits in product((0, 1), repeat=length)
    )


@dataclass(frozen=True)
class FiniteVerifierAudit:
    inputs_checked: int
    certificate_checks: int
    yes_instances: int
    no_instances: int
    sound_on_samples: bool
    complete_on_samples: bool
    runtime_bound_holds_on_samples: bool


def audit_finite_domain(
    verifier: VerifierSpec,
    instances: Iterable[bytes],
    candidate_certificates: Iterable[bytes],
    membership: Callable[[bytes], bool],
) -> FiniteVerifierAudit:
    """Check soundness/completeness only on the supplied finite domains."""
    inputs = tuple(instances)
    certificates = tuple(candidate_certificates)
    checks = 0
    yes_count = 0
    no_count = 0
    sound = True
    complete = True
    runtime_ok = True

    for instance in inputs:
        is_yes = membership(instance)
        if is_yes:
            yes_count += 1
        else:
            no_count += 1

        accepted_witness_found = False
        for certificate in certificates:
            result = verifier.run(instance, certificate)
            checks += 1
            runtime_ok = runtime_ok and result.runtime_within_bound
            if result.accepted:
                accepted_witness_found = True
                if not is_yes:
                    sound = False

        if is_yes and not accepted_witness_found:
            complete = False

    return FiniteVerifierAudit(
        inputs_checked=len(inputs),
        certificate_checks=checks,
        yes_instances=yes_count,
        no_instances=no_count,
        sound_on_samples=sound,
        complete_on_samples=complete,
        runtime_bound_holds_on_samples=runtime_ok,
    )


def binary_candidate_aggregate_work(input_length: int) -> dict[str, int]:
    """Sum a linear per-certificate cost over all binary words of length <= n.

    There are 2**(n+1)-1 candidate words and the model charges n+1 steps for
    each check. This exact counting example shows why per-certificate
    polynomial time does not itself bound an aggregate over all certificates.
    It is a finite counting identity, not an asymptotic lower-bound proof.
    """
    if not isinstance(input_length, int) or isinstance(input_length, bool):
        raise TypeError("input_length must be an integer")
    if input_length < 0:
        raise ValueError("input_length must be non-negative")

    candidates = (1 << (input_length + 1)) - 1
    steps_per_candidate = input_length + 1
    return {
        "input_length": input_length,
        "candidate_count": candidates,
        "steps_per_candidate": steps_per_candidate,
        "aggregate_steps": candidates * steps_per_candidate,
    }
