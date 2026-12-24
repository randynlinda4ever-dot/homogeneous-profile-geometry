# HPG v22 — Lean source package

This directory is the runnable public HPG v22 Lean package.

## Requirements

- Lean 4.22.0 (pinned in lean-toolchain)
- Lake, included with Lean
- Network access on the first build to fetch the exact pinned Mathlib/dependency revisions

## Build the registered v22 core and import fixtures

From this directory:

    lake build HPGV22Core HPGV22Tests
    bash scripts/strict-replay.sh

The Lake project registers 18 core source roots and 8 independent import-check roots. The strict replay script recompiles those 26 files with warnings treated as errors and scans the registered source/test files for explicit axiom, sorry, admit, and sorryAx markers.

## Layout

- src/ — 18 registered HPG v22 source roots.
- tests/ — 8 independent import-check fixtures.
- Scratch/ — 8 separate GTC rank-transposition research modules. These are not registered Lake roots and are not included in the normal core build.
- ThirdPartyLicenses/ — retained upstream root/nested license and permission texts for the pinned dependencies.
- lakefile.lean, lake-manifest.json, lean-toolchain — package configuration and exact toolchain/dependency pins.
- scripts/strict-replay.sh — warning-as-error replay for the registered source and import-check roots.

## Scope

The v22 source package is separate from the v21 Lean baseline under the repository-root formal/ directory. It does not include the full historical master dossier or private audit workpapers. The eight Scratch modules concern rank-transposition research; they do not prove or disprove the Graceful Tree Conjecture.

The HPG license scope and source-origin qualifications are described in [the repository provenance record](../../PROVENANCE.md). Third-party terms remain separate; see [ThirdPartyLicenses/README.md](ThirdPartyLicenses/README.md).
