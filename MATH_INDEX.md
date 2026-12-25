# HPG mathematics — start here

This page is the shortest route to the actual mathematical content in the repository. It links readable theorem statements, corresponding Lean source, and build instructions. Start with theorem statements; use source links to inspect the machine-checked formalizations.

> **Scope note:** A file being present does not mean every claim in it is a completed theorem. The v22 dossier and [limitations register](v22/LIMITATIONS.md) distinguish established, conditional, partial, open, and research-only work. Lean verifies declarations encoded in source under their stated assumptions; it does not certify every surrounding prose claim or an AI performance benefit.

## Mathematical notation and GitHub rendering

Published Markdown uses GitHub's native math renderer: the literal delimiter `$...# HPG mathematics — start here

This page is the shortest route to the actual mathematical content in the repository. It links readable theorem statements, corresponding Lean source, and build instructions. Start with theorem statements; use source links to inspect the machine-checked formalizations.

> **Scope note:** A file being present does not mean every claim in it is a completed theorem. The v22 dossier and [limitations register](v22/LIMITATIONS.md) distinguish established, conditional, partial, open, and research-only work. Lean verifies declarations encoded in source under their stated assumptions; it does not certify every surrounding prose claim or an AI performance benefit.

## Mathematical notation and GitHub rendering

 (shown here as code) is used for inline expressions, and the literal delimiter `$` on its own line opens or closes a display equation. Keep source files UTF-8 and leave Unicode symbols intact. The documentation check rejects unbalanced delimiters, malformed code fences, and broken relative links. Use these dollar-delimiter forms for repository math rather than LaTeX's backslash-parenthesis or backslash-bracket forms.

## Human review

Use the [independent human review guide](REVIEW_GUIDE.md) for the recommended reading order, repository map, mathematical audit checklist, and reproducible review-report format.

## 1. Read the mathematical statements first

### HPG v21 — five fully stated results

The [theorem catalogue](THEOREMS.md) gives assumptions, exact statements, proof arguments, and interpretations.

| Result | What it establishes | Formal source |
|---|---|---|
| [Exact target identification](THEOREMS.md#1-exact-target-identification-under-bounded-substitutions) | Necessary-and-sufficient Hamming-separation condition for robust target recovery under bounded substitutions | [Identification.lean](formal/HPG21/Identification.lean) |
| [Adaptive question feasibility](THEOREMS.md#2-exact-feasibility-for-adaptive-questions) | Exact recursive characterization of whether an adaptive strategy can guarantee the target within a budget | [Decision.lean](formal/HPG21/Decision.lean), [Finite.lean](formal/HPG21/Finite.lean) |
| [Shared power-law identification](THEOREMS.md#3-a-sharp-threshold-for-shared-power-laws) | Sharp schedule-separation threshold for identifying a shared exponent with subject-specific coefficients | [Power.lean](formal/HPG21/Power.lean) |
| [Incomplete-experiment reserve](THEOREMS.md#4-the-exact-reserve-for-an-incomplete-experiment) | Exact reserve needed to extend an incomplete experiment to a valid identifying design | [Continuation.lean](formal/HPG21/Continuation.lean) |
| [New-subject calibration cost](THEOREMS.md#5-the-exact-cost-of-calibrating-a-new-subject) | Exact calibration cost under the stated finite response-family assumptions | [Calibration.lean](formal/HPG21/Calibration.lean) |

The v21 source project contains 15 Lean modules. Its [formalization guide](formal/README.md) maps public results to declarations and explains how to build and audit them.

## 2. HPG v22 — theorem catalogue and complete source map

For the readable mathematics, open the **[HPG v22 theorem catalogue](v22/THEOREM_CATALOGUE.md)**. It states the principal finite-n identification, robust decoding, weighted routing, Section 83 reduction, tensor-kernel, orbit-compression, algebraicity, weighted-cut, triangle-contraction, and conditional positive-error results with their assumptions and limitations.

For the complete inventory of all 220 named declarations across the 18 registered core source roots, use the [v22 declaration index](v22/DECLARATION_INDEX.md). For the package-wide source map and the eight separate GTC Scratch modules, use the [complete v22 mathematics/source guide](v22/MATHEMATICS.md). The [v22 research dossier](v22/HPG_v22_Public_Dossier.md) summarizes broader research scope; the [v22 limitations register](v22/LIMITATIONS.md) marks OPEN, PARTIAL, and excluded claims.

| Mathematical topic | Public Lean source |
|---|---|
| Finite-n calibrated family and exact minimum distance | [General.lean](v22/lean/src/General.lean), [Main.lean](v22/lean/src/Main.lean) |
| Polynomial realization of crossing/interpolation | [PolynomialFamily.lean](v22/lean/src/PolynomialFamily.lean) |
| Deterministic ordered top-n optimizer | [HPGOrderedTopN.lean](v22/lean/src/HPGOrderedTopN.lean) |
| Weighted routing and half-tour | [HPG_v21_Weighted_Routing_AllN.lean](v22/lean/src/HPG_v21_Weighted_Routing_AllN.lean) |
| Section 83 reduction and normalization | [All-n](v22/lean/src/HPG_v21_Section83_AllN.lean), [reduction](v22/lean/src/HPG_v21_Section83_Reduction.lean), [incidence identities](v22/lean/src/HPG_v21_Section83_IncidenceIdentity.lean), [pair normalization](v22/lean/src/HPG_v21_Section83_SymmetricPairNormalization.lean), [demand normalization](v22/lean/src/Section83SymmetricDemandNormalization.lean) |
| Heterogeneous cap truncation | [HeterogeneousStarCaps.lean](v22/lean/src/HeterogeneousStarCaps.lean) |
| Tensor kernels and multi-term syzygies | [MultiTermSyzygy.lean](v22/lean/src/MultiTermSyzygy.lean) |
| Galois descent and orbit compression | [Descent](v22/lean/src/HPG_v21_Galois_Descent_All_n.lean), [orbit compression](v22/lean/src/HPGGaloisOrbitCompression.lean) |
| Rational-system algebraicity | [HPGRationalSystemAlgebraicity_Agent3.lean](v22/lean/src/HPGRationalSystemAlgebraicity_Agent3.lean) |
| Weighted cut profiles | [WeightedCutProfile.lean](v22/lean/src/WeightedCutProfile.lean) |
| Triangle contraction and conditional positive-error rate | [TriangleWeightedCauchy.lean](v22/lean/src/TriangleWeightedCauchy.lean), [TrianglePositiveError.lean](v22/lean/src/TrianglePositiveError.lean) |
| GTC rank-transposition research (non-core) | [Eight Scratch modules](v22/lean/Scratch/) |

This is a navigation map, not a claim that every topic is complete or independently reviewed. The GTC Scratch modules are research-only; they do not prove or disprove the Graceful Tree Conjecture.

## 3. Build and check the formal source

- [HPG v21 build and theorem map](formal/README.md)
- [HPG v22 Lean package and build instructions](v22/lean/README.md)
- [Combined reproduction and verification guide](v22/REPRODUCTION.md)
- [Verification scope and limitations](VERIFICATION.md)

From the repository root, build v22 with:

```sh
cd v22/lean
lake build HPGV22Core HPGV22Tests
bash scripts/strict-replay.sh
```

Build v21 with:

```sh
cd formal
lake build
python tools/audit_lean.py
```

A successful Lean build checks formal declarations and dependencies included in that project. It is not a substitute for checking whether a real application meets theorem assumptions, whether a separate implementation matches the formal model, or whether a claim is novel.

## 4. AI relevance — a research question, not a result claim

Some HPG topics may motivate questions about representation structure, information acquisition, adaptive decision-making, modular constraints, and guarantees in AI systems. The repository does **not** claim that HPG has already improved a language model, neural architecture, reasoning benchmark, or training efficiency. See [the research vision](VISION.md#why-ai-is-a-possible-application) for the boundary between mathematical results and possible applications.
