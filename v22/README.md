# HPG v22 — documentation and source

This directory contains the curated HPG v22 public research dossier, concise theorem catalogue, source/declaration maps, formal Lean package, figures, and publication records. Use this page as the v22 landing page; the repository-wide [HPG mathematics index](../MATH_INDEX.md) is the cross-version entry point.

## Choose the right document

| Your goal | Canonical document | What it contains |
|---|---|---|
| Read the principal formalized results | [Theorem catalogue](THEOREM_CATALOGUE.md) | Concise statements, hypotheses, conclusions, limitations, and links to authoritative Lean declarations |
| Read the full mathematical narrative | [Comprehensive research dossier](COMPREHENSIVE_RESEARCH_DOSSIER.md) | Foundations-to-frontier exposition across projective/profile theory, identification, weighted methods, tensor kernels, symmetry, and open research |
| Find a named formal declaration | [Declaration index](DECLARATION_INDEX.md) | 220 named declarations in the 18 registered core roots, with source-line links |
| Navigate mathematics by source module | [Mathematics and source guide](MATHEMATICS.md) | Topic-to-file map, source inventory, and module boundaries |
| Check what is proved, conditional, partial, or open | [Limitations register](LIMITATIONS.md) | Explicit claim boundaries and unresolved questions |
| Reproduce formal verification | [Reproduction guide](REPRODUCTION.md) | Pinned Lean/Mathlib versions, build commands, CI guidance, and verification limits |
| Understand publication scope and review status | [Publication status](PUBLICATION_STATUS.md) | Included/excluded materials, release disposition, and external-review boundary |
| Check attribution and dependency terms | [Attribution and change notices](EXTERNAL_SOURCE_ATTRIBUTION_AND_CHANGE_NOTICES_R20.md) · [third-party notices](THIRD_PARTY_NOTICES.md) | Source attribution and dependency-license records |

## Recommended reading paths

**Mathematics-first:** start with the [theorem catalogue](THEOREM_CATALOGUE.md), read the [limitations register](LIMITATIONS.md), then inspect the corresponding Lean declarations.

**Foundations-to-frontier:** read the [comprehensive research dossier](COMPREHENSIVE_RESEARCH_DOSSIER.md) in its numbered order. It contains 29 sections and nine linked SVG figures. The [dossier source snapshot](COMPREHENSIVE_DOSSIER_SOURCE_SNAPSHOT.md) records the historical source baseline used when the dossier was assembled.

**Formalization-first:** use the [declaration index](DECLARATION_INDEX.md), then the [Lean source guide](lean/README.md), and reproduce the checks using [REPRODUCTION.md](REPRODUCTION.md).

## Formal source layout

- `lean/src/` — 18 registered core source roots.
- `lean/tests/` — 8 independent import-check fixtures.
- `lean/Scratch/` — 8 GTC rank-transposition research modules, explicitly outside the registered core build.
- `lean/ThirdPartyLicenses/` — retained upstream dependency license and permission texts.

Build from the repository root:

```sh
cd v22/lean
lake build HPGV22Core HPGV22Tests
bash scripts/strict-replay.sh
```

The package pins Lean 4.22.0 and Mathlib 4.22.0. A successful build verifies registered declarations under their encoded assumptions; it does not prove every prose statement in the research dossier or close the open problems.

## Rebuild and verify the dossier figures

From this directory, with Python 3:

```sh
python figures/generate_figures.py
python verify_comprehensive_dossier.py
```

The generator uses only the Python standard library and deterministic SVG output. The verifier checks dossier integrity, embedded figures, source-link inventory, and selected worked-example arithmetic. It is a documentation-integrity check, not a mathematical peer review.

## Publication and review boundary

The [dossier source snapshot](COMPREHENSIVE_DOSSIER_SOURCE_SNAPSHOT.md) is a dated historical baseline, not a live pointer to the current `main` head. Check the [live Actions runs](https://github.com/randynlinda4ever-dot/homogeneous-profile-geometry/actions) for the exact commit under review.

The project distinguishes registered Lean theorems, conditional results, research-only material, empirical observations, and open problems. The GTC Scratch modules are not part of the core build. The project does not claim independent external mathematical peer review or global axiom-freedom.
