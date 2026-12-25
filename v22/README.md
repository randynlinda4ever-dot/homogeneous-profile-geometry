# HPG v22 — documentation and source

This is the landing page for the curated HPG v22 release. The repository-wide [mathematics index](../MATH_INDEX.md) covers both v21 and v22; this page organizes the v22-specific reading, source, and verification material.

## Choose the right document

| Your goal | Canonical document | What it contains |
|---|---|---|
| Get a concise release summary | [Public research overview](HPG_v22_Public_Dossier.md) | Main research areas, release scope, and claim boundaries |
| Read principal formalized results | [Theorem catalogue](THEOREM_CATALOGUE.md) | Readable statements, hypotheses, conclusions, and links to authoritative Lean declarations |
| Read the full mathematical narrative | [Comprehensive research dossier](COMPREHENSIVE_RESEARCH_DOSSIER.md) | Foundations-to-frontier exposition with nine linked SVG figures |
| Find an exact formal declaration | [Declaration index](DECLARATION_INDEX.md) | 220 named declarations in the 18 registered core roots, with source-line links |
| Browse the source by mathematical topic | [Mathematics and source guide](MATHEMATICS.md) | Complete inventory of registered roots and separate GTC Scratch modules |
| Check open, partial, and conditional claims | [Limitations register](LIMITATIONS.md) | Mathematical claim boundaries and unresolved questions |
| Reproduce formal verification | [Reproduction guide](REPRODUCTION.md) | Pinned versions, commands, hosted CI guidance, and verification limits |
| Check release scope and review status | [Publication status](PUBLICATION_STATUS.md) | Published/excluded materials and independent-review boundary |
| Inspect external attribution | [External-source notices](EXTERNAL_SOURCE_ATTRIBUTION_AND_CHANGE_NOTICES_R20.md) | Identified mathematical source families, adaptations, and qualifications |
| Inspect dependency terms | [Third-party notices](THIRD_PARTY_NOTICES.md) · [retained license texts](lean/ThirdPartyLicenses/README.md) | External source boundaries and exact pinned dependency notices |

## Recommended reading paths

**Mathematics-first:** read the [theorem catalogue](THEOREM_CATALOGUE.md), check the [limitations register](LIMITATIONS.md), then inspect the linked Lean declarations.

**Foundations-to-frontier:** read the [comprehensive research dossier](COMPREHENSIVE_RESEARCH_DOSSIER.md). Its [source snapshot](COMPREHENSIVE_DOSSIER_SOURCE_SNAPSHOT.md) records the historical public source baseline used when the dossier was assembled.

**Formalization-first:** use the [declaration index](DECLARATION_INDEX.md), then the [Lean package guide](lean/README.md), and follow [REPRODUCTION.md](REPRODUCTION.md).

## Formal source layout

- `lean/src/` — 18 registered core source roots.
- `lean/tests/` — 8 independent import-check fixtures.
- `lean/Scratch/` — 8 GTC rank-transposition research modules, outside the registered core build.
- `lean/ThirdPartyLicenses/` — retained upstream dependency license and permission texts.

The package pins Lean 4.22.0 and Mathlib 4.22.0. A successful build verifies registered declarations under their encoded assumptions; it does not verify every sentence in the research dossier or close the open problems.

## Rebuild and verify the dossier figures

From this directory, with Python 3:

```sh
python figures/generate_figures.py
python verify_comprehensive_dossier.py
```

The generator uses only the Python standard library and deterministic SVG output. The verifier checks dossier integrity, embedded figures, source-link inventory, and selected worked-example arithmetic. It is a documentation-integrity check, not a mathematical peer review.

## Publication and review boundary

The [publication status](PUBLICATION_STATUS.md) is the source of truth for the included/excluded release inventory and external-review status. Use [REPRODUCTION.md](REPRODUCTION.md) for build evidence and the live [Actions runs](https://github.com/randynlinda4ever-dot/homogeneous-profile-geometry/actions) for the exact commit under review. The [comprehensive dossier source snapshot](COMPREHENSIVE_DOSSIER_SOURCE_SNAPSHOT.md) is a historical baseline, not a live pointer to the current `main` head.
