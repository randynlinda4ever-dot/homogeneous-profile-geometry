# HPG mathematics — start here

This page is the shortest route to the actual mathematical content in the repository. It links readable theorem statements, corresponding Lean source, and build instructions. Start with theorem statements; use source links to inspect the machine-checked formalizations.

> **Scope note:** A file being present does not mean every claim in it is a completed theorem. The v22 dossier and [limitations register](v22/LIMITATIONS.md) distinguish established, conditional, partial, open, and research-only work. Lean verifies declarations encoded in source under their stated assumptions; it does not certify every surrounding prose claim or an AI performance benefit.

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

## 2. HPG v22 — navigate the mathematical source by topic

The [v22 mathematical dossier](v22/HPG_v22_Public_Dossier.md) summarizes research areas and their assumptions. For a full inventory of all 18 registered v22 source roots, the eight separate GTC Scratch modules, and their principal declarations, open the **[complete HPG v22 mathematics guide](v22/MATHEMATICS.md)**. The links below are a shorter topic index to selected source files.

| Mathematical topic | What to look for | Public Lean source |
|---|---|---|
| Weighted routing and bounds | Weighted routing, half-tour and star-cap inequalities | [HPG_v21_Weighted_Routing_AllN.lean](v22/lean/src/HPG_v21_Weighted_Routing_AllN.lean), [HeterogeneousStarCaps.lean](v22/lean/src/HeterogeneousStarCaps.lean) |
| Section 83 identities and normalization | Incidence identities, reductions, symmetric-pair normalization | [All-n results](v22/lean/src/HPG_v21_Section83_AllN.lean), [incidence identity](v22/lean/src/HPG_v21_Section83_IncidenceIdentity.lean), [reduction](v22/lean/src/HPG_v21_Section83_Reduction.lean), [symmetric-pair normalization](v22/lean/src/HPG_v21_Section83_SymmetricPairNormalization.lean), [demand normalization](v22/lean/src/Section83SymmetricDemandNormalization.lean) |
| Tensor, kernel, and syzygy structure | Relation-space/tensor-kernel results and multi-term syzygies | [MultiTermSyzygy.lean](v22/lean/src/MultiTermSyzygy.lean) |
| Finite group actions and orbit compression | Galois descent and finite orbit-multiset compression | [HPGGaloisOrbitCompression.lean](v22/lean/src/HPGGaloisOrbitCompression.lean), [HPG_v21_Galois_Descent_All_n.lean](v22/lean/src/HPG_v21_Galois_Descent_All_n.lean) |
| Polynomial systems and algebraicity | Algebraicity for the stated rational-coefficient polynomial systems | [HPGRationalSystemAlgebraicity_Agent3.lean](v22/lean/src/HPGRationalSystemAlgebraicity_Agent3.lean), [PolynomialFamily.lean](v22/lean/src/PolynomialFamily.lean) |
| Weighted cut profiles | Finite weighted subset, pair-demand, and cut-deficit identities | [WeightedCutProfile.lean](v22/lean/src/WeightedCutProfile.lean) |
| Triangle and positive-error inequalities | Weighted Cauchy and positive-error triangle results | [TriangleWeightedCauchy.lean](v22/lean/src/TriangleWeightedCauchy.lean), [TrianglePositiveError.lean](v22/lean/src/TrianglePositiveError.lean) |
| Ordered top-n selector | Deterministic selector under the exact-support premise | [HPGOrderedTopN.lean](v22/lean/src/HPGOrderedTopN.lean) |
| GTC rank-transposition research | Local edge-difference updates and exploratory repair constructions | [Scratch research modules](v22/lean/Scratch/) |

This table is a navigation aid, not a claim that every topic is complete or independently reviewed. Consult the [v22 limitations and open questions](v22/LIMITATIONS.md) before relying on a result. The GTC Scratch modules are research-only; they do not prove or disprove the Graceful Tree Conjecture.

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
