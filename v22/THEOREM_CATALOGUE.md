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

Let $S$ be a finite set of subjects, $I$ a finite set of scheduled query slots, and $X$ an input space. A schedule is a map

$$
q:S\times I\to X.
$$

A response world $w$ produces a real-valued response $R(w,s,x)$. For a fixed subject $s$, the design mass captured by a finite anchor set $A\subseteq X$ is

$$
m_s(A)=\#\{i\in I:q(s,i)\in A\}.
$$

For a subject-indexed family of anchors $A_s$, define total anchor mass and effective information by

$$
M(A)=\sum_{s\in S}m_s(A_s),\qquad
I_{\rm eff}(q,A)=|S||I|-M(A).
$$

The schedule distance between two response worlds is the Hamming distance between their scheduled response words:

$$
d_q(w_1,w_2)=\#\{(s,i):R(w_1,s,q(s,i))\ne R(w_2,s,q(s,i))\}.
$$

### A2. The calibrated-family theorem

The structure `CalibratedFamily n` in [General.lean](lean/src/General.lean) has two substantive hypotheses:

1. **n-crossing:** if two worlds have different targets, then for each subject they agree at no more than $n$ distinct input values;
2. **n-interpolation:** for every subject-indexed family of anchor sets of size at most $n$, there exist two different-target worlds agreeing at every selected anchor input.

Choose $A_s$ with $|A_s|\le n$ and with maximum possible design mass among all sets of at most $n$ inputs for that subject. The formal theorem `exact_minimum_distance` proves both directions:

$$
\boxed{
\min_{\substack{w_1,w_2\\\operatorname{target}(w_1)\ne
\operatorname{target}(w_2)}}d_q(w_1,w_2)
=
|S||I|-\sum_{s\in S}m_s(A_s)
}
$$

The lower bound follows because distinct-target worlds can agree only on at most $n$ distinct inputs per subject, and the selected anchors capture at least as many scheduled slots as any such set. The matching upper bound is constructive at the level of the family hypothesis: interpolation supplies distinct-target worlds agreeing on all anchor slots, and optimality plus the crossing bound pins the agreement count to the anchor mass.

The automatically chosen optimizer is `optimalAnchors`; `exact_minimum_distance_for_schedule` applies the same result without requiring the caller to supply an optimizer. These are conditional theorems about a `CalibratedFamily`, not universal claims about arbitrary response functions.

**Key declarations:** `CalibratedFamily`, `designMass`, `effectiveInformation`, `exists_optimal_anchor`, `optimalAnchors_optimal`, `exact_minimum_distance`, `exact_minimum_distance_for_schedule`, `robust_unique_target`.

### A3. Robust decoding threshold

The theorem `robust_unique_target` formalizes the usual unique-decoding separation argument. If a received transcript lies within at most $e$ substitutions of each of two candidate worlds, then the Hamming triangle inequality gives distance at most $2e$ between those worlds. Thus the strict separation condition

$$
2e<I_{\rm eff}(q,A)
$$

precludes two different targets from both explaining that transcript within the allowed error budget. The result assumes the same calibrated-family hypotheses and the stated mismatch bounds.

### A4. Ordered top-n implementation

[HPGOrderedTopN.lean](lean/src/HPGOrderedTopN.lean) supplies a deterministic executable alternative to the powerset-based optimizer. Given a caller-supplied ordered list $L_s$, it repeatedly selects a maximum-frequency input and removes it. Theorems `topNOrdered_subset`, `topNOrdered_card_le`, and `topNOrdered_optimal` establish:

$$
|T_n(L_s)|\le n,qquad
\sum_{x\in B}f_s(x)\le\sum_{x\in T_n(L_s)}f_s(x)
$$

for every $B\subseteq L_s$ with $|B|\le n$. Here $f_s(x)$ is the number of scheduled slots querying $x$.

The exact schedule theorem `exact_minimum_distance_for_ordered_schedule` requires the explicit premise that the supplied list enumerates exactly the queried-input support:

$$
\operatorname{toFinset}(L_s)=\{q(s,i):i\in I\}.
$$

Tie-breaking is determined by the supplied order. This selector is opt-in; the powerset-based selector remains the default. The recorded performance observations are synthetic Lean-interpreter measurements, not native-code or production benchmarks.

### A5. Polynomial response-family realization

[PolynomialFamily.lean](lean/src/PolynomialFamily.lean) constructs a concrete instance of the abstract calibrated-family assumptions. A world has a Boolean target and, for each subject, a real polynomial of degree at most $n$; the coefficient of $x^n$ is fixed to $1$ for target true and $0$ for target false. For a finite anchor set $A$ with $|A|\le n$, define

$$
P_A(x)=\left(\prod_{a\in A}(x-a)\right)x^{n-|A|}.
$$

The formal lemmas show that $P_A$ is monic of degree $n$, has leading coefficient $1$, and vanishes at every $a\in A$. A nonzero degree-$n$ difference polynomial has at most $n$ distinct real roots, giving n-crossing; the anchor polynomial paired with the zero polynomial gives n-interpolation. Therefore `polynomialFamily n` instantiates `CalibratedFamily n` for every finite $n$.

Sources: [General.lean](lean/src/General.lean), [Main.lean](lean/src/Main.lean), [PolynomialFamily.lean](lean/src/PolynomialFamily.lean), [HPGOrderedTopN.lean](lean/src/HPGOrderedTopN.lean).

## B. Calibrated single-crossing response model

[Main.lean](lean/src/Main.lean) formalizes a related model with an independent nonzero multiplicative calibration for each subject. A response law $V(\theta,x)$ is required to be nonzero and to satisfy the single-crossing condition:

$$
\theta\ne\phi\ \land\ V(\theta,x)V(\phi,y)
=V(\theta,y)V(\phi,x)\quad\Longrightarrow\quad x=y.
$$

A world consists of a target $\theta$ and nonzero subject scales $c_s$, and its observation is $c_sV(\theta,q(s,i))$.

The file proves that agreement and disagreement partition all scheduled slots, that pairwise Hamming disagreement is bounded by the sum of the two worlds' mismatches against a common received transcript, and that the schedule distance is exactly the disagreement count. It also proves the modal-input agreement bound and a calibrated witness attaining that bound. The resulting exact distance is the total schedule length minus the sum of the per-subject maximum input frequencies.

In symbols, with $N=|S||I|$, define

$$
f_s(x)=\#\{i\in I:q(s,i)=x\}.
$$

For each subject choose an anchor $a_s\in X$ satisfying the explicit modal condition

$$
\forall x\in X,\qquad f_s(x)\le f_s(a_s).
$$

Then the exact distance is

$$
d_{\min}=N-\sum_{s\in S}f_s(a_s).
$$

The theorem assumes these modal anchors are supplied, that the target space contains two distinct target values, and that the nonzero calibration/single-crossing conditions in `ResponseModel` hold.

This is a separate formal route from the general n-crossing/n-interpolation abstraction in section A. Read the exact declaration hypotheses in the file before identifying the two frameworks as interchangeable.

## C. Weighted routing and half-tour inequalities

[HPG_v21_Weighted_Routing_AllN.lean](lean/src/HPG_v21_Weighted_Routing_AllN.lean) works over an arbitrary finite leaf type $I$, with nonnegative weights $w_i$, spoke lengths/prices $d_i$, pair prices $e_{ij}$, and three-site demand prices $\tau_{ij}$. Define

$$
c_{ij}=\begin{cases}0&i=j,\\w_iw_j&i\ne j,\end{cases}
\quad
S=\sum_i w_i\Big(\sum_{j\ne i}w_j\Big)d_i,
$$

$$
P=\frac12\sum_{i,j}c_{ij}e_{ij},\qquad
T=\frac12\sum_{i,j}c_{ij}\tau_{ij}.
$$

The row-sum and spoke identities identify both ordered spoke contributions with $S$.

If $w_i\ge0$ and $e_{ij}\le d_i+d_j$ for every pair, then

$$
\boxed{P\le S.}
$$

If additionally $2\tau_{ij}\le d_i+d_j+e_{ij}$ for every pair, then

$$
\boxed{2T\le S+P.}
$$

These are the formal results `weighted_route_bound` and `weighted_half_tour_bound`. The proof multiplies each pointwise inequality by the nonnegative pair coefficient, sums over all ordered pairs, and uses the row-sum identities.

## D. Section 83 reduction: what is proved and what is still an input

[HPG_v21_Section83_Reduction.lean](lean/src/HPG_v21_Section83_Reduction.lean) isolates a scalar implication. For real numbers $v,a,D,\alpha$, if

$$
2v\le a+D,\qquad D\le a,\qquad \alpha\le\tfrac12,
$$

then

$$
\boxed{v-(1-\alpha)a\le\alpha D.}
$$

The proof is elementary: combine the half-tour upper bound on $v$ with the routing bound and use the sign of $\alpha-\tfrac12$.

The arbitrary-finite all-$n$ assembly in [HPG_v21_Section83_AllN.lean](lean/src/HPG_v21_Section83_AllN.lean) instantiates $v=T$, $a=S$, and $D=P$, obtaining

$$
T-(1-\alpha)S\le\alpha P.
$$

If, in addition, $0\le\alpha$ and a spectral pair-mass cap $P\le C\,U$ is supplied, then

$$
T-(1-\alpha)S\le\alpha C U.
$$

The last implication is conditional on the mass cap. **The spectral mass inequality itself is not proved by these modules.** The balanced and dominant mass-cap lemmas are algebraic consequences once the corresponding mass hypothesis is given.
The two scalar specializations are

$$
4D\le W^2T
\quad\Longrightarrow\quad
D\le\frac{W^2}{4}T,
$$

and, for a distinguished leaf of weight $w$,

$$
4D\le4w(W-w)T
\quad\Longrightarrow\quad
D\le w(W-w)T.
$$

These are consequences of the displayed mass hypotheses; they do not prove those hypotheses.

The same reduction file contains a four-site abstract toy obstruction: its pseudometric and local half-tour constraints hold, but the proposed mass inequality fails (the toy shared price is $5/4$, while the stated uniform-mass value is $4/3$). This is a counterexample to the implication from those local constraints alone; it is explicitly not claimed to be a spectral point.

### D1. Incidence and normalization identities

[HPG_v21_Section83_IncidenceIdentity.lean](lean/src/HPG_v21_Section83_IncidenceIdentity.lean) proves

$$
W=w_i+\sum_{j\ne i}w_j,qquad
\sum_{j\ne i}w_j=W-w_i,
$$

and rewrites the spoke cost as

$$
S=\sum_i w_i(W-w_i)d_i.
$$

[HPG_v21_Section83_SymmetricPairNormalization.lean](lean/src/HPG_v21_Section83_SymmetricPairNormalization.lean) proves that, for symmetric pair prices, the half-ordered pair sum equals the usual sum over $i<j$. [Section83SymmetricDemandNormalization.lean](lean/src/Section83SymmetricDemandNormalization.lean) proves the analogous identity for symmetric demand prices. These normalize conventions; they do not supply the missing spectral mass theorem.
For symmetric prices, the two normalizations can be written

$$
P=\sum_{i<j}w_iw_je_{ij},
\qquad
T=\sum_{i<j}w_iw_j\tau_{ij}.
$$

## E. Heterogeneous star-cap truncation

[HeterogeneousStarCaps.lean](lean/src/HeterogeneousStarCaps.lean) proves a finite arithmetic theorem. Given a natural-number budget $B$ and a finite list of nonnegative integer caps $c_1,\ldots,c_k$, the recursive greedy truncation $c'_i$ preserves list length and order, never increases an entry, and uses exactly the lesser of the budget and total demand:

$$
0\le c'_i\le c_i,\qquad
\sum_{i=1}^k c'_i=\min\left(B,\sum_{i=1}^k c_i\right).
$$

With $B=A\cdot D$, the resulting total is bounded by both ambient dimension $AD$ and supplied demand. This file formalizes the arithmetic truncation core only. Its module comment explicitly says that the matching tensor-subspace construction and Vandermonde argument in the addendum are not formalized here.

## F. Tensor kernels, coordinate constraints, and multi-term syzygies

[MultiTermSyzygy.lean](lean/src/MultiTermSyzygy.lean) develops linear algebra over an arbitrary field $K$, without imposing finite-dimensionality on the vector spaces in the general tensor-kernel results.

The central tensor exactness statement is: for a linear map $f:M\to N$ and a $K$-vector space $Q$, the kernel of the tensor map $f\otimes\mathrm{id}_Q$ is exactly the image of the tensor of the original kernel inclusion:

$$
\ker(f\otimes\mathrm{id}_Q)
=\operatorname{im}\bigl(\iota_f\otimes\operatorname{id}_Q\bigr),
\qquad
\iota_f:\ker f\hookrightarrow M.
$$

The file proves tensoring an injective map remains injective, then handles an arbitrary $f$ by factoring it through its range. It also proves the left-tensor analogue.

For an indexed family of coordinate maps $f_i:M\to W_i$ and $g_i:Q\to X_i$, the common kernel of the coordinatewise tensor constraints is the intersection of the individual kernels:

$$
\ker\big(x\mapsto ((f_i\otimes g_i)(x))_i\big)
=\bigcap_i\ker(f_i\otimes g_i).
$$

Under the stated surjectivity assumptions on each $f_i$ and $g_i$, the individual kernel is the sum of the two factor-kernel tensor images. In particular, the full common-kernel formula is

$$
\ker C
=
\bigcap_{i\in\iota}
\left(
\operatorname{im}(\operatorname{id}_M\otimes\iota_{\ker g_i})
+
\operatorname{im}(\iota_{\ker f_i}\otimes\operatorname{id}_Q)
\right),
$$

where $C(x)=((f_i\otimes g_i)(x))_{i\in\iota}$, $\iota_{\ker g_i}:\ker g_i\hookrightarrow Q$, and $\iota_{\ker f_i}:\ker f_i\hookrightarrow M$. The remainder of the module builds the finite-family sum-of-subspaces map, its relation space (tuples whose sum is zero), tensor-product identifications for finite products, the tensor-sum map and its kernel/preimage description, and quotient-coordinate constraints. These latter results have additional finite-family and map hypotheses encoded in their individual declarations; consult the linked source rather than applying the displayed general pattern without those premises.

More explicitly, for a finite index type $\iota$, subspaces $U_i\le A$, and the sum map

$$
\Sigma_U:\prod_{i\in\iota}U_i\longrightarrow A,
\qquad
\Sigma_U((u_i)_i)=\sum_{i\in\iota}u_i,
$$

the complete relation space is

$$
\mathcal R(U)=\ker\Sigma_U
=\left\{(u_i)_i:\sum_i u_i=0\right\}.
$$

For a vector space $B$, let $\iota_{\mathcal R}:\mathcal R(U)\hookrightarrow\prod_iU_i$ be the inclusion. Tensor exactness gives

$$
\ker(\Sigma_U\otimes\operatorname{id}_B)
=\operatorname{im}(\iota_{\mathcal R}\otimes\operatorname{id}_B).
$$

The finite tensor-sum map from the coordinate term tensors is the composition of the injective term-coordinate embedding with this tensorized sum map. Its kernel is the preimage of the relation-tensor image under that embedding.

The module also proves a full-family quotient-constraint formula. Let $V_i\le B$, let $p_i:\mathcal R(U)\to U_i$ be the $i$th relation-coordinate map, and let $\pi_i:B\to B/V_i$ be the quotient map. Then

$$
\ker\!\left(r\mapsto
\bigl((p_i\otimes\pi_i)(r)\bigr)_{i\in\iota}\right)
=
\bigcap_{i\in\iota}
\left(
\operatorname{im}(\operatorname{id}_{\mathcal R(U)}\otimes\iota_{V_i})
+
\operatorname{im}(\iota_{\ker p_i}\otimes\operatorname{id}_B)
\right),
$$

where $\iota_{V_i}:V_i\hookrightarrow B$ and $\iota_{\ker p_i}:\ker p_i\hookrightarrow\mathcal R(U)$ are the canonical inclusions. This is the mathematical content of `ker_relationConstraintsMap`; the Lean declaration specifies the precise range submodules and coercions.

## G. Finite group actions, descent, and orbit compression

### G1. Uniqueness implies invariance

[HPG_v21_Galois_Descent_All_n.lean](lean/src/HPG_v21_Galois_Descent_All_n.lean) represents each summand as a tensor together with a discrete cap label. A coefficient action changes the tensor coordinate but preserves the cap label and list length. If an automorphism fixes the target, maps valid decompositions to valid decompositions, and the target decomposition is unique up to permutation, then the transformed decomposition is a permutation of the original:

$$
\operatorname{map}_\sigma(\mathcal D)\sim\mathcal D.
$$

This is an abstract finite-list uniqueness/descent lemma. The file does not formalize number fields, tree tensor contractions, or the field-trace construction needed for a concrete HPG application.

### G2. Orbit-compressed averaging

[HPGGaloisOrbitCompression.lean](lean/src/HPGGaloisOrbitCompression.lean) considers a finite group $G$ acting linearly over $\mathbb Q$ on a rational vector space $V$. If

$$
\sum_{i=1}^n t_i=v
\quad\text{and}\quad
g\cdot v=v\ \ (g\in G),
$$

form the set $\mathcal O$ of distinct conjugate ordered decompositions, not the multiset indexed by all group elements. The theorem averages each orbit decomposition with coefficient $1/|\mathcal O|$ and proves exact reconstruction:

$$
\sum_{D\in\mathcal O}\sum_{i=1}^n
\frac{1}{|\mathcal O|}D_i=v.
$$

The compressed number of terms is $n|\mathcal O|$, and $|\mathcal O|\le|G|$. Cap labels are preserved and the averaged terms are equivariant under the group action.

Writing $\rho:G\to\operatorname{GL}_{\mathbb Q}(V)$ for the representation and $D_g=(\rho(g)t_i)_{i=1}^n$, the distinct orbit is

$$
\mathcal O=\{D_g:g\in G\},
\qquad m=|\mathcal O|.
$$

Each averaged term is $\bar D_{i}=m^{-1}D_i$ for $D\in\mathcal O$, and the reconstruction theorem is exactly

$$
\sum_{D\in\mathcal O}\sum_{i=1}^n\bar D_i=v.
$$

The use of the *distinct orbit* is essential: repeated decompositions arising from different group elements are counted only once.

This is an abstract orbit/averaging theorem. The concrete HPG application must still supply a finite Galois extension, the coefficientwise action on local arrays, equivariance of the contraction, and closure of cap classes under nonzero rational scaling. The abstract theorem alone does not prove a fixed point for a concrete HPG fibre.

## H. Rational polynomial systems have algebraic witnesses

[HPGRationalSystemAlgebraicity_Agent3.lean](lean/src/HPGRationalSystemAlgebraicity_Agent3.lean) proves the following finite-variable statement. Let

$$
f_1,\ldots,f_m\in\mathbb Q[x_1,\ldots,x_n]
$$

and suppose there is a complex common zero $x\in\mathbb C^n$:

$$
f_j(x)=0\quad(1\le j\le m).
$$

Then there is a common zero $y\in\overline{\mathbb Q}^{\,n}$, where the algebraic closure is represented inside $\mathbb C$, satisfying the same polynomial equations after extending coefficients from $\mathbb Q$:

$$
f_j(y)=0\quad(1\le j\le m).
$$

The formal proof uses the weak Nullstellensatz through Mathlib. The statement is about the explicitly encoded finite rational-coefficient polynomial system; it is not an unrestricted algebraicity claim for arbitrary equations or arbitrary analytic constraints.

## I. Weighted cut-profile identities

[WeightedCutProfile.lean](lean/src/WeightedCutProfile.lean) works on a finite index type with rational weights $w_i$.  For $F\subseteq I$, write

$$
W=\sum_iw_i,\quad A=\sum_{i\in F}w_i,\quad
Q=\sum_{i\in F}w_i^2.
$$

The cross-pair demand, internal ordered-pair demand, pair-cut demand, and private cut budget are defined by finite sums. The formal identities are

$$
\operatorname{cross}(F)=A(W-A),
\qquad
\operatorname{internal}(F)=A^2-Q,
$$

$$
\operatorname{private}_\alpha(F)
=(1-\alpha)(WA-Q).
$$

Consequently, the exact cut-deficit identity is

$$
\boxed{
\operatorname{deficit}_\alpha(F)
=\alpha WA-\frac{A^2}{2}
+\left(\frac12-\alpha\right)Q.
}
$$

This is a finite rational algebraic identity. Positivity, tensor-cut, or asymptotic conclusions do not follow without additional hypotheses and bridges.

## J. Triangle contraction and fractional Cauchy–Schwarz

[TriangleWeightedCauchy.lean](lean/src/TriangleWeightedCauchy.lean) considers finite sets $A,B,C$ and real coefficient arrays
$x:A\times B\to\mathbb R$,
$y:B\times C\to\mathbb R$, and
$z:A\times C\to\mathbb R$. Define

$$
T=\sum_{a\in A,c\in C}
\left(\sum_{b\in B}x_{ab}y_{bc}\right)z_{ac},
$$

and let $E_{AB}=\sum_{a,b}x_{ab}^2$, $E_{BC}=\sum_{b,c}y_{bc}^2$, $E_{AC}=\sum_{a,c}z_{ac}^2$. The theorem proves

$$
\boxed{T^2\le E_{AB}E_{BC}E_{AC}.}
$$

If every coefficient lies in $[0,1]$, then each squared energy is bounded by the corresponding total mass. If all three total masses are at most $M$, the formal corollary is

$$
0\le T,\qquad T^2\le M^3.
$$

The normalized corollary, for $d>0$ and $T^2\le(md)^3$, is

$$
\left(\frac{T}{d^3}\right)^2\le\left(\frac md\right)^3.
$$

These are finite-array inequalities; they do not by themselves establish a spectral correspondence or close the positive-error rate problem.

## K. Finite-n balanced positive-error profile — conditional rate conclusion

[TrianglePositiveError.lean](lean/src/TrianglePositiveError.lean) constructs an explicit integer-weight profile. For $n\ge2$, its leaf weights are

$$
w_i=1+\mathbf 1_{\{i=0\}}(n\bmod 2),\qquad W=n+(n\bmod 2).
$$

Thus for even $n$, all weights are one and $W=n$; for odd $n$, one leaf has weight two, the others weight one, and $W=n+1$. The file proves positivity, the individual bound $2w_i\le W$, and existence of a subset $F$ with exactly half the total weight, namely

$$
2\sum_{i\in F}w_i=W.
$$

For a balanced cut with side weight $A=W/2$, the defined cut value satisfies

$$
\frac{A(W-A)}2=\frac{W^2}{8}.
$$

The rate equality is not unconditional. A `RateCertificate n` explicitly assumes the three inequalities

$$
W^2/8\le r_+,qquad r_+\le r_{\rm exact},
\qquad r_{\rm exact}\le W^2/8.
$$

Under that certificate, the module deduces

$$
r_+=r_{\rm exact}=W^2/8.
$$

Using $W=n$ for even $n$ and $W=n+1$ for odd $n$, this is equivalently

$$
r_{\rm exact}=
\begin{cases}
n^2/8,& n\text{ even},\\
(n+1)^2/8,& n\text{ odd}.
\end{cases}
$$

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
