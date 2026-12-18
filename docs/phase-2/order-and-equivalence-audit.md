# Order, Regularity, Equivalence, and Quotient Audit

**Primary source:** Theophilus Agama, *A Progress on the P vs NP Problem*, viXra:2412.0121 v1, printed pp. 1–4.  
**Source PDF:** https://vixra.org/pdf/2412.0121v1.pdf  
**Status:** Isabelle2026 and Python CI passed on the Phase 2 branch; PR #6 remains open for review and unmerged.

## 1. Definition 1.7 — Problem equivalence

The source defines two problems as equivalent when each can provide a solution to the other. Representing this as

\[
x\approx y \iff provides(x,y)\land provides(y,x)
\]

gives symmetry without any assumption on the directed relation. Reflexivity, however, requires \(provides(x,x)\). Transitivity requires transitivity of the underlying providing relation.

The source definition does not state those two properties. A finite three-element relation has A mutually providing with B and B mutually providing with C, but A and C do not mutually provide one another. A relation with no providing pairs also shows that reflexivity is not automatic.

**Classification:** Symmetry is unconditional. Reflexivity and transitivity are conditional on additional properties of providing.

## 2. Quotient sets and overlap

For an actual equivalence relation, define the class of x by

\[
[x]=\{y:y\approx x\}.
\]

Under reflexivity, symmetry, and transitivity, Isabelle proves:

- each representative belongs to its own class;
- equivalent representatives have equal classes;
- equal classes imply equivalent representatives;
- any two classes that overlap are equal;
- distinct classes are disjoint;
- the quotient classes cover the carrier.

This is a valid conditional quotient construction. It is not a theorem of the source's Definition 1.7 until the underlying providing relation is shown to have the missing reflexive and transitive properties. The manuscript does not give a separate mathematical axiom named separability; quotient and overlap claims here are conditional structural consequences, not source theorems.

## 3. Definitions 1.8–1.10 — Reducibility and extremal subproblems

Use the source direction \(x\leq y\) to mean that x is a subproblem of y. A proper subproblem additionally requires \(x\ne y\).

Under the source definitions:

- reducible means that there exists a proper subproblem with no proper subproblem of its own;
- irreducible means that every proper subproblem has a proper subproblem;
- maximal proper subproblem means every other proper subproblem lies below it;
- minimal proper subproblem means it lies below every other proper subproblem.

Classical logic makes the displayed reducible and irreducible predicates exact negations of one another. This result depends on using the same proper-subproblem relation and quantifier domain in both definitions; it does not add order axioms.

## 4. Proposition 1.4 — Minimal implies reducible

The source argues that a minimal proper subproblem has no proper subproblem of its own. This follows if the subproblem relation is transitive and antisymmetric:

1. If z were a proper subproblem of minimal y, transitivity would make z a proper subproblem of the original v.
2. Minimality would force y to be a subproblem of z.
3. Antisymmetry would force y=z, contradicting properness.

Neither transitivity nor antisymmetry is stated as an axiom in the source definition.

Two finite Isabelle countermodels isolate the dependencies:

- A reflexive, transitive relation that is not antisymmetric has a minimal proper subproblem Y of V, while Z is still a proper subproblem of Y. V is not reducible.
- A reflexive, antisymmetric but nontransitive relation has a minimal proper subproblem Y of V, while Z is a proper subproblem of Y. Again V is not reducible.

The Isabelle theorem proves Proposition 1.4 under explicit transitivity and antisymmetry assumptions. It does not present those assumptions as source axioms.

**Classification:** Conditionally proved under two extra order laws; not derived from the unaxiomatized relation.

## 5. Theorem 1.11 — Maximal proper subproblems versus exhaustive chains

The source's Definition 1.9 describes a sequence of all subproblems with
\[
\cdots \leq Y_3 \leq Y_2 \leq Y_1 \leq V,
\]
while the proof of Theorem 1.11 constructs the sequence by repeatedly choosing
a maximal **proper** subproblem. To avoid hiding this distinction, the formal
audit now checks two explicit readings:

1. **All-subproblems enumeration:** the sequence is non-increasing, stays below
   V, and enumerates every subproblem (including V when the relation is
   reflexive).
2. **Proper-subproblem enumeration:** the sequence is non-increasing, each
   term is a proper subproblem of V, and it enumerates every proper subproblem;
   V is the upper bound, not a sequence member.

The countermodel is a total order with a root and two infinite descending tails:

- RTop lies above every RA_n and RB_n;
- RA_(n+1) is below RA_n;
- RB_(n+1) is below RB_n;
- every RB_n is below every RA_m.

This order is reflexive, transitive, antisymmetric, and total. Every element has
a maximal proper subproblem: RA_0 is maximal below the root, and each tail
element has its next element as a maximal proper subproblem.

No non-increasing sequence can enumerate all proper subproblems. Once it
reaches RB_0, all later terms must lie below RB_0, so no later term can be any
RA_n. All infinitely many RA_n would therefore have to occur in the finite
prefix before RB_0, which is impossible. The Isabelle theory proves the
non-enumeration result for the proper-subproblem reading by adjoining RTop as
a finite initial term; it also proves failure of the all-subproblems reading.

**Classification:** Theorem 1.11 does not follow from local existence of
maximal proper subproblems under either explicit exhaustive-sequence
formalization. This is a countermodel to those formalized readings; it does
not rule out a materially stronger, separately defined notion of regularity.

## 6. Isabelle artifacts

- formal/phase2/Reducibility.thy: definitions, reducible/irreducible duality, conditional Proposition 1.4, and two finite countermodels.
- formal/phase2/Regularity.thy: source-shaped regularity and irregularity predicates, plus a total-order countermodel to Theorem 1.11.
- formal/phase2/Separability.thy: mutual-providing equivalence and missing-axiom countermodels.
- formal/phase2/Quotient_Spaces.thy: quotient-class and overlap results conditional on an equivalence relation.

## 7. Boundary

The source does not explicitly supply the order axioms needed by Proposition 1.4, the preorder properties needed to make Definition 1.7 an equivalence relation, or the global enumeration property needed by Theorem 1.11. The formal theories separate proved conditional implications from countermodels to unsupported implications.

No P=NP result is claimed.
