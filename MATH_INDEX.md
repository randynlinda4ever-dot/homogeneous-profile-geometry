# HPG mathematics — cross-version index

Use this page to move between the principal mathematical results in HPG v21 and v22. It is an index, not a second exposition: the theorem catalogues contain readable statements, the Lean files contain authoritative formal declarations, and the v22 source guide inventories the package.

> **Scope:** A file being present does not mean every claim in it is a completed theorem. Read the [v22 limitations register](v22/LIMITATIONS.md) alongside conditional, partial, open, and research-only claims.

## Mathematical notation

Published equations use ordinary Unicode text rather than LaTeX or a math-rendering extension. Symbols such as ∀, ∈, ≠, ≤, ⇒, ℕ, ℝ, ∑, ∏, ∩, and ⊗ are stored directly in UTF-8, with Unicode subscripts and superscripts where available.

## HPG v21 — principal results

The [v21 theorem catalogue](THEOREMS.md) gives the assumptions, exact statements, proof arguments, and interpretations.

| Result | Main question | Lean source |
|---|---|---|
| [Exact target identification](THEOREMS.md#1-exact-target-identification-under-bounded-substitutions) | When do bounded-substitution transcripts determine the target exactly? | [Identification.lean](formal/HPG21/Identification.lean) |
| [Adaptive question feasibility](THEOREMS.md#2-exact-feasibility-for-adaptive-questions) | When can an adaptive strategy guarantee the target within a fixed budget? | [Decision.lean](formal/HPG21/Decision.lean) · [Finite.lean](formal/HPG21/Finite.lean) |
| [Shared power-law identification](THEOREMS.md#3-a-sharp-threshold-for-shared-power-laws) | What schedule separation identifies a shared exponent? | [Power.lean](formal/HPG21/Power.lean) |
| [Incomplete-experiment reserve](THEOREMS.md#4-the-exact-reserve-for-an-incomplete-experiment) | What reserve is necessary and sufficient to complete an identifying design? | [Continuation.lean](formal/HPG21/Continuation.lean) |
| [New-subject calibration cost](THEOREMS.md#5-the-exact-cost-of-calibrating-a-new-subject) | What is the exact calibration cost under the finite response-family assumptions? | [Calibration.lean](formal/HPG21/Calibration.lean) |

The separate v21 Lean project contains 15 source modules. See its [formalization and audit guide](formal/README.md).

## HPG v22 — principal result families

The [v22 theorem catalogue](v22/THEOREM_CATALOGUE.md) presents the principal mathematical statements and their hypotheses. The following are topic groups, not claims that every broader research direction is complete.

| Result family | Where to read |
|---|---|
| Finite-n calibration, robust decoding, and polynomial response families | [Theorem catalogue](v22/THEOREM_CATALOGUE.md) · [comprehensive dossier](v22/COMPREHENSIVE_RESEARCH_DOSSIER.md) |
| Weighted routing, Section 83 reduction, and heterogeneous caps | [Theorem catalogue](v22/THEOREM_CATALOGUE.md) |
| Tensor kernels, relation spaces, and multi-term syzygies | [Theorem catalogue](v22/THEOREM_CATALOGUE.md) |
| Finite group actions, descent, and orbit compression | [Theorem catalogue](v22/THEOREM_CATALOGUE.md) |
| Rational-system algebraicity and weighted cut profiles | [Theorem catalogue](v22/THEOREM_CATALOGUE.md) |
| Triangle contraction and conditional positive-error rate work | [Theorem catalogue](v22/THEOREM_CATALOGUE.md) |
| Graceful Tree Conjecture rank-transposition research | [Scratch research index](v22/lean/Scratch/README.md) · [limitations](v22/LIMITATIONS.md) |

For every registered v22 source root, use the [complete source guide](v22/MATHEMATICS.md). For all 220 named declarations in those roots, use the [declaration index](v22/DECLARATION_INDEX.md). The [comprehensive dossier](v22/COMPREHENSIVE_RESEARCH_DOSSIER.md) gives the full foundations-to-frontier narrative; the shorter [public research overview](v22/HPG_v22_Public_Dossier.md) summarizes the release scope.

## Reproducing formal checks

- [HPG v21 build and audit](formal/README.md)
- [HPG v22 build, strict replay, and verification boundaries](v22/REPRODUCTION.md)
- [Current hosted workflow results](https://github.com/randynlinda4ever-dot/homogeneous-profile-geometry/actions)

A successful Lean build verifies encoded declarations under their stated assumptions. It does not verify every expository claim, establish that an application satisfies the hypotheses, or demonstrate an AI performance improvement.
