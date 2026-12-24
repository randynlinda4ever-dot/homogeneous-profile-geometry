# HPG v22 — Reproduction and Verification Boundaries

## What this repository reproduces

The root `formal/` directory is the published HPG v21 Lean project. Reproduce that formal baseline from the repository root:

```sh
cd formal
lake build
python tools/audit_lean.py
```

Use the pinned Lean 4.22.0 toolchain. The audit runner compiles the v21 source modules, audits declaration axiom dependencies, and runs its negative control. See [the root verification guide](../VERIFICATION.md).

## HPG v22 source availability

This release publishes HPG v22 documentation only. It does not include the internal HPG v22 Lean source tree, Lake manifest, complete historical master dossier, or internal R20 candidate archive. The v22 mathematical summaries are therefore not a runnable v22 checkout in this public repository.

## Internal v22 verification evidence and limits

The internal project records:
- **R13 clean Lake build:** HPGV22Core and HPGV22Tests completed 7,110 jobs with exit code 0 using Lean 4.22.0, nine pinned dependencies, and 7,067 unpacked Mathlib cache files.
- **R11 strict replay:** warning-as-error compilation passed 18/18 registered source roots and 8/8 independent import roots. The 26 registered source/import files were byte-identical between R11 and R13 (26/26 SHA-256 matches).
- **GTC Scratch:** all eight research-only modules separately passed warning-as-error compilation in the R13 record. They are outside the registered core and do not prove or disprove the Graceful Tree Conjecture.
- **R20 archive integrity:** 114/114 archive/package/fresh-extraction byte comparisons and 113/113 payload SHA-256/size checks passed. The 35 Lean files and three Lean configuration/toolchain files were unchanged from R18.

A duplicate R13 manual per-file strict replay was stopped after eight roots; do not describe it as a direct R13 18/8 strict replay. The evidence is R13's fresh registered Lake build plus byte-identical source equivalence to R11's strict replay.

R20 archive-integrity checks do not establish a completed fresh clean-checkout reproduction of the exact R20 archive. No new v22 build is claimed by this documentation-only publication.

## Mathematical and axiom boundary

Lean validates encoded propositions under their definitions, hypotheses, and dependencies. It does not establish that every real-world application satisfies the model assumptions or that every archival prose claim has been formalized. Some declarations rely on standard Lean axioms, including `propext`, `Quot.sound`, and `Classical.choice`; HPG v22 is not globally axiom-free.

## Independent review

The project owner waived seven planned external reviewer roles. No independent mathematical, technical, or dossier peer review is claimed.
