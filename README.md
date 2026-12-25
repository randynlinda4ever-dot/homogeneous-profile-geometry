# Homogeneous Profile Geometry (HPG)

**A proof-first mathematical research programme for structure, information, and computation.**

[![Lean verification](https://github.com/randynlinda4ever-dot/homogeneous-profile-geometry/actions/workflows/lean.yml/badge.svg)](https://github.com/randynlinda4ever-dot/homogeneous-profile-geometry/actions/workflows/lean.yml)
[![Documentation checks](https://github.com/randynlinda4ever-dot/homogeneous-profile-geometry/actions/workflows/docs.yml/badge.svg)](https://github.com/randynlinda4ever-dot/homogeneous-profile-geometry/actions/workflows/docs.yml)
[![Lean 4.22.0](https://img.shields.io/badge/Lean-4.22.0-6f4f9b.svg)](formal/lean-toolchain)
[![HPG v22 source](https://img.shields.io/badge/HPG-v22%20Lean%20source-blue.svg)](v22/lean/README.md)

HPG studies how complex systems are structured, what can be inferred from partial or imperfect information, which constraints govern their possible states, and how those conclusions can be proved exactly.

## Start with the mathematics

The [mathematics index](MATH_INDEX.md) is the cross-version entry point. For concise, theorem-by-theorem statements, use the [v21 theorem catalogue](THEOREMS.md) or [v22 theorem catalogue](v22/THEOREM_CATALOGUE.md).

For the broader foundations-to-frontier treatment—including homogeneous/projective arithmetic, observation profiles, robust identification, weighted inequalities, tensor kernels, algebraic symmetry, figures, and open problems—read the [HPG v22 Comprehensive Research Dossier](v22/COMPREHENSIVE_RESEARCH_DOSSIER.md). Its [source snapshot](v22/COMPREHENSIVE_DOSSIER_SOURCE_SNAPSHOT.md) records the exact public source baseline used when the dossier was assembled.

## Project and research map

| Goal | Best starting point |
|---|---|
| Navigate all mathematics across versions | [Mathematics index](MATH_INDEX.md) |
| Explore the complete v22 release | [v22 documentation hub](v22/README.md) |
| Read concise theorem statements | [v21 theorems](THEOREMS.md) · [v22 theorem catalogue](v22/THEOREM_CATALOGUE.md) |
| Read the full research narrative | [Comprehensive v22 dossier](v22/COMPREHENSIVE_RESEARCH_DOSSIER.md) |
| Find a formal declaration | [v22 declaration index](v22/DECLARATION_INDEX.md) |
| Navigate source modules by topic | [v22 mathematics guide](v22/MATHEMATICS.md) |
| Understand open and conditional claims | [v22 limitations register](v22/LIMITATIONS.md) |
| Build and reproduce Lean checks | [v21 formal guide](formal/README.md) · [v22 Lean guide](v22/lean/README.md) · [v22 reproduction guide](v22/REPRODUCTION.md) |
| Review, contribute, or inspect provenance | [review guide](REVIEW_GUIDE.md) · [contribution standards](CONTRIBUTING.md) · [provenance](PROVENANCE.md) |

## A flagship theorem: the sharp threshold for target recovery

Suppose each possible world h predicts a finite answer word wₕ, and a transcript may contain at most eₕ substitutions when explained by that world. Let t(h) be the target associated with h, and let D₍H₎ denote Hamming distance.

The target is uniquely determined by every transcript compatible with at least one world **if and only if**

> t(h) ≠ t(k) ⇒ D₍H₎(wₕ, wₖ) > eₕ + eₖ

for every pair of worlds h, k.

The strict inequality is sharp. For example, if one explanation permits one incorrect response and another permits two, their predicted answer words must differ in at least four positions. If they differ in only three, a transcript can lie within both error allowances, so the target cannot always be recovered.

The theorem distinguishes **targets**, not necessarily hidden worlds: two different worlds with the same target do not need to be distinguished. Read the full proof in [THEOREMS.md, Theorem 1](THEOREMS.md#1-exact-target-identification-under-bounded-substitutions), and inspect its Lean declarations in [Identification.lean](formal/HPG21/Identification.lean).

## For AI and machine-learning researchers

HPG is a mathematical research programme, not an AI model or a demonstrated improvement to an existing model. Its possible relevance to AI is exploratory: the work studies structure, dependencies, invariants, information, optimization, and formal guarantees that may help frame questions about model representations and systems of interacting components. No AI accuracy, reasoning, or efficiency gain is claimed. See [the research vision](VISION.md#why-ai-is-a-possible-application) and the [v22 public-scope summary](v22/HPG_v22_Public_Dossier.md).

## Reproduce the formal source

The repository contains two separate Lean projects. Their toolchains, dependencies, and verification scopes are independent.

**HPG v22**, from the repository root:

```sh
cd v22/lean
lake build HPGV22Core HPGV22Tests
bash scripts/strict-replay.sh
```

The v22 project pins Lean 4.22.0 and Mathlib 4.22.0. The 18 registered core roots and 8 independent import-check roots are built separately from the 8 GTC Scratch research modules. The GTC material is not part of the registered core and does not prove or disprove the Graceful Tree Conjecture.

**HPG v21**, from the repository root:

```sh
cd formal
lake build
python tools/audit_lean.py
```

[Open HPG in GitHub Codespaces](https://codespaces.new/randynlinda4ever-dot/homogeneous-profile-geometry) for a browser-based Lean development environment. GitHub account and Codespaces availability are required.

## Cite and explore

- [Repository citation](CITATION.cff) · [v22 release citation](v22/CITATION.md)
- [Public roadmap](ROADMAP.md) · [research vision](VISION.md)
- [Contribution and proof standards](CONTRIBUTING.md) · [independent human review guide](REVIEW_GUIDE.md)
- [Root provenance and MIT scope](PROVENANCE.md) · [v22 publication status](v22/PUBLICATION_STATUS.md)

The public v22 release is a curated research and formal-source package. Read the [limitations register](v22/LIMITATIONS.md) alongside broad claims. No independent external mathematical peer review or certification is claimed.
