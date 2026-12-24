import Mathlib

/-!
# HPG v22 — A lower bound on local rank-swap repair

This six-vertex path has a vertex-bijective near-graceful labeling whose
edge differences are 1,1,2,3,4: one repeated difference and one missing
difference. Exhaustive finite verification proves no one or two numerical
rank transpositions can repair this particular labeling. Three transpositions
do repair it.

Therefore neither a universal one-swap repair theorem nor a universal
two-swap repair theorem can hold for all one-defect near-graceful labelings
of graceful trees.
-/

namespace HPG.GracefulRankRepairObstruction

abbrev Vertex := Fin 6
abbrev Edge := Fin 5

/-- The six-vertex path 0--1--2--3--4--5. -/
def ends (e : Edge) : Vertex × Vertex :=
  match e.val with
  | 0 => (0, 1)
  | 1 => (1, 2)
  | 2 => (2, 3)
  | 3 => (3, 4)
  | 4 => (4, 5)
  | _ => (0, 1)

/-- A vertex-bijective labeling with edge differences 4,1,2,1,3. -/
def nearLabel (v : Vertex) : Vertex :=
  match v.val with
  | 0 => 0
  | 1 => 4
  | 2 => 3
  | 3 => 1
  | 4 => 2
  | 5 => 5
  | _ => 0

def edgeLength (label : Vertex → Vertex) (e : Edge) : ℕ :=
  Nat.dist (label (ends e).1).val (label (ends e).2).val

def edgeSpectrum (label : Vertex → Vertex) : Finset ℕ :=
  Finset.univ.image (edgeLength label)

/-- Boolean graceful-spectrum test for the five-edge path. All five
    lengths must be in 1,...,5 and pairwise distinct. -/
def gracefulBool (label : Vertex → Vertex) : Bool :=
  let l0 := edgeLength label 0
  let l1 := edgeLength label 1
  let l2 := edgeLength label 2
  let l3 := edgeLength label 3
  let l4 := edgeLength label 4
  decide (1 ≤ l0 ∧ l0 ≤ 5) &&
  decide (1 ≤ l1 ∧ l1 ≤ 5) &&
  decide (1 ≤ l2 ∧ l2 ≤ 5) &&
  decide (1 ≤ l3 ∧ l3 ≤ 5) &&
  decide (1 ≤ l4 ∧ l4 ≤ 5) &&
  decide (l0 ≠ l1) && decide (l0 ≠ l2) &&
  decide (l0 ≠ l3) && decide (l0 ≠ l4) &&
  decide (l1 ≠ l2) && decide (l1 ≠ l3) &&
  decide (l1 ≠ l4) && decide (l2 ≠ l3) &&
  decide (l2 ≠ l4) && decide (l3 ≠ l4)

abbrev graceful (label : Vertex → Vertex) : Prop :=
  gracefulBool label = true

/-- The initial labels use every rank 0,...,5 exactly once. -/
theorem nearLabel_bijective : Function.Bijective nearLabel := by
  decide

/-- The path-edge differences are 4,1,2,1,3, so difference one is repeated. -/
theorem nearLabel_edge_lengths :
    edgeLength nearLabel 0 = 4 ∧
    edgeLength nearLabel 1 = 1 ∧
    edgeLength nearLabel 2 = 2 ∧
    edgeLength nearLabel 3 = 1 ∧
    edgeLength nearLabel 4 = 3 := by
  decide

/-- The missing edge difference is five; the distinct differences are
    exactly {1,2,3,4}. -/
theorem nearLabel_edge_spectrum :
    edgeSpectrum nearLabel = {1, 2, 3, 4} := by
  decide

/-- Swap two numerical ranks, fixing every other rank. -/
def swapRanks (a b x : Vertex) : Vertex :=
  if x = a then b else if x = b then a else x

def oneSwapLabel (a b : Vertex) : Vertex → Vertex :=
  fun v => swapRanks a b (nearLabel v)

def twoSwapLabel (a b c d : Vertex) : Vertex → Vertex :=
  fun v => swapRanks c d (swapRanks a b (nearLabel v))

/-- No single numerical rank transposition turns this near-graceful
    labeling into a graceful labeling. -/
theorem no_one_swap_repairs :
    ∀ a b : Vertex, ¬ graceful (oneSwapLabel a b) := by
  decide

/-- More strongly, no sequence of two numerical rank transpositions repairs
    this near-graceful labeling. -/
theorem no_two_swaps_repair :
    ∀ a b c d : Vertex, ¬ graceful (twoSwapLabel a b c d) := by
  decide

/-- A three-swap repair: (0 2), then (0 5), then (0 1). -/
def repairedLabel (v : Vertex) : Vertex :=
  swapRanks 0 1 (swapRanks 0 5 (swapRanks 0 2 (nearLabel v)))

/-- The repaired path labeling is 2,4,3,0,5,1. -/
def targetLabel (v : Vertex) : Vertex :=
  match v.val with
  | 0 => 2
  | 1 => 4
  | 2 => 3
  | 3 => 0
  | 4 => 5
  | 5 => 1
  | _ => 0

theorem three_swaps_give_target (v : Vertex) :
    repairedLabel v = targetLabel v := by
  fin_cases v <;> decide

theorem targetLabel_bijective : Function.Bijective targetLabel := by
  decide

theorem targetLabel_graceful : graceful targetLabel := by
  decide

/-- The number of swaps required by this particular near-graceful labeling
    is at least three, and three suffice. -/
theorem exact_three_swap_distance :
    (∀ a b : Vertex, ¬ graceful (oneSwapLabel a b)) ∧
    (∀ a b c d : Vertex, ¬ graceful (twoSwapLabel a b c d)) ∧
    (graceful repairedLabel) := by
  refine ⟨no_one_swap_repairs, no_two_swaps_repair, ?_⟩
  have h : repairedLabel = targetLabel := funext three_swaps_give_target
  rw [h]
  exact targetLabel_graceful

#print axioms nearLabel_bijective
#print axioms nearLabel_edge_spectrum
#print axioms no_one_swap_repairs
#print axioms no_two_swaps_repair
#print axioms three_swaps_give_target
#print axioms targetLabel_graceful
#print axioms exact_three_swap_distance

/-- A rank transposition on two children of the same zero-labelled
    parent. The third edge is attached to the child carrying rank a. -/
def swapAtLabel {W : Type*} [DecidableEq W]
    (f : W → ℕ) (x y v : W) : ℕ :=
  if v = x then f y else if v = y then f x else f v

theorem rooted_branch_swap_profile_left
    {W : Type*} [DecidableEq W]
    (f : W → ℕ) (r x y p : W) (a b c : ℕ)
    (hxy : x ≠ y)
    (hrx : r ≠ x) (hry : r ≠ y)
    (hpx : p ≠ x) (hpy : p ≠ y)
    (hr : f r = 0) (hx : f x = a)
    (hy : f y = b) (hp : f p = c)
    (hca : c < a) (hab : a < b) :
    (Nat.dist (f r) (f x),
      Nat.dist (f r) (f y),
      Nat.dist (f p) (f x)) = (a, b, a - c) ∧
    (Nat.dist (swapAtLabel f x y r) (swapAtLabel f x y x),
      Nat.dist (swapAtLabel f x y r) (swapAtLabel f x y y),
      Nat.dist (swapAtLabel f x y p) (swapAtLabel f x y x)) =
        (b, a, b - c) := by
  have hsr : swapAtLabel f x y r = 0 := by
    simp [swapAtLabel, hrx, hry, hr]
  have hsx : swapAtLabel f x y x = b := by
    simp [swapAtLabel, hy]
  have hsy : swapAtLabel f x y y = a := by
    simp [swapAtLabel, hxy.symm, hx]
  have hsp : swapAtLabel f x y p = c := by
    simp [swapAtLabel, hpx, hpy, hp]
  constructor
  · rw [hr, hx, hy, hp]
    simp [Nat.dist]
    omega
  · rw [hsr, hsx, hsy, hsp]
    simp [Nat.dist]
    omega

namespace SixVertexFinalStage

def stageTwo (v : Vertex) : Vertex :=
  swapRanks 0 5 (swapRanks 0 2 (nearLabel v))

def stageOne (v : Vertex) : Vertex :=
  swapRanks 0 2 (nearLabel v)

theorem stageOne_edge_lengths :
    edgeLength stageOne 0 = 2 ∧
    edgeLength stageOne 1 = 1 ∧
    edgeLength stageOne 2 = 2 ∧
    edgeLength stageOne 3 = 1 ∧
    edgeLength stageOne 4 = 5 := by
  decide

theorem stageTwo_edge_lengths :
    edgeLength stageTwo 0 = 2 ∧
    edgeLength stageTwo 1 = 1 ∧
    edgeLength stageTwo 2 = 2 ∧
    edgeLength stageTwo 3 = 4 ∧
    edgeLength stageTwo 4 = 5 := by
  decide

theorem stageThree_edge_lengths :
    edgeLength targetLabel 0 = 2 ∧
    edgeLength targetLabel 1 = 1 ∧
    edgeLength targetLabel 2 = 3 ∧
    edgeLength targetLabel 3 = 5 ∧
    edgeLength targetLabel 4 = 4 := by
  decide

/-- The number of distinct edge differences is temporarily non-monotone:
    four initially, then three, then four, then five. -/
theorem swap_repair_defect_profile :
    (edgeSpectrum nearLabel).card = 4 ∧
    (edgeSpectrum stageOne).card = 3 ∧
    (edgeSpectrum stageTwo).card = 4 ∧
    (edgeSpectrum targetLabel).card = 5 := by
  decide

theorem stage_spectra :
    edgeSpectrum stageOne = {1, 2, 5} ∧
    edgeSpectrum stageTwo = {1, 2, 4, 5} ∧
    edgeSpectrum targetLabel = Finset.Icc 1 5 := by
  decide

/-- Complementing all six ranks by x ↦ 5-x preserves every edge
    difference and makes the last repair a zero-root branch exchange. -/
def reflectedStageTwo (v : Vertex) : ℕ :=
  5 - (stageTwo v).val

theorem reflectedStageTwo_values :
    reflectedStageTwo 0 = 3 ∧
    reflectedStageTwo 1 = 1 ∧
    reflectedStageTwo 2 = 2 ∧
    reflectedStageTwo 3 = 4 ∧
    reflectedStageTwo 4 = 0 ∧
    reflectedStageTwo 5 = 5 := by
  decide

theorem final_swap_is_local_branch_repair :
    (Nat.dist (reflectedStageTwo 4) (reflectedStageTwo 3),
      Nat.dist (reflectedStageTwo 4) (reflectedStageTwo 5),
      Nat.dist (reflectedStageTwo 2) (reflectedStageTwo 3)) = (4, 5, 2) ∧
    (Nat.dist (swapAtLabel reflectedStageTwo 3 5 4)
        (swapAtLabel reflectedStageTwo 3 5 3),
      Nat.dist (swapAtLabel reflectedStageTwo 3 5 4)
        (swapAtLabel reflectedStageTwo 3 5 5),
      Nat.dist (swapAtLabel reflectedStageTwo 3 5 2)
        (swapAtLabel reflectedStageTwo 3 5 3)) = (5, 4, 3) := by
  exact rooted_branch_swap_profile_left reflectedStageTwo
    4 3 5 2 4 5 2
    (by decide) (by decide) (by decide) (by decide) (by decide)
    (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)

theorem final_swap_completes_path (v : Vertex) :
    swapRanks 0 1 (stageTwo v) = targetLabel v := by
  fin_cases v <;> decide

#print axioms rooted_branch_swap_profile_left
#print axioms SixVertexFinalStage.stageOne_edge_lengths
#print axioms SixVertexFinalStage.stageTwo_edge_lengths
#print axioms SixVertexFinalStage.stageThree_edge_lengths
#print axioms SixVertexFinalStage.swap_repair_defect_profile
#print axioms SixVertexFinalStage.stage_spectra
#print axioms SixVertexFinalStage.reflectedStageTwo_values
#print axioms SixVertexFinalStage.final_swap_is_local_branch_repair
#print axioms SixVertexFinalStage.final_swap_completes_path

end SixVertexFinalStage

end HPG.GracefulRankRepairObstruction