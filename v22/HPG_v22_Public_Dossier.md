# HPG v22 — Public Research Overview

**Documentation snapshot:** 24 December 2026  
**Publication scope:** Curated research documentation accompanied by a public, runnable Lean source package.

## Abstract

Homogeneous Profile Geometry (HPG) is a mathematical research programme studying structure, information, dependencies, invariants, exact bounds, and formal verification. HPG v22 extends the earlier identification and calibration foundation into weighted inequalities, tensor and kernel identities, algebraic symmetry, weighted cut profiles, and research on rank-transposition methods for graceful labelings.

This page is the **short research overview**. For exact theorem statements, use the [theorem catalogue](THEOREM_CATALOGUE.md); for the full mathematical development, use the [comprehensive research dossier](COMPREHENSIVE_RESEARCH_DOSSIER.md); for the module inventory, use the [mathematics/source guide](MATHEMATICS.md).

## Research areas

### Finite-parameter calibration and robust identification

The finite-n development studies response families satisfying explicit crossing and anchor-interpolation hypotheses. Under those hypotheses, formalized minimum-distance and robust-uniqueness results characterize schedule separation and the error budget. These are conditional theorems: applications must separately establish that their response family satisfies the hypotheses.

### Weighted inequalities and routing

The registered work includes weighted triangle/energy inequalities, finite routing and half-tour bounds, and incidence/normalization identities under stated assumptions.

### Tensor, kernel, and algebraic structure

The research includes relation-space and tensor-kernel descriptions, multi-term syzygy results, finite group-action/orbit compression, and algebraicity results for rational-coefficient polynomial systems. Each result is limited to its formal hypotheses; abstract orbit statements do not establish every concrete HPG fixed-point claim.

### Weighted cut profiles

The project develops finite weighted subset, pair-demand, and cut-deficit identities. Broader positive-error tensor-cut and asymptotic claims remain partial or open where the required bridges have not been established.

### Ordered top-n selector

An opt-in deterministic selector operates on a caller-supplied ordered list enumerating exactly the queried-input support. Its formal optimality theorem is conditional on that exact-support premise. The original powerset-based selector remains the default. Reported speedups come from synthetic Lean-interpreter workloads; they are not native-code or production benchmarks and do not establish general scaling or memory reduction.

### Graceful Tree Conjecture research

The separate Scratch research records rank transpositions, exact local edge-difference multiset updates, an infinite family repaired by two swaps, and finite path obstructions to universal short-repair or plateau-preserving rules. This is research-only work. No general repair theorem for arbitrary trees has been proved, no nongraceful tree has been found, and the Graceful Tree Conjecture remains unresolved.

## Formal and publication boundaries

The public v22 Lean package has a registered core, separate import-check fixtures, and separate GTC Scratch research modules. Exact inventory, included/excluded materials, and the external-review boundary are recorded in [PUBLICATION_STATUS.md](PUBLICATION_STATUS.md). Build commands and historical verification evidence are in [REPRODUCTION.md](REPRODUCTION.md).

The package does not make every historical statement a Lean theorem, and compilation does not certify every sentence in this overview or the comprehensive dossier. Some declarations use standard Lean axioms, including `propext`, `Quot.sound`, and `Classical.choice`; HPG v22 is not globally axiom-free. The [limitations register](LIMITATIONS.md) records open and conditional mathematical claims.

The public release does not include the complete historical master dossier, internal R20 candidate archive, private workpapers, or full machine-readable audit registers. No independent external mathematical peer review or certification is claimed.
