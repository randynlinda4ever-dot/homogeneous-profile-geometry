import HPG_v21_Weighted_Routing_AllN

namespace HPGSection83Incidence

open HPGWeightedRouting

variable {I : Type*} [DecidableEq I] [Fintype I]

/-- The total leaf weight splits into the weight at i and all other weights. -/
theorem total_weight_eq_self_add_other (w : I → ℝ) (i : I) :
    (∑ j : I, w j) = w i + otherWeight w i := by
  classical
  calc
    (∑ j : I, w j) =
        ∑ j : I, ((if i = j then w i else 0) +
          (if i = j then 0 else w j)) := by
            apply Finset.sum_congr rfl
            intro j hj
            by_cases h : i = j <;> simp [h]
    _ = (∑ j : I, (if i = j then w i else 0)) +
        (∑ j : I, (if i = j then 0 else w j)) := by
          rw [Finset.sum_add_distrib]
    _ = w i + otherWeight w i := by
          simp [otherWeight]

/-- The sum of all weights other than i is W - w_i. -/
theorem other_weight_eq_total_sub (w : I → ℝ) (i : I) :
    otherWeight w i = (∑ j : I, w j) - w i := by
  have h := total_weight_eq_self_add_other w i
  linarith

/-- The spoke budget used in the all-n proof is exactly Σ_i w_i(W-w_i)d_i. -/
theorem spoke_cost_eq_section83 (w d : I → ℝ) :
    spokeCost w d =
      ∑ i : I, w i * ((∑ j : I, w j) - w i) * d i := by
  unfold spokeCost
  apply Finset.sum_congr rfl
  intro i hi
  rw [other_weight_eq_total_sub]

#print axioms total_weight_eq_self_add_other
#print axioms other_weight_eq_total_sub
#print axioms spoke_cost_eq_section83

end HPGSection83Incidence