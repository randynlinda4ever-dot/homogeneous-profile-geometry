# HPG v22 — Limitations, Open Questions, and Non-Claims

This register is the source of truth for **mathematical status**. It distinguishes established formal statements from results that remain conditional, partial, research-only, or open. Release inventory, authorship, licensing, source attribution, and independent-review status are maintained separately in [publication status](PUBLICATION_STATUS.md), the repository [provenance record](../PROVENANCE.md), and [third-party notices](THIRD_PARTY_NOTICES.md).

## Formalization boundary

The public registered v22 Lean package contains 18 core source roots and 8 independent import-check roots. A successful build checks those declarations under the pinned toolchain and dependencies; it does not verify every statement in the historical master dossier, unregistered candidate, or real-world application.

## Open-problem status

| Topic | Status | Boundary |
|---|---|---|
| HPG-to-Phi spectral correspondence | OPEN | No concrete HPG-derived spectral object has been shown to satisfy the complete required Phi structure, operations, normalization, and boundary conditions. |
| Equal three-leaf positive-error rate | OPEN | The current interval is [1, 9/8]; neither endpoint is established as the exact rate. |
| Section 70 positive-error tensor cut | PARTIAL | Finite-n branch-count and supporting tensor/rank lemmas exist. HPG alphabet instantiation, cut-label sum to H(F), fixed-epsilon asymptotic passage, and original-Theta/quotient bridge remain open. |
| Concrete same-n Galois fixed point | OPEN | Abstract orbit results do not establish a fixed point for the concrete HPG fibre. |
| Unbounded correction/residue equality | OPEN | The universal equality remains unresolved. |
| General heterogeneous two-sided finite-tree caps | OPEN | A general theorem with exact cap semantics and degeneracies remains outstanding. |
| Full response-family characterization | OPEN | The general characterization remains unresolved. |
| Integrated efficient top-n selector | PARTIAL | The ordered-support selector is opt-in and assumes an exact enumeration of queried-input support. The powerset-based default remains. Performance evidence is synthetic and interpreter-only. |
| Graceful Tree Conjecture | OPEN | The Scratch research records local swap identities, selected repair families, and finite obstructions. They give neither a general repair theorem nor a nongraceful tree. |
| Full internal archive publication | NOT INCLUDED | The public repository contains the curated release, not the full historical master dossier, internal R20 archive, private workpapers, or full machine-readable audit registers. |

## Ordered top-n selector

The selector operates on a caller-supplied ordered list whose underlying set must be exactly the queried-input support. Tie-breaking is deterministic relative to that list. The theorem proves optimality under the exact-support premise. The original powerset-based `General.optimalAnchors` remains the default.

Five synthetic Lean-interpreter workloads, with five timed repetitions per method, achieved exact selected-set and score parity. Exploratory median interpreter ratios ranged from 3.369x to 595.417x; peak process working-set memory was approximately 2.45 GiB for both. These are not native-code or production benchmarks and do not establish general scaling or memory reduction.

## Axiom boundary

Some declarations use standard Lean axioms, including `propext`, `Quot.sound`, and `Classical.choice`. HPG v22 is not globally axiom-free. A source-marker scan is not a complete characterization of theorem dependencies.

## How to interpret this register

- **FORMALIZED:** a named declaration exists in the registered Lean package; check the exact statement and the run for the commit being reviewed.
- **CONDITIONAL:** the theorem is proved under an explicit hypothesis or certificate that may not yet be established by HPG.
- **PARTIAL:** some components are formalized, but a required bridge or generalization remains incomplete.
- **OPEN:** the stated problem or implication has not been established.
- **RESEARCH-ONLY:** exploratory source outside the registered theorem package.
- **NOT INCLUDED:** the material is not part of this public release.

For exact source locations, use the [theorem catalogue](THEOREM_CATALOGUE.md), [mathematics/source guide](MATHEMATICS.md), and [declaration index](DECLARATION_INDEX.md). For release and external-review status, use [PUBLICATION_STATUS.md](PUBLICATION_STATUS.md).
