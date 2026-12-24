import Mathlib

/-!
# HPG v21 — triangle positive-error research
Formal finite-dimensional inequality for the tripartite triangle contraction.

This file proves a weighted Cauchy–Schwarz bound. It does not assume
orthogonality or a condition-number bound on individual branch spaces.
-/

namespace HPGTriangleResearch

variable {A B C : Type*}
variable [Fintype A] [Fintype B] [Fintype C]

def energyAB (x : A × B → ℝ) : ℝ :=
  ∑ a : A, ∑ b : B, (x (a, b)) ^ 2

def energyBC (y : B × C → ℝ) : ℝ :=
  ∑ c : C, ∑ b : B, (y (b, c)) ^ 2

def energyAC (z : A × C → ℝ) : ℝ :=
  ∑ p : A × C, (z p) ^ 2

def massAB (x : A × B → ℝ) : ℝ :=
  ∑ a : A, ∑ b : B, x (a, b)

def massBC (y : B × C → ℝ) : ℝ :=
  ∑ c : C, ∑ b : B, y (b, c)

def massAC (z : A × C → ℝ) : ℝ :=
  ∑ p : A × C, z p

/-- The triangle contraction of three pair-indexed coefficient arrays. -/
def triangleForm (x : A × B → ℝ) (y : B × C → ℝ)
    (z : A × C → ℝ) : ℝ :=
  ∑ p : A × C,
    (∑ b : B, x (p.1, b) * y (b, p.2)) * z p

theorem sum_product_factor (f : A → ℝ) (g : C → ℝ) :
    (∑ a : A, ∑ c : C, f a * g c) =
      (∑ a : A, f a) * (∑ c : C, g c) := by
  calc
    (∑ a : A, ∑ c : C, f a * g c) =
        ∑ a : A, f a * (∑ c : C, g c) := by
          apply Finset.sum_congr rfl
          intro a ha
          rw [← Finset.mul_sum]
    _ = (∑ a : A, f a) * (∑ c : C, g c) := by
          rw [← Finset.sum_mul]

/--
Weighted triangle Cauchy–Schwarz:
the square of the triangle contraction is bounded by the product
of the three pairwise squared energies.
-/
theorem triangleForm_sq_le_energy (x : A × B → ℝ)
    (y : B × C → ℝ) (z : A × C → ℝ) :
    (triangleForm x y z) ^ 2 ≤
      energyAB x * energyBC y * energyAC z := by
  classical
  let u : A × C → ℝ := fun p => ∑ b : B, x (p.1, b) * y (b, p.2)
  have hrow (p : A × C) :
      (u p) ^ 2 ≤
        (∑ b : B, (x (p.1, b)) ^ 2) *
          (∑ b : B, (y (b, p.2)) ^ 2) := by
    simpa [u] using
      (Finset.sum_mul_sq_le_sq_mul_sq (s := Finset.univ)
        (f := fun b : B => x (p.1, b))
        (g := fun b : B => y (b, p.2)))
  have hrows :
      (∑ p : A × C, (u p) ^ 2) ≤ energyAB x * energyBC y := by
    calc
      (∑ p : A × C, (u p) ^ 2) ≤
          ∑ p : A × C,
            (∑ b : B, (x (p.1, b)) ^ 2) *
              (∑ b : B, (y (b, p.2)) ^ 2) := by
                apply Finset.sum_le_sum
                intro p hp
                exact hrow p
      _ = (∑ a : A, ∑ c : C,
            (∑ b : B, (x (a, b)) ^ 2) *
              (∑ b : B, (y (b, c)) ^ 2)) := by
                rw [Fintype.sum_prod_type]
      _ = energyAB x * energyBC y := by
                exact sum_product_factor
                  (f := fun a : A => ∑ b : B, (x (a, b)) ^ 2)
                  (g := fun c : C => ∑ b : B, (y (b, c)) ^ 2)
  have houter :=
    Finset.sum_mul_sq_le_sq_mul_sq (s := (Finset.univ : Finset (A × C)))
      (f := u) (g := fun p : A × C => z p)
  calc
    (triangleForm x y z) ^ 2 =
        (∑ p : A × C, u p * z p) ^ 2 := by
          simp [triangleForm, u]
    _ ≤ (∑ p : A × C, (u p) ^ 2) * energyAC z := by
          simpa [energyAC] using houter
    _ ≤ (energyAB x * energyBC y) * energyAC z := by
          apply mul_le_mul_of_nonneg_right hrows
          unfold energyAC
          exact Finset.sum_nonneg fun p hp => sq_nonneg (z p)
    _ = energyAB x * energyBC y * energyAC z := by ring

theorem square_le_self_of_unit_interval (t : ℝ)
    (h0 : 0 ≤ t) (h1 : t ≤ 1) : t ^ 2 ≤ t := by
  nlinarith

theorem energy_le_massAB (x : A × B → ℝ)
    (h0 : ∀ p, 0 ≤ x p) (h1 : ∀ p, x p ≤ 1) :
    energyAB x ≤ massAB x := by
  unfold energyAB massAB
  apply Finset.sum_le_sum
  intro a ha
  apply Finset.sum_le_sum
  intro b hb
  exact square_le_self_of_unit_interval (x (a, b)) (h0 (a, b)) (h1 (a, b))

theorem energy_le_massBC (y : B × C → ℝ)
    (h0 : ∀ p, 0 ≤ y p) (h1 : ∀ p, y p ≤ 1) :
    energyBC y ≤ massBC y := by
  unfold energyBC massBC
  apply Finset.sum_le_sum
  intro c hc
  apply Finset.sum_le_sum
  intro b hb
  exact square_le_self_of_unit_interval (y (b, c)) (h0 (b, c)) (h1 (b, c))

theorem energy_le_massAC (z : A × C → ℝ)
    (h0 : ∀ p, 0 ≤ z p) (h1 : ∀ p, z p ≤ 1) :
    energyAC z ≤ massAC z := by
  unfold energyAC massAC
  apply Finset.sum_le_sum
  intro p hp
  exact square_le_self_of_unit_interval (z p) (h0 p) (h1 p)

/-- The triangle contraction is nonnegative for nonnegative coefficient arrays. -/
theorem triangleForm_nonneg (x : A × B → ℝ)
    (y : B × C → ℝ) (z : A × C → ℝ)
    (hx : ∀ p, 0 ≤ x p) (hy : ∀ p, 0 ≤ y p) (hz : ∀ p, 0 ≤ z p) :
    0 ≤ triangleForm x y z := by
  unfold triangleForm
  apply Finset.sum_nonneg
  intro p hp
  apply mul_nonneg
  · apply Finset.sum_nonneg
    intro b hb
    exact mul_nonneg (hx (p.1, b)) (hy (b, p.2))
  · exact hz p

/--
If three coefficient arrays take values in [0,1] and each has total mass
at most M, then their triangle contraction T satisfies 0 ≤ T and T² ≤ M³.
-/
theorem fractional_triangle_bound
    (x : A × B → ℝ) (y : B × C → ℝ) (z : A × C → ℝ)
    (M : ℝ)
    (hx0 : ∀ p, 0 ≤ x p) (hx1 : ∀ p, x p ≤ 1)
    (hy0 : ∀ p, 0 ≤ y p) (hy1 : ∀ p, y p ≤ 1)
    (hz0 : ∀ p, 0 ≤ z p) (hz1 : ∀ p, z p ≤ 1)
    (hxm : massAB x ≤ M)
    (hym : massBC y ≤ M)
    (hzm : massAC z ≤ M) :
    0 ≤ triangleForm x y z ∧ (triangleForm x y z) ^ 2 ≤ M ^ 3 := by
  have hnonneg := triangleForm_nonneg x y z hx0 hy0 hz0
  have hEx := energy_le_massAB x hx0 hx1
  have hEy := energy_le_massBC y hy0 hy1
  have hEz := energy_le_massAC z hz0 hz1
  have hmX : 0 ≤ massAB x := by
    unfold massAB
    exact Finset.sum_nonneg fun a ha =>
      Finset.sum_nonneg fun b hb => hx0 (a, b)
  have hmY : 0 ≤ massBC y := by
    unfold massBC
    exact Finset.sum_nonneg fun c hc =>
      Finset.sum_nonneg fun b hb => hy0 (b, c)
  have hmZ : 0 ≤ massAC z := by
    unfold massAC
    exact Finset.sum_nonneg fun p hp => hz0 p
  have hM : 0 ≤ M := le_trans hmX hxm
  have hE0y : 0 ≤ energyBC y := by
    unfold energyBC
    exact Finset.sum_nonneg fun c hc =>
      Finset.sum_nonneg fun b hb => sq_nonneg (y (b, c))
  have hE0z : 0 ≤ energyAC z := by
    unfold energyAC
    exact Finset.sum_nonneg fun p hp => sq_nonneg (z p)
  have hxy : energyAB x * energyBC y ≤ M * M := by
    calc
      energyAB x * energyBC y ≤ massAB x * massBC y :=
        mul_le_mul hEx hEy hE0y hmX
      _ ≤ M * M := mul_le_mul hxm hym hmY hM
  have hxyzA :
      (energyAB x * energyBC y) * energyAC z ≤
        (M * M) * massAC z :=
    mul_le_mul hxy hEz hE0z (by positivity)
  have hxyz :
      (energyAB x * energyBC y) * energyAC z ≤ (M * M) * M := by
    calc
      (energyAB x * energyBC y) * energyAC z ≤
          (M * M) * massAC z := by simpa [mul_assoc] using hxyzA
      _ ≤ (M * M) * M :=
        mul_le_mul_of_nonneg_left hzm (by positivity)
  constructor
  · exact hnonneg
  · calc
      (triangleForm x y z) ^ 2 ≤
          energyAB x * energyBC y * energyAC z :=
        triangleForm_sq_le_energy x y z
      _ ≤ (M * M) * M := by simpa [mul_assoc] using hxyz
      _ = M ^ 3 := by ring

#print axioms triangleForm_sq_le_energy
#print axioms fractional_triangle_bound

end HPGTriangleResearch


namespace HPGTriangleResearch

/--
Normalized form of the finite-array estimate. If each leaf's total
projection mass is at most m*d, then the normalized captured fraction
T/d^3 satisfies (T/d^3)^2 ≤ (m/d)^3.
-/
theorem normalized_capture_square_le (T m d : ℝ) (hd : 0 < d)
    (hT : T ^ 2 ≤ (m * d) ^ 3) :
    (T / d ^ 3) ^ 2 ≤ (m / d) ^ 3 := by
  calc
    (T / d ^ 3) ^ 2 = T ^ 2 / (d ^ 3) ^ 2 := by rw [div_pow]
    _ ≤ (m * d) ^ 3 / (d ^ 3) ^ 2 :=
      div_le_div_of_nonneg_right hT (sq_nonneg (d ^ 3))
    _ = (m / d) ^ 3 := by
      field_simp
      ring

#print axioms normalized_capture_square_le

end HPGTriangleResearch