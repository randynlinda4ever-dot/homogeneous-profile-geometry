# Homogeneous Profile Geometry

**Exact mathematics for structured representation, information, and robust identification.**

Homogeneous Profile Geometry (HPG) is a mathematical research programme concerned with how structured objects encode information, how hidden states can be identified from observations, and how reliable decisions can be made under uncertainty.

The central approach is proof-first: specify the mathematical model, derive exact conditions, establish matching upper and lower bounds where possible, and make the assumptions of every result explicit.

## Research themes

- **Geometry of representations.** Structural constraints, dimensions, projective descriptions, and finite algebraic models.
- **Identification and information.** When observations distinguish the property of interest, how much evidence is required, and when two explanations remain indistinguishable.
- **Robust and adaptive reasoning.** Error budgets, adaptive question strategies, exact stopping rules, and worst-case guarantees.
- **Calibration and transfer.** Shared mathematical laws with independent parameters, and the additional evidence needed to identify a new instance.

## Published mathematical results

| Result | Main conclusion |
|---|---|
| **Target identification** | Unique recovery is equivalent to strict pairwise Hamming separation between different-target explanations. |
| **Adaptive question planning** | A finite recurrence exactly characterizes whether an adaptive strategy can guarantee identification within a cost budget. |
| **Shared power laws** | A sharp threshold determines when a common whole-number exponent is identifiable despite corrupted readings and subject-specific scales. |
| **Incomplete experiments** | An exact formula gives the minimum follow-up reserve needed to guarantee exponent identification. |
| **Subject calibration** | Once the exponent is known, an exact formula gives the minimum additional readings needed to identify a subject's scale. |

All five results are stated for arbitrary admissible finite systems and whole-number parameters. Each theorem also records the hypotheses under which its conclusion holds.

## Formal Lean project

The complete 15-module Lean formalization is published in [formal/](formal/README.md). It includes all source modules, a pinned Lean 4.22.0 toolchain, Lake project configuration, and a strict theorem/axiom audit runner. The project has no Mathlib or third-party Lean package dependency.

Build it from the repository root:

~~~sh
cd formal
lake build
~~~

To reproduce the 129-declaration source audit and check theorem dependencies:

~~~sh
python tools/audit_lean.py --lean /path/to/lean
~~~

Omit the --lean argument when Lean 4.22.0 is already on PATH. See [formal/README.md](formal/README.md) and [VERIFICATION.md](VERIFICATION.md) for details.
## How HPG develops a result

1. **Model the problem.** Define the state space, observations, admissible parameters, and error assumptions.
2. **Find the exact obstruction.** Characterize when distinct explanations can produce the same observations.
3. **Prove both directions.** Establish a guarantee and show that the bound cannot be improved.
4. **Formalize the mathematics.** Connect the written statement to explicit Lean declarations and report the scope of verification.

This process distinguishes a mathematical guarantee from an empirical result. A theorem about a specified model does not, by itself, establish that a real-world system selected the right model or supplied correct observations.

## Repository guide

| File | Purpose |
|---|---|
| [THEOREMS.md](THEOREMS.md) | Definitions, theorem statements, and complete proof arguments. |
| [formal/](formal/README.md) | Complete Lean source project and reproducible formal audit. |
| [VERIFICATION.md](VERIFICATION.md) | Lean verification status, declaration mapping, and formal scope. |
| [CONTRIBUTING.md](CONTRIBUTING.md) | Standards for proposing and documenting mathematical results. |
| [LICENSE](LICENSE) | Repository license. |

## Mathematical standard

HPG results are presented with explicit domains, assumptions, and quantifiers. “General for whole-number parameters” means that the theorem has no hidden fixed cutoff on an admissible natural-number parameter or finite-system size. Finite models are welcome; bounded demonstrations are not substitutes for proofs that hold uniformly over the stated class.

The objective is clarity and verifiability: a reader should be able to identify exactly what is proved, why it is true, and what assumptions are required to use it.
