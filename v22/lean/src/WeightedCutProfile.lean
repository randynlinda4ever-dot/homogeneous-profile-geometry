import Mathlib

namespace HPGWeightedCutProfile

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

def totalWeight (w : ι → ℚ) : ℚ := ∑ i, w i

def subsetWeight (w : ι → ℚ) (F : Finset ι) : ℚ := ∑ i ∈ F, w i

def subsetSquareWeight (w : ι → ℚ) (F : Finset ι) : ℚ :=
  ∑ i ∈ F, (w i) ^ 2

def outsideWeight (w : ι → ℚ) (F : Finset ι) : ℚ :=
  ∑ i ∈ Fᶜ, w i

def crossPairDemand (w : ι → ℚ) (F : Finset ι) : ℚ :=
  ∑ i ∈ F, ∑ j ∈ Fᶜ, w i * w j

def internalOrderedPairDemand (w : ι → ℚ) (F : Finset ι) : ℚ :=
  ∑ i ∈ F, ∑ j ∈ F, if i ≠ j then w i * w j else 0

def pairCutDemand (w : ι → ℚ) (F : Finset ι) : ℚ :=
  crossPairDemand w F + internalOrderedPairDemand w F / 2

def privateCutBudget (α : ℚ) (w : ι → ℚ) (F : Finset ι) : ℚ :=
  (1 - α) * ∑ i ∈ F, w i * (totalWeight w - w i)

def cutDeficit (α : ℚ) (w : ι → ℚ) (F : Finset ι) : ℚ :=
  pairCutDemand w F - privateCutBudget α w F

lemma outsideWeight_eq (w : ι → ℚ) (F : Finset ι) :
    outsideWeight w F = totalWeight w - subsetWeight w F := by
  classical
  unfold outsideWeight totalWeight subsetWeight
  have h := Finset.sum_add_sum_compl F w
  linarith

lemma crossPairDemand_eq (w : ι → ℚ) (F : Finset ι) :
    crossPairDemand w F =
      subsetWeight w F * (totalWeight w - subsetWeight w F) := by
  classical
  unfold crossPairDemand
  calc
    (∑ i ∈ F, ∑ j ∈ Fᶜ, w i * w j)
        = (∑ i ∈ F, w i) * (∑ j ∈ Fᶜ, w j) :=
          (Finset.sum_mul_sum F Fᶜ w w).symm
    _ = subsetWeight w F * (totalWeight w - subsetWeight w F) := by
          have hcomp := outsideWeight_eq w F
          unfold outsideWeight at hcomp
          rw [hcomp]
          rfl

omit [Fintype ι] in
lemma diagonalPairDemand_eq (w : ι → ℚ) (F : Finset ι) :
    (∑ i ∈ F, ∑ j ∈ F, if i = j then w i * w j else 0) =
      subsetSquareWeight w F := by
  classical
  unfold subsetSquareWeight
  apply Finset.sum_congr rfl
  intro i hi
  rw [Finset.sum_ite_eq]
  simp [hi]
  ring

omit [Fintype ι] in
lemma internalOrderedPairDemand_eq (w : ι → ℚ) (F : Finset ι) :
    internalOrderedPairDemand w F =
      (subsetWeight w F) ^ 2 - subsetSquareWeight w F := by
  classical
  unfold internalOrderedPairDemand subsetWeight
  have hdiag :
      (∑ i ∈ F, ∑ j ∈ F, if i = j then w i * w j else 0) =
        subsetSquareWeight w F :=
    diagonalPairDemand_eq w F
  calc
    (∑ i ∈ F, ∑ j ∈ F, if i ≠ j then w i * w j else 0)
        = ∑ i ∈ F, ∑ j ∈ F,
            (w i * w j - (if i = j then w i * w j else 0)) := by
              apply Finset.sum_congr rfl
              intro i hi
              apply Finset.sum_congr rfl
              intro j hj
              by_cases h : i = j <;> simp [h]
    _ = ∑ i ∈ F,
        ((∑ j ∈ F, w i * w j) -
          (∑ j ∈ F, if i = j then w i * w j else 0)) := by
          apply Finset.sum_congr rfl
          intro i hi
          rw [Finset.sum_sub_distrib]
    _ = (∑ i ∈ F, ∑ j ∈ F, w i * w j) -
        (∑ i ∈ F, ∑ j ∈ F, if i = j then w i * w j else 0) := by
          rw [Finset.sum_sub_distrib]
    _ = (∑ i ∈ F, w i) * (∑ j ∈ F, w j) -
        subsetSquareWeight w F := by
          rw [Finset.sum_mul_sum, hdiag]
    _ = (∑ i ∈ F, w i) ^ 2 - subsetSquareWeight w F := by ring

omit [DecidableEq ι] in
lemma privateCutBudget_sum_eq (α : ℚ) (w : ι → ℚ) (F : Finset ι) :
    privateCutBudget α w F =
      (1 - α) * (totalWeight w * subsetWeight w F - subsetSquareWeight w F) := by
  classical
  unfold privateCutBudget subsetWeight subsetSquareWeight totalWeight
  congr 1
  calc
    (∑ i ∈ F, w i * ((∑ j, w j) - w i))
        = ∑ i ∈ F, ((∑ j, w j) * w i - (w i) ^ 2) := by
            apply Finset.sum_congr rfl
            intro i hi
            ring
    _ = ((∑ j, w j) * (∑ i ∈ F, w i)) - (∑ i ∈ F, (w i) ^ 2) := by
          rw [Finset.sum_sub_distrib, Finset.mul_sum]

theorem weightedCutDeficit_formula
    (α : ℚ) (w : ι → ℚ) (F : Finset ι) :
    cutDeficit α w F =
      α * totalWeight w * subsetWeight w F
        - (subsetWeight w F) ^ 2 / 2
        + (1 / 2 - α) * subsetSquareWeight w F := by
  classical
  unfold cutDeficit pairCutDemand
  rw [crossPairDemand_eq, internalOrderedPairDemand_eq, privateCutBudget_sum_eq]
  ring

#print axioms weightedCutDeficit_formula

end HPGWeightedCutProfile