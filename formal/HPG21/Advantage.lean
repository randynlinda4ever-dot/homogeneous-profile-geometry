import HPG21.Branching
import HPG21.Example

/- §169. Sharp separation in the four-target example, for every corruption budget. -/
set_option autoImplicit false
namespace HPG21.Example

theorem clean_tree : Clean ask label (fun _ => True) 2 := by
  apply Clean.branch Query.side
  intro b
  cases b with
  | false =>
    apply Clean.branch Query.left
    intro b
    apply Clean.done
    intro h k u v
    cases b <;> cases h <;> cases k <;> simp_all [ask,label]
  | true =>
    apply Clean.branch Query.right
    intro b
    apply Clean.done
    intro h k u v
    cases b <;> cases h <;> cases k <;> simp_all [ask,label]

theorem adaptive_price (e n : Nat) :
    Wins ask label (unitCost Query) (initial Key e) n ↔ 3*e + 2 ≤ n := by
  constructor
  · intro w
    have lo := star_lower Key.a [.b,.c] (by decide)
      (by intro h m; simp only [List.mem_cons, List.not_mem_nil, or_false] at m
          rcases m with rfl | rfl <;> decide)
      (by intro q; cases q <;> decide) w
    simp only [List.length_cons,List.length_nil,treeCost] at lo
    omega
  · intro le
    apply wins_monotone (robustify clean_tree e (initial Key e)
      (by intro h i p; exact ⟨trivial, Nat.le_of_eq p⟩))
    unfold treeCost
    omega

def separates (qs : List Query) (e : Nat) :=
  Predictable ask label (fun _ => True) (fun _ => e) qs

def dist (qs : List Query) (h k : Key) :=
  gap (qs.map (ask h)) (qs.map (ask k))

theorem three_rivals (qs : List Query) :
    dist qs .a .c + dist qs .a .b + dist qs .c .d = qs.length := by
  induction qs with
  | nil => rfl
  | cons q qs ih =>
    unfold dist at *
    cases q <;> simp only [List.map_cons, gap, List.length_cons] <;>
      simp [mismatch,ask] at * <;> omega

theorem fixed_lower (qs : List Query) (e : Nat) (ok : separates qs e) :
    6*e+3 ≤ qs.length := by
  have h := (separation_iff ask label (fun _ => True) (fun _ => e) qs).mp ok
  have a : e+e < dist qs .a .c := h .a .c trivial trivial (by decide)
  have b : e+e < dist qs .a .b := h .a .b trivial trivial (by decide)
  have c : e+e < dist qs .c .d := h .c .d trivial trivial (by decide)
  have := three_rivals qs
  omega

def rounds : Nat → List Query
  | 0 => []
  | n+1 => menu ++ rounds n

theorem rounds_len (n : Nat) : (rounds n).length = 3*n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [rounds,List.length_append,ih]
    change 3 + _ = _
    omega

theorem round_distance (n : Nat) (h k : Key) (diff : label h ≠ label k) :
    n ≤ dist (rounds n) h k := by
  have pos : 1 ≤ dist menu h k := by cases h <;> cases k <;> first | decide | exact False.elim (diff rfl)
  induction n with
  | zero => exact Nat.zero_le _
  | succ n ih =>
    unfold dist at *
    rw [rounds, List.map_append, List.map_append, gap_append _ _ _ _ (by simp)]
    omega

theorem fixed_attained (e : Nat) :
    ∃ qs : List Query, separates qs e ∧ qs.length = 6*e+3 := by
  refine ⟨rounds (2*e+1), ?_, ?_⟩
  · unfold separates
    rw [separation_iff]
    intro h k _ _ diff
    have h' := round_distance (2*e+1) h k diff
    unfold dist at h'
    omega
  · rw [rounds_len]; omega

end HPG21.Example