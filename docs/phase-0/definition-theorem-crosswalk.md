# Definition–Theorem Crosswalk

**Primary source:** Theophilus Agama, *A Progress on the P vs NP Problem*, viXra:2412.0121 v1, 13 pages.  
**Locator convention:** PDF page numbers are the printed page numbers where visible; section and result numbers are included to disambiguate. Page ranges are provisional where the PDF text extraction crosses page breaks. Recheck rendered pages before quoting formulae in later phases.

| Source locator | Source item | Subject / role in source argument | Planned audit destination |
|---|---|---|---|
| Abstract, p. 1 | Main claim | Announces a solution and states (P=NP). | Phase 6 target claim |
| §1, Def. 1.1, p. 1 | Problem space (P_Y(X)); subproblem relation (leq) | Defines problems induced by giving a solution to a problem. | Phase 1 semantics |
| §1, Def. 1.2, p. 1 | Complexity (C[P_Y(X)]) | Defines size as number of problems in the induced space. | Phase 1 semantics; Phase 3 finiteness |
| §1, Def. 1.3, p. 1 | Solution space (S_Y(X)) | Defines solutions induced by solving a problem. | Phase 1 semantics |
| §1, Prop. 1.1, p. 1 | (Xin S_Y(X)) | Membership claim said to follow from Definition 1.3. | Phase 1 |
| §1, Defs. 1.4–1.5, pp. 2–3 | Index (I[S_Y(X)]); entropy (E[S]=1/I[S_Y(X)]) | Introduces solution-space size and reciprocal quantity. | Phase 1; Phase 2 |
| §1, Thm. 1.6, pp. 2–3 | (Yin P_Y(X)) | Uses nested induced solution spaces and an infinite decreasing entropy argument. | Phase 2 |
| §1, Def. 1.7, p. 3 | Problem equivalence (equiv) | Mutual solvability relation. | Phase 2 |
| §1, Prop. 1.2, p. 3 | Inclusion of induced problem spaces | Claims a subspace inclusion from a solution relation. | Phase 2 |
| §1, Prop. 1.3, p. 3 | Solubility criterion | Claims every member of an induced problem space has a solution. | Phase 2 |
| §1, Defs. 1.8–1.9, pp. 3–4 | Reducible / irreducible; regular / irregular | Defines order-theoretic structural classes. | Phase 2 |
| §1, Def. 1.10, p. 4 | Maximal / minimal subproblem | Defines extremal subproblems. | Phase 2 |
| §1, Prop. 1.4, p. 4 | Minimal subproblem implies reducibility | Structural implication. | Phase 2 |
| §1, Thm. 1.11, p. 4 | Maximal proper subproblems imply regularity | Structural implication. | Phase 2 |
| §2, Defs. 2.1–2.3, pp. 4–5 | (C_r(T,U)), (C_v(T,U)), equilibrium | Introduces resolution and verification time for a problem/solution pair. | Phase 3 |
| §2, Prop. 2.1, pp. 5–6 | Subproblem complexity inequalities | Uses sums of subproblem costs. | Phase 3 |
| §2, Prop. 2.2, pp. 5–6 | Equilibrium descent claim | Claims existence of an equilibrium subproblem under regularity and pairwise inequality assumptions. | Phase 3 |
| §2, Thm. 2.5, p. 6 | Polynomial maximal-subproblem resolution plus equilibrium | Claims polynomial verification time for the full problem. | Phase 3 |
| §2, Prop. 2.3, p. 6 | Equilibrium from all proper subproblems | Claims equality of aggregate resolution and verification complexities. | Phase 3 |
| §2, Thm. 2.7, pp. 6–7 | Irreducible problem has infinite resolution complexity or is unsolvable | Uses infinitely many proper subproblems and a convergence-to-zero argument. | Phase 2–3 |
| §2, Thm. 2.8, pp. 7–8 | Extension principle | Claims equilibrium propagates from a minimal subproblem through a regular reducible problem. | Phase 3 |
| §2, Cor. 2.1, p. 8 | Polynomial verification implies polynomial resolution under stated hypotheses | Depends on Theorem 2.8. | Phase 3 |
| §2.1, Def. 2.10, p. 8 | Aggregate space resolution/verification complexity | Defines sums over problem and solution spaces. | Phase 3 |
| §2.1, Prop. 2.4, pp. 8–9 | Equality of aggregate complexities | Claims aggregate equality from pairwise equality. | Phase 3 |
| §3, Def. 3.1, p. 9 | Bounded problem/solution spaces | Defines boundedness through finite cardinality/index. | Phase 5 |
| §3, Defs. 3.2–3.3, pp. 9–10 | Bounded and compact maps | Defines boundedness and compactness for maps between problem spaces. | Phase 5 |
| §3, Prop. 3.1, p. 9 | Finite complexity implies a reducible member | Structural claim about finite problem spaces. | Phase 5 |
| §3, Thm. 3.4, p. 10 | Stability theorem | Claims compactness of the image from compactness of the domain. | Phase 5 |
| §4, Defs. 4.1–4.2, p. 11 | Compatibility and merger | Defines compatible problems/solutions and merger objects. | Phase 5 |
| §4, Def. 4.3, p. 11 | Isotope | Defines a nonnegative subadditive map over mergers. | Phase 5 |
| §4, Defs. 4.4–4.6, pp. 11–12 | Isotope spaces, isotope of a map, boundedness | Introduces isotope norms and bounded isotope spaces/maps. | Phase 5 |
| §4, Prop. 4.1, p. 12 | Bounded isotope map characterization | Claims an operator-bound equivalence. | Phase 5 |
| §4.1, Prop. 4.2, p. 12 | Bounded maps preserve bounded subspaces | Claims image boundedness. | Phase 5 |
| §5.1, p. 12 | Final P-vs-NP sketch | Starts with (pin NP), invokes finite induced spaces, a surjective map from a problem (xin P), and an isotope bound, then concludes (pin P). | Phases 4–6 |

## Important source-faithfulness notes

1. The source's notation is inconsistent in places: for example, problem-space and solution-space superscripts, index/complexity symbols, and map/isotope expressions vary between sections.
2. The source uses (infty), infinite sequences, sums, and "polynomial time" without a uniform machine model or input-size parameter in these definitions. These are recorded as source features, not silently repaired here.
3. The source's final Section 5.1 is a sketch rather than a numbered theorem with a fully specified verifier, certificate encoding, reduction, or uniform algorithm.
4. This crosswalk is a navigation and provenance aid. It is not a correctness judgment. Every item remains to be audited from the rendered source pages in its designated phase.
