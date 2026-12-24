import Mathlib

set_option linter.unusedSectionVars false

/-!
# HPG v21: Exact robust identification for calibrated single-crossing families

This file formalizes an extension of HPG §§155–156.

A finite schedule asks each subject at finitely many inputs. Each subject has
an unknown nonzero multiplicative calibration. If every pair of distinct
targets can agree (after calibration) at at most one input, then the maximum
number of agreements between two different-target worlds is exactly the sum,
over subjects, of the largest repeated-input count. The converse uses the
independent calibration parameter at each subject to align the two targets
at a modal input.

The error-correction threshold then inherits the familiar 2e separation rule.
This file focuses on the exact distance theorem and an exponential-family
instance of its hypothesis.
-/

namespace HPGSingleCrossing

noncomputable section

variable {Θ S X I : Type}
variable [Fintype S] [Fintype I]
variable [DecidableEq X]

/-- A target-dependent response law. -/
structure ResponseModel (Θ X : Type) where
  value : Θ → X → ℝ
  nonzero : ∀ θ x, value θ x ≠ 0
  singleCrossing : ∀ θ φ, θ ≠ φ → ∀ x y,
    value θ x * value φ y = value θ y * value φ x → x = y

/-- A possible world has one target and an independent calibration per subject. -/
structure World (Θ S : Type) where
  target : Θ
  scale : S → ℝ
  scale_ne : ∀ s, scale s ≠ 0

/-- The observed value at subject s and query slot i. -/
def observe (M : ResponseModel Θ X) (q : S → I → X)
    (w : World Θ S) (s : S) (i : I) : ℝ :=
  w.scale s * M.value w.target (q s i)

/-- Number of scheduled observations at input x for subject s. -/
def frequency (q : S → I → X) (s : S) (x : X) : ℕ :=
  (Finset.univ.filter fun i : I => q s i = x).card

/-- The schedule's chosen modal (most repeated) input for each subject. -/
def modalMass (q : S → I → X) (anchor : S → X) : ℕ :=
  ∑ s : S, frequency q s (anchor s)

/-- Query slots on which two worlds produce the same observation for subject s. -/
def agreementSlots (M : ResponseModel Θ X) (q : S → I → X)
    (w₁ w₂ : World Θ S) (s : S) : Finset I :=
  Finset.univ.filter fun i =>
    observe M q w₁ s i = observe M q w₂ s i

/-- Total agreement count across all subjects. -/
def totalAgreements (M : ResponseModel Θ X) (q : S → I → X)
    (w₁ w₂ : World Θ S) : ℕ :=
  ∑ s : S, (agreementSlots M q w₁ w₂ s).card

/-- Total number of observations in the fixed schedule. -/
def slotCount (S I : Type) [Fintype S] [Fintype I] : ℕ :=
  Fintype.card S * Fintype.card I

/-- Hamming distance of the two scheduled observation words. -/
def scheduleDistance (M : ResponseModel Θ X) (q : S → I → X)
    (w₁ w₂ : World Θ S) : ℕ :=
  slotCount S I - totalAgreements M q w₁ w₂

/-- HPG's effective information, measured by observations outside each
subject's most-repeated input. -/
def effectiveInformation (q : S → I → X) (anchor : S → X) : ℕ :=
  slotCount S I - modalMass q anchor

/-- Slots on which two worlds disagree for one subject. -/
def pairwiseDisagreementSlots (M : ResponseModel Θ X) (q : S → I → X)
    (w₁ w₂ : World Θ S) (s : S) : Finset I :=
  Finset.univ.filter fun i =>
    observe M q w₁ s i ≠ observe M q w₂ s i

/-- Slots on which a world disagrees with a received transcript. -/
def mismatchSlots (M : ResponseModel Θ X) (q : S → I → X)
    (w : World Θ S) (received : S → I → ℝ) (s : S) : Finset I :=
  Finset.univ.filter fun i => observe M q w s i ≠ received s i

/-- Total Hamming distance between two scheduled observation words. -/
def pairwiseDisagreementCount (M : ResponseModel Θ X) (q : S → I → X)
    (w₁ w₂ : World Θ S) : ℕ :=
  ∑ s : S, (pairwiseDisagreementSlots M q w₁ w₂ s).card

/-- Number of substitutions separating a world from a transcript. -/
def totalMismatches (M : ResponseModel Θ X) (q : S → I → X)
    (w : World Θ S) (received : S → I → ℝ) : ℕ :=
  ∑ s : S, (mismatchSlots M q w received s).card

/-- A finite set and its complement split the cardinality of a finite type. -/
theorem card_filter_complement (P : I → Prop) [DecidablePred P] :
    (Finset.univ.filter P).card +
      (Finset.univ.filter fun i : I => ¬ P i).card = Fintype.card I := by
  classical
  let A : Finset I := Finset.univ.filter P
  let B : Finset I := Finset.univ.filter fun i : I => ¬ P i
  have hdisj : Disjoint A B := by
    apply Finset.disjoint_left.mpr
    intro i hi hbi
    exact (Finset.mem_filter.mp hbi).2 (Finset.mem_filter.mp hi).2
  have hcover : A ∪ B = Finset.univ := by
    ext i
    by_cases hp : P i <;> simp [A, B, hp]
  have hcard := Finset.card_union_of_disjoint hdisj
  rw [hcover] at hcard
  simpa [A, B] using hcard.symm

/-- For every subject, agreement and disagreement partition all query slots. -/
theorem agreement_disagreement_partition
    (M : ResponseModel Θ X) (q : S → I → X)
    (w₁ w₂ : World Θ S) (s : S) :
    (agreementSlots M q w₁ w₂ s).card +
      (pairwiseDisagreementSlots M q w₁ w₂ s).card = Fintype.card I := by
  simpa [agreementSlots, pairwiseDisagreementSlots] using
    (card_filter_complement
      (P := fun i : I => observe M q w₁ s i = observe M q w₂ s i))

/-- The pairwise Hamming distance plus the agreement count is the schedule length. -/
theorem pairwise_disagreement_add_agreements
    (M : ResponseModel Θ X) (q : S → I → X)
    (w₁ w₂ : World Θ S) :
    pairwiseDisagreementCount M q w₁ w₂ +
      totalAgreements M q w₁ w₂ = slotCount S I := by
  classical
  unfold pairwiseDisagreementCount totalAgreements slotCount
  calc
    (∑ s : S, (pairwiseDisagreementSlots M q w₁ w₂ s).card) +
      (∑ s : S, (agreementSlots M q w₁ w₂ s).card)
        = ∑ s : S,
            ((pairwiseDisagreementSlots M q w₁ w₂ s).card +
             (agreementSlots M q w₁ w₂ s).card) := by
              rw [← Finset.sum_add_distrib]
    _ = ∑ s : S, Fintype.card I := by
          apply Finset.sum_congr rfl
          intro s hs
          have h := agreement_disagreement_partition M q w₁ w₂ s
          omega
    _ = Fintype.card S * Fintype.card I := by simp

/-- The subtraction definition of schedule distance is exactly the
pairwise Hamming disagreement count. -/
theorem pairwise_disagreement_eq_scheduleDistance
    (M : ResponseModel Θ X) (q : S → I → X)
    (w₁ w₂ : World Θ S) :
    pairwiseDisagreementCount M q w₁ w₂ =
      scheduleDistance M q w₁ w₂ := by
  have h := pairwise_disagreement_add_agreements M q w₁ w₂
  unfold scheduleDistance
  omega

/-- At one subject, pairwise disagreements are contained in the union of
the two worlds' disagreements with any common transcript. -/
theorem disagreement_card_le_mismatch_cards
    (M : ResponseModel Θ X) (q : S → I → X)
    (w₁ w₂ : World Θ S) (received : S → I → ℝ) (s : S) :
    (pairwiseDisagreementSlots M q w₁ w₂ s).card ≤
      (mismatchSlots M q w₁ received s).card +
      (mismatchSlots M q w₂ received s).card := by
  classical
  have hsub :
      pairwiseDisagreementSlots M q w₁ w₂ s ⊆
        mismatchSlots M q w₁ received s ∪
        mismatchSlots M q w₂ received s := by
    intro i hi
    have hdiff :
        observe M q w₁ s i ≠ observe M q w₂ s i :=
      (Finset.mem_filter.mp hi).2
    change i ∈ mismatchSlots M q w₁ received s ∪
      mismatchSlots M q w₂ received s
    simp only [Finset.mem_union, mismatchSlots, Finset.mem_filter,
      Finset.mem_univ, true_and]
    by_cases hfirst : observe M q w₁ s i ≠ received s i
    · exact Or.inl hfirst
    · right
      have heq : observe M q w₁ s i = received s i := not_ne_iff.mp hfirst
      intro hsecond
      exact hdiff (heq.trans hsecond.symm)
  calc
    (pairwiseDisagreementSlots M q w₁ w₂ s).card ≤
        (mismatchSlots M q w₁ received s ∪
          mismatchSlots M q w₂ received s).card :=
      Finset.card_le_card hsub
    _ ≤ (mismatchSlots M q w₁ received s).card +
        (mismatchSlots M q w₂ received s).card :=
      Finset.card_union_le _ _

/-- Global Hamming triangle inequality for all subjects and query slots. -/
theorem pairwise_disagreement_le_total_mismatches
    (M : ResponseModel Θ X) (q : S → I → X)
    (w₁ w₂ : World Θ S) (received : S → I → ℝ) :
    pairwiseDisagreementCount M q w₁ w₂ ≤
      totalMismatches M q w₁ received +
      totalMismatches M q w₂ received := by
  classical
  unfold pairwiseDisagreementCount totalMismatches
  calc
    (∑ s : S, (pairwiseDisagreementSlots M q w₁ w₂ s).card) ≤
      ∑ s : S,
        ((mismatchSlots M q w₁ received s).card +
         (mismatchSlots M q w₂ received s).card) := by
          apply Finset.sum_le_sum
          intro s hs
          exact disagreement_card_le_mismatch_cards M q w₁ w₂ received s
    _ = (∑ s : S, (mismatchSlots M q w₁ received s).card) +
        (∑ s : S, (mismatchSlots M q w₂ received s).card) := by
          rw [Finset.sum_add_distrib]

/-- If two worlds each require at most e substitutions to explain a transcript,
their pairwise distance is at most 2e. -/
theorem hamming_triangle_bound
    (M : ResponseModel Θ X) (q : S → I → X)
    (w₁ w₂ : World Θ S) (received : S → I → ℝ) (e : ℕ)
    (h₁ : totalMismatches M q w₁ received ≤ e)
    (h₂ : totalMismatches M q w₂ received ≤ e) :
    scheduleDistance M q w₁ w₂ ≤ 2 * e := by
  rw [← pairwise_disagreement_eq_scheduleDistance]
  exact le_trans
    (pairwise_disagreement_le_total_mismatches M q w₁ w₂ received)
    (by omega)

/-- If two different target worlds agree twice within one subject, the
single-crossing condition forces those two query inputs to be identical. -/
theorem agreement_inputs_equal
    (M : ResponseModel Θ X) (q : S → I → X)
    (w₁ w₂ : World Θ S) (s : S)
    (htarget : w₁.target ≠ w₂.target)
    (i j : I)
    (hi : observe M q w₁ s i = observe M q w₂ s i)
    (hj : observe M q w₁ s j = observe M q w₂ s j) :
    q s i = q s j := by
  have hi' : w₁.scale s * M.value w₁.target (q s i) =
      w₂.scale s * M.value w₂.target (q s i) := by
    simpa [observe] using hi
  have hj' : w₁.scale s * M.value w₁.target (q s j) =
      w₂.scale s * M.value w₂.target (q s j) := by
    simpa [observe] using hj
  have hcross :
      M.value w₁.target (q s i) * M.value w₂.target (q s j) =
      M.value w₁.target (q s j) * M.value w₂.target (q s i) := by
    apply (mul_left_cancel₀ (w₁.scale_ne s))
    calc
      w₁.scale s *
          (M.value w₁.target (q s i) * M.value w₂.target (q s j))
          = (w₁.scale s * M.value w₁.target (q s i)) *
              M.value w₂.target (q s j) := by ring
      _ = (w₂.scale s * M.value w₂.target (q s i)) *
              M.value w₂.target (q s j) := by rw [hi']
      _ = (w₂.scale s * M.value w₂.target (q s j)) *
              M.value w₂.target (q s i) := by ring
      _ = (w₁.scale s * M.value w₁.target (q s j)) *
              M.value w₂.target (q s i) := by rw [← hj']
      _ = w₁.scale s *
              (M.value w₁.target (q s j) * M.value w₂.target (q s i)) := by ring
  exact M.singleCrossing w₁.target w₂.target htarget
    (q s i) (q s j) hcross

/-- For a fixed subject, no two different-target worlds can agree on more
than the number of repetitions of any one input. -/
theorem agreement_card_le_frequency
    (M : ResponseModel Θ X) (q : S → I → X)
    (w₁ w₂ : World Θ S) (s : S)
    (htarget : w₁.target ≠ w₂.target)
    (anchor : S → X)
    (hmodal : ∀ x, frequency q s x ≤ frequency q s (anchor s)) :
    (agreementSlots M q w₁ w₂ s).card ≤ frequency q s (anchor s) := by
  classical
  by_cases hne : (agreementSlots M q w₁ w₂ s).Nonempty
  · obtain ⟨i₀, hi₀⟩ := hne
    calc
      (agreementSlots M q w₁ w₂ s).card ≤
          (Finset.univ.filter fun i : I => q s i = q s i₀).card := by
            apply Finset.card_le_card
            intro i hi
            have h_i := (Finset.mem_filter.mp hi).2
            have h_0 := (Finset.mem_filter.mp hi₀).2
            have hsame := agreement_inputs_equal M q w₁ w₂ s htarget i i₀ h_i h_0
            simp [hsame]
      _ = frequency q s (q s i₀) := rfl
      _ ≤ frequency q s (anchor s) := hmodal (q s i₀)
  · have hempty : agreementSlots M q w₁ w₂ s = ∅ :=
      Finset.not_nonempty_iff_eq_empty.mp hne
    simp [hempty]

/-- The maximum agreement count is bounded by the modal mass. -/
theorem total_agreements_le_modalMass
    (M : ResponseModel Θ X) (q : S → I → X)
    (w₁ w₂ : World Θ S) (htarget : w₁.target ≠ w₂.target)
    (anchor : S → X)
    (hmodal : ∀ s x, frequency q s x ≤ frequency q s (anchor s)) :
    totalAgreements M q w₁ w₂ ≤ modalMass q anchor := by
  classical
  unfold totalAgreements modalMass
  apply Finset.sum_le_sum
  intro s hs
  exact agreement_card_le_frequency M q w₁ w₂ s htarget anchor (hmodal s)

/-- Construct two different-target worlds whose calibrations make them agree
exactly at each subject's chosen modal input. -/
theorem calibrated_witness
    (M : ResponseModel Θ X) (q : S → I → X)
    (θ₁ θ₂ : Θ) (hθ : θ₁ ≠ θ₂)
    (anchor : S → X) :
    ∃ w₁ w₂ : World Θ S,
      w₁.target ≠ w₂.target ∧
      totalAgreements M q w₁ w₂ = modalMass q anchor := by
  classical
  let w₁ : World Θ S :=
    { target := θ₁
      scale := fun s => M.value θ₂ (anchor s)
      scale_ne := fun s => M.nonzero θ₂ (anchor s) }
  let w₂ : World Θ S :=
    { target := θ₂
      scale := fun s => M.value θ₁ (anchor s)
      scale_ne := fun s => M.nonzero θ₁ (anchor s) }
  have hpoint : ∀ s i,
      (observe M q w₁ s i = observe M q w₂ s i) ↔ q s i = anchor s := by
    intro s i
    constructor
    · intro hobs
      have hcross :
          M.value θ₁ (q s i) * M.value θ₂ (anchor s) =
          M.value θ₁ (anchor s) * M.value θ₂ (q s i) := by
        simpa [observe, w₁, w₂, mul_comm, mul_left_comm, mul_assoc] using hobs
      exact M.singleCrossing θ₁ θ₂ hθ (q s i) (anchor s) hcross
    · intro hq
      simp [observe, w₁, w₂, hq, mul_comm]
  have hcards : ∀ s,
      (agreementSlots M q w₁ w₂ s).card = frequency q s (anchor s) := by
    intro s
    simp [agreementSlots, frequency, hpoint]
  refine ⟨w₁, w₂, ?_, ?_⟩
  · simp [w₁, w₂, hθ]
  · simp [totalAgreements, modalMass, hcards]

/-- Exact fixed-schedule distance theorem: the smallest possible distance
between different-target worlds equals HPG's effective-information score,
provided each anchor is a maximally repeated input. -/
theorem exact_minimum_distance
    (M : ResponseModel Θ X) (q : S → I → X)
    (θ₁ θ₂ : Θ) (hθ : θ₁ ≠ θ₂)
    (anchor : S → X)
    (hmodal : ∀ s x, frequency q s x ≤ frequency q s (anchor s)) :
    (∀ w₁ w₂ : World Θ S, w₁.target ≠ w₂.target →
      effectiveInformation q anchor ≤ scheduleDistance M q w₁ w₂) ∧
    (∃ w₁ w₂ : World Θ S, w₁.target ≠ w₂.target ∧
      scheduleDistance M q w₁ w₂ = effectiveInformation q anchor) := by
  constructor
  · intro w₁ w₂ htargets
    have hbound := total_agreements_le_modalMass M q w₁ w₂ htargets anchor
      (fun s x => hmodal s x)
    unfold effectiveInformation scheduleDistance
    omega
  · obtain ⟨w₁, w₂, htargets, hagree⟩ :=
      calibrated_witness M q θ₁ θ₂ hθ anchor
    refine ⟨w₁, w₂, htargets, ?_⟩
    unfold scheduleDistance effectiveInformation
    rw [hagree]

/-- An exponential tilt of an injective real-valued statistic. A fixed
positive base measure and a parameter-only normalizer can be absorbed into
the subject calibration, so this captures the ratio geometry of a
one-parameter exponential family. -/
def exponentialTiltValue (T : X → ℝ) (θ : ℝ) (x : X) : ℝ :=
  Real.exp (θ * T x)

theorem exponentialTilt_nonzero (T : X → ℝ) (θ : ℝ) (x : X) :
    exponentialTiltValue T θ x ≠ 0 := by
  simp [exponentialTiltValue]

theorem exponentialTilt_singleCrossing (T : X → ℝ)
    (hT : Function.Injective T) :
    ∀ θ φ : ℝ, θ ≠ φ → ∀ x y : X,
      exponentialTiltValue T θ x * exponentialTiltValue T φ y =
        exponentialTiltValue T θ y * exponentialTiltValue T φ x → x = y := by
  intro θ φ hθφ x y h
  have hexp :
      Real.exp (θ * T x + φ * T y) =
        Real.exp (θ * T y + φ * T x) := by
    simpa [exponentialTiltValue, Real.exp_add, mul_comm, mul_left_comm, mul_assoc]
      using h
  have hlinear := Real.exp_injective hexp
  have hzero : (θ - φ) * (T x - T y) = 0 := by
    nlinarith [hlinear]
  rcases mul_eq_zero.mp hzero with hparam | hstat
  · exact (hθφ (sub_eq_zero.mp hparam)).elim
  · exact hT (sub_eq_zero.mp hstat)

def exponentialTiltModel (T : X → ℝ) (hT : Function.Injective T) :
    ResponseModel ℝ X :=
  { value := exponentialTiltValue T
    nonzero := exponentialTilt_nonzero T
    singleCrossing := exponentialTilt_singleCrossing T hT }

/-- The exponential-tilt response family satisfies the single-crossing
hypothesis for distinct real parameters. -/
def exponentialValue (θ x : ℝ) : ℝ := Real.exp (θ * x)

theorem exponential_nonzero (θ x : ℝ) : exponentialValue θ x ≠ 0 := by
  simp [exponentialValue]

theorem exponential_singleCrossing :
    ∀ θ φ : ℝ, θ ≠ φ → ∀ x y : ℝ,
      exponentialValue θ x * exponentialValue φ y =
        exponentialValue θ y * exponentialValue φ x → x = y := by
  intro θ φ hθφ x y h
  have hexp :
      Real.exp (θ * x + φ * y) = Real.exp (θ * y + φ * x) := by
    simpa [exponentialValue, Real.exp_add, mul_comm, mul_left_comm, mul_assoc] using h
  have hlinear := Real.exp_injective hexp
  have hzero : (θ - φ) * (x - y) = 0 := by
    nlinarith [hlinear]
  rcases mul_eq_zero.mp hzero with hparam | hinput
  · exact (hθφ (sub_eq_zero.mp hparam)).elim
  · exact sub_eq_zero.mp hinput

def exponentialModel : ResponseModel ℝ ℝ :=
  { value := exponentialValue
    nonzero := exponential_nonzero
    singleCrossing := exponential_singleCrossing }

/-- A strict information threshold prevents two distinct targets from both
being within e substitutions of the same received transcript. -/
theorem robust_unique_target
    (M : ResponseModel Θ X) (q : S → I → X)
    (θ₁ θ₂ : Θ) (hθ : θ₁ ≠ θ₂)
    (anchor : S → X)
    (hmodal : ∀ s x, frequency q s x ≤ frequency q s (anchor s))
    (e : ℕ) (hinfo : 2 * e < effectiveInformation q anchor)
    (w₁ w₂ : World Θ S) (received : S → I → ℝ)
    (h₁ : totalMismatches M q w₁ received ≤ e)
    (h₂ : totalMismatches M q w₂ received ≤ e) :
    w₁.target = w₂.target := by
  by_contra htargets
  have hlow := (exact_minimum_distance M q θ₁ θ₂ hθ anchor hmodal).1
    w₁ w₂ htargets
  have hhigh := hamming_triangle_bound M q w₁ w₂ received e h₁ h₂
  omega

#print axioms agreement_inputs_equal
#print axioms exact_minimum_distance
#print axioms calibrated_witness
#print axioms exponential_singleCrossing
#print axioms robust_unique_target
#print axioms exponentialTilt_singleCrossing

end

end HPGSingleCrossing