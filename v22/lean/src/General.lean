import Main
import Mathlib

set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

/-!
# HPG: Finite-n Calibration Theorem

This module gives one theorem for every finite natural number n. It is not
proved separately for n = 1, 2, 3, ...

A calibrated response family is n-crossing when different targets can agree,
for each subject, at no more than n distinct inputs. It is n-interpolating
when independent subject calibrations can force agreement on any selected
set of at most n inputs. Under these two explicit hypotheses, the exact
worst-case Hamming distance of a fixed design is the number of observations
remaining after removing the n most-repeated input values for each subject.

The result is conditional on the two family properties. They are assumptions
about a response/calibration model, not hidden axioms in the proof.
-/

namespace HPGFiniteN

noncomputable section

variable {Θ S X I W : Type}
variable [Fintype S] [Fintype I] [DecidableEq X]

/-- A set of input values queried for one subject where two worlds agree. -/
def agreeingInputs
    (response : W → S → X → ℝ) (q : S → I → X)
    (w₁ w₂ : W) (s : S) : Finset X :=
  (Finset.univ.image (q s)).filter fun x =>
    response w₁ s x = response w₂ s x

/-- Query slots on which two worlds agree. -/
def agreementSlots
    (response : W → S → X → ℝ) (q : S → I → X)
    (w₁ w₂ : W) (s : S) : Finset I :=
  Finset.univ.filter fun i =>
    response w₁ s (q s i) = response w₂ s (q s i)

/-- The number of this subject's observations whose input lies in A. -/
def designMass (q : S → I → X) (s : S) (A : Finset X) : ℕ :=
  (Finset.univ.filter fun i : I => q s i ∈ A).card

/-- Total design mass assigned to one collection of per-subject anchors. -/
def anchorMass (q : S → I → X) (A : S → Finset X) : ℕ :=
  ∑ s : S, designMass q s (A s)

/-- Total agreements between two worlds. -/
def totalAgreements
    (response : W → S → X → ℝ) (q : S → I → X)
    (w₁ w₂ : W) : ℕ :=
  ∑ s : S, (agreementSlots response q w₁ w₂ s).card

/-- Total number of scheduled observations. -/
def slotCount (S I : Type) [Fintype S] [Fintype I] : ℕ :=
  Fintype.card S * Fintype.card I

/-- Hamming distance between two worlds' scheduled response words. -/
def scheduleDistance
    (response : W → S → X → ℝ) (q : S → I → X)
    (w₁ w₂ : W) : ℕ :=
  slotCount S I - totalAgreements response q w₁ w₂

/-- Effective information after discounting at most n distinct input
values per subject. -/
def effectiveInformation
    (q : S → I → X) (A : S → Finset X) : ℕ :=
  slotCount S I - anchorMass q A

/-- The generic response/calibration family. The first property is the
n-crossing bound. The second says independent nuisance calibrations can
interpolate any chosen anchor set of size at most n, simultaneously across
subjects. -/
structure CalibratedFamily (n : ℕ) (Θ S X I : Type)
    [Fintype I] [DecidableEq X] where
  World : Type
  target : World → Θ
  response : World → S → X → ℝ
  crossing_bound : ∀ (q : S → I → X) (w₁ w₂ : World) (s : S),
    target w₁ ≠ target w₂ →
    (agreeingInputs response q w₁ w₂ s).card ≤ n
  interpolate_anchors : ∀ (q : S → I → X) (A : S → Finset X),
    (∀ s, (A s).card ≤ n) →
    ∃ w₁ w₂ : World,
      target w₁ ≠ target w₂ ∧
      (∀ s x, x ∈ A s → response w₁ s x = response w₂ s x)

/-- The input-level agreement set and the query-slot agreement set describe
exactly the same observations. -/
theorem agreement_slots_eq_mass_slots
    (response : W → S → X → ℝ) (q : S → I → X)
    (w₁ w₂ : W) (s : S) :
    agreementSlots response q w₁ w₂ s =
      Finset.univ.filter fun i : I =>
        q s i ∈ agreeingInputs response q w₁ w₂ s := by
  classical
  ext i
  simp [agreementSlots, agreeingInputs]

/-- A pair of worlds can agree on at most the design mass assigned to
their at-most-n distinct agreeing input values. -/
theorem agreement_card_le_anchorMass
    (F : CalibratedFamily n Θ S X I) (q : S → I → X)
    (w₁ w₂ : F.World) (s : S)
    (htarget : F.target w₁ ≠ F.target w₂)
    (A : S → Finset X)
    (hoptimal : ∀ s B, B.card ≤ n →
      designMass q s B ≤ designMass q s (A s)) :
    (agreementSlots F.response q w₁ w₂ s).card ≤
      designMass q s (A s) := by
  rw [agreement_slots_eq_mass_slots]
  exact hoptimal s (agreeingInputs F.response q w₁ w₂ s)
    (F.crossing_bound q w₁ w₂ s htarget)

/-- The total number of agreements between different-target worlds is
bounded by the sum of the n-anchor masses. -/
theorem total_agreements_le_anchorMass
    (F : CalibratedFamily n Θ S X I) (q : S → I → X)
    (w₁ w₂ : F.World)
    (htarget : F.target w₁ ≠ F.target w₂)
    (A : S → Finset X)
    (hoptimal : ∀ s B, B.card ≤ n →
      designMass q s B ≤ designMass q s (A s)) :
    totalAgreements F.response q w₁ w₂ ≤ anchorMass q A := by
  classical
  unfold totalAgreements anchorMass
  apply Finset.sum_le_sum
  intro s hs
  exact agreement_card_le_anchorMass F q w₁ w₂ s htarget A hoptimal

/-- The interpolation property gives a pair of different-target worlds
whose observations agree on every scheduled slot assigned to an anchor. -/
theorem interpolated_agreements_lower_bound
    (F : CalibratedFamily n Θ S X I) (q : S → I → X)
    (A : S → Finset X) (hsize : ∀ s, (A s).card ≤ n) :
    ∃ w₁ w₂ : F.World,
      F.target w₁ ≠ F.target w₂ ∧
      anchorMass q A ≤ totalAgreements F.response q w₁ w₂ := by
  classical
  obtain ⟨w₁, w₂, htarget, hinterp⟩ :=
    F.interpolate_anchors q A hsize
  refine ⟨w₁, w₂, htarget, ?_⟩
  unfold anchorMass totalAgreements
  apply Finset.sum_le_sum
  intro s hs
  apply Finset.card_le_card
  intro i hi
  have hinput : q s i ∈ A s := (Finset.mem_filter.mp hi).2
  exact Finset.mem_filter.mpr
    ⟨Finset.mem_univ i, hinterp s (q s i) hinput⟩

/-- The finite support of a subject's query schedule. -/
def queriedInputs (q : S → I → X) (s : S) : Finset X :=
  Finset.univ.image (q s)

/-- Adding unqueried input values to an anchor set cannot change its design
mass. Only queried values can capture observations. -/
theorem designMass_inter_queriedInputs
    (q : S → I → X) (s : S) (B : Finset X) :
    designMass q s B =
      designMass q s (B ∩ queriedInputs q s) := by
  classical
  unfold designMass queriedInputs
  congr 1
  ext i
  simp

/-- Every finite schedule has a set of at most n queried inputs that
maximizes the number of observations captured by at most n distinct anchors.
This proves the top-n-frequency design score exists for every n. -/
theorem exists_optimal_anchor
    (n : ℕ) (q : S → I → X) (s : S) :
    ∃ A : Finset X, A.card ≤ n ∧
      ∀ B : Finset X, B.card ≤ n →
        designMass q s B ≤ designMass q s A := by
  classical
  let support := queriedInputs q s
  let candidates := support.powerset.filter fun B => B.card ≤ n
  have hnonempty : candidates.Nonempty := by
    refine ⟨∅, ?_⟩
    simp [candidates]
  obtain ⟨A, hA, hmax⟩ :=
    Finset.exists_max_image candidates (designMass q s) hnonempty
  refine ⟨A, (Finset.mem_filter.mp hA).2, ?_⟩
  intro B hB
  let B' := B ∩ support
  have hB'size : B'.card ≤ n := by
    exact le_trans (Finset.card_le_card Finset.inter_subset_left) hB
  have hB'sub : B' ⊆ support := Finset.inter_subset_right
  have hB'candidate : B' ∈ candidates := by
    exact Finset.mem_filter.mpr
      ⟨Finset.mem_powerset.mpr hB'sub, hB'size⟩
  have hmaxB := hmax B' hB'candidate
  have hmass : designMass q s B = designMass q s B' := by
    simpa [B', support] using designMass_inter_queriedInputs q s B
  exact le_trans (by rw [hmass]) hmaxB

/-- A noncomputable choice of a top-n anchor set for each subject. -/
noncomputable def optimalAnchors
    (n : ℕ) (q : S → I → X) : S → Finset X :=
  fun s => Classical.choose (exists_optimal_anchor n q s)

/-- Every chosen optimal anchor set contains at most n distinct inputs. -/
theorem optimalAnchors_size
    (n : ℕ) (q : S → I → X) (s : S) :
    (optimalAnchors n q s).card ≤ n :=
  (Classical.choose_spec (exists_optimal_anchor n q s)).1

/-- Every chosen optimal anchor set captures at least as much design mass
as any other set of at most n distinct inputs. -/
theorem optimalAnchors_optimal
    (n : ℕ) (q : S → I → X) (s : S) (B : Finset X)
    (hB : B.card ≤ n) :
    designMass q s B ≤ designMass q s (optimalAnchors n q s) :=
  (Classical.choose_spec (exists_optimal_anchor n q s)).2 B hB

/-- Exact fixed-design theorem for every finite n.

If A_s contains at most n inputs and captures at least as many scheduled
observations as any other set of at most n inputs for subject s, then:
  (1) every pair of distinct-target worlds has distance at least I_n(Q);
  (2) some pair of distinct-target worlds attains exactly I_n(Q).

Thus the exact worst-case distance is N - sum_s(top-n frequency mass_s).
-/
theorem exact_minimum_distance
    (F : CalibratedFamily n Θ S X I) (q : S → I → X)
    (A : S → Finset X)
    (hsize : ∀ s, (A s).card ≤ n)
    (hoptimal : ∀ s B, B.card ≤ n →
      designMass q s B ≤ designMass q s (A s)) :
    (∀ w₁ w₂ : F.World, F.target w₁ ≠ F.target w₂ →
      effectiveInformation q A ≤ scheduleDistance F.response q w₁ w₂) ∧
    (∃ w₁ w₂ : F.World,
      F.target w₁ ≠ F.target w₂ ∧
      scheduleDistance F.response q w₁ w₂ = effectiveInformation q A) := by
  constructor
  · intro w₁ w₂ htarget
    have hbound := total_agreements_le_anchorMass F q w₁ w₂ htarget A hoptimal
    unfold effectiveInformation scheduleDistance
    omega
  · obtain ⟨w₁, w₂, htarget, hbound⟩ :=
      interpolated_agreements_lower_bound F q A hsize
    have hupper := total_agreements_le_anchorMass F q w₁ w₂ htarget A hoptimal
    have heq : totalAgreements F.response q w₁ w₂ = anchorMass q A := by omega
    refine ⟨w₁, w₂, htarget, ?_⟩
    unfold scheduleDistance effectiveInformation
    rw [heq]

/-- The exact distance theorem with the optimal top-n anchor set chosen
automatically for every subject. No additional design hypothesis is needed. -/
theorem exact_minimum_distance_for_schedule
    (F : CalibratedFamily n Θ S X I) (q : S → I → X) :
    (∀ w₁ w₂ : F.World, F.target w₁ ≠ F.target w₂ →
      effectiveInformation q (optimalAnchors n q) ≤
        scheduleDistance F.response q w₁ w₂) ∧
    (∃ w₁ w₂ : F.World,
      F.target w₁ ≠ F.target w₂ ∧
      scheduleDistance F.response q w₁ w₂ =
        effectiveInformation q (optimalAnchors n q)) := by
  apply exact_minimum_distance F q (optimalAnchors n q)
  · exact optimalAnchors_size n q
  · intro s B hB
    exact optimalAnchors_optimal n q s B hB

/-- If the exact information score exceeds twice the adversarial
substitution budget, two distinct targets cannot both explain the same
received transcript within that budget. -/
theorem robust_unique_target
    (F : CalibratedFamily n Θ S X I) (q : S → I → X)
    (A : S → Finset X)
    (hsize : ∀ s, (A s).card ≤ n)
    (hoptimal : ∀ s B, B.card ≤ n →
      designMass q s B ≤ designMass q s (A s))
    (e : ℕ) (hinfo : 2 * e < effectiveInformation q A)
    (w₁ w₂ : F.World) (received : S → I → ℝ)
    (h₁ : (∑ s : S, (Finset.univ.filter fun i : I =>
      F.response w₁ s (q s i) ≠ received s i).card) ≤ e)
    (h₂ : (∑ s : S, (Finset.univ.filter fun i : I =>
      F.response w₂ s (q s i) ≠ received s i).card) ≤ e) :
    F.target w₁ = F.target w₂ := by
  classical
  by_contra htarget
  have hdist := (exact_minimum_distance F q A hsize hoptimal).1
    w₁ w₂ htarget
  have htriangle :
      scheduleDistance F.response q w₁ w₂ ≤ 2 * e := by
    unfold scheduleDistance totalAgreements slotCount
    -- Every coordinate where the two worlds disagree is charged to at
    -- least one of their disagreements with the common received word.
    have hcoord : ∀ s : S,
      (Finset.univ.filter fun i : I =>
        F.response w₁ s (q s i) ≠ F.response w₂ s (q s i)).card ≤
      (Finset.univ.filter fun i : I =>
        F.response w₁ s (q s i) ≠ received s i).card +
      (Finset.univ.filter fun i : I =>
        F.response w₂ s (q s i) ≠ received s i).card := by
        intro s
        have hsub :
          (Finset.univ.filter fun i : I =>
            F.response w₁ s (q s i) ≠ F.response w₂ s (q s i)) ⊆
          (Finset.univ.filter fun i : I =>
            F.response w₁ s (q s i) ≠ received s i) ∪
          (Finset.univ.filter fun i : I =>
            F.response w₂ s (q s i) ≠ received s i) := by
          intro i hi
          have hdiff :
              F.response w₁ s (q s i) ≠ F.response w₂ s (q s i) :=
            (Finset.mem_filter.mp hi).2
          by_cases hfirst : F.response w₁ s (q s i) ≠ received s i
          · exact Finset.mem_union.mpr (Or.inl
              (Finset.mem_filter.mpr ⟨Finset.mem_univ i, hfirst⟩))
          · have heq : F.response w₁ s (q s i) = received s i :=
              not_ne_iff.mp hfirst
            exact Finset.mem_union.mpr (Or.inr
              (Finset.mem_filter.mpr ⟨Finset.mem_univ i, by
                intro hsecond
                exact hdiff (heq.trans hsecond.symm)⟩))
        exact le_trans (Finset.card_le_card hsub) (Finset.card_union_le _ _)
    have hsum :
      (∑ s : S, (Finset.univ.filter fun i : I =>
        F.response w₁ s (q s i) ≠ F.response w₂ s (q s i)).card) ≤
      ∑ s : S,
        ((Finset.univ.filter fun i : I =>
          F.response w₁ s (q s i) ≠ received s i).card +
         (Finset.univ.filter fun i : I =>
          F.response w₂ s (q s i) ≠ received s i).card) := by
        apply Finset.sum_le_sum
        intro s hs
        exact hcoord s
    have hsum' :
      (∑ s : S, (Finset.univ.filter fun i : I =>
        F.response w₁ s (q s i) ≠ F.response w₂ s (q s i)).card) ≤
      (∑ s : S, (Finset.univ.filter fun i : I =>
        F.response w₁ s (q s i) ≠ received s i).card) +
      (∑ s : S, (Finset.univ.filter fun i : I =>
        F.response w₂ s (q s i) ≠ received s i).card) := by
        simpa [Finset.sum_add_distrib] using hsum
    have hpartition (s : S) :
        (Finset.univ.filter fun i : I =>
          F.response w₁ s (q s i) ≠ F.response w₂ s (q s i)).card +
        (Finset.univ.filter fun i : I =>
          F.response w₁ s (q s i) = F.response w₂ s (q s i)).card =
          Fintype.card I :=
      (by
        simpa only [not_ne_iff] using
          (HPGSingleCrossing.card_filter_complement
            (P := fun i : I =>
              F.response w₁ s (q s i) ≠ F.response w₂ s (q s i))))
    have hpartition_sum :
        (∑ s : S, (Finset.univ.filter fun i : I =>
          F.response w₁ s (q s i) ≠ F.response w₂ s (q s i)).card) +
        (∑ s : S, (Finset.univ.filter fun i : I =>
          F.response w₁ s (q s i) = F.response w₂ s (q s i)).card) =
          Fintype.card S * Fintype.card I := by
      rw [← Finset.sum_add_distrib]
      calc
        (∑ s : S,
          ((Finset.univ.filter fun i : I =>
            F.response w₁ s (q s i) ≠ F.response w₂ s (q s i)).card +
           (Finset.univ.filter fun i : I =>
            F.response w₁ s (q s i) = F.response w₂ s (q s i)).card)) =
          ∑ s : S, Fintype.card I := by
            apply Finset.sum_congr rfl
            intro s hs
            exact hpartition s
        _ = Fintype.card S * Fintype.card I := by simp
    have hdist_eq :
      scheduleDistance F.response q w₁ w₂ =
        ∑ s : S, (Finset.univ.filter fun i : I =>
          F.response w₁ s (q s i) ≠ F.response w₂ s (q s i)).card := by
        unfold scheduleDistance totalAgreements slotCount agreementSlots
        omega
    calc
      scheduleDistance F.response q w₁ w₂ =
          (∑ s : S, (Finset.univ.filter fun i : I =>
            F.response w₁ s (q s i) ≠ F.response w₂ s (q s i)).card) :=
        hdist_eq
      _ ≤
          (∑ s : S, (Finset.univ.filter fun i : I =>
            F.response w₁ s (q s i) ≠ received s i).card) +
          (∑ s : S, (Finset.univ.filter fun i : I =>
            F.response w₂ s (q s i) ≠ received s i).card) :=
        hsum'
      _ ≤ 2 * e := by omega
  omega

/-- Robust uniqueness using the automatically selected top-n anchors. -/
theorem robust_unique_target_for_schedule
    (F : CalibratedFamily n Θ S X I) (q : S → I → X)
    (e : ℕ) (hinfo : 2 * e <
      effectiveInformation q (optimalAnchors n q))
    (w₁ w₂ : F.World) (received : S → I → ℝ)
    (h₁ : (∑ s : S, (Finset.univ.filter fun i : I =>
      F.response w₁ s (q s i) ≠ received s i).card) ≤ e)
    (h₂ : (∑ s : S, (Finset.univ.filter fun i : I =>
      F.response w₂ s (q s i) ≠ received s i).card) ≤ e) :
    F.target w₁ = F.target w₂ := by
  apply robust_unique_target F q (optimalAnchors n q)
    (optimalAnchors_size n q)
    (fun s B hB => optimalAnchors_optimal n q s B hB)
    e hinfo w₁ w₂ received h₁ h₂

end
end HPGFiniteN