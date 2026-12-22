import HPG21.Decision

/- §153. A decidable minimax checker for finite menus, proved equivalent to Wins.
   The recurrence uses one unit of fuel per edge. Costs may vary. -/
set_option autoImplicit false
namespace HPG21
variable {H Q A T : Type} [DecidableEq A] [DecidableEq T]

abbrev Rows (H : Type) := List (H × Nat)
def denotes (v : Rows H) : Space H := fun h r => (h,r) ∈ v

def advance (obs : H → Q → A) (v : Rows H) (q : Q) (a : A) : Rows H :=
  v.filterMap fun p =>
    if obs p.1 q = a then some p else
    match p.2 with
    | 0 => none
    | i+1 => some (p.1,i)

theorem advance_exact (obs : H → Q → A) (v : Rows H) (q : Q) (a : A) :
    denotes (advance obs v q a) = after obs (denotes v) q a := by
  funext h r
  apply propext
  unfold denotes advance after
  rw [List.mem_filterMap]
  constructor
  · rintro ⟨⟨x, j⟩, mem, e⟩
    by_cases eq : obs x q = a
    · simp [eq] at e
      obtain ⟨rfl, rfl⟩ := e
      exact Or.inl ⟨eq,mem⟩
    · cases j with
      | zero => simp [eq] at e
      | succ j =>
        simp [eq] at e
        obtain ⟨rfl,rfl⟩ := e
        exact Or.inr ⟨eq,mem⟩
  · rintro (⟨eq,m⟩|⟨ne,m⟩)
    · exact ⟨(h,r), m, by simp [eq]⟩
    · exact ⟨(h,r+1), m, by simp [ne]⟩

def unanimous (t : H → T) (v : Rows H) : Bool :=
  v.all fun p => v.all fun u => decide (t p.1 = t u.1)

theorem unanimous_exact (t : H → T) (v : Rows H) :
    unanimous t v = true ↔ Agrees t (denotes v) := by
  simp only [unanimous, List.all_eq_true, decide_eq_true_iff]
  constructor
  · intro a h k i j u w
    exact a (h,i) u (k,j) w
  · rintro a ⟨h,i⟩ u ⟨k,j⟩ w
    exact a h k i j u w

def checkTree (obs : H → Q → A) (t : H → T) (cost : Q → Nat)
    (qs : List Q) (alphabet : List A) : Nat → Nat → Rows H → Bool
  | 0, _, v => unanimous t v
  | d+1, b, v =>
    unanimous t v || qs.any fun q =>
      decide (cost q ≤ b) && alphabet.all fun a =>
        checkTree obs t cost qs alphabet d (b - cost q) (advance obs v q a)

theorem checker_exact (obs : H → Q → A) (t : H → T) (cost : Q → Nat)
    (qs : List Q) (alphabet : List A)
    (questions : ∀ q, q ∈ qs) (answers : ∀ a, a ∈ alphabet)
    (positive : ∀ q, 0 < cost q) (depth budget : Nat) (v : Rows H)
    (fuel : budget ≤ depth) :
    checkTree obs t cost qs alphabet depth budget v = true ↔
    Wins obs t cost (denotes v) budget := by
  induction depth generalizing budget v with
  | zero =>
    rw [checkTree, unanimous_exact]
    constructor
    · exact fun a => .stop a
    · intro w
      cases w with
      | stop s => exact s
      | ask q fits _ => have := positive q; omega
  | succ d ih =>
    simp only [checkTree, Bool.or_eq_true, unanimous_exact, List.any_eq_true,
      Bool.and_eq_true, decide_eq_true_iff, List.all_eq_true]
    constructor
    · rintro (s | ⟨q,_,fits,next⟩)
      · exact .stop s
      · apply Wins.ask q fits
        intro a
        have step := (ih (budget - cost q) (advance obs v q a)
          (by have := positive q; omega)).mp (next a (answers a))
        rw [advance_exact] at step
        exact step
    · intro w
      cases w with
      | stop s => exact Or.inl s
      | ask q fits next =>
        refine Or.inr ⟨q, questions q, fits, ?_⟩
        intro a _
        apply (ih (budget - cost q) (advance obs v q a) (by have := positive q; omega)).mpr
        rw [advance_exact]
        exact next a

end HPG21