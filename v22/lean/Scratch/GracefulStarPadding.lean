import Mathlib

/-!
# HPG v22 — Graceful star-padding theorem

A graceful finite labeling can be extended by any number of leaves at a
vertex labeled zero: give the new leaves the consecutive largest labels.
The theorem is stated for arbitrary finite vertex and edge types with an
endpoint map. It isolates the easy scalable extension from the hard problem
of finding a suitable gracefully labeled core.
-/

namespace HPG.GracefulStarPadding

variable {V E : Type*} {m : ℕ}

/-- Label the original vertices by their base ranks and each new leaf by a
    fresh rank above the original palette. -/
def paddedVertexLabel (base : V → Fin (m + 1)) (s : ℕ) :
    Sum V (Fin s) → ℕ
  | Sum.inl v => (base v).val
  | Sum.inr i => m + 1 + i.val

theorem paddedVertexLabel_injective
    (base : V → Fin (m + 1))
    (hbase : Function.Injective base) (s : ℕ) :
    Function.Injective (paddedVertexLabel base s) := by
  intro a b hab
  cases a with
  | inl v =>
    cases b with
    | inl w =>
      apply congrArg Sum.inl
      apply hbase
      apply Fin.ext
      simpa [paddedVertexLabel] using hab
    | inr i =>
      change (base v).val = m + 1 + i.val at hab
      have hv := (base v).isLt
      omega
  | inr i =>
    cases b with
    | inl w =>
      change m + 1 + i.val = (base w).val at hab
      have hw := (base w).isLt
      omega
    | inr j =>
      apply congrArg Sum.inr
      apply Fin.ext
      change m + 1 + i.val = m + 1 + j.val at hab
      omega

theorem paddedVertexLabel_covers
    (base : V → Fin (m + 1))
    (hbase : Function.Surjective base) (s : ℕ)
    (d : Fin (m + s + 1)) :
    ∃ v : Sum V (Fin s), paddedVertexLabel base s v = d.val := by
  by_cases hlow : d.val ≤ m
  · obtain ⟨v, hv⟩ := hbase ⟨d.val, by omega⟩
    refine ⟨Sum.inl v, ?_⟩
    simp [paddedVertexLabel]
    exact congrArg Fin.val hv
  · have hlo : m + 1 ≤ d.val := by omega
    have hi : d.val - (m + 1) < s := by omega
    let i : Fin s := ⟨d.val - (m + 1), hi⟩
    refine ⟨Sum.inr i, ?_⟩
    simp [paddedVertexLabel, i]
    omega

theorem paddedVertexLabel_exactly_once
    (base : V → Fin (m + 1))
    (hbase : Function.Bijective base) (s : ℕ)
    (d : Fin (m + s + 1)) :
    ∃! v : Sum V (Fin s), paddedVertexLabel base s v = d.val := by
  obtain ⟨v, hv⟩ := paddedVertexLabel_covers base hbase.2 s d
  exact ⟨v, hv, fun w hw =>
    paddedVertexLabel_injective base hbase.1 s (hw.trans hv.symm)⟩

/-- Extend the edge-rank map by assigning the new leaf edges the ranks
    m,...,m+s-1. Edge rank k corresponds to edge difference k+1. -/
def paddedEdgeRank (baseRank : E → Fin m) (s : ℕ) :
    Sum E (Fin s) → Fin (m + s)
  | Sum.inl e => ⟨(baseRank e).val, by omega⟩
  | Sum.inr i => ⟨m + i.val, by omega⟩

theorem paddedEdgeRank_bijective
    (baseRank : E → Fin m)
    (hbase : Function.Bijective baseRank) (s : ℕ) :
    Function.Bijective (paddedEdgeRank baseRank s) := by
  constructor
  · intro a b hab
    cases a with
    | inl e =>
      cases b with
      | inl f =>
        have hval : (baseRank e).val = (baseRank f).val := by
          simpa [paddedEdgeRank] using congrArg Fin.val hab
        apply congrArg Sum.inl
        exact hbase.1 (Fin.ext hval)
      | inr i =>
        have hval : (baseRank e).val = m + i.val := by
          simpa [paddedEdgeRank] using congrArg Fin.val hab
        have he := (baseRank e).isLt
        omega
    | inr i =>
      cases b with
      | inl f =>
        have hval : m + i.val = (baseRank f).val := by
          simpa [paddedEdgeRank] using congrArg Fin.val hab
        have hf := (baseRank f).isLt
        omega
      | inr j =>
        have hval : m + i.val = m + j.val := by
          simpa [paddedEdgeRank] using congrArg Fin.val hab
        apply congrArg Sum.inr
        exact Fin.ext (by omega)
  · intro d
    by_cases hlow : d.val < m
    · obtain ⟨e, he⟩ := hbase.2 ⟨d.val, hlow⟩
      refine ⟨Sum.inl e, ?_⟩
      apply Fin.ext
      simpa [paddedEdgeRank] using congrArg Fin.val he
    · have hlow' : m ≤ d.val := Nat.le_of_not_gt hlow
      have hi : d.val - m < s := by omega
      let i : Fin s := ⟨d.val - m, hi⟩
      refine ⟨Sum.inr i, ?_⟩
      apply Fin.ext
      simp [paddedEdgeRank, i]
      omega

/-- Old edges retain their endpoints; each new edge joins the root to its
    corresponding new leaf. -/
def paddedEnds (ends : E → V × V) (root : V) (s : ℕ) :
    Sum E (Fin s) → Sum V (Fin s) × Sum V (Fin s)
  | Sum.inl e => (Sum.inl (ends e).1, Sum.inl (ends e).2)
  | Sum.inr i => (Sum.inl root, Sum.inr i)

/-- Actual edge difference in the padded incidence system. -/
def paddedEdgeLength
    (base : V → Fin (m + 1)) (ends : E → V × V)
    (root : V) (s : ℕ) (e : Sum E (Fin s)) : ℕ :=
  let p := paddedEnds ends root s e
  Nat.dist (paddedVertexLabel base s p.1)
    (paddedVertexLabel base s p.2)

/-- The root-label-zero hypothesis makes every new leaf edge have exactly
    its assigned largest difference. -/
theorem paddedEdgeLength_eq_rank
    (base : V → Fin (m + 1)) (baseRank : E → Fin m)
    (ends : E → V × V) (root : V)
    (hroot : base root = 0)
    (hedge : ∀ e, Nat.dist (base (ends e).1).val
        (base (ends e).2).val = (baseRank e).val + 1)
    (s : ℕ) (e : Sum E (Fin s)) :
    paddedEdgeLength base ends root s e =
      (paddedEdgeRank baseRank s e).val + 1 := by
  cases e with
  | inl e =>
    simp [paddedEdgeLength, paddedEnds, paddedVertexLabel,
      paddedEdgeRank, hedge e]
  | inr i =>
    simp [paddedEdgeLength, paddedEnds, paddedVertexLabel,
      paddedEdgeRank, hroot, Nat.dist]
    omega

/-- Graceful edge spectrum is preserved after arbitrary zero-root star
    padding whenever the base edge-rank map is bijective. -/
theorem padded_edge_spectrum
    (base : V → Fin (m + 1)) (baseRank : E → Fin m)
    (ends : E → V × V) (root : V)
    (hroot : base root = 0)
    (hedge : ∀ e, Nat.dist (base (ends e).1).val
        (base (ends e).2).val = (baseRank e).val + 1)
    (hbaseRank : Function.Bijective baseRank)
    (s : ℕ) :
    ∀ d : Fin (m + s), ∃! e : Sum E (Fin s),
      paddedEdgeLength base ends root s e = d.val + 1 := by
  intro d
  obtain ⟨e, he⟩ := (paddedEdgeRank_bijective baseRank hbaseRank s).2 d
  refine ⟨e, ?_, ?_⟩
  · change paddedEdgeLength base ends root s e = d.val + 1
    rw [paddedEdgeLength_eq_rank base baseRank ends root hroot hedge s e]
    exact congrArg (fun r : Fin (m + s) => r.val + 1) he
  · intro f hf
    change paddedEdgeLength base ends root s f = d.val + 1 at hf
    rw [paddedEdgeLength_eq_rank base baseRank ends root hroot hedge s f] at hf
    have heval := congrArg (fun r : Fin (m + s) => r.val) he
    have hfeq : (paddedEdgeRank baseRank s f).val =
        (paddedEdgeRank baseRank s e).val := by omega
    exact (paddedEdgeRank_bijective baseRank hbaseRank s).1
      (Fin.ext hfeq)

namespace SixVertexCore

abbrev CoreEdge := Sum (Fin 4) PUnit

/-- The graceful six-vertex core has labels 0,...,5. -/
def baseLabel (v : Fin 6) : Fin 6 :=
  match v.val with
  | 0 => 0
  | 1 => 2
  | 2 => 1
  | 3 => 5
  | 4 => 4
  | 5 => 3
  | _ => 0

theorem baseLabel_bijective : Function.Bijective baseLabel := by
  decide

def baseEnds : CoreEdge → Fin 6 × Fin 6
  | Sum.inl e =>
    match e.val with
    | 0 => (1, 2)
    | 1 => (2, 4)
    | 2 => (0, 3)
    | 3 => (0, 4)
    | _ => (0, 1)
  | Sum.inr _ => (2, 5)

/-- Edge rank is difference minus one; its values are exactly 0,...,4. -/
def baseEdgeRank : CoreEdge → Fin 5
  | Sum.inl e =>
    match e.val with
    | 0 => 0
    | 1 => 2
    | 2 => 4
    | 3 => 3
    | _ => 0
  | Sum.inr _ => 1

theorem baseEdgeRank_bijective : Function.Bijective baseEdgeRank := by
  decide

def root : Fin 6 := 0

theorem base_root_label_zero : baseLabel root = 0 := by
  decide

theorem base_edge_rank_correct (e : CoreEdge) :
    Nat.dist (baseLabel (baseEnds e).1).val
      (baseLabel (baseEnds e).2).val = (baseEdgeRank e).val + 1 := by
  cases e with
  | inl e =>
    fin_cases e <;> norm_num [baseLabel, baseEnds, baseEdgeRank, Nat.dist]
  | inr u =>
    norm_num [baseLabel, baseEnds, baseEdgeRank, Nat.dist]

/-- The six-vertex repaired core remains graceful after adjoining any
    number of leaves at its zero-labelled root. -/
theorem six_vertex_core_star_padded_graceful (s : ℕ) :
    (∀ d : Fin (5 + s + 1), ∃! v : Sum (Fin 6) (Fin s),
      paddedVertexLabel baseLabel s v = d.val) ∧
    (∀ d : Fin (5 + s), ∃! e : Sum CoreEdge (Fin s),
      paddedEdgeLength baseLabel baseEnds root s e = d.val + 1) := by
  constructor
  · intro d
    exact paddedVertexLabel_exactly_once baseLabel
      baseLabel_bijective s d
  · exact padded_edge_spectrum baseLabel baseEdgeRank baseEnds root
      base_root_label_zero base_edge_rank_correct baseEdgeRank_bijective s


#print axioms baseLabel_bijective
#print axioms baseEdgeRank_bijective
#print axioms base_edge_rank_correct
#print axioms six_vertex_core_star_padded_graceful

end SixVertexCore

#print axioms paddedVertexLabel_exactly_once
#print axioms paddedEdgeRank_bijective
#print axioms paddedEdgeLength_eq_rank
#print axioms padded_edge_spectrum

end HPG.GracefulStarPadding