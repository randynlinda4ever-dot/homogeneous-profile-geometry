import HPG_v21_Weighted_Routing_AllN

namespace HPGSection83PairNormalization

open HPGWeightedRouting

variable {I : Type*} [DecidableEq I] [Fintype I] [LinearOrder I]

/-- The conventional sum over strictly ordered, unordered leaf pairs. -/
noncomputable def unorderedPairCost (w : I → ℝ) (e : I → I → ℝ) : ℝ :=
  ∑ i : I, ∑ j : I, if i < j then w i * w j * e i j else 0

/--
For symmetric pair prices, the half-ordered pair sum used by the
order-free all-finite definition is exactly the usual i<j sum.
-/
theorem pairCost_eq_unorderedPairCost
    (w : I → ℝ) (e : I → I → ℝ)
    (hsymm : ∀ i j, e i j = e j i) :
    pairCost w e = unorderedPairCost w e := by
  classical
  let lower : I → I → ℝ := fun i j =>
    if i < j then w i * w j * e i j else 0
  let upper : I → I → ℝ := fun i j =>
    if j < i then w i * w j * e i j else 0
  have hsplit (i j : I) :
      pairCoeff w i j * e i j = lower i j + upper i j := by
    by_cases heq : i = j
    · subst j
      simp [pairCoeff, lower, upper]
    · rcases lt_or_gt_of_ne heq with hlt | hgt
      · have hji : ¬ j < i := lt_asymm hlt
        simp only [pairCoeff, lower, upper, if_neg heq, if_pos hlt, if_neg hji]
        ring
      · have hij : ¬ i < j := lt_asymm hgt
        simp only [pairCoeff, lower, upper, if_neg heq, if_neg hij, if_pos hgt]
        ring
  have hdecomp :
      (∑ i : I, ∑ j : I, pairCoeff w i j * e i j) =
        (∑ i : I, ∑ j : I, lower i j) +
        (∑ i : I, ∑ j : I, upper i j) := by
    calc
      (∑ i : I, ∑ j : I, pairCoeff w i j * e i j) =
          ∑ i : I, ∑ j : I, (lower i j + upper i j) := by
            apply Finset.sum_congr rfl
            intro i hi
            apply Finset.sum_congr rfl
            intro j hj
            exact hsplit i j
      _ = (∑ i : I, ∑ j : I, lower i j) +
          (∑ i : I, ∑ j : I, upper i j) := by
            simp [Finset.sum_add_distrib]
  have hswap :
      (∑ i : I, ∑ j : I, upper i j) =
        (∑ i : I, ∑ j : I, lower i j) := by
    calc
      (∑ i : I, ∑ j : I, upper i j) =
          ∑ j : I, ∑ i : I, upper i j := by
            rw [Finset.sum_comm]
      _ = ∑ j : I, ∑ i : I, lower j i := by
            apply Finset.sum_congr rfl
            intro j hj
            apply Finset.sum_congr rfl
            intro i hi
            simp [upper, lower, hsymm, mul_comm, mul_left_comm]
      _ = ∑ i : I, ∑ j : I, lower i j := by
            rw [Finset.sum_comm]
  unfold pairCost unorderedPairCost
  rw [hdecomp, hswap]
  ring

#print axioms pairCost_eq_unorderedPairCost

end HPGSection83PairNormalization