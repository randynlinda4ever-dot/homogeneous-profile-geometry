# Formal verification

The complete Lean formalization is included under [formal/](formal/README.md). It contains all 15 HPG v21 source modules, a root module importing the full source set, a pinned toolchain, a standalone Lake project, and a reproducible theorem/axiom audit runner.

## Verification environment

- **Lean:** 4.22.0
- **Public theorem declarations:** 129
- **Source modules:** 15
- **Mathlib dependency:** none; the project uses Lean's standard library.
- **Axiom audit:** all audited declaration dependencies were within `propext`, `Quot.sound`, and `Classical.choice`.

The declaration count includes supporting lemmas, generated catalog statements, and refutations. It is not a count of 129 independent mathematical discoveries.

## Reproduce the build

From the repository root:

~~~sh
cd formal
lake build
~~~

The project pins Lean 4.22.0 in `formal/lean-toolchain`. Its Lake manifest records no external Lean packages.

## Reproduce the strict theorem and axiom audit

With Python 3 and Lean 4.22.0 installed:

~~~sh
cd formal
python tools/audit_lean.py --lean /path/to/lean
~~~

Omit `--lean` when Lean is already on PATH. The audit runner compiles each of the 15 modules with warnings treated as errors, enumerates theorem declarations, checks every declaration's axiom dependencies, and runs a negative control that must fail.

## Published theorem mapping

| Published result | Lean declarations |
|---|---|
| Exact target separation under bounded substitutions | `HPG21/Identification.lean`: `overlap_iff`, `separation_iff`, `prefix_budget`, `target_coarsening` |
| Adaptive feasibility and robust question planning | `HPG21/Decision.lean`, `HPG21/Finite.lean`: `Wins`, `checker_exact`; `HPG21/Example.lean`: `means`, `optimum` |
| Shared power-law exponent identification | `HPG21/Power.lean`: `fixed_exact`, `adaptive_exact` |
| Exact reserve for an incomplete power-law schedule | `HPG21/Continuation.lean`: `repair_lower`, `repair_upper`, `extend_design`, `continuation_exact` |
| Exact calibration cost for a new subject | `HPG21/Calibration.lean`: `calibration_exact`, `new_subject`, `two_best` |

The complete source modules also contain supporting definitions and additional formally checked results. The five headline statements and their assumptions are explained in [THEOREMS.md](THEOREMS.md).

## What formal verification establishes

A Lean proof establishes that the encoded proposition follows from its encoded definitions, assumptions, and dependencies. It precisely checks the formal mathematical argument.

It does not, by itself, establish that an application selected the correct hypothesis class, that real observations satisfy the stated input and error assumptions, that a parser or data pipeline faithfully represents the intended problem, or that a software implementation behaves correctly outside the proved specification.

## Verification performed for this release

On December 22, 2026, the included project completed `lake build` successfully with Lean 4.22.0. The included `tools/audit_lean.py` runner also completed successfully: all 15 source modules compiled, 129 theorem declarations were audited, all axiom dependencies were within the stated foundational set, and the negative control was rejected.

## Standard for formal claims

Formal claims should identify the exact theorem or lemma checked, the definitions and assumptions it depends on, the Lean and dependency versions, and whether the complete result or only a supporting component was formalized. The scope of a checked declaration should never be extended beyond its actual proposition.
