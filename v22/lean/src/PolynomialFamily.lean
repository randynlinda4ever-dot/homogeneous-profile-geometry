import General
import Mathlib

set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

/-!
# HPG finite-n polynomial calibration model

For each subject, the observed response is a polynomial of degree at most n.
The shared target is its coefficient of degree n; all lower coefficients are
subject-specific nuisance terms. Two different targets therefore differ by a
nonzero degree-n polynomial, so their agreement inputs are among at most n
roots. Conversely, a monic polynomial with any chosen anchor set as roots
constructs a pair of worlds attaining the n-anchor agreement bound.

This supplies a concrete all-n realization of HPGFiniteN.CalibratedFamily.
-/

namespace HPGPolynomial

noncomputable section

open Polynomial

variable {S I : Type} [Fintype I]

/-- A product of one monic linear factor for each distinct anchor
has degree equal to the number of anchors. -/
theorem linear_factor_product_natDegree (A : Finset ℝ) :
    (∏ x ∈ A, (Polynomial.X - Polynomial.C x)).natDegree = A.card := by
  classical
  induction A using Finset.induction with
  | empty =>
      simp
  | @insert a A ha ih =>
      rw [Finset.prod_insert ha]
      have hm1 : (Polynomial.X - Polynomial.C a).Monic :=
        Polynomial.monic_X_sub_C a
      have hm2 : (∏ x ∈ A, (Polynomial.X - Polynomial.C x)).Monic :=
        Polynomial.monic_prod_of_monic A
          (fun x => Polynomial.X - Polynomial.C x)
          (by
            intro x hx
            exact Polynomial.monic_X_sub_C x)
      rw [Polynomial.Monic.natDegree_mul hm1 hm2]
      rw [Polynomial.natDegree_X_sub_C, ih, Finset.card_insert_of_notMem ha]
      omega

/-- The monic degree-n polynomial that vanishes at every member of A.
The factor X^(n - |A|) pads the degree without adding any new nuisance
parameters; repeated roots are allowed. -/
def anchorPolynomial (n : ℕ) (A : Finset ℝ) : Polynomial ℝ :=
  (∏ x ∈ A, (Polynomial.X - Polynomial.C x)) *
    Polynomial.X ^ (n - A.card)

theorem anchorPolynomial_monic (n : ℕ) (A : Finset ℝ) :
    (anchorPolynomial n A).Monic := by
  unfold anchorPolynomial
  apply Polynomial.Monic.mul
  · exact Polynomial.monic_prod_of_monic A
      (fun x => Polynomial.X - Polynomial.C x)
      (by
        intro x hx
        exact Polynomial.monic_X_sub_C x)
  · exact Polynomial.monic_X_pow _

theorem anchorPolynomial_natDegree (n : ℕ) (A : Finset ℝ)
    (hA : A.card ≤ n) :
    (anchorPolynomial n A).natDegree = n := by
  have hprodMono :
      (∏ x ∈ A, (Polynomial.X - Polynomial.C x)).Monic :=
    Polynomial.monic_prod_of_monic A
      (fun x => Polynomial.X - Polynomial.C x)
      (by
        intro x hx
        exact Polynomial.monic_X_sub_C x)
  have hpowMono :
      ((Polynomial.X : Polynomial ℝ) ^ (n - A.card)).Monic :=
    Polynomial.monic_X_pow (n - A.card)
  have hprodDegree := linear_factor_product_natDegree A
  calc
    (anchorPolynomial n A).natDegree =
        ((∏ x ∈ A, (Polynomial.X - Polynomial.C x)) *
          Polynomial.X ^ (n - A.card)).natDegree := rfl
    _ = (∏ x ∈ A, (Polynomial.X - Polynomial.C x)).natDegree +
        (Polynomial.X ^ (n - A.card)).natDegree :=
      Polynomial.Monic.natDegree_mul hprodMono hpowMono
    _ = A.card + (n - A.card) := by
      rw [hprodDegree]
      simp [Polynomial.natDegree_pow, Polynomial.natDegree_X]
    _ = n := by omega

theorem anchorPolynomial_coeff (n : ℕ) (A : Finset ℝ)
    (hA : A.card ≤ n) :
    (anchorPolynomial n A).coeff n = 1 := by
  have hdeg := anchorPolynomial_natDegree n A hA
  calc
    (anchorPolynomial n A).coeff n =
        (anchorPolynomial n A).coeff (anchorPolynomial n A).natDegree := by
          rw [hdeg]
    _ = (anchorPolynomial n A).leadingCoeff := Polynomial.coeff_natDegree
    _ = 1 := Polynomial.Monic.def.mp (anchorPolynomial_monic n A)

theorem anchorPolynomial_eval (n : ℕ) (A : Finset ℝ)
    {x : ℝ} (hx : x ∈ A) :
    (anchorPolynomial n A).eval x = 0 := by
  unfold anchorPolynomial
  rw [Polynomial.eval_mul, Polynomial.eval_prod]
  have hzero :
      (∏ y ∈ A, (Polynomial.X - Polynomial.C y).eval x) = 0 := by
    apply Finset.prod_eq_zero_iff.mpr
    exact ⟨x, hx, by simp⟩
  rw [hzero]
  simp

/-- A possible world is a subject-indexed polynomial response whose
degree-n coefficient is the shared binary target. -/
structure PolynomialWorld (n : ℕ) (S : Type) where
  target : Bool
  polynomial : S → Polynomial ℝ
  degree_le : ∀ s, (polynomial s).natDegree ≤ n
  target_coeff : ∀ s,
    (polynomial s).coeff n = if target then 1 else 0

def response (n : ℕ) (w : PolynomialWorld n S) (s : S) (x : ℝ) : ℝ :=
  (w.polynomial s).eval x

/-- The polynomial response family is n-crossing and n-interpolating for
every n, hence is an instance of the abstract finite-n HPG theorem. -/
def polynomialFamily (n : ℕ) :
    HPGFiniteN.CalibratedFamily n Bool S ℝ I where
  World := PolynomialWorld n S
  target := PolynomialWorld.target
  response := response n
  crossing_bound := by
    intro q w₁ w₂ s htarget
    let p : Polynomial ℝ := w₁.polynomial s - w₂.polynomial s
    have hpCoeff : p.coeff n ≠ 0 := by
      dsimp [p]
      rw [Polynomial.coeff_sub, w₁.target_coeff s, w₂.target_coeff s]
      cases h₁ : w₁.target with
      | false =>
        cases h₂ : w₂.target with
        | false => exact False.elim (htarget (by rw [h₁, h₂]))
        | true => norm_num
      | true =>
        cases h₂ : w₂.target with
        | false => norm_num
        | true => exact False.elim (htarget (by rw [h₁, h₂]))
    have hpNe : p ≠ 0 := by
      intro hp
      have hz : p.coeff n = 0 := by simp [hp]
      exact hpCoeff hz
    have hpDegreeLe : p.natDegree ≤ n := by
      dsimp [p]
      exact le_trans (Polynomial.natDegree_sub_le _ _)
        (max_le (w₁.degree_le s) (w₂.degree_le s))
    have hpDegree : p.natDegree = n :=
      Polynomial.eq_natDegree_of_le_mem_support hpDegreeLe
        (Polynomial.mem_support_iff.mpr hpCoeff)
    have hroots :
        (HPGFiniteN.agreeingInputs (response n) q w₁ w₂ s).val
          ⊆ p.roots := by
      intro x hx
      have heq := (Finset.mem_filter.mp hx).2
      have hroot : p.eval x = 0 := by
        dsimp [p, response] at *
        rw [Polynomial.eval_sub]
        linarith
      exact (Polynomial.mem_roots').2
        ⟨hpNe, (Polynomial.IsRoot.def).2 hroot⟩
    calc
      (HPGFiniteN.agreeingInputs (response n) q w₁ w₂ s).card
          ≤ p.natDegree :=
        Polynomial.card_le_degree_of_subset_roots hroots
      _ = n := hpDegree
  interpolate_anchors := by
    intro q A hsize
    let wTrue : PolynomialWorld n S :=
      { target := true
        polynomial := fun s => anchorPolynomial n (A s)
        degree_le := fun s => by
          rw [anchorPolynomial_natDegree n (A s) (hsize s)]
        target_coeff := fun s =>
          anchorPolynomial_coeff n (A s) (hsize s) }
    let wFalse : PolynomialWorld n S :=
      { target := false
        polynomial := fun _ => 0
        degree_le := fun _ => by simp
        target_coeff := fun _ => by simp }
    have htargets : wTrue.target ≠ wFalse.target := by
      change true ≠ false
      decide
    refine ⟨wTrue, wFalse, htargets, ?_⟩
    intro s x hx
    simp [response, wTrue, wFalse, anchorPolynomial_eval n (A s) hx]

#print axioms anchorPolynomial_natDegree
#print axioms anchorPolynomial_eval
#print axioms polynomialFamily

end
end HPGPolynomial