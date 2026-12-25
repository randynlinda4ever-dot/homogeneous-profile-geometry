# HPG formalization (Lean 4.22.0)

This directory is a self-contained Lean project for the published HPG mathematical results. It includes all 15 Lean source modules in the HPG v21 formalization and one root module that imports the complete library.

## Requirements

- Lean 4.22.0
- Lake (included with the Lean toolchain)

The project uses Lean's standard library and has no Mathlib or third-party package dependency.

## Build

From this directory:

```sh
lake build
```

A successful build compiles the root module `HPG` and its imported HPG21 modules.

## Published theorem mapping

| Public theorem | Lean source and declarations |
|---|---|
| Exact target identification under bounded substitutions | `HPG21/Identification.lean`: `overlap_iff`, `separation_iff`, `prefix_budget`, `target_coarsening` |
| Exact adaptive feasibility for finite questions | `HPG21/Decision.lean` and `HPG21/Finite.lean`: `Wins`, `checker_exact`; `HPG21/Example.lean`: `means`, `optimum` |
| Shared power-law exponent identification | `HPG21/Power.lean`: `fixed_exact`, `adaptive_exact` |
| Exact reserve for an incomplete experiment | `HPG21/Continuation.lean`: `repair_lower`, `repair_upper`, `extend_design`, `continuation_exact` |
| Exact calibration cost for a new subject | `HPG21/Calibration.lean`: `calibration_exact`, `new_subject`, `two_best` |

The remaining modules supply shared definitions, lemmas, constructions, and additional formally checked results included in the 15-module source audit.

## Scope

Lean checks the propositions encoded by these source files and their dependencies. It does not establish that a real-world dataset satisfies a theorem's assumptions or that an external implementation correctly models the mathematics. The public prose statements and their model assumptions are in the repository's `THEOREMS.md`.

## Reproducibility

The toolchain is pinned in `lean-toolchain`. No external package lock is needed because the project has no third-party Lean dependencies.
