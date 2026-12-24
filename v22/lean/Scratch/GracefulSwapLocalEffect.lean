import Mathlib

/-!
# HPG v22 — Necessary local conditions for a rank-swap repair

A numerical rank transposition changes edge differences only on edges
incident to one of the two vertices whose labels are exchanged.

Consequently, any one-swap repair of a duplicated edge difference must touch
at least one edge carrying that duplicate, and any newly created missing
difference must appear on an edge incident to the swap support. These
conditions are independent of the tree shape.
-/

namespace HPG.GracefulSwapLocalEffect

variable {V E : Type*} [DecidableEq V]

/-- Exchange the labels carried by two vertices. -/
def swapAt (f : V → ℕ) (x y v : V) : ℕ :=
  if v = x then f y else if v = y then f x else f v

/-- The endpoints of an edge meet the support of the transposition. -/
def touchesPair (ends : E → V × V) (x y : V) (e : E) : Prop :=
  (ends e).1 = x ∨ (ends e).1 = y ∨
  (ends e).2 = x ∨ (ends e).2 = y

/-- The numerical difference carried by an edge. -/
def edgeLength (f : V → ℕ) (ends : E → V × V) (e : E) : ℕ :=
  Nat.dist (f (ends e).1) (f (ends e).2)

theorem swapAt_other (f : V → ℕ) (x y v : V)
    (hvx : v ≠ x) (hvy : v ≠ y) :
    swapAt f x y v = f v := by
  simp [swapAt, hvx, hvy]

theorem distance_unchanged_off_support
    (f : V → ℕ) (x y u v : V)
    (hux : u ≠ x) (huy : u ≠ y)
    (hvx : v ≠ x) (hvy : v ≠ y) :
    Nat.dist (swapAt f x y u) (swapAt f x y v) =
      Nat.dist (f u) (f v) := by
  rw [swapAt_other f x y u hux huy,
      swapAt_other f x y v hvx hvy]

/-- An edge outside the support of a rank transposition keeps its difference. -/
theorem edgeLength_swap_unchanged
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
  exact distance_unchanged_off_support f x y
    (ends e).1 (ends e).2 hux huy hvx hvy

/-- If a single transposition makes the edge-length map injective,
    then the old edge-length map was already injective when restricted
    to edges disjoint from both swapped vertices. -/
theorem successful_swap_forces_unaffected_injective
    (f : V → ℕ) (ends : E → V × V) (x y : V)
    (hrepairInjective :
      Function.Injective (fun e => edgeLength (swapAt f x y) ends e)) :
    ∀ e₁ e₂ : E, ¬ touchesPair ends x y e₁ →
      ¬ touchesPair ends x y e₂ →
      edgeLength f ends e₁ = edgeLength f ends e₂ → e₁ = e₂ := by
  intro e₁ e₂ hout₁ hout₂ heq
  have hnew :
      edgeLength (swapAt f x y) ends e₁ =
        edgeLength (swapAt f x y) ends e₂ := by
    rw [edgeLength_swap_unchanged f ends x y e₁ hout₁,
        edgeLength_swap_unchanged f ends x y e₂ hout₂]
    exact heq
  exact hrepairInjective hnew

/-- A single transposition cannot remove a duplicated edge difference
    unless at least one of the two colliding edges meets the swap support. -/
theorem one_swap_must_touch_duplicate
    (f : V → ℕ) (ends : E → V × V) (x y : V)
    (e₁ e₂ : E) (hedges : e₁ ≠ e₂)
    (hduplicate : edgeLength f ends e₁ = edgeLength f ends e₂)
    (hrepairInjective :
      Function.Injective (fun e => edgeLength (swapAt f x y) ends e)) :
    touchesPair ends x y e₁ ∨ touchesPair ends x y e₂ := by
  by_contra h
  have hout₁ : ¬ touchesPair ends x y e₁ := by
    intro h₁
    exact h (Or.inl h₁)
  have hout₂ : ¬ touchesPair ends x y e₂ := by
    intro h₂
    exact h (Or.inr h₂)
  have hu₁ := edgeLength_swap_unchanged f ends x y e₁ hout₁
  have hu₂ := edgeLength_swap_unchanged f ends x y e₂ hout₂
  have hnew : edgeLength (swapAt f x y) ends e₁ =
      edgeLength (swapAt f x y) ends e₂ := by
    rw [hu₁, hu₂, hduplicate]
  exact hedges (hrepairInjective hnew)

/-- A missing edge difference can only be introduced by an edge meeting
    the transposition support. -/
theorem one_swap_must_create_missing_difference_on_incident_edge
    (f : V → ℕ) (ends : E → V × V) (x y : V) (d : ℕ)
    (hmissing : ∀ e, edgeLength f ends e ≠ d)
    (hcreated : ∃ e, edgeLength (swapAt f x y) ends e = d) :
    ∃ e, touchesPair ends x y e ∧
      edgeLength (swapAt f x y) ends e = d := by
  obtain ⟨e, he⟩ := hcreated
  by_contra h
  have hout : ¬ touchesPair ends x y e := by
    intro ht
    exact h ⟨e, ht, he⟩
  have hu := edgeLength_swap_unchanged f ends x y e hout
  exact hmissing e (hu.symm.trans he)

/-- A one-swap repair of a one-defect labeling must satisfy both local
    obligations: touch a duplicate and create the missing rank locally. -/
theorem one_swap_repair_local_obligations
    (f : V → ℕ) (ends : E → V × V) (x y : V)
    (e₁ e₂ : E) (hedges : e₁ ≠ e₂)
    (hduplicate : edgeLength f ends e₁ = edgeLength f ends e₂)
    (d : ℕ)
    (hmissing : ∀ e, edgeLength f ends e ≠ d)
    (hrepairInjective :
      Function.Injective (fun e => edgeLength (swapAt f x y) ends e))
    (hcreates : ∃ e, edgeLength (swapAt f x y) ends e = d) :
    (touchesPair ends x y e₁ ∨ touchesPair ends x y e₂) ∧
    (∃ e, touchesPair ends x y e ∧
      edgeLength (swapAt f x y) ends e = d) := by
  exact ⟨one_swap_must_touch_duplicate f ends x y e₁ e₂
      hedges hduplicate hrepairInjective,
    one_swap_must_create_missing_difference_on_incident_edge
      f ends x y d hmissing hcreates⟩

#print axioms edgeLength_swap_unchanged
#print axioms successful_swap_forces_unaffected_injective
#print axioms one_swap_must_touch_duplicate
#print axioms one_swap_must_create_missing_difference_on_incident_edge
#print axioms one_swap_repair_local_obligations

end HPG.GracefulSwapLocalEffect