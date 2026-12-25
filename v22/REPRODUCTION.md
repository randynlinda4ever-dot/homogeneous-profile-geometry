# HPG v22 — Reproduction and Verification

This is the canonical guide to reproducing checks for the public HPG v22 Lean package. It records the v22 commands, historical verification evidence, and limits of what those checks establish. For the earlier v21 baseline, use the [v21 formal guide](../formal/README.md) and [root verification record](../VERIFICATION.md).

## Requirements

- Lean 4.22.0, pinned in `v22/lean/lean-toolchain`.
- Lake, included with Lean.
- Network access on the first build to fetch the exact pinned dependencies and Mathlib cache.

## Build the public v22 package

From the repository root:

```sh
cd v22/lean
lake build HPGV22Core HPGV22Tests
bash scripts/strict-replay.sh
```

The registered Lake build covers 18 core source roots and 8 independent import-check fixtures. The strict replay script recompiles those 26 registered files with warnings treated as errors and scans the registered source/test files for explicit `axiom`, `sorry`, `admit`, and `sorryAx` markers. Eight additional GTC rank-transposition modules are in `Scratch/`; they are deliberately outside the registered core and are not included in the normal build.

## Recorded verification evidence

The internal R13 reproduction record reports a clean Lake build of HPGV22Core and HPGV22Tests under Lean 4.22.0 (7,110 jobs, exit code 0). The R11 record reports warning-as-error replay of 18/18 registered source roots and 8/8 import-check roots; the 26 registered source/import files were byte-identical between R11 and R13. The eight GTC Scratch modules were separately reported as passing warning-as-error compilation in R13.

The R20 archive-integrity checks passed 114/114 archive/package/fresh-extraction byte comparisons and 113/113 payload SHA-256/size checks. These checks establish archive integrity; they are not a fresh clean-checkout build of the exact R20 archive.

## Current hosted verification

GitHub Actions is configured to build both public Lean projects and run their strict checks. Check the [live Actions page](https://github.com/randynlinda4ever-dot/homogeneous-profile-geometry/actions) for the status of the latest hosted run. A run that is queued or in progress must not be described as passing. For v22, inspect the job attached to the exact commit under review.

## What the checks establish

Lean checks that a proposition follows from its encoded definitions, hypotheses, and dependencies. It does not establish that a real-world application satisfies the model assumptions, that every historical prose claim has been formalized, or that a separate software implementation correctly realizes the specification.

Some declarations use standard Lean axioms, including `propext`, `Quot.sound`, and `Classical.choice`; HPG v22 is not globally axiom-free. See the [limitations register](LIMITATIONS.md) for the mathematical status and axiom boundary.

## Related release records

- [Publication status](PUBLICATION_STATUS.md) — included/excluded materials and independent-review status.
- [Repository provenance](../PROVENANCE.md) — owner-origin statements, supervised AI work, and HPG license scope.
- [Third-party notices](THIRD_PARTY_NOTICES.md) — external-source and dependency attribution boundaries.
