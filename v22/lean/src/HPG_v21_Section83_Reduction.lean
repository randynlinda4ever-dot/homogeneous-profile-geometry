import Mathlib

/-!
# HPG v21 TASK-001: Exact weighted reduction used in §83

This file isolates the algebraic reduction from the weighted half-tour
inequality to the common spectral bound in §83. It does NOT prove Zhou's
spectral mass inequality. That is an explicit independent input.

It also gives a small abstract price table showing that pseudometric
triangle inequalities and the three-site half-tour bound alone do not
imply the missing mass inequality. The table is not claimed to arise from
a spectral point.
-/

namespace HPGSection83

/--
The exact scalar reduction in §83.

v is the weighted sum of three-site demand prices,
a = sum_i w_i (W-w_i) d_i is the private-wire charge,
and D is the weighted pair-distance sum.

The hypotheses 2v ≤ a+D and D≤a are respectively the weighted
half-tour estimate and routing through the center. The conclusion is
v - (1-α)a ≤ αD.
-/
theorem weighted_net_price_reduction
    (v a D α : ℝ)
    (hHalfTour : 2 * v ≤ a + D)
    (hRoute : D ≤ a)
    (hAlphaHalf : α ≤ 1 / 2) :
    v - (1 - α) * a ≤ α * D := by
  have hCoeff : α - 1 / 2 ≤ 0 := by linarith
  have hWeighted : (α - 1 / 2) * a ≤ (α - 1 / 2) * D :=
    mul_le_mul_of_nonpos_left hRoute hCoeff
  calc
    v - (1 - α) * a ≤ (a + D) / 2 - (1 - α) * a := by linarith
    _ = D / 2 + (α - 1 / 2) * a := by ring
    _ ≤ D / 2 + (α - 1 / 2) * D :=
      add_le_add_left hWeighted _
    _ = α * D := by ring

/-- Balanced-mass specialization of Zhou's mass inequality. -/
theorem balanced_mass_cap
    (D W T : ℝ) (hMass : 4 * D ≤ W ^ 2 * T) :
    D ≤ (W ^ 2 / 4) * T := by
  nlinarith

/-- Dominant-leaf specialization once the mass inequality supplies this cap. -/
theorem dominant_mass_cap
    (D W w T : ℝ) (hMass : 4 * D ≤ 4 * w * (W - w) * T) :
    D ≤ w * (W - w) * T := by
  nlinarith

/--
Combining the weighted reduction with a generic mass cap. This is the
weighted §83 upper-bound mechanism, conditional exactly on the mass cap.
-/
theorem section83_upper_bound_of_mass_cap
    (v a D α cap T : ℝ)
    (hHalfTour : 2 * v ≤ a + D)
    (hRoute : D ≤ a)
    (hAlphaNonneg : 0 ≤ α)
    (hAlphaHalf : α ≤ 1 / 2)
    (hMass : D ≤ cap * T) :
    v - (1 - α) * a ≤ α * cap * T := by
  have hRed := weighted_net_price_reduction v a D α
    hHalfTour hRoute hAlphaHalf
  calc
    v - (1 - α) * a ≤ α * D := hRed
    _ ≤ α * (cap * T) :=
      mul_le_mul_of_nonneg_left hMass hAlphaNonneg
    _ = α * cap * T := by ring

/-! ## A finite toy obstruction to replacing the mass inequality -/

/-- Four sites: one center and three leaves. -/
abbrev Site := Fin 4

/-- Equilateral wire table: zero on the diagonal, one off the diagonal. -/
def toyWire (i j : Site) : ℝ := if i = j then 0 else 1

/-- The three leaves are sites 1, 2 and 3. -/
def toyLeaf (i : Fin 3) : Site := Fin.succ i

/-- The toy full shared price and all toy three-site shared prices. -/
noncomputable def toySharedPrice : ℝ := 5 / 4

theorem toyWire_nonneg (i j : Site) : 0 ≤ toyWire i j := by
  by_cases h : i = j <;> simp [toyWire, h]

theorem toyWire_symm (i j : Site) : toyWire i j = toyWire j i := by
  by_cases h : i = j <;> simp [toyWire, h, eq_comm]

/-- The toy wire table is a genuine pseudometric. -/
theorem toyWire_triangle (i j k : Site) :
    toyWire i k ≤ toyWire i j + toyWire j k := by
  by_cases hij : i = j
  · subst j
    simp [toyWire]
  · by_cases hjk : j = k
    · subst k
      simp [toyWire, hij]
    · by_cases hik : i = k
      · subst k
        simp [toyWire, hij, Ne.symm hij]
      · simp [toyWire, hij, hjk, hik]

/-- Every center-leaf-leaf triple satisfies the local half-tour bound. -/
theorem toy_half_tour (i j : Fin 3) (hij : i ≠ j) :
    2 * toySharedPrice ≤
      toyWire 0 (toyLeaf i) +
      toyWire 0 (toyLeaf j) +
      toyWire (toyLeaf i) (toyLeaf j) := by
  have hleft : (0 : Site) ≠ toyLeaf i := by
    intro h
    have hv := congrArg Fin.val h
    simp [toyLeaf] at hv
  have hright : (0 : Site) ≠ toyLeaf j := by
    intro h
    have hv := congrArg Fin.val h
    simp [toyLeaf] at hv
  have hleaf : toyLeaf i ≠ toyLeaf j := by
    intro h
    have hv' : i.val = j.val := by
      simpa [toyLeaf] using congrArg Fin.val h
    exact hij (Fin.ext hv')
  norm_num [toySharedPrice, toyWire, hleft, hright, hleaf]

/-- Uniform-mass value of the weighted pair-distance objective on the leaves. -/
noncomputable def toyUniformMass : ℝ :=
  4 * ((1 / 3 : ℝ) * (1 / 3) +
       (1 / 3 : ℝ) * (1 / 3) +
       (1 / 3 : ℝ) * (1 / 3))

/--
The local metric and half-tour constraints do not force the spectral mass
inequality: uniform leaf mass asks for 4/3, but the toy full price is 5/4.
This is an abstract countermodel to that implication, not a spectral point.
-/
theorem toy_mass_inequality_fails :
    toySharedPrice < toyUniformMass := by
  norm_num [toySharedPrice, toyUniformMass]

#print axioms weighted_net_price_reduction
#print axioms section83_upper_bound_of_mass_cap
#print axioms toyWire_triangle
#print axioms toy_half_tour
#print axioms toy_mass_inequality_fails

end HPGSection83