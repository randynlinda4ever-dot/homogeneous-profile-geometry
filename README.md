# Homogeneous Profile Geometry (HPG)

**A proof-first mathematical research programme for structure, information, and computation.**

[![Lean verification](https://github.com/randynlinda4ever-dot/homogeneous-profile-geometry/actions/workflows/lean.yml/badge.svg)](https://github.com/randynlinda4ever-dot/homogeneous-profile-geometry/actions/workflows/lean.yml)
[![Documentation checks](https://github.com/randynlinda4ever-dot/homogeneous-profile-geometry/actions/workflows/docs.yml/badge.svg)](https://github.com/randynlinda4ever-dot/homogeneous-profile-geometry/actions/workflows/docs.yml)
[![Lean 4.22.0](https://img.shields.io/badge/Lean-4.22.0-6f4f9b.svg)](formal/lean-toolchain)
[![HPG v22 source](https://img.shields.io/badge/HPG-v22%20Lean%20source-blue.svg)](v22/lean/README.md)

HPG studies how complex systems are structured, what can be inferred from partial or imperfect information, which constraints govern their possible states, and how those conclusions can be proved exactly.

## Choose your route

| What you want to do | Start here |
|---|---|
| Get a short overview of HPG v22 | [Public research overview](v22/HPG_v22_Public_Dossier.md) |
| Navigate the mathematics across versions | [Cross-version mathematics index](MATH_INDEX.md) |
| Read the principal theorem statements | [HPG v21 theorems](THEOREMS.md) · [HPG v22 theorem catalogue](v22/THEOREM_CATALOGUE.md) |
| Read the full mathematical narrative | [Comprehensive v22 research dossier](v22/COMPREHENSIVE_RESEARCH_DOSSIER.md) |
| Find a source module or exact declaration | [v22 source guide](v22/MATHEMATICS.md) · [v22 declaration index](v22/DECLARATION_INDEX.md) |
| Reproduce the formal checks | [v21 formal guide](formal/README.md) · [v22 reproduction guide](v22/REPRODUCTION.md) |
| Check release scope and open claims | [v22 publication status](v22/PUBLICATION_STATUS.md) · [limitations register](v22/LIMITATIONS.md) |
| Review or contribute | [Human review guide](REVIEW_GUIDE.md) · [contribution standards](CONTRIBUTING.md) |

## HPG v22 flagship theorem: exact finite-n schedule separation

The flagship result in the public v22 Lean package is the **all-finite-`n` exact schedule-distance theorem**. Let `S` be a finite set of subjects, `I` a finite set of query slots, and `q : S × I → X` a fixed schedule. The response family must satisfy two explicit properties:

- **n-crossing:** worlds with different targets agree on at most `n` distinct input values for each subject.
- **n-interpolation:** any chosen set of at most `n` anchor inputs per subject can be matched by some pair of worlds with different targets.

For each subject, choose at most `n` anchor inputs that capture the maximum possible number of scheduled observations. The theorem proves that the **minimum Hamming distance between the response words of different-target worlds is exactly the number of observations outside those anchors**:

> `Iₙ(q) = |S|·|I| − Σₛ max₍A⊆X, |A|≤n₎ #{i ∈ I : q(s,i) ∈ A}`.

Equivalently, every different-target pair is separated by at least `Iₙ(q)` positions, and some different-target pair attains that distance. The optimal anchors are proved to exist for every finite schedule; they are not an extra assumption. If `Iₙ(q) > 2e`, the formal corollary `robust_unique_target_for_schedule` guarantees that two different-target worlds cannot both explain the same transcript within `e` substitutions each.

This is a theorem schema for **every finite `n`**, not a collection of isolated small-`n` cases. [`PolynomialFamily.lean`](v22/lean/src/PolynomialFamily.lean) supplies a concrete polynomial-response family satisfying the two hypotheses for every finite `n`. The result remains conditional on n-crossing and n-interpolation for the response family being studied; it is not asserted for arbitrary response systems.

Read the [full v22 theorem statement](v22/THEOREM_CATALOGUE.md#hpg-v22-flagship-theorem-exact-finite-n-schedule-separation), the authoritative [Lean declarations in `General.lean`](v22/lean/src/General.lean), the [polynomial-family realization](v22/lean/src/PolynomialFamily.lean), and the [reproduction guide](v22/REPRODUCTION.md).

## Earlier HPG v21 baseline theorem: target recovery under bounded substitutions

Suppose each possible world h predicts a finite answer word wₕ, and a transcript may contain at most eₕ substitutions when explained by that world. Let t(h) be the target associated with h, and let D₍H₎ denote Hamming distance.

The target is uniquely determined by every transcript compatible with at least one world **if and only if**

> t(h) ≠ t(k) ⇒ D₍H₎(wₕ, wₖ) > eₕ + eₖ

for every pair of worlds h, k.

The strict inequality is sharp. For example, if one explanation permits one incorrect response and another permits two, their predicted answer words must differ in at least four positions. If they differ in only three, a transcript can lie within both error allowances, so the target cannot always be recovered.

The theorem distinguishes **targets**, not necessarily hidden worlds: two different worlds with the same target do not need to be distinguished. Read the full proof in [THEOREMS.md, Theorem 1](THEOREMS.md#1-exact-target-identification-under-bounded-substitutions), and inspect its Lean declarations in [Identification.lean](formal/HPG21/Identification.lean).

## For AI and machine-learning researchers

HPG is a mathematical research programme, not an AI model or a demonstrated improvement to an existing model. Its possible relevance to AI is exploratory: the work studies structure, dependencies, invariants, information, optimization, and formal guarantees that may help frame questions about model representations and systems of interacting components. No AI accuracy, reasoning, or efficiency gain is claimed. See [the research vision](VISION.md#why-ai-is-a-possible-application).

## Formal source

The repository contains two separate Lean projects with independent toolchains and verification scopes:

- **HPG v21:** the earlier self-contained formal baseline under [formal/](formal/README.md).
- **HPG v22:** the curated Lean 4.22.0 package under [v22/lean/](v22/lean/README.md), with build and strict-replay instructions in [REPRODUCTION.md](v22/REPRODUCTION.md).

The v22 package keeps its 18 registered core roots, 8 import-check fixtures, and 8 GTC Scratch research modules in clearly separate categories. Scratch files are not part of the registered core build and do not prove or disprove the Graceful Tree Conjecture.

[Open HPG in GitHub Codespaces](https://codespaces.new/randynlinda4ever-dot/homogeneous-profile-geometry) for a browser-based Lean development environment. GitHub account and Codespaces availability are required.

## Cite, contribute, and inspect

[Repository citation](CITATION.cff) · [v22 release citation](v22/CITATION.md) · [public roadmap](ROADMAP.md) · [research vision](VISION.md) · [provenance and license scope](PROVENANCE.md).

The public v22 release is a curated research and formal-source package. Its limitations are explicit, and no independent external mathematical peer review or certification is claimed. See [publication status](v22/PUBLICATION_STATUS.md) for the release record.
