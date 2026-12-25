# HPG v22 — theorem catalogue and mathematical results

**Purpose.** This page presents the principal mathematical results in the public HPG v22 Lean package in readable mathematical language. It is designed as a companion to, not a replacement for, the formal source. Each result is linked to its Lean module; the Lean declaration is authoritative for types, implicit parameters, hypotheses, and proof terms.

**Complete declaration index.** The companion [declaration index](DECLARATION_INDEX.md) enumerates all 220 named definitions, structures, theorems, and lemmas found in the 18 registered core roots, with direct source-line links. The catalogue below explains the principal mathematical results; the Lean files remain authoritative for every exact type and proof term.

**Scope.** The catalogue covers the 18 registered core source roots. It does not claim that every historical HPG dossier statement is formalized. The eight GTC Scratch modules are listed separately as research artifacts, not registered core theorems. The [limitations register](LIMITATIONS.md) is part of the mathematical statement: conditional and open bridges must not be silently omitted.

## Reading and reproducing the results

- [Complete source inventory and topic guide](MATHEMATICS.md)
- [Research dossier](HPG_v22_Public_Dossier.md)
- [Limitations and open questions](LIMITATIONS.md)
- [Publication and verification status](PUBLICATION_STATUS.md)
- [Lean package and reproduction instructions](lean/README.md)

From the repository root:

```sh
cd v22/lean
lake build HPGV22Core HPGV22Tests
bash scripts/strict-replay.sh
```

The package pins Lean 4.22.0 and Mathlib 4.22.0. A successful build verifies the registered declarations, not every prose statement in this catalogue or every historical research claim.

---

## A. Finite-n calibration and exact schedule separation

### A1. Mathematical setup

Let S be a finite set of subjects, I a finite set of scheduled query slots, and X an input space. A schedule is a map

> q : S × I → X.

A response world w produces a real-valued response R(w,s,x). For a fixed subject s, the design mass captured by a finite anchor set A⊆ X is

> mₛ(A) = #{i ∈ I : q(s, i) ∈ A}.

For a subject-indexed family of anchors Aₛ, define total anchor mass and effective information by

> M(A) = ∑₍s ∈ S₎ mₛ(Aₛ), I₍eff₎(q, A) = |S||I| − M(A).

The schedule distance between two response worlds is the Hamming distance between their scheduled response words:

> d₍q₎(w₁, w₂) = #{(s, i) : R(w₁, s, q(s, i)) ≠ R(w₂, s, q(s, i))}.

### A2. The calibrated-family theorem

The structure `CalibratedFamily n` in [General.lean](lean/src/General.lean) has two substantive hypotheses:

1. **n-crossing:** if two worlds have different targets, then for each subject they agree at no more than n distinct input values;
2. **n-interpolation:** for every subject-indexed family of anchor sets of size at most n, there exist two different-target worlds agreeing at every selected anchor input.

Choose Aₛ with |Aₛ|≤ n and with maximum possible design mass among all sets of at most n inputs for that subject. The formal theorem `exact_minimum_distance` proves both directions:

> The minimum d₍q₎(w₁, w₂), over pairs with target(w₁) ≠ target(w₂), equals |S||I| − ∑₍s ∈ S₎ mₛ(Aₛ).

The lower bound follows because distinct-target worlds can agree only on at most n distinct inputs per subject, and the selected anchors capture at least as many scheduled slots as any such set. The matching upper bound is constructive at the level of the family hypothesis: interpolation supplies distinct-target worlds agreeing on all anchor slots, and optimality plus the crossing bound pins the agreement count to the anchor mass.

The automatically chosen optimizer is `optimalAnchors`; `exact_minimum_distance_for_schedule` applies the same result without requiring the caller to supply an optimizer. These are conditional theorems about a `CalibratedFamily`, not universal claims about arbitrary response functions.

**Key declarations:** `CalibratedFamily`, `designMass`, `effectiveInformation`, `exists_optimal_anchor`, `optimalAnchors_optimal`, `exact_minimum_distance`, `exact_minimum_distance_for_schedule`, `robust_unique_target`.

### A3. Robust decoding threshold

The theorem `robust_unique_target` formalizes the usual unique-decoding separation argument. If a received transcript lies within at most e substitutions of each of two candidate worlds, then the Hamming triangle inequality gives distance at most 2e between those worlds. Thus the strict separation condition

> 2e < I₍eff₎(q, A)

precludes two different targets from both explaining that transcript within the allowed error budget. The result assumes the same calibrated-family hypotheses and the stated mismatch bounds.

### A4. Ordered top-n implementation

[HPGOrderedTopN.lean](lean/src/HPGOrderedTopN.lean) supplies a deterministic executable alternative to the powerset-based optimizer. Given a caller-supplied ordered list Lₛ, it repeatedly selects a maximum-frequency input and removes it. Theorems `topNOrdered_subset`, `topNOrdered_card_le`, and `topNOrdered_optimal` establish:

> |Tₙ(Lₛ)| ≤ n, and ∑₍x ∈ B₎ fₛ(x) ≤ ∑₍x ∈ Tₙ(Lₛ)₎ fₛ(x)

for every B⊆ Lₛ with |B|≤ n. Here fₛ(x) is the number of scheduled slots querying x.

The exact schedule theorem `exact_minimum_distance_for_ordered_schedule` requires the explicit premise that the supplied list enumerates exactly the queried-input support:

> toFinset(Lₛ) = {q(s, i) : i ∈ I}.

Tie-breaking is determined by the supplied order. This selector is opt-in; the powerset-based selector remains the default. The recorded performance observations are synthetic Lean-interpreter measurements, not native-code or production benchmarks.

### A5. Polynomial response-family realization

[PolynomialFamily.lean](lean/src/PolynomialFamily.lean) constructs a concrete instance of the abstract calibrated-family assumptions. A world has a Boolean target and, for each subject, a real polynomial of degree at most n; the coefficient of xⁿ is fixed to 1 for target true and 0 for target false. For a finite anchor set A with |A|≤ n, define

> P₍A₎(x) = (∏₍a ∈ A₎ (x − a)) x⁽n − |A|⁾.

The formal lemmas show that P₍A₎ is monic of degree n, has leading coefficient 1, and vanishes at every a∈ A. A nonzero degree-n difference polynomial has at most n distinct real roots, giving n-crossing; the anchor polynomial paired with the zero polynomial gives n-interpolation. Therefore `polynomialFamily n` instantiates `CalibratedFamily n` for every finite n.

Sources: [General.lean](lean/src/General.lean), [Main.lean](lean/src/Main.lean), [PolynomialFamily.lean](lean/src/PolynomialFamily.lean), [HPGOrderedTopN.lean](lean/src/HPGOrderedTopN.lean).

## B. Calibrated single-crossing response model

[Main.lean](lean/src/Main.lean) formalizes a related model with an independent nonzero multiplicative calibration for each subject. A response law V(θ,x) is required to be nonzero and to satisfy the single-crossing condition:

> θ ≠ φ ∧ V(θ, x)V(φ, y) = V(θ, y)V(φ, x) ⇒ x = y.

A world consists of a target θ and nonzero subject scales cₛ, and its observation is cₛV(θ,q(s,i)).

The file proves that agreement and disagreement partition all scheduled slots, that pairwise Hamming disagreement is bounded by the sum of the two worlds' mismatches against a common received transcript, and that the schedule distance is exactly the disagreement count. It also proves the modal-input agreement bound and a calibrated witness attaining that bound. The resulting exact distance is the total schedule length minus the sum of the per-subject maximum input frequencies.

In symbols, with N=|S||I|, define

> fₛ(x) = #{i ∈ I : q(s, i) = x}.

For each subject choose an anchor aₛ∈ X satisfying the explicit modal condition

> ∀ x ∈ X, fₛ(x) ≤ fₛ(aₛ).

Then the exact distance is

> dₘᵢₙ = N − ∑₍s ∈ S₎ fₛ(aₛ).

The theorem assumes these modal anchors are supplied, that the target space contains two distinct target values, and that the nonzero calibration/single-crossing conditions in `ResponseModel` hold.

This is a separate formal route from the general n-crossing/n-interpolation abstraction in section A. Read the exact declaration hypotheses in the file before identifying the two frameworks as interchangeable.

## C. Weighted routing and half-tour inequalities

[HPG_v21_Weighted_Routing_AllN.lean](lean/src/HPG_v21_Weighted_Routing_AllN.lean) works over an arbitrary finite leaf type I, with nonnegative weights wᵢ, spoke lengths/prices dᵢ, pair prices eᵢⱼ, and three-site demand prices τᵢⱼ. Define

> cᵢⱼ = 0 when i = j, and cᵢⱼ = wᵢwⱼ when i ≠ j. S = ∑ᵢ wᵢ(∑₍j ≠ i₎ wⱼ)dᵢ.

> P = ½∑₍i,j₎ cᵢⱼ eᵢⱼ, T = ½∑₍i,j₎ cᵢⱼ τᵢⱼ.

The row-sum and spoke identities identify both ordered spoke contributions with S.

If wᵢ≥0 and eᵢⱼ≤ dᵢ+dⱼ for every pair, then

> P ≤ S.

If additionally 2τᵢⱼ≤ dᵢ+dⱼ+eᵢⱼ for every pair, then

> 2T ≤ S + P.

These are the formal results `weighted_route_bound` and `weighted_half_tour_bound`. The proof multiplies each pointwise inequality by the nonnegative pair coefficient, sums over all ordered pairs, and uses the row-sum identities.

## D. Section 83 reduction: what is proved and what is still an input

[HPG_v21_Section83_Reduction.lean](lean/src/HPG_v21_Section83_Reduction.lean) isolates a scalar implication. For real numbers v,a,D,α, if

> 2v ≤ a + D, D ≤ a, α ≤ ½,

then

> v − (1 − α)a ≤ αD.

The proof is elementary: combine the half-tour upper bound on v with the routing bound and use the sign of α-½.

The arbitrary-finite all-n assembly in [HPG_v21_Section83_AllN.lean](lean/src/HPG_v21_Section83_AllN.lean) instantiates v=T, a=S, and D=P, obtaining

> T − (1 − α)S ≤ αP.

If, in addition, 0≤α and a spectral pair-mass cap P≤ CU is supplied, then

> T − (1 − α)S ≤ αCU.

The last implication is conditional on the mass cap. **The spectral mass inequality itself is not proved by these modules.** The balanced and dominant mass-cap lemmas are algebraic consequences once the corresponding mass hypothesis is given.
The two scalar specializations are

> 4D ≤ W²T ⇒ D ≤ (W²/4)T,

and, for a distinguished leaf of weight w,

> 4D ≤ 4w(W − w)T ⇒ D ≤ w(W − w)T.

These are consequences of the displayed mass hypotheses; they do not prove those hypotheses.

The same reduction file contains a four-site abstract toy obstruction: its pseudometric and local half-tour constraints hold, but the proposed mass inequality fails (the toy shared price is 5/4, while the stated uniform-mass value is 4/3). This is a counterexample to the implication from those local constraints alone; it is explicitly not claimed to be a spectral point.

### D1. Incidence and normalization identities

[HPG_v21_Section83_IncidenceIdentity.lean](lean/src/HPG_v21_Section83_IncidenceIdentity.lean) proves

> W = wᵢ + ∑₍j ≠ i₎ wⱼ, and ∑₍j ≠ i₎ wⱼ = W − wᵢ,

and rewrites the spoke cost as

> S = ∑ᵢ wᵢ(W − wᵢ)dᵢ.

[HPG_v21_Section83_SymmetricPairNormalization.lean](lean/src/HPG_v21_Section83_SymmetricPairNormalization.lean) proves that, for symmetric pair prices, the half-ordered pair sum equals the usual sum over i<j. [Section83SymmetricDemandNormalization.lean](lean/src/Section83SymmetricDemandNormalization.lean) proves the analogous identity for symmetric demand prices. These normalize conventions; they do not supply the missing spectral mass theorem.
For symmetric prices, the two normalizations can be written

> P = ∑₍i < j₎ wᵢwⱼeᵢⱼ, T = ∑₍i < j₎ wᵢwⱼτᵢⱼ.

## E. Heterogeneous star-cap truncation

[HeterogeneousStarCaps.lean](lean/src/HeterogeneousStarCaps.lean) proves a finite arithmetic theorem. Given a natural-number budget B and a finite list of nonnegative integer caps c₁,…,cₖ, the recursive greedy truncation c'ᵢ preserves list length and order, never increases an entry, and uses exactly the lesser of the budget and total demand:

> 0 ≤ c′ᵢ ≤ cᵢ, and ∑₍i = 1₎ᵏ c′ᵢ = min(B, ∑₍i = 1₎ᵏ cᵢ).

With B=A· D, the resulting total is bounded by both ambient dimension AD and supplied demand. This file formalizes the arithmetic truncation core only. Its module comment explicitly says that the matching tensor-subspace construction and Vandermonde argument in the addendum are not formalized here.

## F. Tensor kernels, coordinate constraints, and multi-term syzygies

[MultiTermSyzygy.lean](lean/src/MultiTermSyzygy.lean) develops linear algebra over an arbitrary field K, without imposing finite-dimensionality on the vector spaces in the general tensor-kernel results.

The central tensor exactness statement is: for a linear map f:M→ N and a K-vector space Q, the kernel of the tensor map f⊗id₍Q₎ is exactly the image of the tensor of the original kernel inclusion:

> ker(f ⊗ id₍Q₎) = im(ι₍f₎ ⊗ id₍Q₎), where ι₍f₎ : ker f ↪ M.

The file proves tensoring an injective map remains injective, then handles an arbitrary f by factoring it through its range. It also proves the left-tensor analogue.

For an indexed family of coordinate maps fᵢ:M→ Wᵢ and gᵢ:Q→ Xᵢ, the common kernel of the coordinatewise tensor constraints is the intersection of the individual kernels:

> ker(x ↦ ((fᵢ ⊗ gᵢ)(x))ᵢ) = ⋂ᵢ ker(fᵢ ⊗ gᵢ).

Under the stated surjectivity assumptions on each fᵢ and gᵢ, the individual kernel is the sum of the two factor-kernel tensor images. In particular, the full common-kernel formula is

> ker C = ⋂₍i ∈ ι₎ (im(id₍M₎ ⊗ ι₍ker gᵢ₎) + im(ι₍ker fᵢ₎ ⊗ id₍Q₎)),

where C(x)=((fᵢ⊗ gᵢ)(x))₍i∈ι₎, ι₍ker gᵢ₎:ker gᵢ↪ Q, and ι₍ker fᵢ₎:ker fᵢ↪ M. The remainder of the module builds the finite-family sum-of-subspaces map, its relation space (tuples whose sum is zero), tensor-product identifications for finite products, the tensor-sum map and its kernel/preimage description, and quotient-coordinate constraints. These latter results have additional finite-family and map hypotheses encoded in their individual declarations; consult the linked source rather than applying the displayed general pattern without those premises.

More explicitly, for a finite index type ι, subspaces Uᵢ≤ A, and the sum map

> Σ₍U₎ : ∏₍i ∈ ι₎ Uᵢ → A, Σ₍U₎((uᵢ)ᵢ) = ∑₍i ∈ ι₎ uᵢ,

the complete relation space is

> ℛ(U) = ker Σ₍U₎ = {(uᵢ)ᵢ : ∑ᵢ uᵢ = 0}.

For a vector space B, let ι₍ℛ₎:ℛ(U)↪∏ᵢUᵢ be the inclusion. Tensor exactness gives

> ker(Σ₍U₎ ⊗ id₍B₎) = im(ι₍ℛ₎ ⊗ id₍B₎).

The finite tensor-sum map from the coordinate term tensors is the composition of the injective term-coordinate embedding with this tensorized sum map. Its kernel is the preimage of the relation-tensor image under that embedding.

The module also proves a full-family quotient-constraint formula. Let Vᵢ≤ B, let pᵢ:ℛ(U)→ Uᵢ be the ith relation-coordinate map, and let πᵢ:B→ B/Vᵢ be the quotient map. Then

> ker(r ↦ ((pᵢ ⊗ πᵢ)(r))₍i ∈ ι₎) = ⋂₍i ∈ ι₎ (im(id₍ℛ(U)₎ ⊗ ι₍Vᵢ₎) + im(ι₍ker pᵢ₎ ⊗ id₍B₎)),

where ι₍Vᵢ₎:Vᵢ↪ B and ι₍ker pᵢ₎:ker pᵢ↪ℛ(U) are the canonical inclusions. This is the mathematical content of `ker_relationConstraintsMap`; the Lean declaration specifies the precise range submodules and coercions.

## G. Finite group actions, descent, and orbit compression

### G1. Uniqueness implies invariance

[HPG_v21_Galois_Descent_All_n.lean](lean/src/HPG_v21_Galois_Descent_All_n.lean) represents each summand as a tensor together with a discrete cap label. A coefficient action changes the tensor coordinate but preserves the cap label and list length. If an automorphism fixes the target, maps valid decompositions to valid decompositions, and the target decomposition is unique up to permutation, then the transformed decomposition is a permutation of the original:

> map₍σ₎(𝒟) ∼ 𝒟.

This is an abstract finite-list uniqueness/descent lemma. The file does not formalize number fields, tree tensor contractions, or the field-trace construction needed for a concrete HPG application.

### G2. Orbit-compressed averaging

[HPGGaloisOrbitCompression.lean](lean/src/HPGGaloisOrbitCompression.lean) considers a finite group G acting linearly over ℚ on a rational vector space V. If

> ∑₍i = 1₎ⁿ tᵢ = v and g · v = v (g ∈ G),

form the set 𝒪 of distinct conjugate ordered decompositions, not the multiset indexed by all group elements. The theorem averages each orbit decomposition with coefficient 1/|𝒪| and proves exact reconstruction:

> ∑₍D ∈ 𝒪₎ ∑₍i = 1₎ⁿ (1/|𝒪|)Dᵢ = v.

The compressed number of terms is n|𝒪|, and |𝒪|≤|G|. Cap labels are preserved and the averaged terms are equivariant under the group action.

Writing ρ:G→GL₍ℚ₎(V) for the representation and D₍g₎=(ρ(g)tᵢ)₍i=1₎ⁿ, the distinct orbit is

> 𝒪 = {D₍g₎ : g ∈ G}, m = |𝒪|.

Each averaged term is D̅ᵢ=m⁻¹Dᵢ for D∈𝒪, and the reconstruction theorem is exactly

> ∑₍D ∈ 𝒪₎ ∑₍i = 1₎ⁿ D̅ᵢ = v.

The use of the *distinct orbit* is essential: repeated decompositions arising from different group elements are counted only once.

This is an abstract orbit/averaging theorem. The concrete HPG application must still supply a finite Galois extension, the coefficientwise action on local arrays, equivariance of the contraction, and closure of cap classes under nonzero rational scaling. The abstract theorem alone does not prove a fixed point for a concrete HPG fibre.

## H. Rational polynomial systems have algebraic witnesses

[HPGRationalSystemAlgebraicity_Agent3.lean](lean/src/HPGRationalSystemAlgebraicity_Agent3.lean) proves the following finite-variable statement. Let

> f₁, …, fₘ ∈ ℚ[x₁, …, xₙ]

and suppose there is a complex common zero x∈ℂⁿ:

> fⱼ(x) = 0 (1 ≤ j ≤ m).

Then there is a common zero y∈ℚ̅ⁿ, where the algebraic closure is represented inside ℂ, satisfying the same polynomial equations after extending coefficients from ℚ:

> fⱼ(y) = 0 (1 ≤ j ≤ m).

The formal proof uses the weak Nullstellensatz through Mathlib. The statement is about the explicitly encoded finite rational-coefficient polynomial system; it is not an unrestricted algebraicity claim for arbitrary equations or arbitrary analytic constraints.

## I. Weighted cut-profile identities

[WeightedCutProfile.lean](lean/src/WeightedCutProfile.lean) works on a finite index type with rational weights wᵢ.  For F⊆ I, write

> W = ∑ᵢ wᵢ, A = ∑₍i ∈ F₎ wᵢ, Q = ∑₍i ∈ F₎ wᵢ².

The cross-pair demand, internal ordered-pair demand, pair-cut demand, and private cut budget are defined by finite sums. The formal identities are

> cross(F) = A(W − A), internal(F) = A² − Q,

> private₍α₎(F) = (1 − α)(WA − Q).

Consequently, the exact cut-deficit identity is

> deficit₍α₎(F) = αWA − A²/2 + (½ − α)Q.

This is a finite rational algebraic identity. Positivity, tensor-cut, or asymptotic conclusions do not follow without additional hypotheses and bridges.

## J. Triangle contraction and fractional Cauchy–Schwarz

[TriangleWeightedCauchy.lean](lean/src/TriangleWeightedCauchy.lean) considers finite sets A,B,C and real coefficient arrays
x:A× B→ℝ,
y:B× C→ℝ, and
z:A× C→ℝ. Define

> T = ∑₍a ∈ A, c ∈ C₎ (∑₍b ∈ B₎ x₍ab₎ y₍bc₎) z₍ac₎,

and let E₍AB₎=∑₍a,b₎x₍ab₎², E₍BC₎=∑₍b,c₎y₍bc₎², E₍AC₎=∑₍a,c₎z₍ac₎². The theorem proves

> T² ≤ E₍AB₎ E₍BC₎ E₍AC₎.

If every coefficient lies in [0,1], then each squared energy is bounded by the corresponding total mass. If all three total masses are at most M, the formal corollary is

> 0 ≤ T, T² ≤ M³.

The normalized corollary, for d>0 and T²≤(md)³, is

> (T/d³)² ≤ (m/d)³.

These are finite-array inequalities; they do not by themselves establish a spectral correspondence or close the positive-error rate problem.

## K. Finite-n balanced positive-error profile — conditional rate conclusion

[TrianglePositiveError.lean](lean/src/TrianglePositiveError.lean) constructs an explicit integer-weight profile. For n≥2, its leaf weights are

> wᵢ = 1 + 𝟙₍i = 0₎(n mod 2), W = n + (n mod 2).

Here 𝟙₍i = 0₎ equals 1 for the distinguished index i = 0 and 0 otherwise. Thus for even n, all weights are one and W = n; for odd n, one leaf has weight two, the others weight one, and W = n + 1. The file proves positivity, the individual bound 2wᵢ≤ W, and existence of a subset F with exactly half the total weight, namely

> 2∑₍i ∈ F₎ wᵢ = W.

For a balanced cut with side weight A=W/2, the defined cut value satisfies

> A(W − A)/2 = W²/8.

The rate equality is not unconditional. A `RateCertificate n` explicitly assumes the three inequalities

> W²/8 ≤ r₊, r₊ ≤ r₍exact₎, and r₍exact₎ ≤ W²/8.

Under that certificate, the module deduces

> r₊ = r₍exact₎ = W²/8.

Using W=n for even n and W=n+1 for odd n, this is equivalently

> r₍exact₎ = n²/8 when n is even, and (n + 1)²/8 when n is odd.

The three comparisons are hypotheses, not proved by this file. In particular, the module explicitly does **not** settle the equal-three-leaf positive-error problem; the [limitations register](LIMITATIONS.md) records that problem as OPEN.

## L. GTC rank-transposition research — separate, non-core

The following eight files are published under `lean/Scratch/` and are **not** registered in `HPGV22Core` or `HPGV22Tests`:

- [GracefulSwapLocalEffect.lean](lean/Scratch/GracefulSwapLocalEffect.lean) — local edge-difference effects of a vertex transposition.
- [GracefulSwapMultisetUpdate.lean](lean/Scratch/GracefulSwapMultisetUpdate.lean) — exact multiset update bookkeeping for swaps.
- [GracefulVertexSwap.lean](lean/Scratch/GracefulVertexSwap.lean) — vertex-swap constructions and local consequences.
- [GracefulRankSwapRepair.lean](lean/Scratch/GracefulRankSwapRepair.lean) — exploratory rank-swap repair constructions.
- [GracefulStarPadding.lean](lean/Scratch/GracefulStarPadding.lean) — star-padding constructions.
- [GracefulSwapReachability.lean](lean/Scratch/GracefulSwapReachability.lean) — reachability under allowed swaps.
- [GracefulRankRepairObstruction.lean](lean/Scratch/GracefulRankRepairObstruction.lean) — finite obstruction results for proposed repair rules.
- [GracefulPlateauRepairObstruction.lean](lean/Scratch/GracefulPlateauRepairObstruction.lean) — plateau-preserving repair obstructions.

These are research artifacts, not a proof or disproof of the Graceful Tree Conjecture. No general repair theorem for arbitrary trees has been proved, and no nongraceful tree has been found. See [GTC_RESEARCH_STATUS.md](lean/Scratch/GTC_RESEARCH_STATUS.md).

## M. Complete registered source-root cross-reference

| Registered source root | Main mathematical role |
|---|---|
| [General.lean](lean/src/General.lean) | General finite-n calibrated-family theorem and robust uniqueness |
| [Main.lean](lean/src/Main.lean) | Multiplicatively calibrated single-crossing response model |
| [HPGOrderedTopN.lean](lean/src/HPGOrderedTopN.lean) | Deterministic ordered top-n optimizer and exact schedule theorem |
| [PolynomialFamily.lean](lean/src/PolynomialFamily.lean) | Concrete polynomial realization of finite-n crossing/interpolation |
| [HPG_v21_Weighted_Routing_AllN.lean](lean/src/HPG_v21_Weighted_Routing_AllN.lean) | Weighted route and half-tour inequalities |
| [HPG_v21_Section83_AllN.lean](lean/src/HPG_v21_Section83_AllN.lean) | Arbitrary-finite assembly; conditional spectral cap |
| [HPG_v21_Section83_IncidenceIdentity.lean](lean/src/HPG_v21_Section83_IncidenceIdentity.lean) | Total/other-weight and spoke-cost identities |
| [HPG_v21_Section83_Reduction.lean](lean/src/HPG_v21_Section83_Reduction.lean) | Scalar reduction, mass-cap consequences, toy obstruction |
| [HPG_v21_Section83_SymmetricPairNormalization.lean](lean/src/HPG_v21_Section83_SymmetricPairNormalization.lean) | Symmetric pair-cost normalization |
| [Section83SymmetricDemandNormalization.lean](lean/src/Section83SymmetricDemandNormalization.lean) | Symmetric demand-cost normalization |
| [HeterogeneousStarCaps.lean](lean/src/HeterogeneousStarCaps.lean) | Finite heterogeneous cap truncation arithmetic |
| [MultiTermSyzygy.lean](lean/src/MultiTermSyzygy.lean) | Tensor kernels, coordinate constraints, relation spaces, multi-term syzygies |
| [HPG_v21_Galois_Descent_All_n.lean](lean/src/HPG_v21_Galois_Descent_All_n.lean) | Uniqueness-implies-invariance for cap-labelled decompositions |
| [HPGGaloisOrbitCompression.lean](lean/src/HPGGaloisOrbitCompression.lean) | Distinct-orbit averaging and exact reconstruction |
| [HPGRationalSystemAlgebraicity_Agent3.lean](lean/src/HPGRationalSystemAlgebraicity_Agent3.lean) | Algebraic witness for finite rational polynomial systems |
| [WeightedCutProfile.lean](lean/src/WeightedCutProfile.lean) | Exact rational weighted cut-deficit formula |
| [TriangleWeightedCauchy.lean](lean/src/TriangleWeightedCauchy.lean) | Finite triangle contraction Cauchy–Schwarz bounds |
| [TrianglePositiveError.lean](lean/src/TrianglePositiveError.lean) | Balanced integer-weight construction and conditional rate equality |

The eight import-check fixtures under `lean/tests/` are build checks, not additional mathematical results.

## N. Verification, provenance, and review limits

The public dossier reports a historical clean Lake build of `HPGV22Core` and `HPGV22Tests`, strict warning-as-error replay of all 18 registered source roots and 8 import-check roots, and separate strict compilation of the eight Scratch modules. The R20 archive-integrity checks are not a fresh clean-checkout build of that excluded archive. Consult [REPRODUCTION.md](REPRODUCTION.md) and the live [GitHub Actions runs](https://github.com/randynlinda4ever-dot/homogeneous-profile-geometry/actions) for current evidence.

Some declarations use standard Lean axioms, including `propext`, `Quot.sound`, and `Classical.choice`; HPG v22 is not globally axiom-free. No independent mathematical peer review or external certification is claimed. The public package is a curated release, not the complete historical master dossier, internal R20 archive, or private workpapers. The [MIT license scope](../PROVENANCE.md) applies only to eligible HPG-owned materials; third-party dependency terms remain separate.
