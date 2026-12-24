import Mathlib

/-!
# HPG v22 — Exact multiset update under a vertex-rank transposition

This module strengthens the support-locality theorem: the full multiset
of edge differences after a swap splits exactly into (i) recomputed
differences on incident edges and (ii) the unchanged old differences on
nonincident edges. Multiplicities are retained.
-/

namespace HPG.GracefulSwapMultisetUpdate

variable {V E : Type*}

def swapAt [DecidableEq V] (f : V → ℕ) (x y v : V) : ℕ :=
  if v = x then f y else if v = y then f x else f v

def touchesPair (ends : E → V × V) (x y : V) (e : E) : Prop :=
  (ends e).1 = x ∨ (ends e).1 = y ∨
  (ends e).2 = x ∨ (ends e).2 = y

def edgeLength (f : V → ℕ) (ends : E → V × V) (e : E) : ℕ :=
  Nat.dist (f (ends e).1) (f (ends e).2)

def edgeLengthMultiset [Fintype E] (f : V → ℕ) (ends : E → V × V) : Multiset ℕ :=
  (Finset.univ : Finset E).val.map (edgeLength f ends)

noncomputable def affectedEdges [Fintype E] (ends : E → V × V) (x y : V) : Multiset E := by
  classical
  exact (Finset.univ : Finset E).val.filter (touchesPair ends x y)

noncomputable def unaffectedEdges [Fintype E] (ends : E → V × V) (x y : V) : Multiset E := by
  classical
  exact (Finset.univ : Finset E).val.filter (fun e => ¬ touchesPair ends x y e)

theorem swapAt_other [DecidableEq V] (f : V → ℕ) (x y v : V)
    (hvx : v ≠ x) (hvy : v ≠ y) :
    swapAt f x y v = f v := by
  simp [swapAt, hvx, hvy]

theorem edgeLength_swap_unchanged [DecidableEq V]
    (f : V → ℕ) (ends : E → V × V) (x y : V) (e : E)
    (hout : ¬ touchesPair ends x y e) :
    edgeLength (swapAt f x y) ends e = edgeLength f ends e := by
  have hux : (ends e).1 ≠ x := by
    intro h
    exact hout (Or.inl h)
  have huy : (ends e).1 ≠ y := by
    intro h
    exact hout (Or.inr (Or.inl h))
  have hvx : (ends e).2 ≠ x := by
    intro h
    exact hout (Or.inr (Or.inr (Or.inl h)))
  have hvy : (ends e).2 ≠ y := by
    intro h
    exact hout (Or.inr (Or.inr (Or.inr h)))
  simp [edgeLength, swapAt_other, hux, huy, hvx, hvy]

variable [Fintype E]

/-- Split the full initial edge-difference multiset into incident and
    nonincident contributions, without losing multiplicities. -/
theorem edgeLengthMultiset_split
    (f : V → ℕ) (ends : E → V × V) (x y : V) :
    edgeLengthMultiset f ends =
      (affectedEdges ends x y).map (edgeLength f ends) +
      (unaffectedEdges ends x y).map (edgeLength f ends) := by
  classical
  unfold edgeLengthMultiset affectedEdges unaffectedEdges
  conv_lhs =>
    rw [← Multiset.filter_add_not (touchesPair ends x y)
      (Finset.univ : Finset E).val]
  rw [Multiset.map_add]

/-- Exact update identity: recompute precisely the edges meeting the
    transposition support, and retain every other old edge difference. -/
theorem edgeLengthMultiset_after_swap [DecidableEq V]
    (f : V → ℕ) (ends : E → V × V) (x y : V) :
    edgeLengthMultiset (swapAt f x y) ends =
      (affectedEdges ends x y).map (edgeLength (swapAt f x y) ends) +
      (unaffectedEdges ends x y).map (edgeLength f ends) := by
  classical
  rw [edgeLengthMultiset_split (swapAt f x y) ends x y]
  apply congrArg (fun M : Multiset ℕ =>
    (affectedEdges ends x y).map
      (edgeLength (swapAt f x y) ends) + M)
  refine Multiset.map_congr rfl ?_
  intro e he
  exact edgeLength_swap_unchanged f ends x y e
    ((Multiset.mem_filter.mp he).2)

/-- Every numerical edge difference has an exact count balance after
    a single swap: its final multiplicity is the sum of its multiplicity
    on recomputed incident edges and on untouched old edges. -/
theorem edgeLengthMultiset_count_after_swap
    [DecidableEq V]
    (f : V → ℕ) (ends : E → V × V) (x y : V) (d : ℕ) :
    Multiset.count d (edgeLengthMultiset (swapAt f x y) ends) =
      Multiset.count d
        ((affectedEdges ends x y).map (edgeLength (swapAt f x y) ends)) +
      Multiset.count d
        ((unaffectedEdges ends x y).map (edgeLength f ends)) := by
  rw [edgeLengthMultiset_after_swap, Multiset.count_add]

/-- The count of a length in the initial multiset splits into old
    occurrences on affected and unaffected edges. -/
theorem edgeLengthMultiset_count_split
    (f : V → ℕ) (ends : E → V × V) (x y : V) (d : ℕ) :
    Multiset.count d (edgeLengthMultiset f ends) =
      Multiset.count d
        ((affectedEdges ends x y).map (edgeLength f ends)) +
      Multiset.count d
        ((unaffectedEdges ends x y).map (edgeLength f ends)) := by
  rw [edgeLengthMultiset_split, Multiset.count_add]

/-- Untouched old occurrences can never exceed the final multiplicity of
    the same difference, because they survive every rank transposition. -/
theorem unaffected_old_count_le_final
    [DecidableEq V]
    (f : V → ℕ) (ends : E → V × V) (x y : V) (d : ℕ) :
    Multiset.count d
      ((unaffectedEdges ends x y).map (edgeLength f ends)) ≤
    Multiset.count d (edgeLengthMultiset (swapAt f x y) ends) := by
  rw [edgeLengthMultiset_count_after_swap]
  omega

/-- Quantitative duplicate constraint: if the final multiplicity of d is
    at most q, then at least count_initial(d)-q old occurrences of d must
    lie on edges incident to the two swapped vertices. -/
theorem one_swap_must_touch_duplicate_surplus
    [DecidableEq V]
    (f : V → ℕ) (ends : E → V × V) (x y : V) (d q : ℕ)
    (hfinal :
      Multiset.count d (edgeLengthMultiset (swapAt f x y) ends) ≤ q) :
    Multiset.count d
      ((affectedEdges ends x y).map (edgeLength f ends)) + q ≥
    Multiset.count d (edgeLengthMultiset f ends) := by
  have hsplit := edgeLengthMultiset_count_split f ends x y d
  have hstay := unaffected_old_count_le_final f ends x y d
  omega

/-- If a difference was absent before the swap and must occur exactly once
    afterwards, it must be created exactly once on affected edges. -/
theorem missing_difference_created_once_locally
    [DecidableEq V]
    (f : V → ℕ) (ends : E → V × V) (x y : V) (d : ℕ)
    (hinitial : Multiset.count d (edgeLengthMultiset f ends) = 0)
    (hfinal :
      Multiset.count d (edgeLengthMultiset (swapAt f x y) ends) = 1) :
    Multiset.count d
      ((affectedEdges ends x y).map (edgeLength (swapAt f x y) ends)) = 1 := by
  have hsplit := edgeLengthMultiset_count_split f ends x y d
  have hstay := unaffected_old_count_le_final f ends x y d
  have hstayZero :
      Multiset.count d
        ((unaffectedEdges ends x y).map (edgeLength f ends)) = 0 := by
    omega
  have hupdate := edgeLengthMultiset_count_after_swap f ends x y d
  omega

/-- The exact graceful-repair test for a given transposition is local:
    the newly computed incident-edge differences, together with the old
    nonincident-edge differences, must equal the target difference multiset. -/
def targetDifferenceMultiset (m : ℕ) : Multiset ℕ :=
  (Finset.Icc 1 m).val

theorem one_swap_graceful_iff_local_multiset_balance
    [DecidableEq V]
    (f : V → ℕ) (ends : E → V × V) (x y : V) (m : ℕ) :
    edgeLengthMultiset (swapAt f x y) ends = targetDifferenceMultiset m ↔
      (affectedEdges ends x y).map (edgeLength (swapAt f x y) ends) +
        (unaffectedEdges ends x y).map (edgeLength f ends) =
          targetDifferenceMultiset m := by
  rw [edgeLengthMultiset_after_swap]

#print axioms edgeLength_swap_unchanged
#print axioms edgeLengthMultiset_split
#print axioms edgeLengthMultiset_after_swap
#print axioms edgeLengthMultiset_count_after_swap
#print axioms edgeLengthMultiset_count_split
#print axioms one_swap_must_touch_duplicate_surplus
#print axioms missing_difference_created_once_locally
#print axioms one_swap_graceful_iff_local_multiset_balance

end HPG.GracefulSwapMultisetUpdate