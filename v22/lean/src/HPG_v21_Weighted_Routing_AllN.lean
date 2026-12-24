import Mathlib

/-!
# HPG v21 TASK-001: Weighted pair routing and half-tour, arbitrary finite n

For every finite leaf type, this file formalizes the aggregation step in §83.
It proves that the pointwise metric route inequality and pointwise three-site
half-tour inequality yield the two aggregate inequalities used in the scalar
net-price reduction.

It does not prove the spectral mass inequality.
-/

namespace HPGWeightedRouting

variable {I : Type*} [DecidableEq I] [Fintype I]

/-- Ordered incidence weight of an unordered leaf pair. -/
def pairCoeff (w : I → ℝ) (i j : I) : ℝ :=
  if i = j then 0 else w i * w j

/-- Total weight on leaves other than i. -/
def otherWeight (w : I → ℝ) (i : I) : ℝ :=
  ∑ j : I, if i = j then 0 else w j

/-- Weighted spoke cost: every spoke is charged by all the other leaf weights. -/
noncomputable def spokeCost (w d : I → ℝ) : ℝ :=
  ∑ i : I, w i * otherWeight w i * d i

/-- Half of the ordered weighted pair sum. -/
noncomputable def pairCost (w : I → ℝ) (e : I → I → ℝ) : ℝ :=
  (∑ i : I, ∑ j : I, pairCoeff w i j * e i j) / 2

/-- Half of the ordered weighted sum of three-site prices. -/
noncomputable def demandCost (w : I → ℝ) (tau : I → I → ℝ) : ℝ :=
  (∑ i : I, ∑ j : I, pairCoeff w i j * tau i j) / 2

omit [Fintype I] in
theorem pairCoeff_nonneg (w : I → ℝ) (hw : ∀ i, 0 ≤ w i)
    (i j : I) : 0 ≤ pairCoeff w i j := by
  by_cases h : i = j
  · simp [pairCoeff, h]
  · simp [pairCoeff, h, mul_nonneg (hw i) (hw j)]

omit [Fintype I] in
theorem pairCoeff_symm (w : I → ℝ) (i j : I) :
    pairCoeff w i j = pairCoeff w j i := by
  by_cases h : i = j <;> simp [pairCoeff, h, eq_comm, mul_comm]

theorem pairCoeff_row_sum (w : I → ℝ) (i : I) :
    (∑ j : I, pairCoeff w i j) = w i * otherWeight w i := by
  classical
  unfold pairCoeff otherWeight
  calc
    (∑ j : I, if i = j then 0 else w i * w j) =
        ∑ j : I, w i * (if i = j then 0 else w j) := by
          apply Finset.sum_congr rfl
          intro j hj
          by_cases h : i = j <;> simp [h]
    _ = w i * ∑ j : I, (if i = j then 0 else w j) := by
          rw [← Finset.mul_sum]

theorem first_spoke_sum_eq (w d : I → ℝ) :
    (∑ i : I, ∑ j : I, pairCoeff w i j * d i) = spokeCost w d := by
  classical
  unfold spokeCost
  apply Finset.sum_congr rfl
  intro i hi
  rw [← Finset.sum_mul, pairCoeff_row_sum]

theorem second_spoke_sum_eq (w d : I → ℝ) :
    (∑ i : I, ∑ j : I, pairCoeff w i j * d j) = spokeCost w d := by
  classical
  calc
    (∑ i : I, ∑ j : I, pairCoeff w i j * d j) =
        ∑ j : I, ∑ i : I, pairCoeff w i j * d j := by
          rw [Finset.sum_comm]
    _ = ∑ j : I, ∑ i : I, pairCoeff w j i * d j := by
          apply Finset.sum_congr rfl
          intro j hj
          apply Finset.sum_congr rfl
          intro i hi
          rw [pairCoeff_symm]
    _ = spokeCost w d := by
          simpa [spokeCost] using first_spoke_sum_eq (w := w) (d := d)

theorem weighted_route_bound
    (w d : I → ℝ) (e : I → I → ℝ)
    (hw : ∀ i, 0 ≤ w i)
    (hroute : ∀ i j, e i j ≤ d i + d j) :
    pairCost w e ≤ spokeCost w d := by
  classical
  have hpoint (i j : I) :
      pairCoeff w i j * e i j ≤
        pairCoeff w i j * (d i + d j) :=
    mul_le_mul_of_nonneg_left (hroute i j) (pairCoeff_nonneg w hw i j)
  have hsum :
      (∑ i : I, ∑ j : I, pairCoeff w i j * e i j) ≤
        ∑ i : I, ∑ j : I, pairCoeff w i j * (d i + d j) := by
    apply Finset.sum_le_sum
    intro i hi
    apply Finset.sum_le_sum
    intro j hj
    exact hpoint i j
  have hsplit :
      (∑ i : I, ∑ j : I, pairCoeff w i j * (d i + d j)) =
        (∑ i : I, ∑ j : I, pairCoeff w i j * d i) +
        (∑ i : I, ∑ j : I, pairCoeff w i j * d j) := by
    simp [mul_add, Finset.sum_add_distrib]
  have hident :
      (∑ i : I, ∑ j : I, pairCoeff w i j * (d i + d j)) =
        2 * spokeCost w d := by
    rw [hsplit, first_spoke_sum_eq, second_spoke_sum_eq]
    ring
  unfold pairCost
  nlinarith [hsum, hident]

theorem weighted_half_tour_bound
    (w d : I → ℝ) (e tau : I → I → ℝ)
    (hw : ∀ i, 0 ≤ w i)
    (hhalf : ∀ i j, 2 * tau i j ≤ d i + d j + e i j) :
    2 * demandCost w tau ≤ spokeCost w d + pairCost w e := by
  classical
  have hpoint (i j : I) :
      pairCoeff w i j * (2 * tau i j) ≤
        pairCoeff w i j * (d i + d j + e i j) :=
    mul_le_mul_of_nonneg_left (hhalf i j) (pairCoeff_nonneg w hw i j)
  have hsum :
      (∑ i : I, ∑ j : I, pairCoeff w i j * (2 * tau i j)) ≤
        ∑ i : I, ∑ j : I, pairCoeff w i j * (d i + d j + e i j) := by
    apply Finset.sum_le_sum
    intro i hi
    apply Finset.sum_le_sum
    intro j hj
    exact hpoint i j
  have hleft :
      (∑ i : I, ∑ j : I, pairCoeff w i j * (2 * tau i j)) =
        2 * (∑ i : I, ∑ j : I, pairCoeff w i j * tau i j) := by
    calc
      (∑ i : I, ∑ j : I, pairCoeff w i j * (2 * tau i j)) =
          ∑ i : I, ∑ j : I, 2 * (pairCoeff w i j * tau i j) := by
            apply Finset.sum_congr rfl
            intro i hi
            apply Finset.sum_congr rfl
            intro j hj
            ring
      _ = 2 * (∑ i : I, ∑ j : I, pairCoeff w i j * tau i j) := by
            simp [Finset.mul_sum]
  have hright :
      (∑ i : I, ∑ j : I, pairCoeff w i j * (d i + d j + e i j)) =
        2 * (spokeCost w d + pairCost w e) := by
    calc
      (∑ i : I, ∑ j : I, pairCoeff w i j * (d i + d j + e i j)) =
          (∑ i : I, ∑ j : I, pairCoeff w i j * d i) +
          (∑ i : I, ∑ j : I, pairCoeff w i j * d j) +
          (∑ i : I, ∑ j : I, pairCoeff w i j * e i j) := by
            simp [mul_add, Finset.sum_add_distrib, add_assoc]
      _ = spokeCost w d + spokeCost w d +
          (∑ i : I, ∑ j : I, pairCoeff w i j * e i j) := by
            rw [first_spoke_sum_eq, second_spoke_sum_eq]
      _ = 2 * (spokeCost w d + pairCost w e) := by
            unfold pairCost
            ring
  have hsum' :
      2 * (∑ i : I, ∑ j : I, pairCoeff w i j * tau i j) ≤
        2 * (spokeCost w d + pairCost w e) := by
    rw [← hleft, ← hright]
    exact hsum
  have hfinal :
      (∑ i : I, ∑ j : I, pairCoeff w i j * tau i j) ≤
        spokeCost w d + pairCost w e := by
    nlinarith [hsum']
  have heq :
      2 * demandCost w tau =
        ∑ i : I, ∑ j : I, pairCoeff w i j * tau i j := by
    unfold demandCost
    ring
  rw [heq]
  exact hfinal

#print axioms weighted_route_bound
#print axioms weighted_half_tour_bound

end HPGWeightedRouting