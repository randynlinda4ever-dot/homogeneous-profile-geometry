import Mathlib

/-!
# HPG v21 — heterogeneous left caps on a one-dimensional right wire

This file verifies the finite arithmetic core of a new extension of
HPG v21 §§25–27. For any finite list of left caps and any ambient dimensions
A and B, one can truncate the caps so that their total is exactly
min (A * B) (sum caps), while never increasing an individual cap.

The matching tensor-subspace construction and its Vandermonde argument are
given in HPG_v21_Heterogeneous_Star_Addendum_C.md. This file does not claim
to formalize that full linear-algebra construction.
-/

namespace HPGHeterogeneousStar

/-- Greedily spend a finite dimension budget across a list of term caps. -/
def truncateCaps : ℕ → List ℕ → List ℕ
  | _, [] => []
  | budget, cap :: caps =>
      min budget cap :: truncateCaps (budget - min budget cap) caps

/-- Truncation preserves the number and order of the caps. -/
theorem truncateCaps_length (budget : ℕ) (caps : List ℕ) :
    (truncateCaps budget caps).length = caps.length := by
  induction caps generalizing budget with
  | nil => rfl
  | cons cap caps ih =>
      simp [truncateCaps, ih]

/-- No effective cap is larger than its supplied cap. -/
theorem truncateCaps_le (budget : ℕ) (caps : List ℕ) :
    List.Forall₂ (· ≤ ·) (truncateCaps budget caps) caps := by
  induction caps generalizing budget with
  | nil =>
      simp [truncateCaps]
  | cons cap caps ih =>
      simp only [truncateCaps]
      constructor
      · exact Nat.min_le_right _ _
      · exact ih _

/-- The truncated caps use exactly the smaller of the budget and total demand. -/
theorem truncateCaps_sum (budget : ℕ) (caps : List ℕ) :
    (truncateCaps budget caps).sum = min budget caps.sum := by
  induction caps generalizing budget with
  | nil =>
      simp [truncateCaps]
  | cons cap caps ih =>
      simp only [truncateCaps, List.sum_cons]
      by_cases h : budget ≤ cap
      · have hmin : min budget cap = budget := Nat.min_eq_left h
        rw [hmin]
        simp [ih]
        omega
      · have hle : cap ≤ budget := Nat.le_of_lt (lt_of_not_ge h)
        have hmin : min budget cap = cap := Nat.min_eq_right hle
        rw [hmin, ih]
        omega

/-- For every finite list of caps, there is a pointwise-smaller list whose
total dimension is exactly the available ambient dimension or the original
total demand, whichever is smaller. -/
theorem exists_effective_caps (A B : ℕ) (caps : List ℕ) :
    ∃ effective : List ℕ,
      List.Forall₂ (· ≤ ·) effective caps ∧
      effective.sum = min (A * B) caps.sum := by
  exact ⟨truncateCaps (A * B) caps,
    truncateCaps_le (A * B) caps,
    truncateCaps_sum (A * B) caps⟩

/-- The resulting target dimension never exceeds the ambient dimension. -/
theorem effective_dimension_le_ambient (A B : ℕ) (caps : List ℕ) :
    min (A * B) caps.sum ≤ A * B := by
  exact Nat.min_le_left _ _

/-- The resulting target dimension never exceeds total supplied capacity. -/
theorem effective_dimension_le_demand (A B : ℕ) (caps : List ℕ) :
    min (A * B) caps.sum ≤ caps.sum := by
  exact Nat.min_le_right _ _

/-- A small exact instance useful as a regression check: three two-dimensional
left caps fill a 3-by-2 ambient tensor space. -/
example :
    (truncateCaps (3 * 2) [2, 2, 2]).sum = 6 := by
  norm_num [truncateCaps]

#print axioms truncateCaps_sum
#print axioms exists_effective_caps

end HPGHeterogeneousStar