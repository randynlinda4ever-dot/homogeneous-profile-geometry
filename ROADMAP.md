# HPG public roadmap

This roadmap describes the intended direction of Homogeneous Profile Geometry (HPG). It is a research plan, not a promise that every milestone will be achieved or a claim that in-progress work is complete.

## Public status at a glance

| Area | Public status |
|---|---|
| HPG v21 headline mathematics | Published in [THEOREMS.md](THEOREMS.md). |
| HPG v21 Lean foundation | Published and reproducibly buildable; see [VERIFICATION.md](VERIFICATION.md). |
| HPG v22 research and Lean source | Curated research documentation and the runnable Lean package are published under [v22/](v22/lean/README.md). The full historical master dossier, internal R20 archive, private workpapers, and machine-readable audit registers are not included. |
| Generalized structural and tensor theory | Active research direction. |
| Symmetry and algebraic methods | Active research direction. |
| Spectral, positivity, and optimization results | Active research direction. |
| Algorithmic efficiency claims | Require separate complexity analysis and benchmarks. |
| AI applications | Exploratory research direction; no performance claim is established by this repository. |

## Stage 1 — Preserve a reproducible mathematical foundation

**Status: Published baseline**

Maintain the HPG v21 public results, their assumptions, complete proof arguments, and reproducible Lean project.

Objectives:
- Keep theorem statements synchronized with their formal declarations.
- Preserve the pinned Lean toolchain and standalone build.
- Maintain transparent theorem and axiom audits.
- Correct errors openly and document the scope of every result.

## Stage 2 — Generalize the mathematical framework

**Status: Active research**

Extend the programme beyond its original identification and calibration problems.

Objectives:
- State results uniformly over arbitrary admissible finite sizes and whole-number parameters.
- Treat empty, singleton, zero-parameter, and other degenerate cases explicitly.
- Generalize from ordered lists to arbitrary finite index structures where ordering is irrelevant.
- Identify the precise assumptions needed for each generalization.
- Preserve all valid earlier results and their provenance.

## Stage 3 — Develop structural dependency and symmetry theory

**Status: Active research**

Build reusable mathematics for systems with interacting components and equivalent representations.

Research themes:
- dependencies among multiple subspaces and tensor components;
- exact kernels, intersections, dimensions, and degrees of freedom;
- symmetry actions, invariants, orbit structure, and algebraic descent;
- structured positivity and spectral constraints.

## Stage 4 — Turn structure into efficient computation

**Status: Planned research and evaluation**

Investigate whether mathematical structure can yield practical computational savings. Complexity analysis and reproducible baselines are required; an algebraic identity alone is not an efficiency result.

## Stage 5 — Explore applications

**Status: Exploratory**

Potential areas include robust identification, inverse problems, tensor methods, graph/tree/network optimization, exact algebraic computation, formally verified scientific software, and mathematical analysis of AI representations. Applications become established only with a defined problem, a correct mapping, and reproducible evidence.
