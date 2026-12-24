# HPG v22 — public release status

**Snapshot:** 24 December 2026  
**Release scope:** curated research documentation and Lean source package

## Published

- Curated HPG v22 public research dossier, limitations, attribution, and third-party notices.
- Runnable Lean source package under [lean/](lean/README.md), containing 18 registered core source roots and 8 independent import-check fixtures.
- Eight GTC rank-transposition modules in lean/Scratch/, clearly separated from the registered core.
- Lean 4.22.0 toolchain pin, Lake package configuration/manifest, strict source/import replay script, and 12 retained upstream dependency license/permission texts.
- Root [PROVENANCE.md](../PROVENANCE.md), which explains owner-origin statements, supervised AI work, the limited MIT scope, third-party notices, and verification boundaries.

## Not included

The full historical master dossier, internal R20 candidate archive, private audit workpapers, and full machine-readable origin/rights registers are not included. The excluded ProofWidgets npm lockfile, npm-installed dependencies, generated widget bundle, fonts, and widget assets are not redistributed.

## Verification

The R20 clean-room reproduction record reports:

- Fresh Lake build of HPGV22Core and HPGV22Tests under Lean 4.22.0.
- Strict warning-as-error replay of 18/18 registered core roots and 8/8 import-check roots.
- No explicit axiom, sorry, or admit declaration hits in the 26 registered source/import files.
- Separate strict warning-as-error compilation of the 8 GTC Scratch modules.

The public GitHub Actions workflow repeats the v21 and v22 builds and strict checks. Consult the live Actions page for the current hosted result; do not treat a newly added workflow as a completed passing run.

## Review and claim boundaries

The project owner waived seven planned external reviews. No independent mathematical, technical, or dossier review was performed. This is not a peer-reviewed or externally certified release.

OPEN and PARTIAL mathematical claims remain labelled in [LIMITATIONS.md](LIMITATIONS.md). The Graceful Tree Conjecture remains unresolved. The v22 Lean package is a source publication, not a claim that every statement in the historical master dossier has been proved.
