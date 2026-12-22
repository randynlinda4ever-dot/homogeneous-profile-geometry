import HPG21.Identification
import HPG21.Decision

/- §154. Bridge from fixed experiments to adaptive ones.
   A pair of surviving worlds can answer adversarially for at least the sum of their
   remaining error budgets. Distinct targets are essential. -/
set_option autoImplicit false
namespace HPG21
variable {H A Q T : Type}
abbrev unitCost (Q : Type) : Q → Nat := fun _ => 1

theorem schedule_wins [DecidableEq A] (obs : H → Q → A) (target : H → T)
    (V : Space H) (qs : List Q)
    (sep : ∀ h k i j, V h i → V k j → target h ≠ target k →
       i+j < gap (qs.map (obs h)) (qs.map (obs k))) :
    Wins obs target (unitCost Q) V qs.length := by
  induction qs generalizing V with
  | nil =>
    apply Wins.stop
    intro h k i j u v
    apply Classical.byContradiction
    intro ne
    have bad := sep h k i j u v ne
    simp [gap] at bad
  | cons q qs ih =>
    apply Wins.ask q (by simp [unitCost])
    intro a
    simp only [unitCost, List.length_cons, Nat.add_sub_cancel]
    apply ih
    intro h k i j u v ne
    have tri := mismatch_triangle (obs h q) (obs k q) a
    have u' : V h (i + mismatch (obs h q) a) := by
      rcases u with ⟨eq,p⟩|⟨eq,p⟩ <;> simpa [mismatch, eq] using p
    have v' : V k (j + mismatch (obs k q) a) := by
      rcases v with ⟨eq,p⟩|⟨eq,p⟩ <;> simpa [mismatch, eq] using p
    have bound := sep h k _ _ u' v' ne
    simp only [List.map_cons, gap] at bound
    omega

theorem adversary_pair {obs : H → Q → A} {t : H → T} {cost : Q → Nat}
    {V : Space H} {n : Nat} (positive : ∀ q, 0 < cost q)
    (w : Wins obs t cost V n) (h k : H) (i j : Nat)
    (u : V h i) (v : V k j) (ne : t h ≠ t k) : i + j < n := by
  induction w generalizing i j with
  | stop s => exact False.elim (ne (s h k i j u v))
  | @ask V n q fits _ ih =>
    have pos := positive q
    by_cases e : obs h q = obs k q
    · have := ih (obs k q) i j (Or.inl ⟨e,u⟩) (Or.inl ⟨rfl,v⟩)
      omega
    · cases i with
      | succ l =>
        have := ih (obs k q) l j (Or.inr ⟨e,u⟩) (Or.inl ⟨rfl,v⟩)
        omega
      | zero =>
        cases j with
        | zero => omega
        | succ m =>
          have := ih (obs h q) 0 m (Or.inl ⟨rfl,u⟩) (Or.inr ⟨Ne.symm e,v⟩)
          omega

def initial (H : Type) (errors : Nat) : Space H := fun _ r => r = errors

theorem first_collision {obs : H → Q → A} {t : H → T} {e n : Nat}
    (pair : ∃ h k, t h ≠ t k)
    (clash : ∀ q, ∃ h k, t h ≠ t k ∧ obs h q = obs k q)
    (w : Wins obs t (unitCost Q) (initial H e) n) : 2*e+2 ≤ n := by
  cases w with
  | stop s =>
    obtain ⟨h,k,d⟩ := pair
    exact False.elim (d (s h k e e rfl rfl))
  | ask q _ next =>
    obtain ⟨h,k,d,same⟩ := clash q
    have lower := adversary_pair (fun _ => Nat.zero_lt_succ 0) (next (obs k q)) h k e e
      (Or.inl ⟨same,rfl⟩) (Or.inl ⟨rfl,rfl⟩) d
    simp only [unitCost] at lower
    omega

end HPG21