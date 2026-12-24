import HPG_v21_Section83_Reduction
import HPG_v21_Weighted_Routing_AllN

/-!
# HPG v21 TASK-001: All-finite weighted §83 theorem

Combines the finite-index weighted route and half-tour aggregation lemmas
with the scalar §83 reduction. This is valid for every finite leaf type.
The spectral mass inequality is not proved here; it is the remaining input
needed to turn the pair-price bound into the numerical rate.
-/

namespace HPGSection83AllN

open HPGWeightedRouting

variable {I : Type*} [DecidableEq I] [Fintype I]

/--
For every finite leaf set, nonnegative weights, pointwise center routing,
and pointwise three-site half-tour inequalities imply the §83 common
weighted net-price bound. The theorem is independent of the cardinality
of the leaf type and does not use the spectral mass inequality.
-/
theorem all_finite_weighted_net_price
    (w d : I → ℝ) (e tau : I → I → ℝ) (α : ℝ)
    (hw : ∀ i, 0 ≤ w i)
    (hroute : ∀ i j, e i j ≤ d i + d j)
    (hhalf : ∀ i j, 2 * tau i j ≤ d i + d j + e i j)
    (hAlphaHalf : α ≤ 1 / 2) :
    demandCost w tau - (1 - α) * spokeCost w d ≤
      α * pairCost w e := by
  have hA := weighted_half_tour_bound w d e tau hw hhalf
  have hD := weighted_route_bound w d e hw hroute
  exact HPGSection83.weighted_net_price_reduction
    (demandCost w tau) (spokeCost w d) (pairCost w e) α hA hD hAlphaHalf

/--
Conditional spectral consequence for arbitrary finite leaf sets.
The only additional input is the spectral pair-mass cap pairCost ≤ cap*T.
-/
theorem all_finite_spectral_upper_bound
    (w d : I → ℝ) (e tau : I → I → ℝ) (α cap T : ℝ)
    (hw : ∀ i, 0 ≤ w i)
    (hroute : ∀ i j, e i j ≤ d i + d j)
    (hhalf : ∀ i j, 2 * tau i j ≤ d i + d j + e i j)
    (hAlphaNonneg : 0 ≤ α)
    (hAlphaHalf : α ≤ 1 / 2)
    (hMass : pairCost w e ≤ cap * T) :
    demandCost w tau - (1 - α) * spokeCost w d ≤ α * cap * T := by
  have hNet := all_finite_weighted_net_price w d e tau α hw hroute hhalf hAlphaHalf
  calc
    demandCost w tau - (1 - α) * spokeCost w d ≤
        α * pairCost w e := hNet
    _ ≤ α * (cap * T) :=
      mul_le_mul_of_nonneg_left hMass hAlphaNonneg
    _ = α * cap * T := by ring

#print axioms all_finite_weighted_net_price
#print axioms all_finite_spectral_upper_bound

end HPGSection83AllN