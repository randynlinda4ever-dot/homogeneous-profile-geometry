import Mathlib

/-!
# HPG v22 — Obstruction to plateau-preserving rank-swap repair

The tree is the eight-vertex path
4--3--2--1--0--5--6--7.

The labeling below is a one-defect near-graceful labeling: its seven edge
lengths are 3,1,4,5,2,6,3, so it has six distinct lengths and is missing 7.
The same path has a graceful labeling.

However, every nontrivial numerical rank transposition applied to this
near-graceful labeling leaves at most five distinct edge lengths. Therefore
there is no finite swap sequence that repairs this labeling while keeping
at least six distinct edge lengths after every step. The obstruction is
formalized for arbitrary finite swap lists by induction.
-/

namespace HPG.GracefulPlateauRepairObstruction

abbrev Vertex := Fin 8
abbrev Edge := Fin 7

/-- The path 4--3--2--1--0--5--6--7, written as endpoint pairs. -/
def ends (e : Edge) : Vertex × Vertex :=
  match e.val with
  | 0 => (1, 0)
  | 1 => (1, 2)
  | 2 => (0, 5)
  | 3 => (2, 3)
  | 4 => (3, 4)
  | 5 => (5, 6)
  | 6 => (6, 7)
  | _ => (1, 0)

/-- Near-graceful labeling with one duplicated difference (3) and one
    missing difference (7). -/
def nearLabel (v : Vertex) : Vertex :=
  match v.val with
  | 0 => 3
  | 1 => 6
  | 2 => 5
  | 3 => 0
  | 4 => 2
  | 5 => 7
  | 6 => 1
  | 7 => 4
  | _ => 0

/-- A graceful labeling of this same path. -/
def gracefulLabel (v : Vertex) : Vertex :=
  match v.val with
  | 0 => 3
  | 1 => 7
  | 2 => 0
  | 3 => 6
  | 4 => 1
  | 5 => 4
  | 6 => 2
  | 7 => 5
  | _ => 0

def edgeLength (label : Vertex → Vertex) (e : Edge) : ℕ :=
  Nat.dist (label (ends e).1).val (label (ends e).2).val

def edgeSpectrum (label : Vertex → Vertex) : Finset ℕ :=
  Finset.univ.image (edgeLength label)

def distinctLengthCount (label : Vertex → Vertex) : ℕ :=
  (edgeSpectrum label).card

def graceful (label : Vertex → Vertex) : Prop :=
  edgeSpectrum label = Finset.Icc 1 7

theorem nearLabel_bijective : Function.Bijective nearLabel := by
  decide

theorem gracefulLabel_bijective : Function.Bijective gracefulLabel := by
  decide

theorem nearLabel_edge_lengths :
    edgeLength nearLabel 0 = 3 ∧
    edgeLength nearLabel 1 = 1 ∧
    edgeLength nearLabel 2 = 4 ∧
    edgeLength nearLabel 3 = 5 ∧
    edgeLength nearLabel 4 = 2 ∧
    edgeLength nearLabel 5 = 6 ∧
    edgeLength nearLabel 6 = 3 := by
  decide

theorem nearLabel_edge_spectrum :
    edgeSpectrum nearLabel = {1, 2, 3, 4, 5, 6} := by
  decide

theorem nearLabel_has_six_distinct_lengths :
    distinctLengthCount nearLabel = 6 := by
  decide

theorem nearLabel_is_not_graceful : ¬ graceful nearLabel := by
  intro hg
  change edgeSpectrum nearLabel = Finset.Icc 1 7 at hg
  rw [nearLabel_edge_spectrum] at hg
  have hmem := congrArg (fun s : Finset ℕ => 7 ∈ s) hg
  norm_num at hmem

theorem gracefulLabel_edge_lengths :
    edgeLength gracefulLabel 0 = 4 ∧
    edgeLength gracefulLabel 1 = 7 ∧
    edgeLength gracefulLabel 2 = 1 ∧
    edgeLength gracefulLabel 3 = 6 ∧
    edgeLength gracefulLabel 4 = 5 ∧
    edgeLength gracefulLabel 5 = 2 ∧
    edgeLength gracefulLabel 6 = 3 := by
  decide

theorem gracefulLabel_edge_spectrum :
    edgeSpectrum gracefulLabel = Finset.Icc 1 7 := by
  decide

theorem gracefulLabel_is_graceful : graceful gracefulLabel := by
  change edgeSpectrum gracefulLabel = Finset.Icc 1 7
  exact gracefulLabel_edge_spectrum

/-- Swap two numerical ranks, fixing all other ranks. -/
def swapRanks (a b x : Vertex) : Vertex :=
  if x = a then b else if x = b then a else x

def swapLabel (a b : Vertex) (label : Vertex → Vertex) : Vertex → Vertex :=
  fun v => swapRanks a b (label v)

/-- Every nontrivial rank transposition from this near-graceful labeling
    drops the number of distinct edge lengths below six. -/
theorem every_nontrivial_swap_drops_below_six :
    ∀ a b : Vertex, a ≠ b →
      distinctLengthCount (swapLabel a b nearLabel) ≤ 5 := by
  decide

/-- A concrete two-swap repair which necessarily passes through a worse
    distinct-difference count: first swap ranks 2 and 6, then 5 and 7. -/
def stageOneLabel : Vertex → Vertex :=
  swapLabel 2 6 nearLabel

def stageTwoLabel : Vertex → Vertex :=
  swapLabel 5 7 stageOneLabel

theorem stageOne_edge_lengths :
    edgeLength stageOneLabel 0 = 1 ∧
    edgeLength stageOneLabel 1 = 3 ∧
    edgeLength stageOneLabel 2 = 4 ∧
    edgeLength stageOneLabel 3 = 5 ∧
    edgeLength stageOneLabel 4 = 6 ∧
    edgeLength stageOneLabel 5 = 6 ∧
    edgeLength stageOneLabel 6 = 3 := by
  decide

theorem stageOne_spectrum :
    edgeSpectrum stageOneLabel = {1, 3, 4, 5, 6} := by
  decide

theorem stageOne_has_five_distinct_lengths :
    distinctLengthCount stageOneLabel = 5 := by
  decide

theorem stageTwo_edge_lengths :
    edgeLength stageTwoLabel 0 = 1 ∧
    edgeLength stageTwoLabel 1 = 5 ∧
    edgeLength stageTwoLabel 2 = 2 ∧
    edgeLength stageTwoLabel 3 = 7 ∧
    edgeLength stageTwoLabel 4 = 6 ∧
    edgeLength stageTwoLabel 5 = 4 ∧
    edgeLength stageTwoLabel 6 = 3 := by
  decide

theorem stageTwo_is_graceful : graceful stageTwoLabel := by
  change edgeSpectrum stageTwoLabel = Finset.Icc 1 7
  decide

theorem two_swap_repair_requires_temporary_drop :
    distinctLengthCount nearLabel = 6 ∧
    distinctLengthCount stageOneLabel = 5 ∧
    distinctLengthCount stageTwoLabel = 7 ∧
    graceful stageTwoLabel := by
  refine ⟨by decide, by decide, by decide, stageTwo_is_graceful⟩

/-- Apply a finite list of numerical rank transpositions from left to right. -/
def applySwapList : List (Vertex × Vertex) → (Vertex → Vertex) → Vertex → Vertex
  | [], label => label
  | (a, b) :: swaps, label =>
      applySwapList swaps (swapLabel a b label)

/-- A swap list is plateau-safe if every intermediate labeling after each
    swap has at least six distinct edge differences. -/
def plateauSafe : List (Vertex × Vertex) → (Vertex → Vertex) → Prop
  | [], _ => True
  | (a, b) :: swaps, label =>
      6 ≤ distinctLengthCount (swapLabel a b label) ∧
      plateauSafe swaps (swapLabel a b label)

/-- Every plateau-safe swap list starting from nearLabel consists solely
    of identity swaps; hence it cannot change the labeling. -/
theorem plateau_safe_runs_are_stationary
    (swaps : List (Vertex × Vertex)) :
    plateauSafe swaps nearLabel →
      applySwapList swaps nearLabel = nearLabel := by
  induction swaps with
  | nil =>
      intro _
      rfl
  | cons ab rest ih =>
      rcases ab with ⟨a, b⟩
      intro hsafe
      have hstep := hsafe.1
      have hab : a = b := by
        by_contra hne
        have hdrop := every_nontrivial_swap_drops_below_six a b hne
        omega
      subst b
      have hId : swapLabel a a nearLabel = nearLabel := by
        funext v
        by_cases h : nearLabel v = a
        · simp [swapLabel, swapRanks, h]
        · simp [swapLabel, swapRanks, h]
      have hsafeRest : plateauSafe rest nearLabel := by
        simpa [hId] using hsafe.2
      change applySwapList rest (swapLabel a a nearLabel) = nearLabel
      rw [hId]
      exact ih hsafeRest

/-- No finite sequence of rank swaps can repair this labeling while
    preserving at least six distinct edge lengths at every intermediate
    step, despite the underlying path being graceful. -/
theorem no_plateau_preserving_repair :
    ∀ swaps : List (Vertex × Vertex),
      plateauSafe swaps nearLabel →
      ¬ graceful (applySwapList swaps nearLabel) := by
  intro swaps hsafe hgraceful
  have hsame := plateau_safe_runs_are_stationary swaps hsafe
  rw [hsame] at hgraceful
  exact nearLabel_is_not_graceful hgraceful

#print axioms nearLabel_bijective
#print axioms nearLabel_edge_spectrum
#print axioms every_nontrivial_swap_drops_below_six
#print axioms stageOne_edge_lengths
#print axioms stageOne_spectrum
#print axioms stageTwo_edge_lengths
#print axioms stageTwo_is_graceful
#print axioms two_swap_repair_requires_temporary_drop
#print axioms plateau_safe_runs_are_stationary
#print axioms gracefulLabel_is_graceful
#print axioms no_plateau_preserving_repair

end HPG.GracefulPlateauRepairObstruction