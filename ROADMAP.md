# HPG public roadmap

This roadmap describes the intended direction of Homogeneous Profile Geometry (HPG). It is a research plan, not a promise that every milestone will be achieved or a claim that in-progress work is complete.

## Public status at a glance

| Area | Public status |
|---|---|
| HPG v21 headline mathematics | Published in [THEOREMS.md](THEOREMS.md). |
| HPG v21 Lean foundation | Published and reproducibly buildable; see [VERIFICATION.md](VERIFICATION.md). |
| Broader HPG v22 research line | In development; not yet published here as a complete, release-ready package. |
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

The publication standard is an exact theorem with a complete proof and a clearly scoped formalization where applicable. Candidate results and partial proof obligations must remain visibly labeled as such.

## Stage 4 — Turn structure into efficient computation

**Status: Planned research and evaluation**

Investigate whether the mathematical structure can yield practical computational savings.

Objectives:
- replace redundant enumeration with canonical or symmetry-reduced representations where valid;
- exploit sparse structure and decompositions;
- derive algorithms from exact recurrences and structural identities;
- analyze time, memory, and scaling complexity;
- benchmark against transparent baselines on identical workloads.

A simpler-looking formula or fewer symbolic terms does not by itself establish a faster algorithm.

## Stage 5 — Explore applications

**Status: Exploratory**

Potential application areas include:

- robust identification and experiment design;
- inverse problems and tensor methods;
- graph, tree, routing, and network optimization;
- exact algebraic computation;
- formally verified mathematical and scientific software;
- mathematical analysis of AI representations, specialist coordination, and selected verification tasks.

Applications become established only when there is a well-defined problem, a correct mapping from the mathematics to that problem, and reproducible evidence of usefulness.

## Publication gates

A new result should enter the established public theorem catalogue only after the following checks appropriate to that result have been completed:

1. **Statement gate:** definitions, domains, quantifiers, and assumptions are explicit.
2. **Proof gate:** a complete mathematical proof exists, including edge cases.
3. **Provenance gate:** relevant prior work has been checked and novelty language is appropriately restrained.
4. **Formal gate:** when Lean verification is claimed, the exact declaration, imports, toolchain, and axiom dependencies are recorded.
5. **Independence gate:** important formal results receive a separate import or downstream-use check where appropriate.
6. **Computation gate:** any performance claim is supported by reproducible benchmarks and a stated baseline.
7. **Documentation gate:** the public theorem catalogue, verification guide, and status labels agree.

Not every exploratory idea needs to pass every gate before it can be discussed. It must, however, be labeled honestly.

## What will not be claimed prematurely

HPG will not describe itself as a completed universal theory, claim mathematical novelty from Lean compilation alone, infer real-world correctness from a formal proof whose assumptions have not been validated, or claim AI improvements without reproducible model evaluations.

## How to follow progress

The public repository will prioritize stable results, reproducible formalizations, and clear research summaries. Internal work files and incomplete candidate proofs are not automatically public releases. When a result is ready, it should arrive with enough context for an independent reader to inspect what is proved and reproduce the relevant checks.
