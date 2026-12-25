# Homogeneous Profile Geometry (HPG)
## Comprehensive mathematical research dossier — foundations, formal results, and research frontier

**Version:** HPG v22  
**Documentation snapshot:** 24 December 2026 (America/Chicago)  
**Public source baseline:** GitHub `main`, commit `2d1c97269c318ca47a9d16b17d0140802a4d651b`  
**Release disposition:** owner-confirmed release-ready for the defined public v22 scope; external peer review is not claimed.  
**Lean package:** Lean 4.22.0 / Mathlib 4.22.0  
**Registered v22 scope:** 18 core source roots, 8 independent import-check fixtures, 220 named declarations in the registered roots  
**Separate research source set:** 8 Graceful Tree Conjecture (GTC) rank-transposition modules under `lean/Scratch/`  
**Purpose:** public mathematical exposition and navigation guide; exact theorem types and proof terms remain in the linked Lean source

---

## Reader’s guide

This dossier is designed to be read from elementary ideas to advanced mathematical structures. It brings together the homogeneous/projective foundations developed under the earlier Pathwise Wheel Geometry (PWG) name, the exact identification and calibration theory carried into HPG, and the current v22 work on tensor kernels, weighted inequalities, finite cuts, algebraic symmetry, and research on graceful labelings.

The project has more than one mathematical layer. They are connected by shared concerns—exact representation, admissible domains, information, constraints, invariants, and proof—but they are not all consequences of one theorem. In particular:

- The **homogeneous arithmetic and profile theory** studies totalized projective values, exceptional inputs, and synchronized limiting observations.
- The **identification and calibration theory** studies finite experiments, target separation, adversarial substitutions, and the exact information retained by a schedule.
- The **weighted tensor and cut theory** studies finite weighted inequalities, tensor kernels, subspace relations, routing bounds, and candidate asymptotic rate statements.
- The **algebraic symmetry theory** studies polynomial witnesses, finite group actions, orbit averaging, and the conditions required for concrete descent.
- The **GTC research track** studies rank transpositions and local changes in edge-difference multisets. It is deliberately separate from the registered v22 core.

A reader looking for a precise machine-checked statement should follow the source link and inspect the Lean declaration. This dossier explains the mathematics and its boundaries; it does not enlarge the source theorem by suppressing hypotheses.

**Current v22 navigation:** [theorem catalogue](THEOREM_CATALOGUE.md), [220-entry declaration index](DECLARATION_INDEX.md), [complete public mathematics guide](MATHEMATICS.md), [limitations and open questions](LIMITATIONS.md), [reproduction instructions](REPRODUCTION.md), and [external attribution/change notices](EXTERNAL_SOURCE_ATTRIBUTION_AND_CHANGE_NOTICES_R20.md).

### Status vocabulary

| Label | Meaning |
|---|---|
| **FORMALIZED** | A named declaration is in the registered Lean project and has recorded build/import evidence. The declaration's hypotheses remain part of the theorem. |
| **CONDITIONAL** | A result is proved assuming a stated certificate, inequality, map, or model property. The assumption may itself remain unproved in the intended HPG application. |
| **ANALYTIC / RESEARCH** | A mathematical argument or classification is described in the historical research dossier but is not a registered v22 Lean theorem. |
| **PARTIAL** | Some supporting statements are formalized, while an essential application bridge or generalization remains open. |
| **OPEN** | No proof of the named statement is established in the current public record. |
| **RESEARCH-ONLY** | Source is included for exploration but lies outside the registered v22 core. |
| **EMPIRICAL** | A finite computation or benchmark; not a universal theorem or production-performance guarantee. |

## Contents

1. [The programme and its mathematical lineage](#1-the-programme-and-its-mathematical-lineage)
2. [Homogeneous values and projective arithmetic](#2-homogeneous-values-and-projective-arithmetic)
3. [Matrix actions and expression compilation](#3-matrix-actions-and-expression-compilation)
4. [Projective geometry and the canonical circle coordinate](#4-projective-geometry-and-the-canonical-circle-coordinate)
5. [Admissible domains, guards, and exact observations](#5-admissible-domains-guards-and-exact-observations)
6. [The observation profile: exact values and synchronized limits](#6-the-observation-profile-exact-values-and-synchronized-limits)
7. [Profile laws, stability, and domain-safe replacement](#7-profile-laws-stability-and-domain-safe-replacement)
8. [Semialgebraic constraints and exact residual encodings](#8-semialgebraic-constraints-and-exact-residual-encodings)
9. [Asymptotics, valuations, and monomial profile geometry](#9-asymptotics-valuations-and-monomial-profile-geometry)
10. [Historical projective-profile examples and realizability](#10-historical-projective-profile-examples-and-realizability)
11. [Finite experiments, Hamming distance, and robust target recovery](#11-finite-experiments-hamming-distance-and-robust-target-recovery)
12. [The all-finite-n calibration theorem](#12-the-all-finite-n-calibration-theorem)
13. [Polynomial realization and ordered top-n optimization](#13-polynomial-realization-and-ordered-top-n-optimization)
14. [Adaptive questions and exact experiment design](#14-adaptive-questions-and-exact-experiment-design)
15. [Shared power laws, incomplete schedules, and new-subject calibration](#15-shared-power-laws-incomplete-schedules-and-new-subject-calibration)
16. [Weighted routing and half-tour inequalities](#16-weighted-routing-and-half-tour-inequalities)
17. [Section 83: scalar reduction and the spectral-mass dependency](#17-section-83-scalar-reduction-and-the-spectral-mass-dependency)
18. [Weighted cut profiles](#18-weighted-cut-profiles)
19. [Triangle contraction and positive-error rate work](#19-triangle-contraction-and-positive-error-rate-work)
20. [Tensor kernels, relation spaces, and multi-term syzygies](#20-tensor-kernels-relation-spaces-and-multi-term-syzygies)
21. [Finite caps, algebraicity, and symmetry](#21-finite-caps-algebraicity-and-symmetry)
22. [Rank transpositions and the Graceful Tree Conjecture](#22-rank-transpositions-and-the-graceful-tree-conjecture)
23. [Older analytical research: calculus, dynamics, arithmetic, and measures](#23-older-analytical-research-calculus-dynamics-arithmetic-and-measures)
24. [Current research frontier and open problems](#24-current-research-frontier-and-open-problems)
25. [Formal package, verification, and provenance](#25-formal-package-verification-and-provenance)
26. [Complete registered source map](#26-complete-registered-source-map)
27. [Notation and glossary](#27-notation-and-glossary)
28. [Formula reference](#28-formula-reference)
29. [References and attribution](#29-references-and-attribution)

---

# Part I — Foundations

## 1. The programme and its mathematical lineage

Homogeneous Profile Geometry (HPG) is a mathematical research programme about representing values without losing exceptional cases, describing all synchronized limiting observations near a singular input, and deriving exact structural guarantees for finite systems.

The earlier name **Pathwise Wheel Geometry (PWG)** emphasized two starting ideas:

1. represent arithmetic values using homogeneous pairs, so finite values, infinity, and an exceptional bottom value are encoded by the same algebraic data type;
2. represent limiting behavior by the closure of an admissible observation graph, rather than by unrelated coordinatewise limits.

The later HPG programme retains those foundations while extending its research to finite experiment design, robust identification, weighted graph and tensor inequalities, finite-dimensional capacity constraints, and algebraic symmetry. The name change did not by itself change the definitions or retroactively certify every historical statement.

### 1.1 A common mathematical viewpoint

Several HPG strands use the same discipline:

- identify the precise mathematical object before simplifying it;
- retain the domain on which the object is defined;
- distinguish exact equalities from closure or approximation statements;
- keep simultaneous coordinates synchronized by a common witness;
- state the hypotheses that make a bound sharp;
- distinguish a theorem about an abstract model from an application that must still instantiate that model;
- preserve proof and source provenance.

The diagrams below show the major connections without implying that every arrow is itself a theorem.

![HPG foundations and research map](figures/hpg-foundations-map.svg)

### 1.2 Three generations of mathematical material

| Generation | Main themes | Evidence boundary |
|---|---|---|
| Early PWG / HPG foundations | Homogeneous quotient arithmetic, projective geometry, exact graph closure, synchronized profiles, exceptional values, stability, semialgebraic and valuation methods | Several core algebraic/profile statements have historical Lean evidence; many later analytic classifications are research arguments rather than current v22 registered declarations. |
| HPG v21 public baseline | Exact target identification, adaptive feasibility, power-law exponent recovery, exact continuation reserve, calibration of new subjects | A separate 15-module Lean project with a public theorem catalogue and recorded strict audit. |
| HPG v22 public package | Finite-n calibrated families, polynomial realization, ordered top-n selector, weighted routing, tensor kernels, cut profiles, triangle inequalities, algebraic symmetry and orbit compression | 18 registered Lean roots; 8 independent import checks; 220 named declarations in those roots. Eight GTC modules are separate research-only sources. |

The current public source baseline for this dossier is the v22 `main` branch commit stated on the title page. The registered Lean package is not a literal container for the entire historical analytical archive. Conversely, the historical archive contains research arguments and examples that should not be mistaken for newly verified v22 declarations.

## 2. Homogeneous values and projective arithmetic

Let \(K\) be a field. A homogeneous pair is an ordered pair \(p=(a,b)\in K^2\). Two pairs are equivalent when they differ by a nonzero scalar:
\[
(a,b)\sim(c,d)
\quad\Longleftrightarrow\quad
\exists \lambda\in K^\times:\ (c,d)=(\lambda a,\lambda b).
\]

The zero pair is equivalent only to itself. Define
\[
W(K)=K^2/{\sim}.
\]
As a set, this consists of the projective line together with a distinguished bottom element:
\[
\boxed{W(K)=\mathbb P^1(K)\sqcup\{\bot\}.}
\]

The conventions are
\[
x\in K\longleftrightarrow[x:1],\qquad
\infty=[1:0],\qquad
\bot=[0:0].
\]

The projective class \([a:b]\) is unchanged if both coordinates are multiplied by any nonzero scalar. This is the reason homogeneous pairs can represent finite values and infinity without choosing a denominator chart.

### 2.1 Primitive pair operations

For \(p=(a,b)\) and \(q=(c,d)\), define the raw pair operations
\[
\boxed{p\oplus q=(ad+bc,\ bd),}
\]
\[
\boxed{p\odot q=(ac,\ bd),}
\qquad
\boxed{p^\star=(b,a).}
\]

When the result is nonbottom, these agree with the usual addition, multiplication, and reciprocal on the finite chart. The formulas are applied to the raw pairs, including exceptional inputs. Negation and division can be derived:
\[
-p=[-1:1]\odot p,\qquad
p\oslash q=p\odot q^\star.
\]

For example,
\[
[0:1]^\star=[1:0]=\infty,\qquad
[0:1]\odot[1:0]=[0:0]=\bot.
\]
Thus the reciprocal of zero is infinity, while zero times infinity is bottom.

### 2.2 Exact equivalence test

For \(p=(a,b)\) and \(q=(c,d)\), write
\[
\Delta(p,q)=ad-bc.
\]
The correct equivalence test must account for bottom:
\[
p\sim q
\quad\Longleftrightarrow\quad
\big(p=(0,0)\iff q=(0,0)\big)
\ \land\ \Delta(p,q)=0.
\]

The determinant equation alone is not enough: the zero pair has determinant zero with every pair, but is not equivalent to a nonzero pair.

### 2.3 Exceptional arithmetic is part of the structure

The homogeneous algebra is not an ordinary field with a different notation. It is a totalized projective arithmetic in which exceptional values are retained.

Important examples:

- reciprocal is an involution and exchanges zero and infinity;
- bottom is absorbing for the displayed primitive arithmetic;
- addition of two infinities produces bottom under the raw homogeneous rule;
- multiplication of zero by infinity produces bottom;
- general additive cancellation is not valid;
- global distributivity fails at exceptional inputs.

For example,
\[
\infty\odot(1\oplus0)=\infty,
\qquad
(\infty\odot1)\oplus(\infty\odot0)=\bot.
\]
A restricted distributive identity may hold under an explicit finite-multiplier hypothesis, but an unrestricted field law must not be assumed.

The guiding rule is: **do not simplify away an exceptional input unless the exact domain and the requested observations are preserved.**

### 2.4 Projective operation picture

The finite chart \(x\mapsto[x:1]\) is only one coordinate chart of the projective line. Infinity is not a numerical overflow; it is the projective direction with denominator coordinate zero. Bottom is not another projective direction: it is the zero pair, kept separately.

![Projective circle representation of finite values, infinity, and bottom](figures/projective-wheel.svg)

## 3. Matrix actions and expression compilation

Every \(2\times2\) matrix
\[
M=\begin{pmatrix}\alpha&\beta\\\gamma&\delta\end{pmatrix}
\]
acts on a homogeneous pair by
\[
\boxed{T_M([a:b])=[\alpha a+\beta b:\gamma a+\delta b].}
\]

For a second operand \(q=[c:d]\), the usual arithmetic operations correspond to matrices acting on the first operand:

| Operation | Matrix | Raw output pair |
|---|---|---|
| \(p+q\) | \(\begin{pmatrix}d&c\\0&d\end{pmatrix}\) | \((ad+bc,bd)\) |
| \(p-q\) | \(\begin{pmatrix}d&-c\\0&d\end{pmatrix}\) | \((ad-bc,bd)\) |
| \(pq\) | \(\begin{pmatrix}c&0\\0&d\end{pmatrix}\) | \((ac,bd)\) |
| \(p/q\) | \(\begin{pmatrix}d&0\\0&c\end{pmatrix}\) | \((ad,bc)\) |
| \(1/p\) | \(\begin{pmatrix}0&1\\1&0\end{pmatrix}\) | \((b,a)\) |
| \(-p\) | \(\begin{pmatrix}-1&0\\0&1\end{pmatrix}\) | \((-a,b)\) |

![Homogeneous operation matrices and raw pair outputs](figures/homogeneous-operation-matrices.svg)

Matrix composition is exact:
\[
T_M(T_N(p))=T_{MN}(p).
\]
This lets a chain of transformations be represented by a product of matrices. The matrices may still depend on intermediate evaluated operands, so a whole expression tree is not necessarily one constant matrix.

### 3.1 Uncancelled polynomial pairs

For an expression tree E, evaluate each leaf as \((x,1)\) or a constant pair and propagate the raw pair rules without cancellation. This compiles the expression into a pair of polynomials
\[
(P_E(x),Q_E(x)).
\]
The homogeneous class of this pair gives the expression's totalized value.

A common factor can be removed from a pair only if the zero locus of that factor is retained as a guard. If \(p=hq\), then the regularity domains satisfy
\[
N(p)=h^2N(q),\qquad
U_p=\{h\ne0\}\cap U_q,
\]
where \(N(a,b)=a^2+b^2\) over the real field.

The root guard captures whether the selected output is nonbottom. For a full expression tree, bottom at an internal node propagates to its ancestors. When only selected intermediate outputs are observed, the guards at maximal selected ancestors must be retained. This is a semantic domain rule, not permission to discard requested internal outputs.

### 3.2 Why ordinary rational rewriting can fail

At regular points, the homogeneous calculation agrees with ordinary fraction arithmetic. At singular points, syntax and guards matter. The identity matrix fixes infinity, but the literal rational expression
\[
\frac{1x+0}{0x+1}
\]
may return bottom when evaluated by an ordinary totalized quotient convention at infinity. Equality on the dense finite chart does not automatically imply equality of totalized expressions at every exceptional input.

This is why HPG keeps both the raw homogeneous representation and the original admissibility conditions.

## 4. Projective geometry and the canonical circle coordinate

For \(p=(a,b)\ne(0,0)\), let
\[
N(p)=a^2+b^2
\]
and define
\[
\boxed{
C([a:b])=
\left(\frac{a^2-b^2}{a^2+b^2},
      \frac{2ab}{a^2+b^2}\right).
}
\]
The result lies on the unit circle. It is unchanged by nonzero rescaling of \((a,b)\), and it identifies \(\mathbb{RP}^1\) with the circle.

For nonzero \(p=(a,b)\) and \(q=(c,d)\),
\[
\|C(p)-C(q)\|_2^2
=
\frac{4(ad-bc)^2}{N(p)N(q)}.
\]
The corresponding projective chordal metric is
\[
\boxed{
d_{\rm pr}([p],[q])
=\frac{|\Delta(p,q)|}{\sqrt{N(p)N(q)}}.
}
\]
Bottom is excluded from this projective target; it is not a point on the circle.

The circle coordinate is convenient because:
- it is sign-free and invariant under homogeneous rescaling;
- it gives a concrete compact metric target for profile theory;
- it turns projective convergence into ordinary Euclidean convergence on a compact set;
- its distance formula is expressed by the determinant of the two homogeneous pairs.

### 4.1 The full quotient topology and the bottom element

The set decomposition \(W(\mathbb R)=\mathbb{RP}^1\sqcup\{\bot\}\) does not mean that the quotient topology on the entire wheel is the disjoint-union topology with an isolated bottom point.

In the quotient topology inherited from \(\mathbb R^2\) under nonzero rescaling, every saturated open neighborhood of the zero vector contains a small Euclidean ball around zero. Every nonzero scaling orbit meets that ball, so saturation forces the neighborhood to contain every nonzero pair as well. Consequently the only open saturated set containing zero is the whole plane. The full quotient topology is therefore non-Hausdorff at bottom; it is not the circle with an isolated extra point.

For profile analysis, HPG often uses the compact projective part \(\mathbb{RP}^1\) as the target and records bottom by the admissibility guard. If bottom itself is to be included as an observed output, a separate totalized target topology or metric must be defined explicitly. The two choices must not be silently identified.

### 4.2 Higher-dimensional projective coordinates

For a nonzero vector \(v\in\mathbb R^{m+1}\), the rank-one projector
\[
P(v)=\frac{vv^{\mathsf T}}{v^{\mathsf T}v}
\]
is invariant under nonzero rescaling of v and therefore depends only on its projective class. The normalized Frobenius distance
\[
d([v],[w])=\frac{\|P(v)-P(w)\|_F}{\sqrt2}
\]
is the corresponding real projective chordal metric. This extends the two-dimensional circle-coordinate viewpoint to higher-dimensional real projective spaces.


---

# Part II — Observation geometry and limiting behavior

## 5. Admissible domains, guards, and exact observations

Let \(X\) be a metric source space, let \(D\subseteq X\) be the admissible domain, and let \(F:D\to Y\) be an observation map.

For a polynomial-pair expression, the admissible regular domain is commonly
\[
D=\{x\in X:N(P_E(x),Q_E(x))>0\}.
\]
A source may have additional restrictions: equality constraints, strict positivity, inequalities, deleted singular loci, or conditions on selected intermediate expressions.

These restrictions are part of the mathematical problem. If a source is changed, an argument is needed to show that the same limiting observations are obtained.

### 5.1 Exact membership versus arbitrarily good approximation

For a relation \(R\subseteq Z\) in a metric space, define the tolerance predicate
\[
\mathcal P_R(z,r)
\quad\Longleftrightarrow\quad
\exists w\in R:\ d(z,w)\le r,\qquad r\ge0.
\]
Then
\[
\mathcal P_R(z,0)\iff z\in R,
\]
and
\[
\big(\forall r>0,\ \mathcal P_R(z,r)\big)
\iff z\in\overline R.
\]

The scalar defect \(d(z,R)\) is a derived quantity. It does not always retain the same information as the original relation, because a set and its closure can have the same distance function.

### 5.2 Synchronized observations

For several outputs \(F_1,\ldots,F_k\), the complete observation is the tuple
\[
F(a)=(F_1(a),\ldots,F_k(a)).
\]
All coordinates must be evaluated at the **same** admissible source point a.

A tuple of marginal limits need not be jointly attainable. In general,
\[
L_{(F_1,\ldots,F_k)}(x)
\subseteq
L_{F_1}(x)\times\cdots\times L_{F_k}(x),
\]
and equality can fail. The full profile is a joint constraint, not a Cartesian product of independently chosen limits.

## 6. The observation profile: exact values and synchronized limits

Define the graph of the admissible observations:
\[
\Gamma_F=\{(a,F(a)):a\in D\}\subseteq X\times Y.
\]
The profile of F at a base point x is the fiber of the graph closure:
\[
\boxed{
L_{F,D}(x)=\{y\in Y:(x,y)\in\overline{\Gamma_F}\}.
}
\]

Equivalent descriptions in metric spaces are
\[
L_{F,D}(x)
=
\bigcap_{r>0}\overline{F(D\cap B_r(x))}
\]
and
\[
y\in L_{F,D}(x)
\iff
\exists(a_n)\subset D:\quad a_n\to x,\quad F(a_n)\to y.
\]

The one witness sequence is shared by all output coordinates. This is the central geometric object in the historical HPG/PWG foundation.

### 6.1 A simple singular example

Consider
\[
f(t)=t/t.
\]
Its raw homogeneous pair is \((t,t)\). At \(t=0\) the raw pair is bottom; for every \(t\ne0\), its projective value is \([1:1]=1\). Therefore the direct totalized value is bottom while the punctured limiting profile at zero is the singleton
\[
L_f(0)=\{1\}.
\]
Cancelling t explains the regular values, but it does not change the original direct value at zero. The guard \(t\ne0\) must remain in the record.

### 6.2 An oscillatory example

For
\[
f(t)=\sin(1/t),\qquad t>0,
\]
the graph accumulates at the vertical interval over zero:
\[
L_f(0)=[-1,1].
\]
The function does not converge to a single number, but the profile retains every cluster value. The figure is generated directly from the function using deterministic Python code; the vertical segment is the complete cluster set.

![Graph closure and limiting profile for sin(1/t)](figures/graph-closure-profile.svg)

### 6.3 Compactness and continuity

If Y is compact, a profile is closed and hence compact. If \(x\in\overline D\), the profile is nonempty. If F has a continuous extension to x along D, the profile is the singleton containing that extension value.

Other standard profile laws include:
- monotonicity with respect to admissible-domain inclusion;
- a finite-union law for a finite union of source branches;
- projection laws when a compact output coordinate is forgotten;
- a composition law for continuous maps on compact intermediate targets;
- connectedness when sufficiently small admissible source neighborhoods are connected and F is continuous.

The precise hypotheses are essential. In particular, independently taking marginal profiles and multiplying them is not a substitute for the synchronized graph closure.

## 7. Profile laws, stability, and domain-safe replacement

### 7.1 Local matching

Let \(D,E\subseteq X\), with F on D and G on E. A directed local matching condition at x requires that every sufficiently nearby observation from one domain can be matched by an observation from the other domain, with both source and output errors small.

If
\[
F_D\preceq_x G_E,
\]
then
\[
L_{F,D}(x)\subseteq L_{G,E}(x).
\]
Mutual local matching gives equality:
\[
F_D\preceq_xG_E\quad\text{and}\quad G_E\preceq_xF_D
\quad\Longrightarrow\quad
L_{F,D}(x)=L_{G,E}(x).
\]
This principle does not require D and E to be the same domain. On a common domain, a locally uniform output error that tends to zero is a particularly useful sufficient condition.

### 7.2 Quantitative stability

If Y is compact and
\[
d_Y(F(a),G(a))\le\varepsilon
\]
for all admissible a sufficiently close to x, then the two profiles are mutually within \(\varepsilon\) and
\[
d_H(L_F(x),L_G(x))\le\varepsilon
\]
when the usual nonempty compact-set Hausdorff metric applies.

If the local error tends to zero as the source approaches x, then
\[
L_F(x)=L_G(x).
\]
This is a profile-preserving replacement theorem: a complicated observation may be replaced by a simpler one if the complete synchronized projective error vanishes on the same admissible domain.

### 7.3 Relative homogeneous-pair error

For nonzero real pairs p and q, define the normalized squared determinant
\[
\chi^2(p,q)=\frac{\Delta(p,q)^2}{N(p)N(q)}.
\]
A useful raw-pair estimate is
\[
\chi^2(p,q)\le\frac{N(p-q)}{N(p)}.
\]
Thus a local relative error condition
\[
N(p(a)-q(a))\le\eta(a)^2N(p(a)),\qquad \eta(a)\to0,
\]
implies vanishing projective distance, provided the pairs are nonzero on the common domain.

For a bound \(0\le\eta<1\), this relative estimate also preserves the zero-pair locus: p=0 if and only if q=0. A bound restricted only to the original regular domain does not establish that a potentially larger replacement domain has the same guards.

### 7.4 Signed cancellation is a boundary

Approximation arguments that work for positive sums may fail for signed expressions because cancellation can raise the leading order. For example, take
\[
p=(y-x,x^2),\qquad q=(0,x^2)
\]
along \(x=t,\ y=t+t^2\). Then p=(t²,t²), q=(0,t²), and their projective distance is constant rather than tending to zero. Dropping the signed \(y-x\) term would therefore change the profile.

The relative-error certificate is a sufficient theorem, not a universal license to simplify arbitrary expressions.

## 8. Semialgebraic constraints and exact residual encodings

When the source is semialgebraic and the observed outputs are homogeneous polynomial pairs, profile membership can be expressed by quantified polynomial inequalities.

For a source point a, base point x, and target representatives \(q_j\ne0\), use
\[
\|a-x\|_2^2<r^2
\]
and, for each selected output pair \(p_j(a)\),
\[
\Delta(p_j(a),q_j)^2
<
r^2N(p_j(a))N(q_j).
\]
The common witness a must satisfy all source constraints and all selected outputs simultaneously.

### 8.1 Encoding Boolean sign conditions as polynomial equalities

For a real quantity h, introduce a real auxiliary variable s. The following equations encode the indicated conditions:
\[
\begin{array}{c|c}
\text{Condition}&\text{Residual equal to zero}\\\hline
h=0&h\\
h\ne0&hs-1\\
h\ge0&h-s^2\\
h>0&hs^2-1
\end{array}
\]
Two residuals A and B can be combined:
- conjunction: \(A^2+B^2=0\);
- disjunction: \(AB=0\).

Negations can be pushed to atomic conditions using De Morgan's laws. This gives an exact existential residual representation for finite Boolean combinations of real polynomial constraints.

The construction can increase polynomial degree and introduce auxiliary variables. It is an exact representation method, not a claim that every such problem is computationally cheap.

### 8.2 Quantifier elimination boundary

Tarski–Seidenberg and real quantifier elimination provide the classical basis for deciding finite first-order polynomial conditions over real closed fields. Effective algorithms require coefficients represented in an effective exact way, such as rational or real algebraic coefficients. Arbitrary real coefficients give a definability statement but not automatically an executable algorithm.

The historical HPG research does not claim a universal solver for arbitrary trajectories, infinite sequences, or measures merely by writing a finite residual.

### 8.3 Real-algebraic curve selection and resolution

A central classical tool is the semialgebraic curve selection lemma. If S is a semialgebraic subset of a real Euclidean space and \(p\in\overline S\setminus S\), then there is a continuous semialgebraic arc
\[
\gamma:(0,\varepsilon)\to S,\qquad \gamma(t)\to p.
\]
For profile membership, apply this to the **joint graph** of the source constraints and all selected outputs. This yields one admissible arc and therefore respects synchronization. It does not give a universal degree bound, a polynomial parameterization of bounded complexity, or a finite formula for arbitrary non-semialgebraic trajectories.

Resolution of singularities can replace a singular algebraic or analytic source by a smoother space with a proper map to the original source. Under the relevant properness and domain hypotheses, limiting observations may be read from the image of an exceptional fiber under the lifted observation map. This is a proof and computation strategy, not a replacement for the canonical graph-closure definition. One must still check that the lifted domain, selected outputs, and exceptional divisors preserve the original admissibility conditions.


## 9. Asymptotics, valuations, and monomial profile geometry

### 9.1 Leading orders of homogeneous pairs

For a polynomial or analytic pair along a realizing arc, write
\[
P(t)=c_Pt^{v_P}+\text{higher order terms},\qquad
Q(t)=c_Qt^{v_Q}+\text{higher order terms}.
\]
After dividing both coordinates by the smaller finite order, the leading terms determine the projective limit. The coefficient attached to the smaller order survives; the larger-order coordinate tends to zero. If orders tie, the leading coefficients determine the finite projective ratio, unless cancellation raises the order and requires further terms.

For a finite family of outputs, the same source arc must realize all the orders and coefficients. Independent valuation choices may describe impossible joint tuples.

### 9.2 Positive monomial maps

Let \(M\in\mathbb R^{m\times n}\) and consider
\[
F_i(x)=\prod_{j=1}^n x_j^{M_{ij}}
\]
on the positive orthant, with all inputs tending to zero. Along a monomial arc
\[
x_j(t)=c_jt^{v_j},\qquad c_j>0,\quad v_j>0,
\]
one obtains
\[
F_i(x(t))=
\left(\prod_jc_j^{M_{ij}}\right)t^{(Mv)_i}.
\]

Partition target coordinates into \(I_f\) (finite positive), \(I_0\) (zero), and \(I_\infty\) (infinity). A target \(\ell\) is realizable precisely when
\[
\log\ell_{I_f}\in\operatorname{im}M_{I_f}
\]
and there is a strictly positive vector v satisfying
\[
M_{I_f}v=0,\qquad
M_{I_0}v>0,\qquad
M_{I_\infty}v<0.
\]
The inequalities are coordinatewise. The finite positive target coefficients are then selected by solving
\[
M_{I_f}\log c=\log\ell_{I_f}.
\]

For rational exponent matrices, strict feasibility can be reduced to finite linear feasibility. This classification concerns unrestricted positive monomial maps, not arbitrary constrained or signed polynomial systems.

### 9.3 Positive sums versus signed sums

On the full positive orthant, finite sums of monomials with strictly positive coefficients admit a useful reduction: after selecting dominant monomials and passing to a subsequence, limiting ratios can be reproduced by a single positive monomial arc.

The same reduction fails for arbitrary signed sums. The cancellation example in Section 7.4 exhibits a finite nonzero projective limit that no single monomial arc captures. Therefore positive-monomial completeness must not be extended to arbitrary signed polynomial systems without additional analysis.

### 9.4 Projective profile complexity

The historical research distinguishes:
- intrinsic profile complexity (dimension, components, topology);
- realization complexity (source dimension and polynomial degree);
- verification complexity (formula size, certificate size, and proof cost).

A profile may be topologically simple yet require a high-degree or constrained realization. A compact graph-closure fiber is canonical even when a resolution or a special parameterization would be difficult to compute.

## 10. Historical projective-profile examples and realizability

The v15.02 research dossier includes explicit multivariable examples illustrating synchronized profile analysis. These remain part of the mathematical research archive, but their full classifications are not registered as current v22 Lean declarations.

### 10.1 A two-variable two-arc profile (T02)

On
\[
X=\{(x,y):x,y\ge0,\ x^2+y^2>0\},
\]
consider
\[
F_1=[x^2y:x^4+y^2],\quad
F_2=[y:x],\quad
F_{3,\lambda}=[\lambda y:x^2].
\]
For x>0, define \(r=y/x^2\) and \(q=y/x=xr\). Then
\[
F_1=[r:1+r^2],\quad F_2=[q:1],\quad F_3=[\lambda r:1].
\]
For \(\lambda\ne0\), the compactified profile is a union of two compact arcs, joined at a shared endpoint:
\[
K_1=\{([r:1+r^2],[0:1],[\lambda r:1]):r\in[0,\infty]\},
\]
\[
K_2=\{([0:1],[q:1],[1:0]):q\in[0,\infty]\}.
\]
At \(\lambda=0\), the third output is zero on the common regular domain and the resulting profile is a continuous image of the same arc construction. Completeness follows by extracting subsequences in compactified r and q; explicit power-law witnesses realize the endpoints.

### 10.2 Three-variable monomial profile (T03)

On \((0,\infty)^3\), define
\[
F_{1,\lambda}=[x^2:\lambda yz],\quad
F_2=[y^2:xz],\quad
F_3=[z^2:xy].
\]
Set
\[
A=\frac{x^2}{yz},\quad B=\frac{y^2}{xz},\quad C=\frac{z^2}{xy}.
\]
Their exponent matrix is \(M=3I-J\), where J is the all-ones matrix, and
\[
ABC=1.
\]
The finite positive targets satisfy the product-one condition. Boundary points require at least one output tending to zero and at least one tending to infinity. A compactified cube coordinate change turns this into the algebraic surface
\[
abc=(1-a)(1-b)(1-c),\qquad (a,b,c)\in[0,1]^3.
\]
The resulting profile is two-dimensional under the stated parameter conditions. This is an analytical classification built on the monomial criterion, not a current v22 registered theorem.

### 10.3 Constrained two-scale profile (T09)

On positive x,y,z satisfying
\[
z^2=x^3+y^5,
\]
consider
\[
F_{1,\lambda}=[y^5:\lambda x^3-y^5],\quad
F_2=[z:y],\quad
F_3=[x^3:y^5].
\]
With \(s=y^5/x^3\) and \(t=z/y\),
\[
t^2=y^3(1+1/s),\quad
F_1=[s:\lambda-s],\quad F_2=[t:1],\quad F_3=[1:s].
\]
The compactified profile in (s,t) is
\[
S_9=([0,\infty]\times\{0\})
\cup(\{0\}\times[0,\infty]).
\]
This is a connected one-dimensional union of two arcs sharing an endpoint.

### 10.4 Four-output constrained profile (T10)

Add \(w>0\) satisfying
\[
w^3=xy^2+z^2
\]
and define
\[
F_{3,\mu}=[\mu w^3:xy^2-z^2],\qquad F_4=[x^3:y^5].
\]
Using
\[
s=y^5/x^3,\quad t=z/y,\quad r=z^2/(xy^2),
\]
one obtains
\[
t^2=xr,\quad
t^2=x^3/y^2+y^3,\quad
r=(x/y)^2+y^3/x,
\]
and
\[
F_{3,\mu}=[\mu(1+r):1-r].
\]
For \(\mu\ne0\), the compactified parameter profile consists of four pieces:
\[
\begin{aligned}
S_{10}={}&([0,\infty]\times\{0\}\times\{0\})\\
&\cup(\{0\}\times\{0\}\times[0,\infty])\\
&\cup(\{0\}\times[0,\infty]\times\{\infty\})\\
&\cup(\{\infty\}\times\{0\}\times[0,\infty]).
\end{aligned}
\]
The historical dossier gives explicit witnesses using \(y=u^6,\ x=au^p\), with z and w determined by the constraints. A representative witness table is:

| Target \((s,t,r)\) | p | a |
|---|---:|---:|
| \((s_0,0,0)\), finite positive s₀ | 10 | \(s_0^{-1/3}\) |
| \((0,0,0)\) | 8 | 1 |
| \((\infty,0,0)\) | 12 | 1 |
| \((0,0,r_0)\), finite positive r₀ | 6 | \(\sqrt{r_0}\) |
| \((0,0,\infty)\) | 5 | 1 |
| \((0,t_0,\infty)\), finite positive t₀ | 4 | \(t_0^{2/3}\) |
| \((0,\infty,\infty)\) | 3 | 1 |
| \((\infty,0,r_0)\), finite positive r₀ | 18 | \(1/r_0\) |
| \((\infty,0,\infty)\) | 19 | 1 |

For \(\mu=0\), the third output is bottom exactly on the excluded set r=1; the dense restriction argument allows the reduced profile to be computed on the positive source while retaining the original domain statement.

### 10.5 Full punctured-ball profile classification

A historical continuous classification states: for a continuous map from a full punctured ball in \(\mathbb R^n\), \(n\ge2\), into \(\mathbb{RP}^m\), the possible profiles at zero are precisely the nonempty compact connected subsets of the target. For a one-sided interval, the same compact-connected classification holds. For a two-sided punctured interval, the possible profiles are unions of two nonempty compact connected subsets.

This statement is about continuous maps, without semialgebraic, analytic, or polynomial-pair regularity. The corresponding exact semialgebraic or low-degree polynomial realization problem remains open in the historical research record.

---

# Part III — Identification and calibration

## 11. Finite experiments, Hamming distance, and robust target recovery

Let H be a set of possible worlds, T a target set, and \(t:H\to T\) the target map. A finite experiment has m probes and each world predicts an answer word
\[
w_h=(o(h,q_1),\ldots,o(h,q_m)).
\]
Let \(D_H\) be Hamming distance, the number of coordinates where two words differ.

A transcript is compatible with world h when it differs from \(w_h\) in at most \(e_h\) positions, where the error allowance may depend on the world.

### Theorem 11.1 — exact target-separation criterion

The target is uniquely determined by every transcript compatible with at least one world if and only if
\[
\boxed{
t(h)\ne t(k)\quad\Longrightarrow\quad
D_H(w_h,w_k)>e_h+e_k
}
\]
for all h,k.

**Proof.** If two different-target worlds were both consistent with a transcript, the Hamming triangle inequality would give their mutual distance at most \(e_h+e_k\). This contradicts the strict separation condition. Conversely, if a pair of different-target worlds has distance at most the sum of its error allowances, distribute the differing coordinates between the two candidate explanations. The resulting transcript is within each world's allowed substitutions, so target recovery fails. Thus the strict inequality is both necessary and sufficient.

The theorem separates targets, not necessarily hidden worlds. Two worlds with the same target may remain indistinguishable without harming target identification.

![Hamming separation and the finite-n anchor example](figures/finite-n-anchor-example.svg)

## 12. The all-finite-n calibration theorem

Let S be a finite subject set, I a finite query-slot set, X an input space, and
\[
q:S\times I\to X
\]
a fixed schedule. A response world w produces a response \(R(w,s,x)\).

For subject s and finite anchor set A define the design mass
\[
m_s(A)=\#\{i\in I:q(s,i)\in A\}.
\]
For a family \(A=(A_s)_{s\in S}\),
\[
M(A)=\sum_{s\in S}m_s(A_s),\qquad
N=|S||I|,
\]
and define effective information
\[
\boxed{I_{\rm eff}(q,A)=N-M(A).}
\]

### 12.1 The two structural assumptions

A family is **n-crossing** if different-target worlds agree at no more than n distinct input values for each subject on the queried support.

A family is **n-interpolating** if, for every family of anchor sets \(A_s\) with \(|A_s|\le n\), there exist two different-target worlds that agree on all the selected anchor inputs for each subject.

The two assumptions play different roles:
- n-crossing upper-bounds how many distinct input values can carry agreement;
- n-interpolation shows that the upper bound can be attained on any chosen anchor configuration.

### 12.2 Exact finite-n distance

For each subject choose an anchor set \(A_s\) with at most n elements that captures maximum design mass among all sets of at most n inputs. Then the registered theorem proves
\[
\boxed{
\min_{t(w_1)\ne t(w_2)}d_q(w_1,w_2)
=
N-\sum_{s\in S}m_s(A_s).
}
\]

The lower bound follows because distinct-target worlds can agree only at at most n distinct inputs per subject, and the chosen anchors capture at least as many scheduled observations as any such set. For the reverse bound, n-interpolation constructs different-target worlds agreeing on every scheduled slot whose input is in the anchor set.

This is a conditional theorem about a calibrated family. It is not a theorem that arbitrary response functions, neural networks, or physical systems automatically satisfy n-crossing and n-interpolation.

### 12.3 Robust decoding

If a received transcript lies within at most e substitutions of each of two candidate worlds, their mutual Hamming distance is at most 2e. Therefore
\[
\boxed{2e<I_{\rm eff}(q,A)}
\]
guarantees that two different targets cannot both explain that transcript within the error budget.

The threshold is sharp in the calibrated-family theorem because the exact minimum distance is attained.

### 12.4 Frequency form of the optimum

Define the input frequency for subject s:
\[
f_s(x)=\#\{i\in I:q(s,i)=x\}.
\]
Then \(m_s(A)=\sum_{x\in A}f_s(x)\). The best anchor set of size at most n consists of n highest-frequency input values (or all inputs if the support has fewer than n elements). Therefore
\[
\boxed{
I_{\rm eff}
=
|S||I|-\sum_{s\in S}
\left(\text{sum of the n largest frequencies for subject s}\right).
}
\]
The deterministic ordered top-n implementation is discussed in Section 13.

## 13. Polynomial realization and ordered top-n optimization

### 13.1 Polynomial family realizing all finite n

For a finite set of real anchors A with \(|A|\le n\), define
\[
\boxed{
P_A(x)=\left(\prod_{a\in A}(x-a)\right)x^{n-|A|}.
}
\]
It is monic, has degree n, and vanishes at every element of A.

The v22 polynomial response family gives the coefficient of degree n the shared Boolean target value, 0 or 1, while each subject has a polynomial response of degree at most n. Distinct targets yield a nonzero difference polynomial of degree n, which has at most n distinct roots. The anchor polynomial paired with zero gives agreement at every selected anchor. Thus the formalized family satisfies n-crossing and n-interpolation for each finite n.

This provides a concrete all-n example of the abstract calibration structure.

### 13.2 Deterministic ordered top-n selector

The source module HPGOrderedTopN supplies a computable greedy selector over a caller-supplied ordered list \(L_s\) of support values. At each step it chooses a maximum-frequency value, removes all its occurrences, and continues until n values have been selected or the list is exhausted. Ties are broken by the first value in the supplied order.

The exactness theorem requires
\[
\operatorname{toFinset}(L_s)
=
\{q(s,i):i\in I\}.
\]
Under that exact-support premise, the selector has size at most n and maximizes captured schedule mass among subsets of at most n queried inputs.

The selector is an opt-in executable alternative. The original noncomputable powerset-based optimizer remains the default. The recorded speed ratios come from synthetic Lean-interpreter workloads and should not be reported as native-code or production performance.

## 14. Adaptive questions and exact experiment design

The public HPG v21 theorem catalogue also contains a finite adaptive decision recurrence.

Let H be a finite set of possible worlds, Q a finite exhaustive question menu, A a finite exhaustive reply alphabet, and V the current finite state of candidate worlds and their remaining substitution allowances. For question q and reply a, the updated state \(V_{q,a}\) removes worlds that would exceed their error allowance and decrements the allowance for worlds whose prediction differs from a.

Let \(W(V,B)\) mean that a strategy using total question cost at most B can guarantee the target. The exact recurrence is
\[
\boxed{
W(V,B)
\iff
\operatorname{Agree}(V)
\ \lor\
\exists q\in Q\left[
c(q)\le B\ \land\
\forall a\in A,\ W(V_{q,a},B-c(q))
\right].
}
\]
The recurrence is exact by induction on B, provided question costs are positive integers and the menus are finite and exhaustive. It is a complete decision specification, not a claim that dynamic programming on large state spaces is inexpensive.

## 15. Shared power laws, incomplete schedules, and new-subject calibration

### 15.1 Shared power-law identification

Suppose observations obey
\[
y=c_sx^d,
\]
where d is a shared nonnegative integer exponent and each subject s has its own positive integer coefficient \(c_s\). Inputs x are positive integers. A finite schedule contains N readings.

Let \(n_{s,x}\) count the number of readings of input x for subject s, and define
\[
I(Q)=N-\sum_{s\in S}\max_x n_{s,x}.
\]

**Sharp fixed-schedule theorem.**
\[
\boxed{I(Q)>2e}
\]
is necessary and sufficient to identify d under every admissible choice of coefficients and every transcript with at most e arbitrary substitutions.

If \(d\ne d'\), then for each subject the equations \(c_sx^d=c'_sx^{d'}\) can hold at at most one positive input. This bounds agreements by the largest repeated-input block. Necessity is witnessed by comparing the exponent-zero law with coefficient equal to each subject's anchor input against the exponent-one law with coefficient one.

### 15.2 Exact reserve for an incomplete schedule

For a nonempty initial schedule Q with effective separation I(Q), and error allowance e, the exact worst-case number of additional questions reserved before replies is
\[
\boxed{
R(Q,e)=\max\{0,\ 2e+1-I(Q)\}.
}
\]
The upper bound is attained by asking a subject already represented in Q at fresh positive inputs, each of which increases effective separation by one. The lower bound uses a shared reply path for exponent-zero and exponent-one hypotheses. The empty initial schedule is a separate case: its exact reserve is \(2e+2\), because a subject and two distinct inputs must first be established.

### 15.3 Exact cost for calibrating a new subject

Suppose the exponent d is known and a subject has N previous readings \((x_i,y_i)\), with remaining error allowance E. For each candidate coefficient c, define support
\[
s(c)=\#\{i:y_i=cx_i^d\}.
\]
Let a be the largest support, and b the largest support among distinct rival coefficients, including zero support for unseen coefficients. Define
\[
r=E+a-N,\qquad \rho=r-a+b.
\]

If r<0, no coefficient is consistent. If r≥0 and ρ<0, the leading coefficient is already unique. If ρ≥0, the exact minimum additional readings required is
\[
\boxed{C_{\rm new}=r+\rho+1=2r-a+b+1.}
\]
In particular, a completely unmeasured subject requires \(2E+1\) readings in the worst case. The argument uses the fact that once d is known, distinct positive coefficients predict different outputs at every positive input.

---

# Part IV — Weighted geometry, tensors, and algebraic structure

## 16. Weighted routing and half-tour inequalities

Let I be a finite leaf set and assign nonnegative weights \(w_i\). For i≠j define
\[
c_{ij}=w_iw_j,\qquad c_{ii}=0.
\]
Let \(d_i\) be a spoke price, \(e_{ij}\) a pair price, and \(\tau_{ij}\) a three-site demand price. Define
\[
S=\sum_iw_i\left(\sum_{j\ne i}w_j\right)d_i,
\]
\[
P=\frac12\sum_{i,j}c_{ij}e_{ij},
\qquad
T=\frac12\sum_{i,j}c_{ij}\tau_{ij}.
\]

The row-sum identity
\[
\sum_jc_{ij}=w_i\sum_{j\ne i}w_j
\]
rewrites both ordered spoke contributions as S.

If
\[
e_{ij}\le d_i+d_j
\]
for every pair and all weights are nonnegative, then multiplying by \(c_{ij}\), summing, and normalizing gives
\[
\boxed{P\le S.}
\]

If additionally
\[
2\tau_{ij}\le d_i+d_j+e_{ij},
\]
then the same aggregation gives
\[
\boxed{2T\le S+P.}
\]

These are finite routing/half-tour theorems in the registered source. The pointwise route and half-tour inequalities are explicit hypotheses.

## 17. Section 83: scalar reduction and the spectral-mass dependency

The scalar core is:
\[
2v\le a+D,\qquad D\le a,\qquad \alpha\le\frac12
\]
implies
\[
\boxed{v-(1-\alpha)a\le\alpha D.}
\]

Substituting the aggregate quantities \(v=T,\ a=S,\ D=P\) yields
\[
T-(1-\alpha)S\le\alpha P.
\]

If an additional spectral pair-mass cap is supplied,
\[
P\le C\,U,
\]
and \(0\le\alpha\), then
\[
T-(1-\alpha)S\le\alpha C\,U.
\]

The scalar reduction and finite summation are formalized. The mass cap itself is a separate mathematical input, and the HPG-to-Phi spectral correspondence remains an open application bridge. The four-site toy obstruction in the source demonstrates that local metric and half-tour constraints alone do not imply the proposed mass inequality.

For a distinguished heavy leaf of weight w and total weight W, the dossier records the conditional specialization
\[
4D\le4w(W-w)U
\quad\Longrightarrow\quad
D\le w(W-w)U.
\]
The mass hypothesis is required; the implication does not prove it.

### 17.1 Symmetric normalization

When pair and demand prices are symmetric,
\[
P=\sum_{i<j}w_iw_je_{ij},\qquad
T=\sum_{i<j}w_iw_j\tau_{ij}.
\]
The v22 source contains the identities converting half of an ordered double sum into the usual unordered pair sum. They settle normalization conventions, not the spectral premise.

## 18. Weighted cut profiles

Let I be finite, with rational weights \(w_i\), and let \(F\subseteq I\). Define
\[
W=\sum_iw_i,\qquad
A=\sum_{i\in F}w_i,\qquad
Q=\sum_{i\in F}w_i^2.
\]

The cross-pair demand is
\[
\operatorname{cross}(F)=
\sum_{i\in F}\sum_{j\notin F}w_iw_j
=A(W-A).
\]
The internal ordered-pair demand excluding the diagonal is
\[
\operatorname{internal}(F)
=\sum_{i,j\in F,\ i\ne j}w_iw_j
=A^2-Q.
\]
The private cut budget is
\[
\operatorname{private}_\alpha(F)
=(1-\alpha)(WA-Q).
\]
The pair-cut demand and cut deficit are defined from these quantities by the exact half-normalized sums. The resulting formal identity is
\[
\boxed{
\operatorname{deficit}_\alpha(F)
=
\alpha WA-\frac{A^2}{2}
+\left(\frac12-\alpha\right)Q.
}
\]

This is a finite rational algebraic identity in the registered v22 core. It does not automatically imply positivity, a tensor rank bound, or an asymptotic rate theorem; each such use needs a separate hypothesis and bridge.

![Weighted finite cut and the subset statistics](figures/weighted-cut-profile.svg)

## 19. Triangle contraction and positive-error rate work

### 19.1 Finite triangle contraction

Let A, B, C be finite and let
\[
x:A\times B\to\mathbb R,\quad
y:B\times C\to\mathbb R,\quad
z:A\times C\to\mathbb R.
\]
Define
\[
T=
\sum_{a\in A,c\in C}
\left(\sum_{b\in B}x(a,b)y(b,c)\right)z(a,c).
\]
Define energies
\[
E_{AB}=\sum_{a,b}x(a,b)^2,\quad
E_{BC}=\sum_{b,c}y(b,c)^2,\quad
E_{AC}=\sum_{a,c}z(a,c)^2.
\]
The registered finite-array theorem is
\[
\boxed{T^2\le E_{AB}E_{BC}E_{AC}.}
\]

The proof applies Cauchy–Schwarz first over the shared B index and then over the A×C index. It does not require orthogonality of individual branch spaces.

If every coefficient lies in [0,1], then each squared energy is bounded by the corresponding mass. If all three total masses are at most M, one obtains
\[
0\le T,\qquad T^2\le M^3.
\]
For d>0 and \(T^2\le(md)^3\), the normalized statement is
\[
\left(\frac{T}{d^3}\right)^2\le\left(\frac md\right)^3.
\]

These are exact finite-array inequalities; they do not by themselves establish the required spectral object or solve the open equal-three-leaf rate problem.

### 19.2 Balanced finite-n weight profile

For n≥2, define
\[
w_i=1+\mathbf1_{\{i=0\}}(n\bmod2),\qquad
W=n+(n\bmod2).
\]
For even n, all leaves have weight one and W=n. For odd n, one leaf has weight two and the others weight one, so W=n+1.

The source proves that every weight is positive, no individual weight exceeds half the total, and a subset F exists with
\[
2\sum_{i\in F}w_i=W.
\]
For the balanced cut value
\[
\operatorname{cut}(W,A)=\frac{A(W-A)}2,
\]
the equality \(2A=W\) yields
\[
\operatorname{cut}(W,W/2)=\frac{W^2}{8}.
\]

### 19.3 Conditional rate equality

The Lean structure RateCertificate explicitly assumes
\[
\frac{W^2}{8}\le r_+,\qquad
r_+\le r_{\rm exact},\qquad
r_{\rm exact}\le\frac{W^2}{8}.
\]
Under these three hypotheses it deduces
\[
r_+=r_{\rm exact}=\frac{W^2}{8}.
\]
The all-n formula is therefore conditional:
\[
r_{\rm exact}=
\begin{cases}
n^2/8,&n\text{ even},\\
(n+1)^2/8,&n\text{ odd}.
\end{cases}
\]
The inequalities in the certificate are assumptions, not hidden axioms and not proved by TrianglePositiveError.lean. In particular, the equal-weight three-leaf positive-error rate remains OPEN, with current interval [1,9/8].

## 20. Tensor kernels, relation spaces, and multi-term syzygies

Let K be an arbitrary field and let M, N, Q be K-vector spaces. No finite-dimensionality is imposed on these spaces in the general tensor-kernel results.

### 20.1 Tree tensor networks, cuts, and rank notions

A finite tree tensor network consists of a finite tree \(T=(V,E)\), a local tensor at each vertex, physical indices at the external legs, and an index of dimension \(d_e\) on each internal edge e. The contracted tensor has entries of the form
\[
\mathcal T(i_1,\ldots,i_m)
=
\sum_{(j_e)_{e\in E}}
\prod_{v\in V}
A^{(v)}_{\text{physical indices at }v,\ \text{incident edge indices}}.
\]
For a vertex subset F, let \(\partial F\) denote the edges crossing between F and its complement. A standard flattening argument factors the matrix obtained by splitting physical indices across the cut through the crossing bond-index space. Consequently,
\[
\operatorname{rank}(\mathcal T_F)
\le \prod_{e\in\partial F}d_e.
\]
This is an exact cut-rank upper bound for a representation with those bond dimensions. A lower bound on the target flattening rank can therefore force a lower bound on the representation's cut capacity or term count.

The rate questions that appear in HPG must be kept distinct:

- **Exact rank:** the minimum number of terms in an exact representation.
- **Asymptotic rank:** the exponential growth rate of exact rank under tensor powers, commonly expressed through a limit of \(R(\mathcal T^{\otimes n})^{1/n}\) when the usual submultiplicativity hypotheses apply.
- **Stable or border-type rank:** a representation notion allowing exact limiting approximation, with its own topology and closure convention.
- **Positive-error rate:** a rate at a fixed nonzero approximation tolerance, for a specified norm and order of limits.
- **Finite cut lower bound:** a rank or capacity inequality for a particular finite flattening.

No implication between these quantities should be used without an explicit theorem and its hypotheses. Exact rank bounds do not automatically give fixed-error Frobenius bounds; asymptotic rank does not automatically determine a stable or positive-error rate.

### 20.2 Repeated-identity Frobenius estimate used in the cut research

A useful generic matrix estimate is the following. Suppose a matrix M satisfies
\[
MM^*=L I_R,\qquad L>0,
\]
and Z has rank at most k. Let Q be the orthogonal projector onto the column space of Z. Then
\[
\|M-Z\|_F^2
\ge \|(I-Q)M\|_F^2
=\operatorname{tr}((I-Q)MM^*)
=L(R-\operatorname{tr}Q)
\ge L(R-k).
\]
This is a clean residual lower bound for the repeated-identity Gram structure. It is useful only after a concrete target flattening is shown to have that Gram form and the approximant's rank is bounded by the relevant HPG branch capacities.

The Section 70 HPG application remains partial precisely because the coefficientwise row/column map, selected-block extraction, branch-private-wire rank cap, and original-Theta/quotient bridge must be established in the actual HPG tensor coordinates. The generic matrix inequality is not a substitute for those maps.


### 20.3 Tensoring preserves injectivity

If \(f:M\to N\) is injective, then tensoring with Q preserves injectivity:
\[
f\otimes\operatorname{id}_Q
\]
is injective. The v22 source proves this using basis coordinates. The result is then used to establish exact kernel identities for arbitrary linear maps.

### 20.4 Kernel of a tensorized linear map

For an arbitrary linear map \(f:M\to N\), let \(\iota_f:\ker f\hookrightarrow M\) be the inclusion. Then
\[
\boxed{
\ker(f\otimes\operatorname{id}_Q)
=
\operatorname{im}(\iota_f\otimes\operatorname{id}_Q).
}
\]
There is a left-tensor analogue. The proof factors f through its range and uses right exactness together with injectivity of the range inclusion after tensoring.

### 20.5 Simultaneous coordinate constraints

For a family of coordinate maps \(f_i:M\to W_i\) and \(g_i:Q\to X_i\), define
\[
C(x)=((f_i\otimes g_i)(x))_i.
\]
The common kernel is the intersection of coordinate kernels:
\[
\ker C=\bigcap_i\ker(f_i\otimes g_i).
\]
Under the exact surjectivity hypotheses in the source, the individual coordinate kernel is a sum of the two factor-kernel tensor images. Thus one obtains the corresponding intersection-of-sums formula. The surjectivity assumptions and range submodules are part of the exact Lean declaration.

### 20.6 Finite relation space of a family of subspaces

Let \(\iota\) be finite and let \(U_i\le A\). Define the sum map
\[
\Sigma_U:\prod_{i\in\iota}U_i\longrightarrow A,\qquad
\Sigma_U((u_i)_i)=\sum_i u_i.
\]
Its complete relation space is
\[
\boxed{
\mathcal R(U)=\ker\Sigma_U
=\{(u_i)_i:\sum_i u_i=0\}.
}
\]
For any vector space B, tensor exactness yields
\[
\ker(\Sigma_U\otimes\operatorname{id}_B)
=
\operatorname{im}(\iota_{\mathcal R}\otimes\operatorname{id}_B),
\]
where \(\iota_{\mathcal R}\) includes the relation space into the finite product.

The finite term-coordinate tensor embedding is injective. The kernel of the tensor-sum map is the preimage of the tensorized relation space under this embedding.

### 20.7 Full family of quotient-coordinate constraints

Let \(V_i\le B\), let \(p_i:\mathcal R(U)\to U_i\) be the ith coordinate map of a relation, and let \(\pi_i:B\to B/V_i\) be the quotient map. The common quotient-constraint kernel has the form
\[
\boxed{
\ker\!\left(r\mapsto((p_i\otimes\pi_i)(r))_i\right)
=
\bigcap_i
\left[
\operatorname{im}(\operatorname{id}_{\mathcal R(U)}\otimes\iota_{V_i})
+
\operatorname{im}(\iota_{\ker p_i}\otimes\operatorname{id}_B)
\right].
}
\]
Here \(\iota_{V_i}:V_i\hookrightarrow B\) and \(\iota_{\ker p_i}:\ker p_i\hookrightarrow\mathcal R(U)\) are the canonical inclusions. The formal declaration spells out exact ranges and coercions. This is a multi-term description: all coordinate constraints are enforced simultaneously, and their common kernel is an intersection of sums of factor-kernel images.

![Multi-term relation-space tensor kernel diagram](figures/tensor-relation-space.svg)

This is one of the most structurally general results in the v22 registered source. The theorem itself is an abstract linear-algebra statement. An application to a specific HPG tensor network must still identify the actual vector spaces, subspaces, coordinate maps, and quotient maps and prove that they meet the declared hypotheses.

## 21. Finite caps, algebraicity, and symmetry

### 21.1 Heterogeneous cap truncation

Let \(c_1,\ldots,c_k\) be nonnegative integer caps and B a total dimension budget. A greedy truncation constructs \(c'_1,\ldots,c'_k\) preserving order and length such that
\[
0\le c'_i\le c_i,\qquad
\sum_i c'_i=\min\left(B,\sum_i c_i\right).
\]
With \(B=AD\), the total is bounded by the ambient product dimension AD and by the supplied total capacity.

This module formalizes the finite arithmetic truncation. It does not formalize the full matching tensor-subspace construction or the Vandermonde argument mentioned in the historical source comment.

### 21.2 Algebraic witnesses for rational polynomial systems

Let
\[
f_1,\ldots,f_m\in\mathbb Q[x_1,\ldots,x_n]
\]
and suppose \(x\in\mathbb C^n\) satisfies
\[
f_j(x)=0\qquad(1\le j\le m).
\]
The v22 algebraicity theorem proves there is a common zero with coordinates in the algebraic closure of Q inside C:
\[
y\in\overline{\mathbb Q}^{\,n},\qquad f_j(y)=0.
\]
The proof uses the weak Nullstellensatz. This is a theorem about finite rational polynomial systems, not arbitrary analytic equations.

### 21.3 Uniqueness implies invariance

Suppose an automorphism action fixes the target and preserves admissible decompositions. If a target decomposition is unique up to permutation, applying the automorphism produces another admissible decomposition of the same target. By uniqueness, it must be a permutation of the original list:
\[
\operatorname{map}_\sigma(\mathcal D)\sim\mathcal D.
\]
The formal v22 statement is abstract; it does not itself construct the number field or a concrete HPG tensor contraction.

### 21.4 Orbit-compressed averaging

Let a finite group G act linearly over Q on a rational vector space V. Suppose
\[
\sum_{i=1}^n t_i=v,\qquad
g\cdot v=v\quad(g\in G).
\]
Let \(\mathcal O\) be the set of **distinct whole ordered decompositions** obtained by acting on \((t_i)_i\). Let \(m=|\mathcal O|\). Average each orbit decomposition with coefficient \(1/m\). Then
\[
\boxed{
\sum_{D\in\mathcal O}\sum_{i=1}^n\frac1m D_i=v.
}
\]
The construction has \(mn\) terms and \(m\le|G|\). Distinct orbit elements are used once each; counting all group elements with multiplicity would obscure the compression.

Cap labels are preserved and the averaged terms are equivariant. The concrete Galois/tree application still needs a finite Galois extension, coefficientwise action on local arrays, equivariance of the contraction, and closure of cap classes under nonzero rational scaling. The abstract orbit theorem does not by itself settle a same-n fixed point for the concrete HPG fibre.

![Finite group action and distinct-orbit averaging](figures/orbit-compression.svg)

---

# Part V — Research frontier

## 22. Rank transpositions and the Graceful Tree Conjecture

A graceful labeling of a finite tree T with n vertices is a bijection
\[
f:V(T)\to\{0,1,\ldots,n-1\}
\]
such that the edge differences
\[
D_f(\{u,v\})=|f(u)-f(v)|
\]
are exactly \(1,\ldots,n-1\), each appearing once.

The GTC asks whether every finite tree has a graceful labeling.

The eight v22 Scratch modules study rank transpositions: exchange two numerical vertex labels while leaving all other labels fixed. Only edges incident to the two affected vertices can change their differences; nonincident edge differences remain unchanged. The source tracks the full edge-difference **multiset**, not just its set of distinct values, because multiplicities encode duplicated differences and missing ranks.

### 22.1 Infinite parameterized repair family

One module constructs an infinite family of graceful trees by inserting new leaves into a six-vertex core. The resulting rank-insertion labeling has one duplicate edge difference and one missing difference. Two specified rank transpositions repair that family for every parameter value.

This is an infinite family with a two-swap repair. It is not a universal two-swap theorem.

### 22.2 Six-vertex path obstruction

For the path
\[
0-1-2-3-4-5,
\]
consider the vertex labeling
\[
[0,4,3,1,2,5].
\]
In the source's edge order, the edge differences are
\[
[4,1,2,1,3].
\]
Difference 1 is duplicated and difference 5 is missing. The Scratch modules verify that no one transposition and no sequence of two numerical rank transpositions repairs this particular starting labeling. A three-swap repair is provided:
\[
(0\ 2),\quad(0\ 5),\quad(0\ 1),
\]
leading to
\[
[2,4,3,0,5,1].
\]
The distinct-difference count follows
\[
4\longrightarrow3\longrightarrow4\longrightarrow5.
\]

### 22.3 Eight-vertex path obstruction to plateau repair

A second path is given by the edge order
\[
(1,0),(1,2),(0,5),(2,3),(3,4),(5,6),(6,7)
\]
and near-graceful labeling
\[
[3,6,5,0,2,7,1,4].
\]
Its differences are
\[
[3,1,4,5,2,6,3].
\]
It has six distinct differences, with 3 duplicated and 7 missing.

Every nontrivial first rank transposition reduces the distinct-difference count to at most five. Thus no repair sequence can require every intermediate step to preserve the current six distinct differences. A two-swap repair exists, but its profile is
\[
6\longrightarrow5\longrightarrow7.
\]
Temporary deterioration can be necessary.

![Graceful path rank-transposition examples](figures/gtc-rank-transpositions.svg)

### 22.4 Exact local multiset accounting

The Scratch suite formalizes:
- unchanged differences on nonincident edges;
- the affected edge set for a transposition;
- exact decomposition of the new edge-difference multiset into changed and unchanged contributions;
- multiplicity balance;
- local obligations for a successful one-swap repair;
- finite permutation reachability through transpositions.

The unrestricted fact that every finite permutation is a product of transpositions means any two labelings are connected by some finite sequence of swaps. It does **not** imply that a graceful target exists. The equivalence “finite-swap repair iff a graceful target exists” simply restates reachability once a target is assumed.

**Status:** the GTC remains unresolved in this research record. No general repair theorem for arbitrary trees has been proved, and no nongraceful tree has been found. The eight modules are research-only and are not registered core sources.

## 23. Older analytical research: calculus, dynamics, arithmetic, and measures

The earlier HPG/PWG dossiers explored research directions beyond the current v22 registered Lean package. This section keeps those topics visible while marking their status honestly.

### 23.1 Projective linear maps, rank, and singular centers

A linear map \(A:\mathbb R^{m+1}\to\mathbb R^{k+1}\) induces a projective action wherever \(Av\ne0\). The projective action is continuous away from \(\mathbb P(\ker A)\). If a profile avoids the projective center, composition transports it to the image of the profile. If it meets the center, the incoming profile alone can fail to determine the outgoing limit: finer directional or valuation information is needed.

Matrix rank cannot jump upward in a limit, because the set of matrices of rank at most r is closed, being defined by vanishing of all \((r+1)\times(r+1)\) minors. On a fixed-rank stratum, the tangent condition at A is
\[
H(\ker A)\subseteq\operatorname{im}A.
\]
This historical projective-linear research is not a separate registered v22 module.

### 23.2 Relative differentiability along admissible domains

In local source and target charts, relative differentiability with derivative A is expressed by
\[
f(h)=f(0)+Ah+o(\|h\|)
\]
along the actual admissible domain. Define
\[
u(h)=\frac{h}{\|h\|},\qquad
q(h)=\frac{f(h)-f(0)}{\|h\|}.
\]
If the normalized differences q(h) are locally bounded, then relative differentiability is equivalent to the joint cluster set of \((u(h),q(h))\) being contained in the graph of A. If feasible limiting directions span the source space, this derivative is unique. Without the local boundedness hypothesis, the profile may be empty and the criterion can be vacuous.

### 23.3 Differential remainders and trajectories

The historical research discusses normalized higher-order remainders, exceptional directions, set-valued continuation, and synchronized trajectory observations. The common principle remains that all selected outputs must be carried along one admissible trajectory or one common witness. A cluster set of independent scalar coordinates does not establish an attainable joint trajectory.

These directions are not all integrated into the current v22 Lean project. They require their own existence, uniqueness, regularity, and domain hypotheses.

### 23.4 Littlewood's conjecture and projective sequence normalization

For real \(\alpha,\beta\), define
\[
h_n=\|n\alpha\|_{\mathbb Z}\|n\beta\|_{\mathbb Z}.
\]
A positive scale can be retained projectively:
\[
[h_n:1]=[n h_n:1/n].
\]
The Littlewood conjecture asks whether
\[
\liminf_{n\to\infty}n\|n\alpha\|_{\mathbb Z}\|n\beta\|_{\mathbb Z}=0.
\]
In the projective sequence picture, this corresponds to zero being a cluster value of \([n h_n:1]\) along unbounded n. Ordinary torus recurrence without the required rate does not prove this. The conjecture remains open.

Historical prime-denominator covariance and counting arguments in the earlier archive are provisional where they depend on correlation estimates that were not independently re-established. They are not promoted here to theorem status.

### 23.5 Furstenberg \(\times2,\times3\) measure rigidity

Let \(T_m(x)=mx\bmod1\) on the circle, and for a Borel probability measure \(\mu\) define
\[
\widehat\mu(k)=\int_{\mathbb T}e^{-2\pi ikx}\,d\mu(x).
\]
Invariance under \(T_m\) implies \(\widehat\mu(k)=\widehat\mu(mk)\). If a \(T_2\)-invariant probability measure is Rajchman, meaning \(\widehat\mu(k)\to0\) as \(|k|\to\infty\), then each nonzero Fourier coefficient vanishes by iteration; Fourier uniqueness identifies it with Haar measure.

Finite jointly invariant supports under \(T_2,T_3\) are permuted by the maps and, under joint ergodicity, form a single joint orbit with equal atomic weights. Uniform measures on appropriate finite orbits supply examples of the atomic case.

The broader Furstenberg measure-rigidity conjecture predicts Haar or finite-orbit behavior under joint invariance and ergodicity. The historical analysis records consequences of known topological and positive-entropy rigidity theorems, but it does not solve the remaining measure-theoretic classification. In particular, topological density and finite Fourier computations do not settle the conjecture.

### 23.6 Germs and discrete-to-continuous arithmetic

For a nonzero Puiseux or meromorphic germ
\[
f(t)=ct^v+o(t^v),\qquad c\ne0,
\]
multiplication adds orders and multiplies leading coefficients; inversion negates order and inverts the coefficient. Addition is more subtle: if orders differ, the smaller order dominates; if they agree, leading coefficients may cancel, requiring higher terms. Thus first-order order/leading-coefficient tags are not a congruence for addition.

A historical obstruction also rules out an injective unital ring embedding of all tail sequences modulo eventual equality into continuous real-valued germs on a connected punctured interval: an alternating 0,1 sequence gives a nontrivial idempotent, while a continuous idempotent satisfies \(e^2=e\) and is eventually zero or one. This is an obstruction to a universal arithmetic-preserving interpolation, not a prohibition on restricted sequence classes or richer germ categories.

### 23.7 AI, agents, attention, and readout applications

The historical HPG master also explored applications to finite model readouts and agent-style information gathering. The recurring mathematical questions include:

- how many distinct inputs or demonstrations are needed to identify a shared response law;
- how much query or attention capacity is lost to repeated anchors;
- when an adaptive question can reduce the remaining hypothesis set;
- how branch or head capacities constrain a finite representation;
- when a partial readout can certify a winner without evaluating every candidate;
- how evidence, substitutions, and calibration budgets affect a final decision.

These are natural application directions for the finite-n, top-n, Hamming-separation, and capacity results. They are not, by themselves, proofs of improved language-model quality, reasoning ability, training speed, benchmark performance, or a new neural-network architecture. A practical application must identify the response family, show that its crossing/interpolation or capacity assumptions hold, and validate the actual implementation against the mathematical model. Synthetic pilot measurements and historical agent experiments remain empirical evidence with finite scope.


---

# Part VI — Frontier, proof scope, and reproducibility

## 24. Current research frontier and open problems

The following boundaries are part of the current public mathematical record. They do not prevent publication of the proved pieces; they prevent the proved pieces from being stated as stronger, unproved conclusions.

| Research question | Current status | What is still needed |
|---|---|---|
| HPG-to-Phi spectral correspondence | **OPEN** | Construct the concrete HPG spectral object and verify the required Phi structure, operations, quotient behavior, normalization, and boundary conditions. |
| Equal three-leaf positive-error rate | **OPEN** | Close the interval [1,9/8]; neither endpoint is established as the exact rate. |
| Section 70 positive-error tensor cut | **PARTIAL** | Complete HPG alphabet instantiation, cut-label sum identification with H(F), fixed-epsilon asymptotic passage, branch-private-wire factorization/rank cap, and original-Theta/quotient bridge. |
| Concrete same-n Galois fixed point | **OPEN** | Apply abstract uniqueness/orbit criteria to the actual HPG fibre, or produce a valid counterexample. |
| Unbounded correction / residue equality | **OPEN** | Prove or refute the universal equality under the intended unbounded-correction model. |
| General heterogeneous two-sided finite-tree caps | **OPEN** | Establish exact cap semantics, degeneracies, and matching tensor-subspace constructions beyond the special arithmetic truncation. |
| Full response-family characterization | **OPEN** | Determine necessary and sufficient conditions beyond the single-crossing and polynomial family examples. |
| Efficient integrated top-n selector | **PARTIAL** | The ordered-support selector is formalized as opt-in with exact support enumeration. Native-code and representative workload performance, plus any default API change, require separate evidence. |
| Full profile realizability under semialgebraic/low-degree constraints | **OPEN / RESEARCH** | Characterize attainable compact fibers and minimal realization complexity for general constrained sources. |
| Real-accessible tropical/valuation enumeration | **OPEN / RESEARCH** | Prove completeness of real arcs under the relevant sign and equality constraints; complex valuations alone do not establish real accessibility. |
| Signed polynomial-sum profile classification | **OPEN / RESEARCH** | Control cancellation and higher-order terms; positive-sum reductions do not generalize automatically. |
| Littlewood and Furstenberg conjectures | **OPEN** | The HPG formulations are structural viewpoints, not solutions. |
| Graceful Tree Conjecture | **OPEN** | Find a general constructive or structural theorem for arbitrary trees, or a nongraceful tree. The Scratch work only obstructs particular repair heuristics. |

### 24.1 Research dependencies and external mathematics

Some HPG research compares the v22 results to external spectral and tensor literature, including Zhou's CP/COP and spectral work, weighted graph tensor results, shared-label price bounds, and Frobenius cut-stability methods. These references inform research design and theorem comparison. They do not automatically become HPG theorems.

The correct procedure is:
1. state the external theorem with its exact hypotheses and source version;
2. identify the HPG object and its exact map into the external framework;
3. verify every normalization, quotient, positivity, rank, and boundary condition;
4. prove the HPG-specific consequence;
5. keep the external theorem and the HPG application distinct in the theorem catalogue.

## 25. Formal package, verification, and provenance

### 25.1 Current public v22 package

The latest public v22 Lean source package contains:
- 18 registered core source roots in `lean/src/`;
- 8 independent import-check fixtures in `lean/tests/`;
- 8 GTC rank-transposition modules in `lean/Scratch/`, outside the registered core;
- Lean 4.22.0 and Mathlib 4.22.0 pins;
- Lake package configuration and manifest;
- 12 retained upstream dependency root/nested license or permission texts.

The public declaration index lists 220 named declarations across the 18 registered roots. These include definitions, structures, supporting lemmas, and theorems; the number is not the count of 220 mathematically independent discoveries.

### 25.2 Reproduction commands

From the repository root:
~~~sh
cd v22/lean
lake build HPGV22Core HPGV22Tests
bash scripts/strict-replay.sh
~~~

The registered build checks the formal declarations in the package under the pinned toolchain and dependencies. The strict replay recompiles the registered source/import roots with warnings treated as errors and scans for explicit proof escape markers. The GTC Scratch modules are built separately and do not enter HPGV22Core or HPGV22Tests.

A historical R20 clean-room reproduction record reports a successful Lake build of HPGV22Core and HPGV22Tests, 18/18 strict core source compilations, 8/8 strict import-check compilations, and separate strict compilation of the eight Scratch sources. The public repository's GitHub Actions workflow also runs the Lean projects; readers should inspect the workflow result for the exact commit they are auditing. A successful run on one commit is not evidence of a later commit's run.

### 25.3 Axiom boundary

The project is **not globally axiom-free**. Some declarations use standard Lean axioms, including:
- `propext`;
- `Quot.sound`;
- `Classical.choice`.

A scan for explicit `axiom`, `sorry`, `admit`, or `sorryAx` source markers is useful, but it is not a complete characterization of declaration-level axiom dependencies. The exact `#print axioms` result belongs to the declaration being discussed.

### 25.4 What a Lean proof establishes

Lean verifies that a proposition follows from its encoded definitions, assumptions, and dependencies. It does not establish automatically:
- that a real application satisfies the model assumptions;
- that a particular data pipeline faithfully encodes the real problem;
- that a separate implementation matches the formal specification;
- that an abstract tensor identity has been instantiated by a concrete HPG tensor network;
- that a conditional rate certificate has been established;
- that a statement is novel or has been independently peer reviewed.

These are separate mathematical, computational, literature, and review questions.

### 25.5 Human/AI provenance and licensing

The project owner states that original HPG ideas and research direction are the owner's contributions and that supervised AI agents assisted in mathematical implementations, structures, formalization, and release preparation. Agent-1, Agent-2, and Agent-3 are workstream labels, not additional human authors.

The HPG MIT notice is scoped to original HPG-owned human-authored expression to the extent the owner holds the relevant rights. It does not claim copyright over wholly AI-generated expression and does not relicense third-party papers, source code, dependencies, datasets, or other embedded materials. The 12 retained upstream dependency notices remain separate. Source-specific external attribution and change notices are collected in the public v22 documentation.

The current public repository does not claim independent mathematical peer review or external certification. The project has made the public source available for inspection and reproduction; a build is not a substitute for independent review.

## 26. Complete registered source map

| Registered source root | Mathematical role |
|---|---|
| [Main.lean](lean/src/Main.lean) | Multiplicatively calibrated single-crossing response model and robust uniqueness |
| [General.lean](lean/src/General.lean) | General finite-n calibrated family; exact minimum distance and robust target uniqueness |
| [PolynomialFamily.lean](lean/src/PolynomialFamily.lean) | Polynomial realization of n-crossing and n-interpolation |
| [HPGOrderedTopN.lean](lean/src/HPGOrderedTopN.lean) | Deterministic ordered top-n optimizer and exact schedule theorem |
| [HPG_v21_Weighted_Routing_AllN.lean](lean/src/HPG_v21_Weighted_Routing_AllN.lean) | Weighted pair routing and half-tour inequalities |
| [HPG_v21_Section83_AllN.lean](lean/src/HPG_v21_Section83_AllN.lean) | Arbitrary-finite assembly with conditional spectral mass cap |
| [HPG_v21_Section83_IncidenceIdentity.lean](lean/src/HPG_v21_Section83_IncidenceIdentity.lean) | Total/other-weight and spoke-cost identities |
| [HPG_v21_Section83_Reduction.lean](lean/src/HPG_v21_Section83_Reduction.lean) | Scalar reduction, mass-cap consequences, toy obstruction |
| [HPG_v21_Section83_SymmetricPairNormalization.lean](lean/src/HPG_v21_Section83_SymmetricPairNormalization.lean) | Symmetric pair-cost normalization |
| [Section83SymmetricDemandNormalization.lean](lean/src/Section83SymmetricDemandNormalization.lean) | Symmetric demand-cost normalization |
| [HeterogeneousStarCaps.lean](lean/src/HeterogeneousStarCaps.lean) | Finite heterogeneous cap truncation arithmetic |
| [MultiTermSyzygy.lean](lean/src/MultiTermSyzygy.lean) | Tensor kernels, relation spaces, quotient constraints, multi-term syzygies |
| [HPG_v21_Galois_Descent_All_n.lean](lean/src/HPG_v21_Galois_Descent_All_n.lean) | Uniqueness-implies-invariance under abstract automorphism action |
| [HPGGaloisOrbitCompression.lean](lean/src/HPGGaloisOrbitCompression.lean) | Distinct-orbit averaging and exact reconstruction |
| [HPGRationalSystemAlgebraicity_Agent3.lean](lean/src/HPGRationalSystemAlgebraicity_Agent3.lean) | Algebraic witness for finite rational polynomial systems |
| [WeightedCutProfile.lean](lean/src/WeightedCutProfile.lean) | Exact rational finite weighted cut-deficit formula |
| [TriangleWeightedCauchy.lean](lean/src/TriangleWeightedCauchy.lean) | Finite triangle contraction Cauchy–Schwarz bounds |
| [TrianglePositiveError.lean](lean/src/TrianglePositiveError.lean) | Balanced finite-n integer-weight construction and conditional rate certificate |

The eight test fixtures in `lean/tests/` are independent import checks, not eight additional mathematical source roots. The eight GTC sources under Scratch are research-only.

## 27. Notation and glossary

| Symbol | Meaning |
|---|---|
| \(K\) | Field |
| \(W(K)\) | Homogeneous totalized values \(K^2/{\sim}\) |
| \(\mathbb P^1(K)\) | Projective line |
| \(\bot\) | Bottom class represented by the zero pair |
| \([a:b]\) | Homogeneous/projective class |
| \(\Delta(p,q)\) | Determinant \(ad-bc\) of two pairs |
| \(N(p)\) | Squared Euclidean norm \(a^2+b^2\) |
| \(C(p)\) | Canonical circle coordinate of a nonzero real pair |
| \(D\) | Admissible source domain |
| \(L_{F,D}(x)\) | Synchronized limiting observation profile |
| \(S\) | Finite subject set in a schedule or finite leaf set in a weighted model; context determines the meaning |
| \(I\) | Finite query-slot or leaf index set; context determines the meaning |
| \(q(s,i)\) | Input queried for subject s in slot i |
| \(n\) | Number of allowed anchor values, a degree bound, or a count parameter |
| \(m_s(A)\) | Number of scheduled observations captured by anchor set A for subject s |
| \(I_{\rm eff}\) | Effective information after discounting anchor mass |
| \(e\) | Substitution/error budget |
| \(w_i\) | Nonnegative or rational weight on a finite index |
| \(W\) | Total weight |
| \(A\) | Weight of a selected subset or a generic coefficient; context determines meaning |
| \(Q\) | Sum of squared weights on a selected subset in cut-profile formulas |
| \(\alpha\) | Scalar price interpolation parameter |
| \(S,P,T\) | Spoke, pair, and demand costs in the routing reduction |
| \(U_i,V_i\) | Subspaces in the finite tensor relation-space theory |
| \(\mathcal R(U)\) | Kernel of the sum map of a finite family of subspaces |
| \(\mathcal O\) | Distinct orbit of a whole ordered decomposition |
| \(m=|\mathcal O|\) | Size of that distinct decomposition orbit |
| \(r_+,r_{\rm exact}\) | Positive-error and exact rate quantities in the conditional rate certificate |
| \(h_{\rm Mass}\) | A mass inequality supplied as a hypothesis; not a proved consequence of local routing alone |

## 28. Formula reference

| Area | Formula |
|---|---|
| Homogeneous addition | \((a,b)\oplus(c,d)=(ad+bc,bd)\) |
| Homogeneous multiplication | \((a,b)\odot(c,d)=(ac,bd)\) |
| Reciprocal | \((a,b)^\star=(b,a)\) |
| Projective determinant | \(\Delta((a,b),(c,d))=ad-bc\) |
| Projective norm | \(N(a,b)=a^2+b^2\) |
| Chordal distance | \(d_{\rm pr}([p],[q])=|\Delta(p,q)|/\sqrt{N(p)N(q)}\) |
| Observation profile | \(L_{F,D}(x)=\{y:(x,y)\in\overline{\Gamma_F}\}\) |
| Finite-n effective information | \(I_{\rm eff}=|S||I|-\sum_s m_s(A_s)\) |
| Robust unique target | \(2e<I_{\rm eff}\) |
| Weighted route | \(P\le S\) |
| Weighted half-tour | \(2T\le S+P\) |
| Section 83 reduction | \(T-(1-\alpha)S\le\alpha P\) |
| Weighted cut deficit | \(\alpha WA-\frac12A^2+(\frac12-\alpha)Q\) |
| Triangle contraction | \(T^2\le E_{AB}E_{BC}E_{AC}\) |
| Conditional balanced rate | \(r_+=r_{\rm exact}=W^2/8\), under the three RateCertificate inequalities |
| Tensorized kernel | \(\ker(f\otimes id_Q)=\operatorname{im}(\iota_{\ker f}\otimes id_Q)\) |
| Orbit average | \(\sum_{D\in\mathcal O}\sum_i m^{-1}D_i=v\) |
| Power-law schedule threshold | \(I(Q)>2e\) |
| Exact reserve | \(\max(0,2e+1-I(Q))\), for nonempty initial schedules |
| New-subject calibration | \(2r-a+b+1\), when the rival residual allowance is nonnegative |

## 29. References and attribution

The public v22 source includes source-specific attribution and change notices for the external mathematical material it discusses. Readers should consult [EXTERNAL_SOURCE_ATTRIBUTION_AND_CHANGE_NOTICES_R20.md](EXTERNAL_SOURCE_ATTRIBUTION_AND_CHANGE_NOTICES_R20.md) before treating any external formula summary as HPG-original.

### Foundational and classical background

- J. Carlström, “Wheels — On Division by Zero,” *Mathematical Structures in Computer Science* 14 (2004).
- J. Bochnak, M. Coste, and M.-F. Roy, *Real Algebraic Geometry*, Springer (1998).
- S. Basu, R. Pollack, and M.-F. Roy, *Algorithms in Real Algebraic Geometry*, 2nd edition, Springer (2006).
- Hardt's semialgebraic local triviality theorem.
- H. Hironaka's characteristic-zero resolution of singularities and the related weak-factorization literature.
- Jell, Scheiderer, and Yu, real tropicalization and positive tropical varieties.
- H. Furstenberg, topological and measure rigidity for multiplicatively independent maps.
- D. Rudolph and A. Johnson, positive-entropy measure rigidity.
- M. Einsiedler, A. Katok, and E. Lindenstrauss, invariant-measure methods related to Littlewood's conjecture.

These are a background framework, not a new priority survey.

### External mathematical inputs discussed in v22 attribution notes

- Huanyi Zhou, *Asymptotic Spectral Geometry and the Complexity of Tensors*, arXiv:2611.38525v3.
- Huanyi Zhou, *Asymptotic Rank of Weighted Graph Tensors via Completely Positive Bounds*, arXiv:2610.34273v3.
- Tejasvi Singh Tomar, *Euclidean Prices for Tensors and Graphs*, Hexagon 2612.00226v8.
- Mack Grenfell, *Shared-label prices in the asymptotic spectrum of tensors*, v2.
- Yaqi Xu, *Beyond Cut Bounds for Tensor Conversion on Networks*, v2 cited in the v22 attribution record.
- Further sources in the public attribution record include work by Wang, Cao, Li, Gao, Anand, Rumiantsev, Winters, Alman, Conner, Michalek, Vassilevska Williams, and Yan and Gan.

The original authors do not endorse HPG. Paper licenses and software-repository licenses are distinct; the HPG license does not replace them.

---

## Closing perspective

The mathematical core of HPG is not a single universal formula. It is a disciplined way of retaining exact structure while moving between representations:

- homogeneous pairs retain finite and exceptional arithmetic;
- graph closures retain synchronized limiting observations;
- finite schedules retain the exact information left after anchor agreements;
- weighted inequalities retain the dependence of aggregate costs on local hypotheses;
- tensor-kernel formulas retain all coordinate relations simultaneously;
- finite-group averaging retains exact reconstruction while removing repeated orbit data.

The strength of an HPG statement lies in its exact assumptions and its proof boundary. The open problems listed here are not defects to hide; they are the map of what the current mathematics has not yet established.