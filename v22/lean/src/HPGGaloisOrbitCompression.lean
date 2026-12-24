import Mathlib

set_option linter.unusedSectionVars false

/-!
# HPG Agent-3: orbit-compressed Galois stabilization

A finite group acts linearly over Q on a rational vector space. The target is
fixed, and a fixed n-term decomposition is acted on termwise. Instead of
averaging over all |G| group elements with repetitions, average over the
distinct orbit of the *whole ordered decomposition*. If that orbit has m
elements, this produces a stable decomposition with exactly m*n terms.

This is an abstract representation theorem. The concrete HPG application must
supply: (i) a finite Galois extension containing all algebraic factor entries;
(ii) coefficientwise Galois action on local arrays; (iii) equivariance of
tree contraction; and (iv) closure of each cap class under nonzero rational
scaling. The theorem itself proves the orbit-compression/averaging step.
-/

namespace HPGGaloisOrbitCompression

variable {G V Cap : Type*}
variable [Group G] [Fintype G] [DecidableEq G]
variable [AddCommGroup V] [Module ℚ V] [DecidableEq V]
variable (ρ : G →* (V ≃ₗ[ℚ] V))
variable {n : ℕ}
variable (terms : Fin n → V) (target : V)

/-- The action of g on each summand of the original decomposition. -/
def conjugateList (g : G) : Fin n → V :=
  fun i => (ρ g) (terms i)

/-- The distinct orbit of the whole decomposition. Repeated group elements
that produce the same decomposition appear only once. -/
noncomputable def decompositionOrbit : Finset (Fin n → V) := by
  classical
  exact Finset.univ.image (fun g => conjugateList ρ terms g)

/-- If the original list sums to a G-fixed target, every conjugate list also
sums to that same target. -/
theorem conjugateList_sum
    (hDecomp : (∑ i : Fin n, terms i) = target)
    (hFixed : ∀ g : G, (ρ g) target = target)
    (g : G) :
    (∑ i : Fin n, conjugateList ρ terms g i) = target := by
  calc
    (∑ i : Fin n, conjugateList ρ terms g i) =
        (ρ g) (∑ i : Fin n, terms i) := by
          simp [conjugateList]
    _ = (ρ g) target := by rw [hDecomp]
    _ = target := hFixed g

/-- Every member of the decomposition orbit still sums to the target. -/
theorem orbit_member_sum
    (hDecomp : (∑ i : Fin n, terms i) = target)
    (hFixed : ∀ g : G, (ρ g) target = target)
    (D : Fin n → V) (hD : D ∈ decompositionOrbit ρ terms) :
    (∑ i : Fin n, D i) = target := by
  classical
  rcases Finset.mem_image.mp hD with ⟨g, hg, hEq⟩
  rw [← hEq]
  exact conjugateList_sum ρ terms target hDecomp hFixed g

/-- The distinct orbit is invariant under the G action. -/
theorem orbit_invariant
    (h : G) (D : Fin n → V)
    (hD : D ∈ decompositionOrbit ρ terms) :
    conjugateList ρ D h ∈ decompositionOrbit ρ terms := by
  classical
  rcases Finset.mem_image.mp hD with ⟨g, hg, hEq⟩
  rw [← hEq]
  apply Finset.mem_image.mpr
  refine ⟨h * g, Finset.mem_univ _, ?_⟩
  funext i
  simp [conjugateList, map_mul]

/-- The orbit is nonempty, since it contains the original list. -/
theorem decompositionOrbit_nonempty :
    (decompositionOrbit ρ terms).Nonempty := by
  classical
  refine ⟨conjugateList ρ terms 1, ?_⟩
  apply Finset.mem_image.mpr
  exact ⟨1, Finset.mem_univ _, by funext i; simp⟩

/-- Nonzero rational averaging coefficient for the distinct decomposition orbit. -/
noncomputable def orbitAverageCoefficient : ℚ :=
  ((decompositionOrbit ρ terms).card : ℚ)⁻¹

/-- A term in the orbit-compressed averaged decomposition. -/
structure CappedTerm (Cap V : Type*) where
  capLabel : Cap
  value : V

/-- Construct one averaged capped term for each orbit decomposition and
each original summand position. -/
noncomputable def averagedCappedTerm
    (cap : Fin n → Cap)
    (D : Fin n → V) (i : Fin n) : CappedTerm Cap V :=
  { capLabel := cap i
    value := orbitAverageCoefficient ρ terms • D i }

/-- Orbit averaging does not change the cap label at a fixed term position. -/
theorem averagedCap_preserved
    (cap : Fin n → Cap) (D : Fin n → V) (i : Fin n) :
    (averagedCappedTerm ρ terms cap D i).capLabel = cap i := rfl

/-- Applying a group element to an averaged term is the term at the
correspondingly translated decomposition-orbit index. Its cap label is
unchanged. -/
theorem averagedTerm_equivariant
    (cap : Fin n → Cap) (h : G) (D : Fin n → V) (i : Fin n) :
    (averagedCappedTerm ρ terms cap D i).capLabel =
      (averagedCappedTerm ρ terms cap (conjugateList ρ D h) i).capLabel ∧
    (ρ h) (averagedCappedTerm ρ terms cap D i).value =
      (averagedCappedTerm ρ terms cap (conjugateList ρ D h) i).value := by
  constructor
  · rfl
  · simp [averagedCappedTerm, orbitAverageCoefficient, conjugateList, map_smul]

/-- The orbit-compressed averaged decomposition exactly reconstructs target.
Its terms are indexed by the distinct decomposition orbit times Fin n. -/
theorem orbitCompressed_average_sum
    (cap : Fin n → Cap)
    (hDecomp : (∑ i : Fin n, terms i) = target)
    (hFixed : ∀ g : G, (ρ g) target = target) :
    (∑ D ∈ decompositionOrbit ρ terms,
      ∑ i : Fin n, (averagedCappedTerm ρ terms cap D i).value) = target := by
  classical
  let O := decompositionOrbit ρ terms
  let c : ℚ := orbitAverageCoefficient ρ terms
  have hpos : 0 < O.card := Finset.card_pos.mpr
    (decompositionOrbit_nonempty ρ terms)
  have hcard : (O.card : ℚ) ≠ 0 := by
    exact_mod_cast (Nat.ne_of_gt hpos)
  calc
    (∑ D ∈ O,
      ∑ i : Fin n, (averagedCappedTerm ρ terms cap D i).value)
        = ∑ D ∈ O, c • (∑ i : Fin n, D i) := by
            apply Finset.sum_congr rfl
            intro D hD
            simp only [averagedCappedTerm, c, orbitAverageCoefficient]
            rw [Finset.smul_sum]
    _ = ∑ D ∈ O, c • target := by
          apply Finset.sum_congr rfl
          intro D hD
          rw [orbit_member_sum ρ terms target hDecomp hFixed D hD]
    _ = (O.card : ℚ) • (c • target) := by
          calc
            (∑ D ∈ O, c • target) = O.card • (c • target) := by simp
            _ = (O.card : ℚ) • (c • target) :=
              (Nat.cast_smul_eq_nsmul ℚ O.card (c • target)).symm
    _ = target := by
          have hc : (O.card : ℚ) * c = 1 := by
            dsimp [c, orbitAverageCoefficient, O]
            exact mul_inv_cancel₀ hcard
          rw [smul_smul, hc, one_smul]

/-- Exact term count of the compressed construction: m*n where m is the
number of distinct conjugate decompositions (not necessarily |G|). -/
theorem orbitCompressed_term_count :
    (decompositionOrbit ρ terms ×ˢ (Finset.univ : Finset (Fin n))).card =
      (decompositionOrbit ρ terms).card * n := by
  simp

/-- The orbit compression never uses more decompositions than group elements. -/
theorem orbit_card_le_group_card :
    (decompositionOrbit ρ terms).card ≤ Fintype.card G := by
  classical
  unfold decompositionOrbit
  exact Finset.card_image_le

/-- Left translation by h is an equivalence of the finite decomposition orbit. -/
def orbitTranslateEquiv (h : G) :
    {D : Fin n → V // D ∈ decompositionOrbit ρ terms} ≃
      {D : Fin n → V // D ∈ decompositionOrbit ρ terms} where
  toFun D := ⟨conjugateList ρ D.1 h,
    orbit_invariant ρ terms h D.1 D.2⟩
  invFun D := ⟨conjugateList ρ D.1 h⁻¹,
    orbit_invariant ρ terms h⁻¹ D.1 D.2⟩
  left_inv := by
    intro D
    apply Subtype.ext
    funext i
    simpa only [conjugateList, map_inv] using (ρ h).symm_apply_apply (D.1 i)
  right_inv := by
    intro D
    apply Subtype.ext
    funext i
    simpa only [conjugateList, map_inv] using (ρ h).apply_symm_apply (D.1 i)

#print axioms orbitTranslateEquiv
#print axioms conjugateList_sum
#print axioms orbit_member_sum
#print axioms orbit_invariant
#print axioms averagedTerm_equivariant
#print axioms orbitCompressed_average_sum
#print axioms orbitCompressed_term_count
#print axioms orbit_card_le_group_card

end HPGGaloisOrbitCompression
