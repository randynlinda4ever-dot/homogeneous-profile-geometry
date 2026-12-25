# HPG v22 — Reproduction and Verification

This repository contains two separate Lean projects. Use the project-specific instructions below; a successful build verifies the encoded declarations in that project, not every statement in the historical research archive.

## HPG v22 — public Lean source package

The runnable v22 package is published under [lean/](lean/README.md).

Requirements:
- Lean 4.22.0, pinned in `lean-toolchain`.
- Lake, included with Lean.
- Network access on the first build to fetch the exact pinned dependencies and Mathlib cache.

From the repository root:

```sh
cd v22/lean
lake build HPGV22Core HPGV22Tests
bash scripts/strict-replay.sh
```

The registered Lake build covers 18 core source roots and 8 independent import-check fixtures. The strict replay script recompiles those 26 registered files with warnings treated as errors and scans the registered source/test files for explicit `axiom`, `sorry`, `admit`, and `sorryAx` markers. Eight additional GTC rank-transposition modules are in `Scratch/`; they are deliberately outside the registered core and are not included in the normal build.

## HPG v21 — public formal baseline

The earlier v21 Lean project remains available under [../formal/](../formal/README.md). From the repository root:

```sh
cd formal
lake build
python tools/audit_lean.py
```

This compiles the 15 v21 source modules and runs the theorem/axiom audit described in [the root verification guide](../VERIFICATION.md).

## Recorded verification evidence and current CI

The internal R13 reproduction record reports a clean Lake build of HPGV22Core and HPGV22Tests under Lean 4.22.0 (7,110 jobs, exit code 0). The R11 record reports warning-as-error replay of 18/18 registered source roots and 8/8 import-check roots; the 26 registered source/import files were byte-identical between R11 and R13. The eight GTC Scratch modules were separately reported as passing warning-as-error compilation in R13.

The R20 archive-integrity checks passed 114/114 archive/package/fresh-extraction byte comparisons and 113/113 payload SHA-256/size checks. These checks establish archive integrity; they are not a fresh clean-checkout build of the exact R20 archive.

GitHub Actions is configured to build both public Lean projects and run their strict checks. Check the [live Actions page](https://github.com/randynlinda4ever-dot/homogeneous-profile-geometry/actions) for the status of the latest hosted run. A run that is queued or in progress must not be described as passing.

## Mathematical and axiom boundaries

Lean checks that a proposition follows from its encoded definitions, hypotheses, and dependencies. It does not establish that a real-world application satisfies the model assumptions, that every historical prose claim has been formalized, or that a separate software implementation correctly realizes the specification. Some declarations use standard Lean axioms, including `propext`, `Quot.sound`, and `Classical.choice`; neither project is claimed to be globally axiom-free.

## Independent review

The project owner waived seven planned external reviewer roles. No independent mathematical, technical, or dossier peer review is claimed. The public source and documentation are available for independent examination, but publication and automated compilation are not substitutes for external review.

## Publication boundary

The repository includes the curated v22 dossier and the public v22 Lean source package. It does not include the full historical master dossier, internal R20 candidate archive, private workpapers, or full machine-readable origin/rights registers. See [LIMITATIONS.md](LIMITATIONS.md), [PUBLICATION_STATUS.md](PUBLICATION_STATUS.md), and the root [PROVENANCE.md](../PROVENANCE.md).
