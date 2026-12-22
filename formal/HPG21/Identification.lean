import Std

/- HPG 21, §§148–150. Equal-length answers, arbitrary alphabet, substitution noise.
   Theorem statements carry the length assumptions. No deletion model is implied. -/
set_option autoImplicit false
namespace HPG21
variable {A Q H T : Type}

section Words
variable [DecidableEq A]

def mismatch (x y : A) : Nat := if x = y then 0 else 1

def gap : List A → List A → Nat
  | [], ys => ys.length
  | x :: xs, [] => (x :: xs).length
  | x :: xs, y :: ys => mismatch x y + gap xs ys

theorem mismatch_triangle (x y z : A) :
    mismatch x y ≤ mismatch x z + mismatch y z := by
  unfold mismatch
  split <;> split <;> split <;> first | omega | simp_all

theorem common_bound (xs ys zs : List A)
    (e : xs.length = ys.length) (l : zs.length = xs.length) :
    gap xs ys ≤ gap xs zs + gap ys zs := by
  induction xs generalizing ys zs with
  | nil => simp [gap, ← e]
  | cons x xs ih =>
    cases ys with
    | nil => simp at e
    | cons y ys =>
      cases zs with
      | nil => simp at l
      | cons z zs =>
        simp only [List.length_cons, Nat.succ.injEq] at e l
        have st := ih ys zs e l
        have h := mismatch_triangle x y z
        simp only [gap]
        omega

theorem meet_words (xs ys : List A) (a b : Nat)
    (e : xs.length = ys.length) (d : gap xs ys ≤ a + b) :
    ∃ zs : List A, zs.length = xs.length ∧ gap xs zs ≤ a ∧ gap ys zs ≤ b := by
  induction xs generalizing ys a b with
  | nil =>
    have : ys = [] := List.length_eq_zero_iff.mp e.symm
    subst ys
    exact ⟨[], rfl, Nat.zero_le _, Nat.zero_le _⟩
  | cons x xs ih =>
    cases ys with
    | nil => simp at e
    | cons y ys =>
      simp only [List.length_cons, Nat.succ.injEq] at e
      by_cases xy : x = y
      · subst y
        simp [gap, mismatch] at d
        obtain ⟨zs, len, u, v⟩ := ih ys a b e d
        exact ⟨x :: zs, by simp [len], by simpa [gap, mismatch] using u,
          by simpa [gap, mismatch] using v⟩
      · simp [gap, mismatch, xy] at d
        cases a with
        | zero =>
          obtain ⟨zs, len, u, v⟩ := ih ys 0 (b-1) e (by omega)
          exact ⟨x :: zs, by simp [len], by simpa [gap, mismatch] using u,
            by simp [gap, mismatch, Ne.symm xy]; omega⟩
        | succ k =>
          obtain ⟨zs, len, u, v⟩ := ih ys k b e (by omega)
          exact ⟨y :: zs, by simp [len], by simp [gap, mismatch, xy]; omega,
            by simpa [gap, mismatch] using v⟩

theorem overlap_iff (xs ys : List A) (a b : Nat) (e : xs.length = ys.length) :
    (∃ zs : List A, zs.length = xs.length ∧ gap xs zs ≤ a ∧ gap ys zs ≤ b)
      ↔ gap xs ys ≤ a + b := by
  constructor
  · rintro ⟨zs, len, u, v⟩
    exact Nat.le_trans (common_bound xs ys zs e len) (Nat.add_le_add u v)
  · exact meet_words xs ys a b e

theorem gap_append (xs ys p q : List A) (e : xs.length = ys.length) :
    gap (xs ++ p) (ys ++ q) = gap xs ys + gap p q := by
  induction xs generalizing ys with
  | nil =>
    have : ys = [] := List.length_eq_zero_iff.mp e.symm
    simp [this, gap]
  | cons x xs ih =>
    cases ys with
    | nil => simp at e
    | cons y ys =>
      simp only [List.length_cons, Nat.succ.injEq] at e
      simp [gap, ih ys e, Nat.add_assoc]

end Words

/-- The version space can be infinite. The target need not identify the world. -/
def Predictable [DecidableEq A] (obs : H → Q → A) (target : H → T)
    (live : H → Prop) (left : H → Nat) (qs : List Q) : Prop :=
  ∀ h k, live h → live k → ∀ z : List A, z.length = qs.length →
    gap (qs.map (obs h)) z ≤ left h → gap (qs.map (obs k)) z ≤ left k →
    target h = target k

theorem separation_iff [DecidableEq A] (obs : H → Q → A) (target : H → T)
    (live : H → Prop) (left : H → Nat) (qs : List Q) :
    Predictable obs target live left qs ↔
    ∀ h k, live h → live k → target h ≠ target k →
      left h + left k < gap (qs.map (obs h)) (qs.map (obs k)) := by
  constructor
  · intro cert h k lh lk ne
    apply Nat.lt_of_not_ge
    intro le
    obtain ⟨z, len, u, v⟩ := meet_words _ _ _ _ (by simp) le
    exact ne (cert h k lh lk z (by simpa using len) u v)
  · intro sep h k lh lk z len u v
    apply Classical.byContradiction
    intro ne
    have b := common_bound (qs.map (obs h)) (qs.map (obs k)) z (by simp) (by simp [len])
    exact Nat.not_le_of_lt (sep h k lh lk ne) (Nat.le_trans b (Nat.add_le_add u v))

/-- A prefix spends different amounts of the error allowance in different worlds. -/
theorem prefix_budget [DecidableEq A] (obs : H → Q → A) (h : H)
    (ps qs : List Q) (z w : List A) (l : ps.length = z.length) (b : Nat) :
    gap ((ps ++ qs).map (obs h)) (z ++ w) ≤ b ↔
      gap (ps.map (obs h)) z ≤ b ∧
      gap (qs.map (obs h)) w ≤ b - gap (ps.map (obs h)) z := by
  rw [List.map_append, gap_append _ _ _ _ (by simpa using l)]
  omega

theorem target_coarsening [DecidableEq A] {U : Type}
    (obs : H → Q → A) (t : H → T) (live : H → Prop) (left : H → Nat)
    (qs : List Q) (forget : T → U) (p : Predictable obs t live left qs) :
    Predictable obs (forget ∘ t) live left qs := by
  intro h k lh lk z len u v
  exact congrArg forget (p h k lh lk z len u v)

end HPG21