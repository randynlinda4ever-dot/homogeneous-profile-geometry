import HPG21.Power

/- §170. How much must a learner still pay after a fixed experiment?
   The budget is uniform over all possible transcripts of the prefix.
   After the answers arrive the optimal price may fall. -/
set_option autoImplicit false
namespace HPG21
variable {H A Q T : Type} [DecidableEq A]

def residual (obs : H → Q → A) (qs : List Q) (z : List A) (e : Nat) : Space H :=
  fun h r => gap (qs.map (obs h)) z + r = e

def CanFinish (obs : H → Q → A) (t : H → T) (qs : List Q) (e n : Nat) :=
  ∀ z : List A, z.length = qs.length →
    Wins obs t (unitCost Q) (residual obs qs z e) n

/-- Even adaptive follow-up cannot repair more than one missing unit of
    pair separation per unit-cost probe in the worst case. -/
theorem repair_lower {obs : H → Q → A} {t : H → T} {qs : List Q} {e n : Nat}
    (finish : CanFinish obs t qs e n) (h k : H) (different : t h ≠ t k) :
    2*e < gap (qs.map (obs h)) (qs.map (obs k)) + n := by
  let d := gap (qs.map (obs h)) (qs.map (obs k))
  change 2*e < d + n
  by_cases large : 2*e < d
  · omega
  obtain ⟨z,len,a,b⟩ := meet_words (qs.map (obs h)) (qs.map (obs k))
    (min e d) (d-e) (by simp) (by change d ≤ _; omega)
  have w := finish z (by simpa using len)
  have lo := adversary_pair (fun _ => Nat.zero_lt_succ 0) w h k
    (e - gap (qs.map (obs h)) z) (e - gap (qs.map (obs k)) z)
    (by unfold residual; omega) (by unfold residual; omega) different
  omega

theorem repair_upper {obs : H → Q → A} {t : H → T} {qs : List Q} {e : Nat}
    (extra : List Q) (sep : ∀ h k, t h ≠ t k →
      2*e < gap (qs.map (obs h)) (qs.map (obs k)) +
            gap (extra.map (obs h)) (extra.map (obs k))) :
    CanFinish obs t qs e extra.length := by
  intro z len
  apply schedule_wins
  intro h k i j p q diff
  have d := sep h k diff
  have tri := common_bound (qs.map (obs h)) (qs.map (obs k)) z (by simp) (by simp [len])
  unfold residual at p q
  omega

end HPG21

namespace HPG21.Power
variable {S : Type}

theorem away_append (u : S → Nat) (xs ys : List (Query S)) :
    away u (xs ++ ys) = away u xs + away u ys := by
  induction xs with
  | nil => simp [away]
  | cons p xs ih =>
    obtain ⟨s,x⟩ := p
    simp [away,ih,Nat.add_assoc]

/-- A previously unseen input cannot improve on a most frequent anchor.
    Replacing that unseen anchor by an observed input recovers at least one hit. -/
theorem fresh_shift (s : S) (x : Nat) (qs : List (Query S)) (u : S → Nat)
    (fresh : (s,u s) ∉ qs) :
    ∃ v : S → Nat, v s = x ∧ away v qs ≤ away u qs := by
  classical
  let v := fun a => if a = s then x else u a
  refine ⟨v,by simp [v],?_⟩
  induction qs with
  | nil => exact Nat.le_refl 0
  | cons p qs ih =>
    obtain ⟨a,b⟩ := p
    simp only [List.mem_cons, not_or] at fresh
    simp only [away]
    apply Nat.add_le_add _ (ih fresh.2)
    by_cases same : a = s
    · subst a
      have ne : b ≠ u s := fun eq => fresh.1 (by rw [eq])
      simp only [mismatch, if_neg ne]
      split <;> omega
    · simp [v,same]

theorem fresh_exists (qs : List (Query S)) (s : S) :
    ∃ y : Nat, (s,y) ∉ qs := by
  let ys := qs.map Prod.snd
  refine ⟨ys.sum+1,fun mem => ?_⟩
  have total : ∀ l : List Nat, ∀ x ∈ l, x ≤ l.sum := by
    intro l
    induction l with
    | nil => simp
    | cons a l ih =>
      intro x m
      rw [List.sum_cons]
      rcases List.mem_cons.mp m with rfl | h
      · omega
      · have := ih x h
        omega
  have m : ys.sum+1 ∈ ys := List.mem_map.mpr ⟨(s,ys.sum+1),mem,rfl⟩
  have := total ys _ m
  omega

/-- Append n distinct fresh inputs in one already probed subject.
    Any possible anchor schedule then incurs n extra mismatches relative
    to some old schedule, even if a new input becomes its best anchor. -/
theorem extend_design (s : S) (x : Nat) (qs : List (Query S)) (n : Nat) :
    ∃ extra : List (Query S), extra.length = n ∧
      ∀ u, ∃ v, away v ((s,x)::qs) + n ≤ away u ((s,x)::qs) + away u extra := by
  induction n with
  | zero => exact ⟨[],rfl,fun u => ⟨u,by simp [away]⟩⟩
  | succ n ih =>
    obtain ⟨extra,len,rich⟩ := ih
    obtain ⟨y,fresh⟩ := fresh_exists (((s,x)::qs) ++ extra) s
    refine ⟨(s,y)::extra, by simp [len], ?_⟩
    intro u
    by_cases eq : y = u s
    · subst y
      simp only [List.cons_append,List.mem_cons,not_or] at fresh
      have diff : x ≠ u s := fun e => fresh.1 (by rw [e])
      obtain ⟨a,hit,le⟩ := fresh_shift s x (qs ++ extra) u fresh.2
      obtain ⟨v,b⟩ := rich a
      refine ⟨v,?_⟩
      rw [away_append,away_append] at le
      simp [away,hit,mismatch,diff] at b ⊢
      omega
    · obtain ⟨v,b⟩ := rich u
      refine ⟨v,?_⟩
      have step : away u ((s,y)::extra) = 1 + away u extra := by simp [away,mismatch,eq]
      rw [step]
      omega

/-- Exact worst-case follow-up price for any nonempty fixed design.
    The follow-up policy may branch on every reply. -/
theorem continuation_exact (s : S) (x : Nat) (qs : List (Query S)) (e n : Nat) :
    CanFinish sample exponent ((s,x)::qs) e n ↔
      ∀ u, 2*e < away u ((s,x)::qs) + n := by
  constructor
  · intro finish u
    have lo := repair_lower finish (flat u) (linearWorld S)
      (by simp [exponent,flat,linearWorld])
    rw [anchor_sharp] at lo
    exact lo
  · intro rich
    obtain ⟨extra,len,extend⟩ := extend_design s x qs n
    rw [← len]
    apply repair_upper extra
    intro h k diff
    obtain ⟨u,bound⟩ := anchor_bound h k diff
    obtain ⟨v,le⟩ := extend u
    exact Nat.lt_of_lt_of_le (rich v)
      (Nat.le_trans le (Nat.add_le_add (bound _) (bound _)))

end HPG21.Power