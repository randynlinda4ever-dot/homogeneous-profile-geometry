# HPG — Theorems and proofs

This document presents five exact mathematical results in a common notation. Each statement is accompanied by its assumptions and a proof argument. Finite structures may be involved, but no fixed upper bound is imposed on the admissible finite sizes or whole-number parameters stated in each theorem.

## Contents

1. [Exact target identification under bounded substitutions](#1-exact-target-identification-under-bounded-substitutions)
2. [Exact feasibility for adaptive questions](#2-exact-feasibility-for-adaptive-questions)
3. [A sharp threshold for shared power laws](#3-a-sharp-threshold-for-shared-power-laws)
4. [The exact reserve for an incomplete experiment](#4-the-exact-reserve-for-an-incomplete-experiment)
5. [The exact cost of calibrating a new subject](#5-the-exact-cost-of-calibrating-a-new-subject)

---

## 1. Exact target identification under bounded substitutions

### Setting

Let \(H\) be a collection of possible worlds, let \(T\) be a set of targets, and let \(t:H\to T\) assign a target to each world.

Fix a finite list of \(m\ge 0\) probes. Each world \(h\in H\) predicts an answer word
\[
w_h=(o(h,q_1),\ldots,o(h,q_m))
\]
over a common answer alphabet. Let \(e_h\in\mathbb N\) be the maximum number of substitutions allowed when world \(h\) explains an observed transcript. Insertions and deletions are not allowed.

Write \(D(u,v)\) for Hamming distance, the number of positions at which two equal-length words differ. A transcript is compatible with \(h\) when its Hamming distance from \(w_h\) is at most \(e_h\).

### Theorem 1 — Exact separation criterion

The target is uniquely determined by every transcript compatible with at least one world if and only if
\[
\boxed{
\forall h,k\in H,\quad
t(h)\ne t(k)\ \Longrightarrow\ D(w_h,w_k)>e_h+e_k.
}
\]

The number of possible worlds is unrestricted. The probe word is finite, and the error allowance may vary by world.

### Proof

Suppose the displayed strict inequality holds. If one transcript \(y\) were compatible with two worlds \(h,k\) having different targets, the triangle inequality for Hamming distance would give
\[
D(w_h,w_k)
\le D(w_h,y)+D(y,w_k)
\le e_h+e_k,
\]
contradicting the assumed separation. Thus all worlds compatible with a legal transcript have the same target.

Conversely, suppose there are worlds \(h,k\) with different targets and
\[
D(w_h,w_k)=d\le e_h+e_k.
\]
At each of the \(d\) positions where their words differ, construct a common transcript by choosing the symbol from \(w_h\) at some positions and the symbol from \(w_k\) at the rest. Partition the \(d\) positions into two sets of sizes at most \(e_k\) and \(e_h\), respectively; such a partition exists because \(d\le e_h+e_k\). At positions in the first set choose \(w_h\)'s symbol, and at positions in the second choose \(w_k\)'s symbol. At positions where the words already agree, use their common symbol.

The resulting transcript differs from \(w_h\) in at most \(e_h\) positions and from \(w_k\) in at most \(e_k\) positions. It is compatible with both worlds, whose targets differ. Unique target recovery is therefore impossible. This proves necessity and sufficiency. \(\square\)

### Interpretation

The criterion separates targets, not necessarily every hidden detail of a world. Worlds with the same target need not be distinguished. A pair of different-target worlds whose answer words overlap within their combined error allowances is exactly the obstruction to guaranteed recovery.

---

## 2. Exact feasibility for adaptive questions

### Setting

Let \(H\) be a finite set of possible worlds, \(T\) a target set, and \(t:H\to T\) the target map. Let \(Q\) be a finite, exhaustive menu of questions, and let \(A\) be a finite, exhaustive reply alphabet. The predicted reply to question \(q\in Q\) in world \(h\) is \(o(h,q)\in A\).

A current state \(V\) is a nonempty finite set of pairs \((h,r)\), where \(r\in\mathbb N\) is that world's remaining substitution allowance. Each question has a positive integer cost \(c(q)\ge1\). The remaining total budget is \(B\in\mathbb N\).

For a question \(q\) and reply \(a\in A\), define
\[
V_{q,a}=
\left\{
\left(h,r-\mathbf 1[o(h,q)\ne a]\right):
(h,r)\in V,\quad r\ge\mathbf 1[o(h,q)\ne a]
\right\}.
\]
A matching reply leaves a world's allowance unchanged; a substitution consumes one unit; worlds whose allowance would become negative are removed.

Let \(\operatorname{Agree}(V)\) mean that all worlds represented in the nonempty state \(V\) have the same target. An empty reply branch imposes no requirement. An empty initial state is inconsistent input, not successful identification.

### Theorem 2 — Exact adaptive feasibility recurrence

Let \(W(V,B)\) mean that an adaptive question strategy with total cost at most \(B\) can guarantee the correct target for every reply transcript consistent with the remaining error allowances. Then
\[
\boxed{
W(V,B)\iff
\operatorname{Agree}(V)
\ \lor\
\exists q\in Q\left[
c(q)\le B
\ \land\
\forall a\in A,\ W(V_{q,a},B-c(q))
\right].
}
\]

The recurrence is exact for every finite candidate set, finite exhaustive question menu, finite reply alphabet, and nonnegative integer budget. No fixed upper bound on these finite sizes is assumed.

### Proof

Proceed by induction on the budget \(B\).

If all worlds in \(V\) have the same target, the strategy can stop immediately and return that target. Therefore \(W(V,B)\) holds.

Now suppose the targets in \(V\) do not all agree. Any successful strategy must ask a first question \(q\), whose cost must satisfy \(c(q)\le B\). After reply \(a\), exactly the worlds and remaining error allowances represented by \(V_{q,a}\) remain possible, and the unused budget is \(B-c(q)\). The original strategy can guarantee the target only if its continuation succeeds for every possible reply. Hence \(W(V_{q,a},B-c(q))\) must hold for every \(a\in A\). This proves the forward implication.

For the reverse implication, suppose there is a question \(q\) with \(c(q)\le B\) and every reply branch satisfies the recursive condition. Ask \(q\). On receiving reply \(a\), follow a strategy that succeeds from \(V_{q,a}\) with budget \(B-c(q)\). Such a continuation exists by the induction hypothesis. Since \(c(q)\ge1\), the remaining budget is strictly smaller than \(B\), so the recursion terminates. Every possible reply is covered, and the resulting strategy identifies the target.

If no such first question exists and the targets do not agree, no strategy can guarantee identification: it cannot stop correctly, and no affordable first question has successful continuations for all replies. This proves the recurrence. \(\square\)

### Interpretation

The recurrence is an exact decision specification for finite adaptive experiments. It accounts for each hypothesis's own remaining error allowance and distinguishes states only as much as the target-identification task requires. Exact feasibility does not imply that evaluating the recurrence is inexpensive on large instances.

---

## 3. A sharp threshold for shared power laws

### Setting

Let \(S\) be a nonempty finite set of subjects and let \(Q\) be a finite schedule of \(N\) readings. Each reading is a pair \((s,x)\), with subject \(s\in S\) and positive integer input \(x\in\mathbb N_{>0}\).

The unknown law has the form
\[
y=c_s x^d,
\]
where the shared exponent \(d\in\mathbb N\) is nonnegative and each subject has its own unknown positive integer coefficient \(c_s\in\mathbb N_{>0}\). Across the entire schedule, at most \(e\in\mathbb N\) readings may be replaced by arbitrary incorrect values.

Let \(n_{s,x}\) be the number of readings at input \(x\) for subject \(s\). Define the effective separation of the schedule by
\[
I(Q)=N-\sum_{s\in S}\max_{x\in\mathbb N_{>0}}n_{s,x}.
\]
Only finitely many counts are nonzero, so each maximum is well-defined. Equivalently, \(I(Q)\) is the minimum, over choices of one anchor input per subject, of the number of readings whose input differs from that subject's anchor.

### Theorem 3 — Sharp fixed-schedule threshold

The schedule \(Q\) identifies the common exponent \(d\) for every admissible choice of positive integer coefficients and every transcript with at most \(e\) arbitrary substitutions if and only if
\[
\boxed{I(Q)>2e.}
\]

This is an exact threshold for all finite schedules, all nonnegative integer error budgets, all nonempty finite subject sets, and all nonnegative integer exponents. There is no predetermined exponent cutoff.

### Proof

**Sufficiency.** Consider any two admissible laws with distinct exponents \(d\ne d'\):
\[
y_s=c_s x^d,\qquad y'_s=c'_s x^{d'}.
\]
For a fixed subject \(s\), their predictions can agree only at inputs satisfying
\[
c_s x^d=c'_s x^{d'}.
\]
Since \(d\ne d'\), this equation has at most one positive integer solution \(x\). Thus, for each subject, the two laws can agree on at most the largest repeated-input block, of size \(\max_x n_{s,x}\). Across all subjects, the number of agreeing readings is at most
\[
\sum_{s\in S}\max_x n_{s,x}.
\]
Their answer words therefore differ in at least
\[
N-\sum_{s\in S}\max_x n_{s,x}=I(Q)
\]
positions.

If \(I(Q)>2e\), the answer words of any two different-exponent laws have Hamming distance greater than \(2e\). By the triangle inequality, no transcript can be within \(e\) substitutions of both. Hence every legal transcript determines a unique exponent.

**Necessity.** Suppose \(I(Q)\le2e\). For each subject choose an anchor \(u(s)\) attaining \(\max_x n_{s,x}\). Consider two admissible laws:
\[
y_s=u(s)\quad(d=0,\ c_s=u(s)),\qquad
y'_s=x\quad(d'=1,\ c'_s=1).
\]
They agree exactly at readings whose input is the selected anchor for that subject, and disagree at exactly \(I(Q)\) readings. Since \(I(Q)\le2e\), partition the disagreement positions into two sets, each of size at most \(e\). Form a single transcript by taking the first law's answer on one set and the second law's answer on the other, using the shared answer on agreement positions. This transcript differs from each law in at most \(e\) positions.

The same transcript is therefore admissible under two different exponents. No procedure can identify the exponent correctly for every legal transcript. Thus the strict inequality is necessary. \(\square\)

### Consequences

- Repeating one input value within each subject does not create exponent-separating information, regardless of how many subjects are added.
- With exact feedback (\(e=0\)), two distinct positive inputs for one subject suffice to distinguish exponents.
- Identifying the shared exponent is distinct from calibrating each subject's individual coefficient. Knowing the exponent alone does not determine an unmeasured subject's coefficient.

---

## 4. The exact reserve for an incomplete experiment

### Setting

Use the shared power-law model from Theorem 3. Let \(Q\) be a **nonempty** finite initial schedule, and let \(I(Q)\) be its effective separation. There is a total error budget \(e\in\mathbb N\).

A reserve of \(r\) additional questions is chosen before seeing the replies. The questions may be issued adaptively, and the next input may depend on previous replies. The reserve is sufficient only if it guarantees identification for every admissible law and every legal error pattern.

### Theorem 4 — Exact minimum reserve

For every nonempty finite schedule \(Q\) and every whole-number error budget \(e\ge0\), the minimum worst-case number of additional questions that must be reserved is
\[
\boxed{R(Q,e)=\max\{0,\ 2e+1-I(Q)\}.}
\]

There is no fixed upper bound on the number of subjects, readings, or allowed errors.

### Proof

**Upper bound.** Since \(Q\) is nonempty, at least one subject already occurs in the schedule. Choose that subject and use fresh positive integer inputs that have not previously appeared for it. Each such new input increases \(N\) by one while leaving the sum of the largest per-subject input counts unchanged. Thus each new question increases \(I(Q)\) by exactly one.

Reserve
\[
r=\max\{0,\ 2e+1-I(Q)\}
\]
such questions. The augmented schedule has effective separation at least \(2e+1\), which is strictly greater than \(2e\). By Theorem 3, its answer words for any two different exponents are separated by more than the combined error allowances. Therefore every legal transcript determines the exponent. This establishes sufficiency, even though the reserved questions need not be chosen adaptively.

**Lower bound.** Suppose fewer than \(R(Q,e)\) questions are reserved. Consider a common hypothetical reply path for any proposed adaptive strategy. For each subject already appearing in \(Q\), choose an input attaining its largest initial count as the agreement anchor. For any subject first queried during the reserved phase, take its first reserved input on this path as its anchor.

Now consider the exponent-zero law whose coefficient for each subject is its chosen anchor, and the exponent-one law with coefficient one for every subject. At an input equal to the anchor, these two laws agree; at any other input, they disagree. The initial schedule contributes exactly \(I(Q)\) disagreements. Each reserved question can add at most one more disagreement. Thus, with fewer than \(R(Q,e)\) reserved questions, the two answer histories can be made to differ in at most \(2e\) positions.

Partition those disagreement positions between the two candidate explanations, assigning at most \(e\) substitutions to each, and use the common answer where the predictions agree. The resulting transcript is compatible with both different exponents. Because the replies are common, an adaptive strategy follows the same question path under both explanations. It cannot guarantee identification with that smaller reserve.

The lower and upper bounds agree, proving the theorem. \(\square\)

### Empty initial schedule

The nonempty-schedule hypothesis is necessary. With no initial subject, the exact worst-case reserve is \(2e+2\), not the value obtained by substituting \(I(Q)=0\) into the boxed formula. A subject must first be established, and two distinct inputs are needed even with exact feedback.

---

## 5. The exact cost of calibrating a new subject

### Setting

Suppose the shared exponent \(d\in\mathbb N\) in the power law
\[
y=c x^d
\]
is already known. A subject has an unknown positive integer coefficient \(c\in\mathbb N_{>0}\). It has received \(N\) readings \((x_i,y_i)\), where each input \(x_i\) is a positive integer. Let \(E\in\mathbb N\) be the error allowance still available for this subject after accounting for unavoidable errors elsewhere.

For each candidate coefficient \(c\), define its support count
\[
s(c)=\#\{i:y_i=cx_i^d\}.
\]
A reading that is invalid for every positive integer coefficient contributes to no candidate's support. Let \(a\) be the largest support count and let \(b\) be the largest support count among coefficients other than one selected maximizer of \(s(c)\). Unseen coefficients are included with support zero. Thus \(a\ge b\), and \(b=a\) when the maximum is tied.

Define
\[
r=E+a-N.
\]
A candidate is consistent exactly when its support is at least \(N-E\).

### Theorem 5 — Exact calibration cost

If \(r<0\), the observations are inconsistent with the stated error allowance: no positive integer coefficient is possible.

If \(r\ge0\), a coefficient attaining support \(a\) remains possible with residual error allowance \(r\). Every distinct rival has residual allowance at most
\[
\rho=r-a+b.
\]

- If \(\rho<0\), the leading coefficient is already uniquely identified, and no additional reading is required.
- If \(\rho\ge0\), the exact minimum number of additional readings needed to guarantee unique identification in the worst case is
\[
\boxed{C_{\mathrm{new}}=r+\rho+1=2r-a+b+1.}
\]

In particular, a completely unmeasured subject (\(N=0\)) requires exactly \(2E+1\) readings in the worst case.

### Proof

A candidate coefficient \(c\) disagrees with exactly \(N-s(c)\) of the existing readings. It is therefore consistent with the remaining allowance \(E\) precisely when
\[
N-s(c)\le E,
\]
or equivalently \(E-N+s(c)\ge0\). For a coefficient with support \(s(c)\), its residual allowance is \(E-N+s(c)\).

A maximizer with support \(a\) has residual allowance \(r=E-N+a\). Every distinct rival has support at most \(b\), so its residual allowance is at most \(\rho=E-N+b=r-a+b\). If \(\rho<0\), no rival is consistent and the leading coefficient is unique.

Now suppose \(\rho\ge0\). There is a leading candidate with allowance \(r\) and at least one distinct rival with allowance \(\rho\). Every additional positive input distinguishes these coefficients: for fixed known \(d\), distinct positive integer coefficients give distinct values \(cx^d\). In particular, query at \(x=1\), where the answer is exactly \(c\).

After \(r+\rho+1\) such readings, any two distinct candidate coefficients have answer words at Hamming distance \(r+\rho+1\), which exceeds the sum of their remaining error allowances. By Theorem 1, no transcript can remain compatible with two different coefficients. This proves sufficiency.

For necessity, consider a leading candidate with allowance \(r\) and a rival with allowance \(\rho\). Along any adaptive sequence of at most \(r+\rho\) further queries, their predictions differ at each queried positive input. A common transcript can be formed by assigning at most \(r\) of those differing positions to the leading candidate's answers and at most \(\rho\) to the rival's answers. The strategy receives the same replies under both explanations and therefore follows the same adaptive path. Both coefficients remain possible, so guaranteed identification is impossible with fewer readings.

The exact minimum is therefore \(r+\rho+1\). If \(N=0\), every coefficient has support zero, so \(a=b=0\), \(r=E\), and the formula gives \(2E+1\). \(\square\)

### Interpretation

The formula separates three cases: the existing observations may be inconsistent; they may already identify the coefficient; or they may leave multiple coefficients possible, in which case the exact worst-case calibration cost is determined by the two strongest candidate supports. The result assumes that the shared exponent is already known and that the remaining error allowance \(E\) is valid.

---

## Scope and assumptions

These theorems are exact within their stated mathematical models. In particular:

- The probe-identification result assumes fixed finite answer words and substitution errors.
- The adaptive recurrence assumes finite exhaustive question and reply sets and positive integer costs.
- The power-law results assume positive integer inputs and subject-specific positive integer coefficients.
- The reserve theorem assumes a nonempty initial schedule; the empty-schedule case is stated separately.
- The calibration theorem assumes the shared exponent is known and uses the remaining error allowance for the subject being calibrated.

A proof establishes the encoded mathematical statement under its assumptions. Applying a theorem to real observations also requires validating that the model and error assumptions describe those observations.
