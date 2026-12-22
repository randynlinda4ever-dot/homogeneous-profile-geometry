import HPG21.Robust

/- §§155–156. A shared exponent and an independent, unknown positive multiplier
   in every subject. Indices encode positive integers by adding one. -/
set_option autoImplicit false
namespace HPG21.Power
variable {S : Type}

abbrev World (S : Type) := (S → Nat) × Nat
abbrev Query (S : Type) := S × Nat
def exponent (h : World S) := h.2
def sample (h : World S) (q : Query S) : Nat :=
  (h.1 q.1 + 1) * (q.2 + 1) ^ h.2

theorem cancel_power {a b x d f : Nat} (lt : d < f) (pos : 0 < x)
    (hit : a*x^d = b*x^f) : a = b*x^(f-d) := by
  apply Nat.mul_right_cancel (Nat.pow_pos pos : 0 < x^d)
  rw [hit, Nat.mul_assoc, ← Nat.pow_add, Nat.sub_add_cancel (Nat.le_of_lt lt)]

theorem same_abscissa {a b x y d f : Nat} (ne : d ≠ f)
    (pa : 0 < a) (pb : 0 < b) (px : 0 < x) (py : 0 < y)
    (first : a*x^d = b*x^f) (second : a*y^d = b*y^f) : x = y := by
  rcases Nat.lt_or_gt_of_ne ne with lt | gt
  · have e := (cancel_power lt px first).symm.trans (cancel_power lt py second)
    exact (Nat.pow_left_inj (by omega : f-d ≠ 0)).mp (Nat.mul_left_cancel pb e)
  · have e := (cancel_power gt px first.symm).symm.trans (cancel_power gt py second.symm)
    exact (Nat.pow_left_inj (by omega : d-f ≠ 0)).mp (Nat.mul_left_cancel pa e)

theorem one_hit (h k : World S) (ne : exponent h ≠ exponent k) (s : S) (x y : Nat)
    (e : sample h (s,x) = sample k (s,x)) (f : sample h (s,y) = sample k (s,y)) :
    x = y := by
  exact Nat.succ.inj (same_abscissa ne (Nat.succ_pos (h.1 s)) (Nat.succ_pos (k.1 s))
    (Nat.succ_pos x) (Nat.succ_pos y) e f)

def away (anchor : S → Nat) : List (Query S) → Nat
  | [] => 0
  | (s,x)::rest => mismatch x (anchor s) + away anchor rest

theorem anchor_bound (h k : World S) (ne : exponent h ≠ exponent k) :
    ∃ anchor : S → Nat, ∀ qs, away anchor qs ≤ gap (qs.map (sample h)) (qs.map (sample k)) := by
  classical
  have existsAnchor : ∀ s : S, ∃ x : Nat, ∀ y,
      sample h (s,y) = sample k (s,y) → y = x := by
    intro s
    by_cases hit : ∃ y, sample h (s,y) = sample k (s,y)
    · obtain ⟨x,e⟩ := hit
      exact ⟨x, fun y f => one_hit h k ne s y x f e⟩
    · exact ⟨0, fun y f => False.elim (hit ⟨y,f⟩)⟩
  let u := fun s => Classical.choose (existsAnchor s)
  refine ⟨u, ?_⟩
  intro qs
  induction qs with
  | nil => exact Nat.le_refl 0
  | cons p qs ih =>
    obtain ⟨s,x⟩ := p
    simp only [away, List.map_cons, gap]
    apply Nat.add_le_add _ ih
    by_cases eq : sample h (s,x) = sample k (s,x)
    · have hx : x = u s := Classical.choose_spec (existsAnchor s) x eq
      simp [mismatch, hx]
    · simp [mismatch, eq]
      split <;> omega

def flat (u : S → Nat) : World S := (u,0)
def linearWorld (S : Type) : World S := (fun _ => 0,1)

theorem anchor_sharp (u : S → Nat) (qs : List (Query S)) :
    gap (qs.map (sample (flat u))) (qs.map (sample (linearWorld S))) = away u qs := by
  induction qs with
  | nil => rfl
  | cons p qs ih =>
    obtain ⟨s,x⟩ := p
    simp only [List.map_cons, gap, away, ih]
    simp [sample,flat,linearWorld,mismatch,eq_comm]

theorem enough (qs : List (Query S)) (e : Nat) (rich : ∀ u, 2*e < away u qs)
    (h k : World S) (ne : exponent h ≠ exponent k) :
    e+e < gap (qs.map (sample h)) (qs.map (sample k)) := by
  obtain ⟨u,b⟩ := anchor_bound h k ne
  have := Nat.lt_of_lt_of_le (rich u) (b qs)
  omega

/-- Exactly how much evidence survives arbitrary changes of scale across subjects. -/
theorem fixed_exact (qs : List (Query S)) (e : Nat) :
    Predictable sample exponent (fun _ : World S => True) (fun _ => e) qs ↔
      ∀ u : S → Nat, 2*e < away u qs := by
  rw [separation_iff]
  constructor
  · intro dist u
    have d := dist (flat u) (linearWorld S) trivial trivial (by simp [exponent,flat,linearWorld])
    rw [anchor_sharp] at d
    omega
  · exact fun rich h k _ _ ne => enough qs e rich h k ne

theorem adaptive_upper (qs : List (Query S)) (e : Nat) (rich : ∀ u, 2*e < away u qs) :
    Wins sample exponent (unitCost (Query S)) (initial (World S) e) qs.length := by
  apply schedule_wins
  intro h k i j hi hj ne
  change i=e at hi
  change j=e at hj
  subst i j
  exact enough qs e rich h k ne

theorem count_away (s : S) (u : S → Nat) (xs : List Nat) :
    away u (xs.map (fun x => (s,x))) + xs.count (u s) = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons,away,List.count_cons,List.length_cons,beq_iff_eq,mismatch]
    split <;> omega

theorem count_once (xs : List Nat) (u : Nat) (unique : xs.Nodup) : xs.count u ≤ 1 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    obtain ⟨notin,tail⟩ := List.nodup_cons.mp unique
    by_cases eq : x=u
    · subst x
      simp [List.count_eq_zero_of_not_mem notin]
    · simpa [List.count_cons,eq] using ih tail

/-- No adaptive strategy can do better even with arbitrarily large exact replies. -/
theorem adaptive_exact (s : S) (e n : Nat) :
    Wins sample exponent (unitCost (Query S)) (initial (World S) e) n ↔ 2*e+2 ≤ n := by
  constructor
  · apply first_collision
    · exact ⟨flat (fun _ => 0), linearWorld S, by simp [flat,linearWorld,exponent]⟩
    · rintro ⟨_,x⟩
      exact ⟨flat (fun _ => x), linearWorld S, by simp [flat,linearWorld,exponent],
        by simp [flat,linearWorld,sample]⟩
  · intro le
    let xs := List.range' 0 n
    have len : xs.length = n := by simp [xs]
    let qs := xs.map (fun x => (s,x))
    have size : qs.length = n := by simp [qs,len]
    rw [← size]
    apply adaptive_upper
    intro u
    have only := count_once xs (u s) (List.nodup_range' 1)
    have a : away u qs + xs.count (u s) = xs.length := count_away s u xs
    omega

end HPG21.Power