import HPG_v21_Section83_SymmetricPairNormalization

namespace HPGSection83PairNormalization

open HPGWeightedRouting

variable {I : Type*} [DecidableEq I] [Fintype I] [LinearOrder I]

/-- Conventional unordered demand-price sum. -/
noncomputable def unorderedDemandCost (w : I → ℝ) (tau : I → I → ℝ) : ℝ :=
  ∑ i : I, ∑ j : I, if i < j then w i * w j * tau i j else 0

/-- For symmetric three-site demand prices, the half-ordered demand sum is
exactly the conventional unordered-pair sum used in §83. -/
theorem demandCost_eq_unorderedDemandCost
    (w : I → ℝ) (tau : I → I → ℝ)
    (hsymm : ∀ i j, tau i j = tau j i) :
    demandCost w tau = unorderedDemandCost w tau := by
  simpa [HPGWeightedRouting.demandCost, unorderedDemandCost] using
    (pairCost_eq_unorderedPairCost (w := w) (e := tau) hsymm)

#print axioms demandCost_eq_unorderedDemandCost

end HPGSection83PairNormalization