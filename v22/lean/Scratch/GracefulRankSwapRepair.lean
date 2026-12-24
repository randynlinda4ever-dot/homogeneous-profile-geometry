import Mathlib

/-!
# HPG v22 — Two-rank-swap repair for an infinite leaf-extension family

For every s ≥ 0, begin with a five-vertex core with edges
1--2, 2--4, 0--3, 0--4. Attach s leaves at vertex 0, then attach
one new leaf at vertex 2.

The order-preserving rank insertion used in the source construction is
repaired by swapping ranks 1 and 2, then ranks 4 and 5. The resulting
vertex and edge ranks are both bijective for every s.

This is an infinite family of graceful trees, not a universal theorem.
-/

namespace HPG.GracefulRankSwapRepair

abbrev Vertex (s : ℕ) := Sum (Fin 6) (Fin s)
abbrev Edge (s : ℕ) := Sum (Fin 4) (Sum (Fin s) PUnit)

def core {s : ℕ} (i : Fin 6) : Vertex s := Sum.inl i
def pad {s : ℕ} (i : Fin s) : Vertex s := Sum.inr i

/-- Core labels after the two rank swaps: 0,2,1,5,4,3. -/
def coreLabel (v : Fin 6) : ℕ :=
  match v.val with
  | 0 => 0
  | 1 => 2
  | 2 => 1
  | 3 => 5
  | 4 => 4
  | 5 => 3
  | _ => 0

theorem coreLabel_injective : Function.Injective coreLabel := by
  decide

theorem coreLabel_le_five (v : Fin 6) : coreLabel v ≤ 5 := by
  fin_cases v <;> decide

/-- The complete repaired labeling. The s padding leaves occupy ranks
    6 through s+5. -/
def label (s : ℕ) : Vertex s → ℕ
  | Sum.inl v => coreLabel v
  | Sum.inr i => i.val + 6

/-- The four fixed core edges, in the order 1,3,5,4. -/
def coreEnds {s : ℕ} (e : Fin 4) : Vertex s × Vertex s :=
  match e.val with
  | 0 => (core 1, core 2)
  | 1 => (core 2, core 4)
  | 2 => (core 0, core 3)
  | 3 => (core 0, core 4)
  | _ => (core 0, core 1)

/-- The full edge family: four core edges, s leaves at core vertex 0,
    and one new leaf at core vertex 2. -/
def ends (s : ℕ) : Edge s → Vertex s × Vertex s
  | Sum.inl e => coreEnds e
  | Sum.inr (Sum.inl i) => (core 0, pad i)
  | Sum.inr (Sum.inr _) => (core 2, core 5)

def edgeLength (s : ℕ) (e : Edge s) : ℕ :=
  Nat.dist (label s (ends s e).1) (label s (ends s e).2)

theorem edgeLength_core (s : ℕ) (e : Fin 4) :
    edgeLength s (Sum.inl e) =
      match e.val with
      | 0 => 1
      | 1 => 3
      | 2 => 5
      | 3 => 4
      | _ => 1 := by
  fin_cases e <;>
    norm_num [edgeLength, ends, coreEnds, label, core, coreLabel, Nat.dist]

theorem edgeLength_pad (s : ℕ) (i : Fin s) :
    edgeLength s (Sum.inr (Sum.inl i)) = i.val + 6 := by
  change Nat.dist (coreLabel 0) (i.val + 6) = i.val + 6
  simp [coreLabel]
  unfold Nat.dist
  omega

theorem edgeLength_new_leaf (s : ℕ) :
    edgeLength s (Sum.inr (Sum.inr PUnit.unit)) = 2 := by
  change Nat.dist (coreLabel 2) (coreLabel 5) = 2
  norm_num [coreLabel, Nat.dist]

/-- The corrected vertex labels are all distinct. -/
theorem label_injective (s : ℕ) : Function.Injective (label s) := by
  intro a b hab
  cases a with
  | inl i =>
    cases b with
    | inl j =>
      exact congrArg Sum.inl (coreLabel_injective hab)
    | inr j =>
      simp [label] at hab
      have hi := coreLabel_le_five i
      omega
  | inr i =>
    cases b with
    | inl j =>
      simp [label] at hab
      have hj := coreLabel_le_five j
      omega
    | inr j =>
      simp [label] at hab
      apply congrArg Sum.inr
      apply Fin.ext
      omega

/-- Every vertex rank 0,...,s+5 is represented. -/
theorem label_covers_palette (s : ℕ) (d : Fin (s + 6)) :
    ∃ v : Vertex s, label s v = d.val := by
  by_cases h0 : d.val = 0
  · exact ⟨core 0, by simp [label, core, coreLabel, h0]⟩
  · by_cases h1 : d.val = 1
    · exact ⟨core 2, by simp [label, core, coreLabel, h1]⟩
    · by_cases h2 : d.val = 2
      · exact ⟨core 1, by simp [label, core, coreLabel, h2]⟩
      · by_cases h3 : d.val = 3
        · exact ⟨core 5, by simp [label, core, coreLabel, h3]⟩
        · by_cases h4 : d.val = 4
          · exact ⟨core 4, by simp [label, core, coreLabel, h4]⟩
          · by_cases h5 : d.val = 5
            · exact ⟨core 3, by simp [label, core, coreLabel, h5]⟩
            · have hlo : 6 ≤ d.val := by omega
              have hdlt : d.val < s + 6 := d.isLt
              have hsub : d.val - 6 < s := by omega
              let i : Fin s := ⟨d.val - 6, hsub⟩
              exact ⟨pad i, by simp [label, pad, i]; omega⟩

theorem label_exactly_once (s : ℕ) (d : Fin (s + 6)) :
    ∃! v : Vertex s, label s v = d.val := by
  obtain ⟨v, hv⟩ := label_covers_palette s d
  exact ⟨v, hv, fun w hw => label_injective s (hw.trans hv.symm)⟩

/-- Edge lengths are pairwise distinct for every padding size. -/
theorem edgeLength_injective (s : ℕ) :
    Function.Injective (edgeLength s) := by
  intro e₁ e₂ h
  cases e₁ with
  | inl a =>
    cases e₂ with
    | inl b =>
      rw [edgeLength_core s a, edgeLength_core s b] at h
      fin_cases a <;> fin_cases b <;> norm_num at h ⊢
    | inr b =>
      cases b with
      | inl i =>
        rw [edgeLength_core s a, edgeLength_pad s i] at h
        fin_cases a <;> norm_num at h
      | inr u =>
        rw [edgeLength_core s a, edgeLength_new_leaf s] at h
        fin_cases a <;> norm_num at h
  | inr a =>
    cases a with
    | inl i =>
      cases e₂ with
      | inl b =>
        rw [edgeLength_pad s i, edgeLength_core s b] at h
        fin_cases b <;> norm_num at h <;> omega
      | inr b =>
        cases b with
        | inl j =>
          rw [edgeLength_pad s i, edgeLength_pad s j] at h
          have hij : i.val = j.val := by omega
          apply congrArg (fun k : Fin s => Sum.inr (Sum.inl k))
          exact Fin.ext hij
        | inr u =>
          rw [edgeLength_pad s i, edgeLength_new_leaf s] at h
          omega
    | inr u =>
      cases e₂ with
      | inl b =>
        rw [edgeLength_new_leaf s, edgeLength_core s b] at h
        fin_cases b <;> norm_num at h
      | inr b =>
        cases b with
        | inl j =>
          rw [edgeLength_new_leaf s, edgeLength_pad s j] at h
          omega
        | inr v =>
          rfl

/-- Every rank in the required edge palette occurs. -/
theorem edgeLength_covers_palette (s : ℕ) (d : Fin (s + 5)) :
    ∃ e : Edge s, edgeLength s e = d.val + 1 := by
  by_cases h0 : d.val = 0
  · refine ⟨Sum.inl 0, ?_⟩
    norm_num [edgeLength, ends, coreEnds, label, core, coreLabel, Nat.dist, h0]
  · by_cases h1 : d.val = 1
    · exact ⟨Sum.inr (Sum.inr PUnit.unit), by
        rw [edgeLength_new_leaf s, h1]⟩
    · by_cases h2 : d.val = 2
      · refine ⟨Sum.inl 1, ?_⟩
        norm_num [edgeLength, ends, coreEnds, label, core, coreLabel, Nat.dist, h2]
      · by_cases h3 : d.val = 3
        · refine ⟨Sum.inl 3, ?_⟩
          norm_num [edgeLength, ends, coreEnds, label, core, coreLabel, Nat.dist, h3]
        · by_cases h4 : d.val = 4
          · refine ⟨Sum.inl 2, ?_⟩
            norm_num [edgeLength, ends, coreEnds, label, core, coreLabel, Nat.dist, h4]
          · have hlo : 5 ≤ d.val := by omega
            have hdlt : d.val < s + 5 := d.isLt
            have hsub : d.val - 5 < s := by omega
            let i : Fin s := ⟨d.val - 5, hsub⟩
            refine ⟨Sum.inr (Sum.inl i), ?_⟩
            rw [edgeLength_pad]
            simp [i]
            omega

theorem edgeLength_exactly_once (s : ℕ) (d : Fin (s + 5)) :
    ∃! e : Edge s, edgeLength s e = d.val + 1 := by
  obtain ⟨e, he⟩ := edgeLength_covers_palette s d
  exact ⟨e, he, fun f hf => edgeLength_injective s (hf.trans he.symm)⟩

/-- For every s, the two-swap repair gives a bijective vertex palette and
    every required edge difference exactly once. -/
theorem graceful_two_swap_family (s : ℕ) :
    (∀ d : Fin (s + 6), ∃! v : Vertex s, label s v = d.val) ∧
    (∀ d : Fin (s + 5), ∃! e : Edge s,
      edgeLength s e = d.val + 1) := by
  exact ⟨label_exactly_once s, edgeLength_exactly_once s⟩

/-- Raw vertex labels immediately after inserting the new leaf at rank 3:
    old ranks 3 and above are shifted upward by one. -/
def insertedCoreLabel (v : Fin 6) : ℕ :=
  match v.val with
  | 0 => 0
  | 1 => 1
  | 2 => 2
  | 3 => 4
  | 4 => 5
  | 5 => 3
  | _ => 0

def insertedLabel (s : ℕ) : Vertex s → ℕ
  | Sum.inl v => insertedCoreLabel v
  | Sum.inr i => i.val + 6

theorem insertedCoreLabel_injective : Function.Injective insertedCoreLabel := by
  decide

theorem insertedCoreLabel_le_five (v : Fin 6) : insertedCoreLabel v ≤ 5 := by
  fin_cases v <;> decide

theorem insertedLabel_injective (s : ℕ) : Function.Injective (insertedLabel s) := by
  intro a b hab
  cases a with
  | inl i =>
    cases b with
    | inl j =>
      exact congrArg Sum.inl (insertedCoreLabel_injective hab)
    | inr j =>
      simp [insertedLabel] at hab
      have hi := insertedCoreLabel_le_five i
      omega
  | inr i =>
    cases b with
    | inl j =>
      simp [insertedLabel] at hab
      have hj := insertedCoreLabel_le_five j
      omega
    | inr j =>
      simp [insertedLabel] at hab
      apply congrArg Sum.inr
      apply Fin.ext
      omega

theorem insertedLabel_covers_palette (s : ℕ) (d : Fin (s + 6)) :
    ∃ v : Vertex s, insertedLabel s v = d.val := by
  by_cases h0 : d.val = 0
  · exact ⟨core 0, by simp [insertedLabel, core, insertedCoreLabel, h0]⟩
  · by_cases h1 : d.val = 1
    · exact ⟨core 1, by simp [insertedLabel, core, insertedCoreLabel, h1]⟩
    · by_cases h2 : d.val = 2
      · exact ⟨core 2, by simp [insertedLabel, core, insertedCoreLabel, h2]⟩
      · by_cases h3 : d.val = 3
        · exact ⟨core 5, by simp [insertedLabel, core, insertedCoreLabel, h3]⟩
        · by_cases h4 : d.val = 4
          · exact ⟨core 3, by simp [insertedLabel, core, insertedCoreLabel, h4]⟩
          · by_cases h5 : d.val = 5
            · exact ⟨core 4, by simp [insertedLabel, core, insertedCoreLabel, h5]⟩
            · have hlo : 6 ≤ d.val := by omega
              have hdlt : d.val < s + 6 := d.isLt
              have hsub : d.val - 6 < s := by omega
              let i : Fin s := ⟨d.val - 6, hsub⟩
              exact ⟨pad i, by simp [insertedLabel, pad, i]; omega⟩

theorem insertedLabel_exactly_once (s : ℕ) (d : Fin (s + 6)) :
    ∃! v : Vertex s, insertedLabel s v = d.val := by
  obtain ⟨v, hv⟩ := insertedLabel_covers_palette s d
  exact ⟨v, hv, fun w hw => insertedLabel_injective s (hw.trans hv.symm)⟩

/-- Swap the numerical ranks a and b, fixing every other rank. -/
def swapRankValues (a b x : ℕ) : ℕ :=
  if x = a then b else if x = b then a else x

def twoSwapLabel (s : ℕ) (v : Vertex s) : ℕ :=
  swapRankValues 4 5 (swapRankValues 1 2 (insertedLabel s v))

theorem swapRankValues_above (a b x : ℕ) (ha : a < x) (hb : b < x) :
    swapRankValues a b x = x := by
  simp [swapRankValues, Nat.ne_of_gt ha, Nat.ne_of_gt hb]

/-- The two disjoint transpositions (1 2) and (4 5) transform the
    order-inserted labeling into the graceful labeling above. -/
theorem rank_insertion_then_two_swaps (s : ℕ) (v : Vertex s) :
    twoSwapLabel s v = label s v := by
  cases v with
  | inl x =>
      fin_cases x <;>
        norm_num [twoSwapLabel, insertedLabel, label, swapRankValues,
          insertedCoreLabel, coreLabel]
  | inr i =>
      simp only [twoSwapLabel, insertedLabel, label]
      rw [swapRankValues_above 1 2 (i.val + 6) (by omega) (by omega)]
      rw [swapRankValues_above 4 5 (i.val + 6) (by omega) (by omega)]

/-- The raw rank insertion has a repeated length: the old edge 1--2
    and the newly attached edge at vertex 2 both have difference 1. -/
def insertedEdgeLength (s : ℕ) (e : Edge s) : ℕ :=
  Nat.dist (insertedLabel s (ends s e).1) (insertedLabel s (ends s e).2)

theorem insertedEdgeLength_core (s : ℕ) (e : Fin 4) :
    insertedEdgeLength s (Sum.inl e) =
      match e.val with
      | 0 => 1
      | 1 => 3
      | 2 => 4
      | 3 => 5
      | _ => 1 := by
  fin_cases e <;>
    norm_num [insertedEdgeLength, ends, coreEnds, core,
      insertedLabel, insertedCoreLabel, Nat.dist]

theorem insertedEdgeLength_pad (s : ℕ) (i : Fin s) :
    insertedEdgeLength s (Sum.inr (Sum.inl i)) = i.val + 6 := by
  norm_num [insertedEdgeLength, ends, core, pad, insertedLabel,
    insertedCoreLabel, Nat.dist]

theorem insertedEdgeLength_new_leaf (s : ℕ) :
    insertedEdgeLength s (Sum.inr (Sum.inr PUnit.unit)) = 1 := by
  norm_num [insertedEdgeLength, ends, core, insertedLabel,
    insertedCoreLabel, Nat.dist]

/-- The uncorrected rank insertion leaves edge length two absent. -/
theorem insertedEdgeLength_missing_two (s : ℕ) (e : Edge s) :
    insertedEdgeLength s e ≠ 2 := by
  cases e with
  | inl e =>
      rw [insertedEdgeLength_core]
      fin_cases e <;> norm_num
  | inr e =>
      cases e with
      | inl i =>
          rw [insertedEdgeLength_pad]
          omega
      | inr u =>
          rw [insertedEdgeLength_new_leaf]
          norm_num

theorem rank_insertion_collision (s : ℕ) :
    insertedEdgeLength s (Sum.inl (0 : Fin 4)) =
      insertedEdgeLength s (Sum.inr (Sum.inr PUnit.unit)) := by
  norm_num [insertedEdgeLength, ends, coreEnds, core, insertedLabel,
    insertedCoreLabel, Nat.dist]

theorem order_preserving_rank_insertion_fails (s : ℕ) :
    ¬ Function.Injective (insertedEdgeLength s) := by
  intro hinj
  let e₁ : Edge s := Sum.inl (0 : Fin 4)
  let e₂ : Edge s := Sum.inr (Sum.inr PUnit.unit)
  have h := hinj (show insertedEdgeLength s e₁ =
      insertedEdgeLength s e₂ from rank_insertion_collision s)
  simp [e₁, e₂] at h

/-- The full repair is an actual rank-permutation operation, not merely
    a separate choice of a graceful labeling. -/
theorem two_swaps_repair_inserted_labeling (s : ℕ) :
    (∀ v : Vertex s, twoSwapLabel s v = label s v) ∧
    Function.Injective (twoSwapLabel s) ∧
    (∀ d : Fin (s + 5), ∃! e : Edge s,
      edgeLength s e = d.val + 1) := by
  refine ⟨rank_insertion_then_two_swaps s, ?_, edgeLength_exactly_once s⟩
  intro a b hab
  rw [rank_insertion_then_two_swaps s a,
    rank_insertion_then_two_swaps s b] at hab
  exact label_injective s hab

#print axioms label_injective
#print axioms label_covers_palette
#print axioms edgeLength_core
#print axioms edgeLength_pad
#print axioms edgeLength_new_leaf
#print axioms edgeLength_injective
#print axioms edgeLength_covers_palette
#print axioms graceful_two_swap_family
#print axioms insertedLabel_injective
#print axioms insertedLabel_covers_palette
#print axioms insertedLabel_exactly_once
#print axioms rank_insertion_then_two_swaps
#print axioms insertedEdgeLength_missing_two
#print axioms rank_insertion_collision
#print axioms order_preserving_rank_insertion_fails
#print axioms two_swaps_repair_inserted_labeling

end HPG.GracefulRankSwapRepair