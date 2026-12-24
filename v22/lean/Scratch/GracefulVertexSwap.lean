import Mathlib

/-!
# HPG v22 — Local vertex-rank transpositions and branch-spectrum repair

A transposition of two vertex labels has support only at those two vertices.
For a small rooted branch consisting of a common zero-labelled parent, two
children, and one lower-labelled neighbour attached to the larger child,
the transposition exchanges the two parent-edge lengths and changes exactly
one remaining edge length from b-c to a-c. This is the local mechanism used
by the second swap in the rank-insertion repair family.
-/

namespace HPG.GracefulVertexSwap

variable {V : Type*} [DecidableEq V]

/-- Swap the labels carried by two vertices, fixing every other vertex. -/
def swapAt (f : V → ℕ) (x y : V) (v : V) : ℕ :=
  if v = x then f y else if v = y then f x else f v

theorem swapAt_left (f : V → ℕ) (x y : V) :
    swapAt f x y x = f y := by
  simp [swapAt]

theorem swapAt_right (f : V → ℕ) (x y : V) (hxy : x ≠ y) :
    swapAt f x y y = f x := by
  simp [swapAt, hxy.symm]

theorem swapAt_other (f : V → ℕ) (x y v : V)
    (hvx : v ≠ x) (hvy : v ≠ y) :
    swapAt f x y v = f v := by
  simp [swapAt, hvx, hvy]

/-- Edges with neither endpoint in the transposition support are unchanged. -/
theorem distance_unchanged_off_support
    (f : V → ℕ) (x y u v : V)
    (hux : u ≠ x) (huy : u ≠ y)
    (hvx : v ≠ x) (hvy : v ≠ y) :
    Nat.dist (swapAt f x y u) (swapAt f x y v) =
      Nat.dist (f u) (f v) := by
  rw [swapAt_other f x y u hux huy,
      swapAt_other f x y v hvx hvy]

/-- Exact spectrum change on the rooted three-edge branch.
    The parent edges exchange a and b. The third edge changes from b-c to
    a-c because 0 ≤ c < a < b. -/
theorem rooted_branch_swap_profile
    (f : V → ℕ) (r x y p : V) (a b c : ℕ)
    (hxy : x ≠ y)
    (hrx : r ≠ x) (hry : r ≠ y)
    (hpx : p ≠ x) (hpy : p ≠ y)
    (hr : f r = 0) (hx : f x = a)
    (hy : f y = b) (hp : f p = c)
    (hca : c < a) (hab : a < b) :
    (Nat.dist (f r) (f x),
      Nat.dist (f r) (f y),
      Nat.dist (f p) (f y)) = (a, b, b - c) ∧
    (Nat.dist (swapAt f x y r) (swapAt f x y x),
      Nat.dist (swapAt f x y r) (swapAt f x y y),
      Nat.dist (swapAt f x y p) (swapAt f x y y)) =
        (b, a, a - c) := by
  have hsr : swapAt f x y r = 0 := by
    simp [swapAt, hrx, hry, hr]
  have hsx : swapAt f x y x = b := by
    rw [swapAt_left f x y, hy]
  have hsy : swapAt f x y y = a := by
    rw [swapAt_right f x y hxy, hx]
  have hsp : swapAt f x y p = c := by
    rw [swapAt_other f x y p hpx hpy, hp]
  constructor
  · rw [hr, hx, hy, hp]
    simp [Nat.dist]
    omega
  · rw [hsr, hsx, hsy, hsp]
    simp [Nat.dist]
    omega

/-- The two parent-edge differences are preserved as a multiset by the
    transposition, while the branch edge is the only displayed difference
    that is replaced. -/
theorem rooted_branch_swap_multiset
    (f : V → ℕ) (r x y p : V) (a b c : ℕ)
    (hxy : x ≠ y)
    (hrx : r ≠ x) (hry : r ≠ y)
    (hpx : p ≠ x) (hpy : p ≠ y)
    (hr : f r = 0) (hx : f x = a)
    (hy : f y = b) (hp : f p = c)
    (hca : c < a) (hab : a < b) :
    ({Nat.dist (f r) (f x), Nat.dist (f r) (f y)} : Multiset ℕ) =
      {Nat.dist (swapAt f x y r) (swapAt f x y y),
       Nat.dist (swapAt f x y r) (swapAt f x y x)} ∧
    Nat.dist (f p) (f y) = b - c ∧
    Nat.dist (swapAt f x y p) (swapAt f x y y) = a - c := by
  obtain ⟨hbefore, hafter⟩ :=
    rooted_branch_swap_profile f r x y p a b c
      hxy hrx hry hpx hpy hr hx hy hp hca hab
  constructor
  · have hb₁ := congrArg (fun t : ℕ × ℕ × ℕ => t.1) hbefore
    have hb₂ := congrArg (fun t : ℕ × ℕ × ℕ => t.2.1) hbefore
    have ha₁ := congrArg (fun t : ℕ × ℕ × ℕ => t.1) hafter
    have ha₂ := congrArg (fun t : ℕ × ℕ × ℕ => t.2.1) hafter
    have hb₁' : Nat.dist (f r) (f x) = a := by simpa using hb₁
    have hb₂' : Nat.dist (f r) (f y) = b := by simpa using hb₂
    have ha₁' : Nat.dist (swapAt f x y r) (swapAt f x y x) = b := by
      simpa using ha₁
    have ha₂' : Nat.dist (swapAt f x y r) (swapAt f x y y) = a := by
      simpa using ha₂
    rw [hb₁', hb₂', ha₂', ha₁']
  constructor
  · exact congrArg (fun t : ℕ × ℕ × ℕ => t.2.2) hbefore
  · exact congrArg (fun t : ℕ × ℕ × ℕ => t.2.2) hafter

namespace SixVertexExample

/-- Core labels after the first swap: r=0, x=4, y=5, p=1. -/
def coreLabel (v : Fin 6) : ℕ :=
  match v.val with
  | 0 => 0
  | 1 => 2
  | 2 => 1
  | 3 => 4
  | 4 => 5
  | 5 => 3
  | _ => 0

theorem second_swap_repairs_branch :
    (Nat.dist (coreLabel 0) (coreLabel 3),
      Nat.dist (coreLabel 0) (coreLabel 4),
      Nat.dist (coreLabel 2) (coreLabel 4)) = (4, 5, 4) ∧
    (Nat.dist (swapAt coreLabel 3 4 0) (swapAt coreLabel 3 4 3),
      Nat.dist (swapAt coreLabel 3 4 0) (swapAt coreLabel 3 4 4),
      Nat.dist (swapAt coreLabel 3 4 2) (swapAt coreLabel 3 4 4)) =
        (5, 4, 3) := by
  exact rooted_branch_swap_profile coreLabel 0 3 4 2 4 5 1
    (by decide) (by decide) (by decide) (by decide) (by decide)
    (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)

end SixVertexExample

#print axioms swapAt_left
#print axioms swapAt_right
#print axioms swapAt_other
#print axioms distance_unchanged_off_support
#print axioms rooted_branch_swap_profile
#print axioms rooted_branch_swap_multiset
#print axioms SixVertexExample.second_swap_repairs_branch

end HPG.GracefulVertexSwap