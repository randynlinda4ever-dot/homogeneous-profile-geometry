# HPG v22 — Mathematical Research and Formalization

**Documentation snapshot:** 24 December 2026  
**Publication scope:** Curated research dossier accompanied by a public, runnable Lean source package; not the full internal research archive

## Abstract

Homogeneous Profile Geometry (HPG) is a mathematical research programme studying structure, information, dependencies, invariants, exact bounds, and formal verification. HPG v22 expands the programme beyond its earlier identification and calibration foundation into weighted inequalities, tensor and kernel identities, algebraic symmetry, weighted cut profiles, and research on rank-transposition methods for graceful labelings.

This dossier is a curated summary of the research scope and public claim boundary. It does not assert that every historical statement has been proved, that every open problem is solved, or that the programme has undergone independent external review.

## Research areas

### Finite-parameter calibration and robust identification

The finite-n development studies response families satisfying explicit crossing and anchor-interpolation hypotheses. Under those hypotheses, formalized minimum-distance and robust-uniqueness results characterize schedule separation and the error budget. These are conditional theorems: applications must separately establish that their response family satisfies the hypotheses.

### Weighted inequalities and routing

The registered internal work includes weighted triangle/energy inequalities, finite routing and half-tour bounds, and incidence/normalization identities under stated assumptions.

### Tensor, kernel, and algebraic structure

The research includes relation-space and tensor-kernel descriptions, multi-term syzygy results, finite group-action/orbit compression, and algebraicity results for rational-coefficient polynomial systems. Each result is limited to its formal hypotheses; abstract orbit statements do not establish every concrete HPG fixed-point claim.

### Weighted cut profiles

The project develops finite weighted subset, pair-demand, and cut-deficit identities. Broader positive-error tensor-cut and asymptotic claims remain partial or open where the required bridges have not been established.

### Ordered top-n selector

An opt-in deterministic selector operates on a caller-supplied ordered list enumerating exactly the queried-input support. Its formal optimality theorem is conditional on that exact-support premise. The original powerset-based selector remains the default. Reported speedups come from synthetic Lean-interpreter workloads; they are not native-code or production benchmarks and do not establish general scaling or memory reduction.

### Graceful Tree Conjecture research

The internal research records rank transpositions, exact local edge-difference multiset updates, an infinite family repaired by two swaps, and finite path obstructions to universal short-repair or plateau-preserving rules. This is research-only work. No general repair theorem for arbitrary trees has been proved, no nongraceful tree has been found, and the Graceful Tree Conjecture remains unresolved.

## Verification boundary

The public v22 Lean package is included under `v22/lean/` and uses Lean 4.22.0. Its registered scope contains 18 core source roots and 8 independent import-check roots; eight additional GTC modules are research-only and are not part of the registered core build. Historical evidence includes an R13 clean Lake build of HPGV22Core and HPGV22Tests (7,110 jobs, exit code 0), R11 warning-as-error replay of 18/18 source roots and 8/8 import roots, and separate strict compilation of the eight GTC modules. The 26 registered R13 files were byte-identical to the R11 files.

The R20 candidate archive passed 114/114 package-to-extraction byte comparisons and 113/113 payload SHA-256/size checks. Those integrity checks are not a completed fresh clean-checkout build of the exact R20 archive. The public repository contains the curated v22 Lean source package, but not the full historical master dossier, internal R20 candidate archive, private workpapers, or full machine-readable audit registers. The root `formal/` directory remains the separate v21 formal baseline.

Some declarations use standard Lean axioms, including `propext`, `Quot.sound`, and `Classical.choice`. HPG v22 is not globally axiom-free.

## Publication boundary

This repository publishes the curated v22 research documentation and the runnable v22 Lean source package. It does not publish the complete historical master dossier, internal R20 archive, private workpapers, full machine-readable internal source registers, or excluded ProofWidgets npm assets. See [PUBLICATION_STATUS.md](PUBLICATION_STATUS.md), [LIMITATIONS.md](LIMITATIONS.md), and [REPRODUCTION.md](REPRODUCTION.md).
