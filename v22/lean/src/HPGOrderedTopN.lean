import General

open scoped BigOperators

namespace HPGFiniteN

variable {X : Type}
variable [DecidableEq X]

/-- Remove every occurrence of x while preserving the supplied order of
the remaining finite support. This operation is executable. -/
def removeOrderedInput (L : List X) (x : X) : List X :=
  L.filter (fun y => decide (y ≠ x))

/-- Deterministic greedy top-n selector over an explicitly ordered finite
support. List.argmax chooses the earliest maximum when frequencies tie. -/
def topNOrdered (f : X → ℕ) : ℕ → List X → Finset X
  | 0, _ => ∅
  | n + 1, L =>
      match List.argmax f L with
      | none => ∅
      | some x => insert x (topNOrdered f n (removeOrderedInput L x))

theorem removeOrderedInput_toFinset (L : List X) (x : X) :
    (removeOrderedInput L x).toFinset = L.toFinset.erase x := by
  classical
  ext y
  simp [removeOrderedInput, List.mem_toFinset, and_comm]

theorem topNOrdered_subset (f : X → ℕ) (n : ℕ) (L : List X) :
    topNOrdered f n L ⊆ L.toFinset := by
  induction n generalizing L with
  | zero =>
      simp [topNOrdered]
  | succ n ih =>
      cases harg : List.argmax f L with
      | none =>
          simp [topNOrdered, harg]
      | some x =>
          have hx : x ∈ L :=
            (List.argmax_eq_some_iff).mp harg |>.1
          have htail := ih (removeOrderedInput L x)
          have hfilter :
              (removeOrderedInput L x).toFinset ⊆ L.toFinset := by
            rw [removeOrderedInput_toFinset]
            exact Finset.erase_subset _ _
          simp only [topNOrdered, harg]
          intro y hy
          rcases Finset.mem_insert.mp hy with hyx | hyTail
          · simpa [hyx] using (List.mem_toFinset.mpr hx)
          · exact htail.trans hfilter hyTail

theorem topNOrdered_card_le (f : X → ℕ) (n : ℕ) (L : List X) :
    (topNOrdered f n L).card ≤ n := by
  induction n generalizing L with
  | zero =>
      simp [topNOrdered]
  | succ n ih =>
      cases harg : List.argmax f L with
      | none =>
          simp [topNOrdered, harg]
      | some x =>
          have htailSub := topNOrdered_subset f n (removeOrderedInput L x)
          have hxnot : x ∉ topNOrdered f n (removeOrderedInput L x) := by
            intro hmem
            have hmem' : x ∈ (removeOrderedInput L x).toFinset := htailSub hmem
            rw [removeOrderedInput_toFinset] at hmem'
            exact (Finset.mem_erase.mp hmem').1 rfl
          simp only [topNOrdered, harg]
          rw [Finset.card_insert_of_notMem hxnot]
          have htail := ih (removeOrderedInput L x)
          omega

/-- The deterministic selector maximizes the sum of frequencies among all
subsets of the supplied support with cardinality at most n. -/
theorem topNOrdered_optimal
    (f : X → ℕ) (n : ℕ) (L : List X) (A : Finset X)
    (hAS : A ⊆ L.toFinset) (hcard : A.card ≤ n) :
    (∑ y ∈ A, f y) ≤ ∑ y ∈ topNOrdered f n L, f y := by
  induction n generalizing L A with
  | zero =>
      have hA : A = ∅ := Finset.card_eq_zero.mp (Nat.eq_zero_of_le_zero hcard)
      simp [topNOrdered, hA]
  | succ n ih =>
      classical
      cases harg : List.argmax f L with
      | none =>
          have hL : L = [] := (List.argmax_eq_none).mp harg
          have hA : A = ∅ := by
            apply Finset.eq_empty_iff_forall_notMem.mpr
            intro y hy
            have hyL : y ∈ L.toFinset := hAS hy
            simp [hL] at hyL
          simp [topNOrdered, harg, hA]
      | some x =>
          have hspec := (List.argmax_eq_some_iff).mp harg
          have hxL : x ∈ L := hspec.1
          have hxS : x ∈ L.toFinset := List.mem_toFinset.mpr hxL
          have hmax : ∀ y ∈ L.toFinset, f y ≤ f x := by
            intro y hy
            exact hspec.2.1 y (List.mem_toFinset.mp hy)
          let tail := removeOrderedInput L x
          have htailS : tail.toFinset = L.toFinset.erase x := by
            exact removeOrderedInput_toFinset L x
          have hnot : x ∉ topNOrdered f n tail := by
            intro hmem
            have hsub := topNOrdered_subset f n tail hmem
            rw [htailS] at hsub
            exact (Finset.mem_erase.mp hsub).1 rfl
          have hsumTop :
              (∑ z ∈ insert x (topNOrdered f n tail), f z) =
                f x + ∑ z ∈ topNOrdered f n tail, f z :=
            Finset.sum_insert hnot
          simp only [topNOrdered, harg]
          by_cases hxA : x ∈ A
          · have hASerase : A.erase x ⊆ tail.toFinset := by
              intro y hy
              rw [htailS]
              exact Finset.mem_erase.mpr
                ⟨(Finset.mem_erase.mp hy).1, hAS (Finset.mem_erase.mp hy).2⟩
            have hcardErase : (A.erase x).card ≤ n := by
              have hc := Finset.card_erase_of_mem hxA
              omega
            have hIH := ih tail (A.erase x) hASerase hcardErase
            have hsumA : (∑ y ∈ A, f y) =
                (∑ y ∈ A.erase x, f y) + f x :=
              (Finset.sum_erase_add A f hxA).symm
            rw [hsumA, hsumTop]
            omega
          · by_cases hcardA : A.card ≤ n
            · have hASerase : A ⊆ tail.toFinset := by
                intro y hy
                rw [htailS]
                exact Finset.mem_erase.mpr
                  ⟨by intro hEq; subst y; exact hxA hy, hAS hy⟩
              have hIH := ih tail A hASerase hcardA
              rw [hsumTop]
              omega
            · have hAcard : A.card = n + 1 := by omega
              have hApos : 0 < A.card := by omega
              obtain ⟨y, hyA⟩ := Finset.card_pos.mp hApos
              have hyNe : y ≠ x := by
                intro h
                subst y
                exact hxA hyA
              have hyS : y ∈ L.toFinset := hAS hyA
              have hyL : y ∈ L := List.mem_toFinset.mp hyS
              have hASerase : A.erase y ⊆ tail.toFinset := by
                intro z hz
                rw [htailS]
                have hzA : z ∈ A := (Finset.mem_erase.mp hz).2
                have hzNeX : z ≠ x := by
                  intro hzx
                  subst z
                  exact hxA hzA
                exact Finset.mem_erase.mpr ⟨hzNeX, hAS hzA⟩
              have hcardErase : (A.erase y).card ≤ n := by
                rw [Finset.card_erase_of_mem hyA]
                omega
              have hIH := ih tail (A.erase y) hASerase hcardErase
              have hyMax : f y ≤ f x := hmax y hyS
              have hsumA : (∑ z ∈ A, f z) =
                  (∑ z ∈ A.erase y, f z) + f y :=
                (Finset.sum_erase_add A f hyA).symm
              rw [hsumA, hsumTop]
              omega

variable {S I : Type}
variable [Fintype I]

/-- Frequency of input x in subject s's finite query schedule. -/
def inputFrequency (q : S → I → X) (s : S) (x : X) : ℕ :=
  Fintype.card {i : I // q s i = x}

/-- The captured slot count is the sum of the frequencies of the selected
input values. This is the exact histogram identity for General.designMass. -/
theorem designMass_eq_frequencySum
    (q : S → I → X) (s : S) (A : Finset X) :
    designMass q s A = ∑ x ∈ A, inputFrequency q s x := by
  classical
  let Selected := {x : X // x ∈ A}
  let Captured := {i : I // q s i ∈ A}
  let Fiber : Selected → Type := fun x => {i : I // q s i = x.1}
  let e : Captured ≃ Σ x : Selected, Fiber x :=
    { toFun := fun i => ⟨⟨q s i.1, i.2⟩, ⟨i.1, rfl⟩⟩
      invFun := fun p => ⟨p.2.1, by
        rw [p.2.2]
        exact p.1.2⟩
      left_inv := by
        intro i
        apply Subtype.ext
        rfl
      right_inv := by
        intro p
        rcases p with ⟨x, i⟩
        rcases i with ⟨i, hi⟩
        have hq : q s i ∈ A := hi ▸ x.2
        have hx : (⟨q s i, hq⟩ : Selected) = x := Subtype.ext hi
        subst x
        rfl }
  have hcard :
      Fintype.card Captured = ∑ x : Selected, Fintype.card (Fiber x) := by
    rw [Fintype.card_congr e, Fintype.card_sigma]
  have hdesign : designMass q s A = Fintype.card Captured := by
    simpa [designMass, Captured] using
      (Fintype.card_subtype (fun i : I => q s i ∈ A)).symm
  have hsum :
      (∑ x : Selected, Fintype.card (Fiber x)) =
        ∑ x ∈ A, inputFrequency q s x := by
    simpa [Selected, Fiber, inputFrequency] using
      (Finset.sum_coe_sort A (inputFrequency q s))
  calc
    designMass q s A = Fintype.card Captured := hdesign
    _ = ∑ x : Selected, Fintype.card (Fiber x) := hcard
    _ = ∑ x ∈ A, inputFrequency q s x := hsum

/-- Computable ordered anchor function. The caller supplies an ordered list
of support values; it must enumerate exactly the queried input support. -/
def orderedAnchors (n : ℕ) (q : S → I → X)
    (rankedSupport : S → List X) : S → Finset X :=
  fun s => topNOrdered (inputFrequency q s) n (rankedSupport s)

theorem orderedAnchors_size
    (n : ℕ) (q : S → I → X) (rankedSupport : S → List X)
    (s : S) :
    (orderedAnchors n q rankedSupport s).card ≤ n :=
  topNOrdered_card_le (inputFrequency q s) n (rankedSupport s)

/-- If rankedSupport enumerates queriedInputs, the ordered selector is an
exact optimizer over all finite anchor sets of size at most n. -/
theorem orderedAnchors_optimal
    [Fintype S] (n : ℕ) (q : S → I → X) (rankedSupport : S → List X)
    (hSupport : ∀ s, (rankedSupport s).toFinset = queriedInputs q s)
    (s : S) (B : Finset X) (hB : B.card ≤ n) :
    designMass q s B ≤ designMass q s (orderedAnchors n q rankedSupport s) := by
  let support := queriedInputs q s
  let B' := B ∩ support
  have hmass : designMass q s B = designMass q s B' := by
    simpa [B', support] using designMass_inter_queriedInputs q s B
  have hsub : B' ⊆ (rankedSupport s).toFinset := by
    rw [hSupport s]
    exact Finset.inter_subset_right
  have hcard : B'.card ≤ n :=
    le_trans (Finset.card_le_card Finset.inter_subset_left) hB
  have hscore := topNOrdered_optimal
    (inputFrequency q s) n (rankedSupport s) B' hsub hcard
  have hleft : designMass q s B' = ∑ x ∈ B', inputFrequency q s x :=
    designMass_eq_frequencySum q s B'
  have hright :
      designMass q s (orderedAnchors n q rankedSupport s) =
        ∑ x ∈ orderedAnchors n q rankedSupport s, inputFrequency q s x :=
    designMass_eq_frequencySum q s (orderedAnchors n q rankedSupport s)
  rw [hmass, hleft, hright]
  exact hscore

/-- Exact HPG finite-n distance theorem using the deterministic ordered
top-n selector. This preserves the original General theorem and adds an
explicit ranking input for tie-breaking when X has no built-in order. -/
theorem exact_minimum_distance_for_ordered_schedule
    {Θ : Type} {n : ℕ} [Fintype S]
    (F : CalibratedFamily n Θ S X I) (q : S → I → X)
    (rankedSupport : S → List X)
    (hSupport : ∀ s, (rankedSupport s).toFinset = queriedInputs q s) :
    (∀ w₁ w₂ : F.World, F.target w₁ ≠ F.target w₂ →
      effectiveInformation q (orderedAnchors n q rankedSupport) ≤
        scheduleDistance F.response q w₁ w₂) ∧
    (∃ w₁ w₂ : F.World,
      F.target w₁ ≠ F.target w₂ ∧
      scheduleDistance F.response q w₁ w₂ =
        effectiveInformation q (orderedAnchors n q rankedSupport)) := by
  apply exact_minimum_distance F q (orderedAnchors n q rankedSupport)
  · intro s
    exact orderedAnchors_size n q rankedSupport s
  · intro s B hB
    exact orderedAnchors_optimal n q rankedSupport hSupport s B hB

#print axioms topNOrdered
#print axioms orderedAnchors
#print axioms topNOrdered_optimal
#print axioms orderedAnchors_optimal
#print axioms exact_minimum_distance_for_ordered_schedule

end HPGFiniteN