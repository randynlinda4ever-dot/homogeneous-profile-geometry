import Mathlib

set_option synthInstance.maxHeartbeats 1000000

/-!
# HPG Agent-3: algebraicity of finite polynomial witnesses

A rational polynomial system with a complex solution has a solution in the
relative algebraic closure of Q inside C. This is the general algebraicity
step needed before choosing a finite Galois extension for HPG tree-tensor
decompositions.

The proof uses the weak Nullstellensatz already formalized in Mathlib.
-/

namespace HPG.Algebraicity

/--
If finitely many polynomials over Q have a common complex zero, then they have
a common zero whose coordinates are algebraic over Q. The variable set and
polynomial equations are unchanged.
-/
theorem rationalSystem_has_algebraic_solution
    {m n : ℕ}
    (f : Fin m → MvPolynomial (Fin n) ℚ)
    (x : Fin n → ℂ)
    (hx : ∀ j, MvPolynomial.eval₂ (algebraMap ℚ ℂ) x (f j) = 0) :
    ∃ y : Fin n → algebraicClosure ℚ ℂ,
      ∀ j, MvPolynomial.eval y
        (MvPolynomial.map (algebraMap ℚ (algebraicClosure ℚ ℂ)) (f j)) = 0 := by
  classical
  let K := algebraicClosure ℚ ℂ
  letI : IsAlgClosure ℚ K := algebraicClosure.isAlgClosure ℚ ℂ
  letI : IsAlgClosed K := (algebraicClosure.isAlgClosure ℚ ℂ).isAlgClosed
  let ι : K →+* ℂ := algebraMap K ℂ
  let mapped : Fin m → MvPolynomial (Fin n) K :=
    fun j => MvPolynomial.map (algebraMap ℚ K) (f j)
  let I : Ideal (MvPolynomial (Fin n) K) := Ideal.span (Set.range mapped)
  let ev : MvPolynomial (Fin n) K →+* ℂ := MvPolynomial.eval₂Hom ι x
  have hcomp : ι.comp (algebraMap ℚ K) = algebraMap ℚ ℂ := by
    ext q
    simp [ι, K]
  have hker : I ≤ RingHom.ker ev := by
    apply Ideal.span_le.2
    rintro p ⟨j, rfl⟩
    change MvPolynomial.eval₂ ι x (MvPolynomial.map (algebraMap ℚ K) (f j)) = 0
    rw [MvPolynomial.eval₂_map, hcomp]
    exact hx j
  have hI_ne_top : I ≠ ⊤ := by
    intro hTop
    have hOne : (1 : MvPolynomial (Fin n) K) ∈ I := by
      rw [hTop]
      simp
    have hEval : ev 1 = 0 := hker hOne
    have hEvalOne : ev 1 = (1 : ℂ) := ev.map_one
    exact one_ne_zero (hEvalOne.symm.trans hEval)
  obtain ⟨J, hJmax, hIJ⟩ := Ideal.exists_le_maximal I hI_ne_top
  obtain ⟨y, hy⟩ :=
    (MvPolynomial.isMaximal_iff_eq_vanishingIdeal_singleton J).mp hJmax
  refine ⟨y, ?_⟩
  intro j
  have hgen : mapped j ∈ I := by
    apply Ideal.subset_span
    exact ⟨j, rfl⟩
  have hJmem : mapped j ∈ J := hIJ hgen
  rw [hy] at hJmem
  exact (MvPolynomial.mem_vanishingIdeal_singleton_iff y (mapped j)).mp hJmem

#print axioms rationalSystem_has_algebraic_solution

end HPG.Algebraicity