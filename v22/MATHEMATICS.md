# HPG v22 mathematics — complete public source guide

This page is the full navigation and source-inventory guide to the **public HPG v22 Lean package**. For a researcher-facing presentation of the principal results—with mathematical notation, definitions, hypotheses, conclusions, and explicit conditionality—start with the **[HPG v22 theorem catalogue](THEOREM_CATALOGUE.md)**. This guide inventories all 18 registered source roots and the separate eight-module Graceful Tree Conjecture (GTC) research set, linking directly to the actual Lean definitions and proof terms.

The guide and catalogue describe the complete *published source package*, not every historical HPG statement or every internal research direction. The exact hypotheses in Lean are authoritative. Status qualifications are collected in [Limitations and open questions](LIMITATIONS.md).

## How to read the mathematics

- [Theorem catalogue](THEOREM_CATALOGUE.md) — readable principal results and hypotheses.
- [Complete declaration index](DECLARATION_INDEX.md) — all 220 named declarations in the 18 registered core roots, linked to source lines.

1. Read the [theorem catalogue](THEOREM_CATALOGUE.md) for the mathematical statements and principal results.
2. Read the [v22 research dossier](HPG_v22_Public_Dossier.md) for research questions and scope.
3. Use the source map below to open definitions, theorem declarations, and proof terms.
4. Check the [limitations register](LIMITATIONS.md) and [publication status](PUBLICATION_STATUS.md).
5. Reproduce the registered package with the [build and strict replay instructions](REPRODUCTION.md).

The package pins Lean 4.22.0 and Mathlib 4.22.0. From the repository root:

```sh
cd v22/lean
lake build HPGV22Core HPGV22Tests
bash scripts/strict-replay.sh
```

## I. Registered HPG v22 core — all 18 source roots

### 1. Finite-n calibration and exact schedule separation

**[General.lean](lean/src/General.lean)** develops the finite-`n` calibration theorem. It defines agreeing input sets and slots, design mass, anchor mass, and total agreements. Under explicit *n-crossing* and *n-interpolation* hypotheses on a response family, the worst-case agreement count is controlled by removing the (n) most-repeated input values for each subject. The resulting minimum Hamming distance is an effective-information quantity. This is conditional on the response-family hypotheses; it is not a theorem about arbitrary response functions.

**[Main.lean](lean/src/Main.lean)** defines the response-model/world framework and formalizes the foundational fixed-schedule argument:
- agreement and disagreement partition the scheduled slots;
- pairwise Hamming disagreement is bounded by the sum of two transcript mismatch counts;
- distinct-target worlds cannot agree at two distinct inputs under the single-crossing premise;
- agreement is bounded by each subject's modal input frequency;
- a calibrated witness attains the modal-agreement bound;
- `exact_minimum_distance` identifies the minimum different-target schedule distance with effective information;
- exponential-tilt response models provide a concrete single-crossing example;
- `robust_unique_target` derives robust target uniqueness from a strict information threshold.

Open [Main.lean](lean/src/Main.lean) for the complete definitions, assumptions, theorem statements, and proof terms.

### 2. Weighted routing, half-tour bounds, and star caps

**[HPG_v21_Weighted_Routing_AllN.lean](lean/src/HPG_v21_Weighted_Routing_AllN.lean)** defines weighted pair coefficients, other-leaf weight, spoke cost, pair cost, and demand cost. It proves nonnegativity, symmetry, row-sum and spoke-sum identities, then gives:
- `weighted_route_bound`;
- `weighted_half_tour_bound`.

The statements are for finite leaf types under their explicit nonnegativity and price/routing hypotheses.

**[HeterogeneousStarCaps.lean](lean/src/HeterogeneousStarCaps.lean)** formalizes greedy truncation of a finite list of heterogeneous caps under a dimension budget. It proves preservation of list length/order, pointwise cap bounds, exact total use up to the smaller of budget and demand, existence of effective caps, and ambient/demand dimension bounds. The arithmetic truncation is formalized; the matching tensor-subspace/Vandermonde construction described in the source comment is not formalized in this module.

### 3. Section 83 — all-n weighted price and spectral bounds

These five files expose the separate steps of the Section 83 development:

- **[HPG_v21_Section83_AllN.lean](lean/src/HPG_v21_Section83_AllN.lean)** — `all_finite_weighted_net_price` and `all_finite_spectral_upper_bound`. The latter is conditional on a supplied spectral pair-mass cap.
- **[HPG_v21_Section83_IncidenceIdentity.lean](lean/src/HPG_v21_Section83_IncidenceIdentity.lean)** — total-weight decomposition, other-weight identity, and the spoke-cost identity used in the all-(n) argument.
- **[HPG_v21_Section83_Reduction.lean](lean/src/HPG_v21_Section83_Reduction.lean)** — weighted net-price reduction; balanced/dominant mass-cap specializations; an upper-bound theorem from a mass cap; and a finite four-site toy obstruction showing why a proposed mass inequality cannot simply be dropped.
- **[HPG_v21_Section83_SymmetricPairNormalization.lean](lean/src/HPG_v21_Section83_SymmetricPairNormalization.lean)** — equivalence between the half-ordered pair-cost convention and the conventional unordered-pair sum under symmetry.
- **[Section83SymmetricDemandNormalization.lean](lean/src/Section83SymmetricDemandNormalization.lean)** — corresponding normalization of the half-ordered three-site demand-cost sum for symmetric demand prices.

These modules should be read together. The identities and normalization lemmas are not by themselves the complete proof of every broader spectral or asymptotic claim; consult the [limitations register](LIMITATIONS.md).

### 4. Tensor kernels, relation spaces, and multi-term syzygies

**[MultiTermSyzygy.lean](lean/src/MultiTermSyzygy.lean)** develops a general finite-family linear-algebra framework over a field. Its declarations include:
- injectivity after tensoring an injective map;
- preservation of kernels under tensoring, including arbitrary maps via factorization through the range;
- kernels of families of coordinatewise tensor constraints and their intersection description;
- term-coordinate embeddings and their injectivity;
- the finite sum-of-subspaces map and the complete relation space (tuples whose sum is zero);
- tensor-product equivalences for finite products;
- the tensor-sum map and its kernel as a preimage of the relation tensor;
- the relation-tensor-to-kernel map/equivalence;
- quotient-coordinate constraints and the kernel characterization for the full family.

The precise index, finiteness, field, and surjectivity assumptions appear in each theorem signature. This is the abstract algebraic result; any application to a particular HPG construction must separately establish that its spaces and maps instantiate those assumptions.

### 5. Finite group actions, Galois descent, and orbit compression

**[HPG_v21_Galois_Descent_All_n.lean](lean/src/HPG_v21_Galois_Descent_All_n.lean)** defines cap-labelled tensor terms and coefficientwise actions. It proves preservation of list length and cap labels, and a uniqueness/descent lemma: a uniquely determined decomposition is invariant under the relevant automorphism action.

**[HPGGaloisOrbitCompression.lean](lean/src/HPGGaloisOrbitCompression.lean)** constructs the finite orbit of a decomposition under a finite group, averages over the distinct orbit, preserves cap labels and equivariance, reconstructs the fixed target exactly, computes the compressed term count, and bounds the orbit size by the group size. The result is an abstract finite-group/orbit-compression theorem; it does not by itself establish a fixed point for a concrete HPG fibre.

### 6. Polynomial families and rational-system algebraicity

**[PolynomialFamily.lean](lean/src/PolynomialFamily.lean)** constructs a monic anchor polynomial with prescribed finite real roots, proves its degree, coefficients, and evaluation behavior, then packages polynomial response worlds and proves the stated n-crossing/n-interpolation properties of that family.

**[HPGRationalSystemAlgebraicity_Agent3.lean](lean/src/HPGRationalSystemAlgebraicity_Agent3.lean)** proves `rationalSystem_has_algebraic_solution` for the explicitly encoded rational-coefficient polynomial system. Read the full theorem hypotheses before applying it; the declaration is not an unrestricted algebraicity claim for arbitrary systems.

### 7. Weighted cut profiles

**[WeightedCutProfile.lean](lean/src/WeightedCutProfile.lean)** defines, over finite index types with rational weights:
- total, subset, squared-subset, and outside weights;
- cross-pair demand and internal ordered-pair demand;
- pair-cut demand and private cut budget;
- the resulting cut deficit.

It proves complement and cross-pair identities, rewrites internal ordered-pair demand using the square of subset weight minus the sum of squared weights, and derives the exact formula `weightedCutDeficit_formula`. The formula is a finite algebraic identity; stronger positivity, tensor-cut, or asymptotic consequences require additional hypotheses and bridges.

### 8. Triangle contraction and positive-error rate work

**[TriangleWeightedCauchy.lean](lean/src/TriangleWeightedCauchy.lean)** defines three pair-indexed energy and mass quantities and a triangle contraction of coefficient arrays. It proves a squared contraction bound by the product-energy expression, bounds the individual energies by their masses, establishes nonnegativity for nonnegative arrays, and derives `fractional_triangle_bound` and a normalized capture inequality. The exact finite-set and coefficient hypotheses are encoded in the declarations.

**[TrianglePositiveError.lean](lean/src/TrianglePositiveError.lean)** constructs an explicit finite positive-integer leaf-weight profile, proves its total weight and balanced-subset properties, computes the associated balanced cut value, and formalizes a conditional rate-equality deduction through a `RateCertificate`. The all-(n) formula remains conditional on that certificate; it does not close the open equal-three-leaf positive-error rate problem by itself.

### 9. Ordered top-n selector

**[HPGOrderedTopN.lean](lean/src/HPGOrderedTopN.lean)** defines a deterministic greedy top-(n) selector over an explicitly ordered finite list. It proves subset/cardinality bounds and optimality of the selected frequency sum. It then defines ordered anchors for a finite query schedule and proves an exact-minimum-distance theorem for the ordered schedule.

**Critical premise:** the caller-supplied ordered list must enumerate exactly the queried-input support. Tie-breaking is deterministic relative to that order. This is an opt-in selector; the powerset-based selector in `General` remains the default. The recorded speed comparisons are synthetic Lean-interpreter measurements, not native-code or production benchmarks.

## II. Separate GTC rank-transposition research — eight Scratch modules

These eight modules are published for inspection but are **not** registered in `HPGV22Core` or `HPGV22Tests`. They are research artifacts, not part of the registered core package and not a proof or disproof of the Graceful Tree Conjecture.

- [GracefulSwapLocalEffect.lean](lean/Scratch/GracefulSwapLocalEffect.lean) — local edge-difference effects of a vertex transposition.
- [GracefulSwapMultisetUpdate.lean](lean/Scratch/GracefulSwapMultisetUpdate.lean) — exact multiset update bookkeeping for a swap.
- [GracefulVertexSwap.lean](lean/Scratch/GracefulVertexSwap.lean) — vertex-swap constructions and their local consequences.
- [GracefulRankSwapRepair.lean](lean/Scratch/GracefulRankSwapRepair.lean) — exploratory rank-swap repair constructions.
- [GracefulStarPadding.lean](lean/Scratch/GracefulStarPadding.lean) — star-padding constructions in the rank-repair investigation.
- [GracefulSwapReachability.lean](lean/Scratch/GracefulSwapReachability.lean) — reachability questions under allowed swaps.
- [GracefulRankRepairObstruction.lean](lean/Scratch/GracefulRankRepairObstruction.lean) — finite obstruction results for proposed repair rules.
- [GracefulPlateauRepairObstruction.lean](lean/Scratch/GracefulPlateauRepairObstruction.lean) — plateau-preserving repair obstruction results.

See the [Scratch research status note](lean/Scratch/GTC_RESEARCH_STATUS.md). The public status remains: no general repair theorem for arbitrary trees has been proved, no nongraceful tree has been found, and the Graceful Tree Conjecture remains unresolved.

## III. What is not part of the mathematical theorem set

The eight independent import-check fixtures in `lean/tests/` are build/import checks, not eight additional mathematical results. Package configuration, scripts, provenance records, dependency notices, and audit files support reproducibility and publication; they should not be presented as theorems.

Likewise, the public v22 source package is not the complete historical master dossier or internal R20 archive. No independent mathematical peer review or external certification is claimed. Some declarations use standard Lean axioms such as `propext`, `Quot.sound`, and `Classical.choice`; HPG v22 is not globally axiom-free.

## Status and source boundaries

- [Theorem catalogue — readable mathematical statements](THEOREM_CATALOGUE.md)
- [Research dossier](HPG_v22_Public_Dossier.md)
- [Limitations, open questions, and non-claims](LIMITATIONS.md)
- [Publication status](PUBLICATION_STATUS.md)
- [Reproduction and verification](REPRODUCTION.md)
- [Lean package layout and build](lean/README.md)
