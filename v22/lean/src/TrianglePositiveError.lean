import Mathlib

/-!
# HPG v21: finite-n weighted balanced-cut extension

This file formalizes the elementary all-n construction used in the proposed
extension of §§83–84, and the rate-equality deduction from the three rate
inequalities supplied by the dossier.

Important boundary:
* The integer-weight construction and its balanced cut are proved here.
* The exact-rate spectral upper bound (§83), positive-error cut lower bound
  (§70/§84), and monotonicity of approximate versus exact rate are explicit
  hypotheses in RateCertificate. They are not re-proved by this file.
* In particular, this file does NOT settle the separate equal-weight
  three-leaf positive-error problem in §146.
-/

namespace HPGTrianglePositiveError

/-- For odd n, give leaf 0 weight two; all other leaves have weight one.
For even n, every leaf has weight one. -/
def leafWeight (n i : ℕ) : ℕ :=
  1 + if i = 0 then n % 2 else 0

/-- Total weight of the n-leaf construction. -/
def totalWeight (n : ℕ) : ℕ :=
  n + n % 2

/-- A balanced set of leaves:
* if n is even, take the first n/2 leaves;
* if n is odd, omit the weight-two leaf and take (n+1)/2 unit leaves. -/
def balancedLeaves (n : ℕ) : Finset ℕ :=
  if n % 2 = 0 then
    Finset.range (n / 2)
  else
    (Finset.range ((n + 1) / 2)).image (fun i => i + 1)

/-- The unique possible extra unit in the total weight is located at leaf 0. -/
theorem sum_zero_indicator (n : ℕ) (hn : 0 < n) :
    (∑ i ∈ Finset.range n, (if i = 0 then n % 2 else 0)) = n % 2 := by
  classical
  have hzero : 0 ∈ Finset.range n := by simp [hn]
  rw [Finset.sum_eq_single 0]
  · simp
  · intro b hb hb0
    simp [hb0]
  · intro hnot
    exact (hnot hzero).elim

/-- The total leaf weight is exactly n for even n and n+1 for odd n. -/
theorem totalWeight_eq_sum (n : ℕ) (hn : 0 < n) :
    (∑ i ∈ Finset.range n, leafWeight n i) = totalWeight n := by
  calc
    (∑ i ∈ Finset.range n, leafWeight n i)
        = (∑ i ∈ Finset.range n, (1 : ℕ)) +
          (∑ i ∈ Finset.range n, (if i = 0 then n % 2 else 0)) := by
            simp [leafWeight, Finset.sum_add_distrib]
    _ = n + n % 2 := by
          simp [sum_zero_indicator n hn]

/-- The selected set has exactly half the total weight. -/
theorem balancedLeaves_card (n : ℕ) :
    (balancedLeaves n).card = totalWeight n / 2 := by
  classical
  by_cases heven : n % 2 = 0
  · simp [balancedLeaves, heven, totalWeight]
  · have hodd : n % 2 = 1 := by omega
    have hinj : Set.InjOn (fun i : ℕ => i + 1)
        (↑(Finset.range ((n + 1) / 2)) : Set ℕ) := by
      intro a ha b hb hab
      exact Nat.add_right_cancel hab
    simp only [balancedLeaves, if_neg heven]
    rw [Finset.card_image_iff.mpr hinj]
    simp [totalWeight, hodd]

/-- Every selected leaf has weight one. -/
theorem balancedLeaves_weight_one (n : ℕ) :
    ∀ i ∈ balancedLeaves n, leafWeight n i = 1 := by
  classical
  intro i hi
  by_cases heven : n % 2 = 0
  · simp [leafWeight, heven]
  · have hodd : n % 2 = 1 := by omega
    have hi' :
        i ∈ (Finset.range ((n + 1) / 2)).image (fun j => j + 1) := by
      simpa [balancedLeaves, heven] using hi
    rcases Finset.mem_image.mp hi' with ⟨j, hj, hji⟩
    subst i
    simp [leafWeight]

/-- The selected leaves carry exactly half the total weight. -/
theorem balancedLeaves_weight_sum (n : ℕ) :
    (∑ i ∈ balancedLeaves n, leafWeight n i) = totalWeight n / 2 := by
  calc
    (∑ i ∈ balancedLeaves n, leafWeight n i)
        = ∑ i ∈ balancedLeaves n, (1 : ℕ) := by
            apply Finset.sum_congr rfl
            intro i hi
            exact balancedLeaves_weight_one n i hi
    _ = (balancedLeaves n).card := by simp
    _ = totalWeight n / 2 := balancedLeaves_card n

/-- No leaf carries more than half the total weight. -/
theorem leafWeight_le_half_total (n : ℕ) (hn : 2 ≤ n)
    (i : ℕ) :
    2 * leafWeight n i ≤ totalWeight n := by
  by_cases hi : i = 0 <;>
    simp [leafWeight, totalWeight, hi] <;> omega

/-- The explicit finite-n construction has positive integer weights,
a balanced subset, and no individual weight exceeding half the total. -/
theorem exists_balanced_weight_profile (n : ℕ) (hn : 2 ≤ n) :
    ∃ w : ℕ → ℕ, ∃ S : Finset ℕ,
      (∀ i ∈ Finset.range n, 0 < w i) ∧
      (∀ i ∈ Finset.range n, 2 * w i ≤ totalWeight n) ∧
      S ⊆ Finset.range n ∧
      (∑ i ∈ Finset.range n, w i) = totalWeight n ∧
      2 * (∑ i ∈ S, w i) = totalWeight n := by
  refine ⟨leafWeight n, balancedLeaves n, ?_, ?_, ?_, ?_, ?_⟩
  · intro i hi
    simp [leafWeight]
  · intro i hi
    exact leafWeight_le_half_total n hn i
  · classical
    by_cases heven : n % 2 = 0
    · simp only [balancedLeaves, if_pos heven]
      exact Finset.range_mono (by omega)
    · have hodd : n % 2 = 1 := by omega
      intro i hi
      simp only [balancedLeaves, if_neg heven] at hi
      rcases Finset.mem_image.mp hi with ⟨j, hj, hji⟩
      subst i
      simp only [Finset.mem_range]
      have hdecomp : n = 2 * (n / 2) + 1 := by omega
      have hjbound : j ≤ n / 2 := by
        rw [hdecomp] at hj
        norm_num at hj
        omega
      omega
  · exact totalWeight_eq_sum n (by omega)
  · rw [balancedLeaves_weight_sum n]
    unfold totalWeight
    omega

/-- The cut contribution in the weighted pair-label problem is half the
total weight crossing the cut. If the two sides each carry W/2 weight,
this is W^2/8. -/
noncomputable def balancedCutValue (W A : ℝ) : ℝ :=
  A * (W - A) / 2

theorem balanced_cut_value (W A : ℝ) (hhalf : 2 * A = W) :
    balancedCutValue W A = W ^ 2 / 8 := by
  unfold balancedCutValue
  rw [show W - A = A by linarith]
  rw [show W = 2 * A by linarith]
  ring

/-- Abstract hypotheses corresponding exactly to the three rate comparisons
used in §§83–84:
  cut lower bound:       W^2/8 ≤ rPlus
  approximation ≤ exact: rPlus ≤ rExact
  weighted spectral upper bound: rExact ≤ W^2/8

These are hypotheses, not opaque Lean axioms. -/
structure RateCertificate (n : ℕ) where
  rPlus : ℝ
  rExact : ℝ
  cut_lower : ((totalWeight n : ℝ) ^ 2) / 8 ≤ rPlus
  positive_le_exact : rPlus ≤ rExact
  weighted_exact_upper : rExact ≤ ((totalWeight n : ℝ) ^ 2) / 8

/-- Once the §83 spectral upper bound and §84 cut lower bound apply,
the positive-error and exact rates coincide. -/
theorem rate_equality_of_certificate (n : ℕ)
    (C : RateCertificate n) :
    C.rPlus = C.rExact ∧
      C.rExact = ((totalWeight n : ℝ) ^ 2) / 8 := by
  have hcut := C.cut_lower
  have hmon := C.positive_le_exact
  have hup := C.weighted_exact_upper
  constructor
  · exact le_antisymm hmon (le_trans hup hcut)
  · exact le_antisymm hup (le_trans hcut hmon)
     
/-- All-n conditional theorem: the equality deduction is uniform for every
integer n ≥ 2 for which the dossier's two mathematical bounds apply. -/
theorem all_n_rate_equality (n : ℕ)
    (C : RateCertificate n) :
    C.rPlus = C.rExact ∧
      C.rExact = ((totalWeight n : ℝ) ^ 2) / 8 :=
  rate_equality_of_certificate n C

/-- Closed form of the rate in the constructed family:
n^2/8 for even n, and (n+1)^2/8 for odd n. -/
theorem totalWeight_closed_form (n : ℕ) :
    totalWeight n =
      if n % 2 = 0 then n else n + 1 := by
  unfold totalWeight
  by_cases h : n % 2 = 0
  · simp [h]
  · simp [h]
    omega

theorem all_n_rate_formula (n : ℕ)
    (C : RateCertificate n) :
    C.rPlus = C.rExact ∧
      C.rExact =
        (if n % 2 = 0 then (n : ℝ) else (n + 1 : ℝ)) ^ 2 / 8 := by
  obtain ⟨h₁, h₂⟩ := all_n_rate_equality n C
  constructor
  · exact h₁
  · rw [h₂, totalWeight_closed_form]
    simp

#print axioms exists_balanced_weight_profile
#print axioms balanced_cut_value
#print axioms rate_equality_of_certificate
#print axioms all_n_rate_formula

end HPGTrianglePositiveError