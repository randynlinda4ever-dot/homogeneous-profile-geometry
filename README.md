# Homogeneous Profile Geometry (HPG)

**A proof-first mathematical research programme for structure, information, and computation.**

Homogeneous Profile Geometry (HPG) studies how complex systems are structured, what can be inferred from partial or imperfect information, which constraints govern their possible states, and how those conclusions can be proved exactly.

The long-term ambition is to develop a unified mathematical toolkit for analyzing structured systems—from finite identification problems and algebraic models to tensor interactions, optimization, networks, and, potentially, the mathematical foundations of more reliable AI systems.

HPG is built around a simple standard:

> **Model precisely. Find the obstruction. Prove the exact result. Verify the mathematics. Measure the computation.**

This repository presents the public mathematical foundation and the direction in which the programme is developing. It distinguishes established results from active research and longer-term applications.

---

## The central questions

Across many areas of mathematics and computation, related questions recur:

- **Structure:** What are the admissible states, representations, and constraints?
- **Identification:** Which observations are sufficient to distinguish the property that matters?
- **Dependencies:** Which components are genuinely independent, and which combinations are redundant?
- **Invariants and symmetry:** What remains unchanged under transformations or alternative representations?
- **Bounds and resources:** What is the exact cost, error tolerance, or computational requirement?
- **Verification:** Which conclusions follow from the formal assumptions, and can a proof checker validate them?

HPG seeks reusable theorems that answer these questions for entire classes of finite or algebraic systems, rather than isolated examples.

## What is established today

### Public HPG v21 foundation

The current public mathematical baseline contains five headline results, each stated with its assumptions and proof argument.

| Result | What it establishes |
|---|---|
| **Robust target identification** | An exact pairwise separation criterion for unique target recovery under bounded substitutions. |
| **Adaptive question planning** | A necessary-and-sufficient recurrence for whether a finite adaptive strategy can guarantee identification within a cost budget. |
| **Shared power-law identification** | A sharp threshold for identifying a common whole-number exponent when subjects have independent positive integer scales. |
| **Incomplete-experiment reserve** | The exact worst-case number of additional observations needed to guarantee exponent identification. |
| **New-subject calibration** | The exact additional observation cost for identifying a subject-specific coefficient once the shared exponent is known. |

Read the full statements and proofs in [THEOREMS.md](THEOREMS.md).

### Reproducible formal foundation

The public formal project includes:

- 15 Lean source modules;
- Lean 4.22.0 toolchain pinning;
- a standalone Lake project with no Mathlib or third-party Lean package dependency;
- a reproducible source build;
- a theorem-declaration and axiom-dependency audit, including a negative control.

The published audit covers 129 declarations, including supporting lemmas and generated catalog statements. This is not a claim of 129 independent discoveries.

Start with [VERIFICATION.md](VERIFICATION.md) and [formal/README.md](formal/README.md).

~~~sh
cd formal
lake build
python tools/audit_lean.py
~~~

Use Lean 4.22.0. The audit script also accepts an explicit Lean executable path; see the verification guide.

---

## Where HPG is going

The active research direction broadens the original identification and information-theoretic foundation into a framework for more general structured systems.

| Research direction | Long-term objective |
|---|---|
| **General finite structures** | State results uniformly over arbitrary admissible finite sizes and whole-number parameters, including boundary and degenerate cases. |
| **Subspace and tensor dependencies** | Characterize hidden relations, independent degrees of freedom, and exact dimensions in multi-component systems. |
| **Symmetry and algebraic structure** | Understand invariants, orbit structure, and when representations or solutions can be reduced without losing essential information. |
| **Positivity and spectral constraints** | Develop exact certificates and bounds for structured quadratic, metric, and optimization problems. |
| **Efficient computation** | Turn structural theorems into algorithms that avoid redundant enumeration and exploit symmetry, sparsity, and canonical forms. |
| **Formal mathematical verification** | Connect published statements to Lean declarations, independent imports, and transparent axiom audits. |

These are research objectives, not a declaration that every problem in these areas has already been solved. The current public formal package remains the HPG v21 baseline. The broader HPG v22 research line is in development and will be added to this repository only as results pass publication and verification review.

See [VISION.md](VISION.md) for the larger aim and [ROADMAP.md](ROADMAP.md) for the staged development plan.

## Why this could matter

A mature HPG framework could contribute mathematical tools to:

- robust identification, experiment design, and information acquisition;
- tensor methods, inverse problems, and structured model analysis;
- graph, tree, routing, and network optimization;
- exact algebraic computation and symmetry reduction;
- proof-producing scientific and mathematical software;
- research into more reliable AI systems.

### The AI connection

One long-term research direction is to use structural mathematics to study how AI systems represent information, combine specialized components, manage redundancy, and verify selected conclusions.

For example, exact dependency results may eventually help analyze whether multiple components encode overlapping or independent information. Formal methods may help verify narrowly specified operations or mathematical claims.

**This is a potential application, not a demonstrated HPG capability or a claim that HPG has already improved an AI model.** Such claims would require working implementations, independent baselines, and reproducible evaluations.

## How HPG develops a result

1. **Specify the model.** Define the objects, domains, admissible parameters, observations, and assumptions.
2. **Characterize the obstruction.** Identify exactly when different states or explanations remain indistinguishable, dependent, or infeasible.
3. **Prove the boundary.** Establish both directions where possible: a guarantee and a matching impossibility or lower bound.
4. **Generalize carefully.** Handle arbitrary admissible finite sizes, whole-number parameters, and degenerate cases.
5. **Formalize the statement.** Connect the written theorem to Lean declarations and audit its dependencies.
6. **Evaluate computation.** Benchmark algorithms separately from mathematical correctness claims.

## The HPG standard

HPG distinguishes four kinds of statements:

- **Established:** a precise mathematical statement with a complete proof and a clear scope.
- **Formally verified:** the corresponding encoded proposition has been checked by Lean under its declared assumptions.
- **Conditional or conjectural:** the result depends on an explicit premise or remains a research proposal.
- **Empirical:** an observed computational or experimental outcome, with its workload and baseline stated.

A Lean proof validates the encoded mathematics. It does not automatically establish that real-world data satisfy the model assumptions, that an implementation matches its specification, or that an algorithm is efficient.

HPG does not treat a finite experiment as a proof for all finite sizes, a successful compilation as evidence of novelty, or a promising application as a demonstrated result.

## Repository guide

| Document | Purpose |
|---|---|
| [VISION.md](VISION.md) | The long-term mathematical and computational ambition of HPG. |
| [ROADMAP.md](ROADMAP.md) | Public development stages, release gates, and current publication boundary. |
| [THEOREMS.md](THEOREMS.md) | Definitions, five headline theorem statements, proofs, and assumptions. |
| [VERIFICATION.md](VERIFICATION.md) | Lean build, declaration mapping, axiom audit, and scope of verification. |
| [formal/](formal/README.md) | The reproducible Lean project. |
| [CONTRIBUTING.md](CONTRIBUTING.md) | Standards for mathematical contributions and review. |
| [LICENSE](LICENSE) | Repository license. |

## Contributing

Contributions are welcome when they strengthen the mathematics, formalization, reproducibility, or exposition. A useful contribution states its assumptions, handles edge cases, gives a complete proof, identifies relevant prior work, and clearly maps any formal claim to its Lean declarations.

Start with [CONTRIBUTING.md](CONTRIBUTING.md).

---

**HPG is a research programme, not a finished universal theory.** Its ambition is broad; its claims must remain exact, reviewable, and earned one theorem at a time.
