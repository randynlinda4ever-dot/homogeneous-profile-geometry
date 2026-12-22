import HPG21.Robust

/- §§166–168. A noisy, task-specific upper bound from ANY clean binary tree.
   A star of independent rivals gives a matching lower bound. -/
set_option autoImplicit false
namespace HPG21
variable {H Q T : Type}

inductive Clean (obs : H → Q → Bool) (t : H → T) : (H → Prop) → Nat → Prop where
  | done {S d} (unique : ∀ h k, S h → S k → t h = t k) : Clean obs t S d
  | branch {S d} (q : Q) (next : ∀ a, Clean obs t (fun h => S h ∧ obs h q = a) d) :
      Clean obs t S (d+1)

def treeCost (d e : Nat) := d*(e+1)+e
private def reserve (d a b : Nat) := d*(max a b+1) + (a+b+1)

private theorem repeat_until_forced (obs : H → Q → Bool) (t : H → T)
    (q : Q) (d : Nat) (S : H → Prop)
    (cont : ∀ b n (W : Space H), (∀ h r, W h r → (S h ∧ obs h q = b) ∧ r ≤ n) →
      Wins obs t (unitCost Q) W (treeCost d n))
    (a b : Nat) (W : Space H)
    (inv : ∀ h r, W h r → S h ∧ r ≤ if obs h q then a else b) :
    Wins obs t (unitCost Q) W (reserve d a b) := by
  induction a using Nat.strongRecOn generalizing b W with
  | ind a ia =>
    induction b using Nat.strongRecOn generalizing W with
    | ind b ib =>
      apply Wins.ask q (by unfold unitCost reserve; omega)
      intro reply
      cases reply with
      | false =>
        cases a with
        | zero =>
          refine wins_monotone (cont false b _ ?_) ?_
          · intro h r live
            rcases live with ⟨e,p⟩ | ⟨e,p⟩
            · have v := inv h r p
              simp [e] at v
              exact ⟨⟨v.1,e⟩,v.2⟩
            · have v := inv h (r+1) p
              have yes : obs h q = true := by cases g : obs h q <;> simp_all
              simp [yes] at v
          · simp [reserve,treeCost,unitCost]
        | succ a =>
          refine wins_monotone (ia a (by omega) b _ ?_) ?_
          · intro h r live
            rcases live with ⟨e,p⟩ | ⟨e,p⟩
            · have v := inv h r p
              simpa [e] using v
            · have v := inv h (r+1) p
              have yes : obs h q = true := by cases g : obs h q <;> simp_all
              simpa [yes] using v
          · have le := Nat.mul_le_mul_left d (show max a b+1 ≤ max (a+1) b+1 by omega)
            unfold reserve unitCost
            omega
      | true =>
        cases b with
        | zero =>
          refine wins_monotone (cont true a _ ?_) ?_
          · intro h r live
            rcases live with ⟨e,p⟩ | ⟨e,p⟩
            · have v := inv h r p
              simp [e] at v
              exact ⟨⟨v.1,e⟩,v.2⟩
            · have v := inv h (r+1) p
              simp [e] at v
          · simp [reserve,treeCost,unitCost]
        | succ b =>
          refine wins_monotone (ib b (by omega) _ ?_) ?_
          · intro h r live
            rcases live with ⟨e,p⟩ | ⟨e,p⟩
            · have v := inv h r p
              simpa [e] using v
            · have v := inv h (r+1) p
              simpa [e] using v
          · have le := Nat.mul_le_mul_left d (show max a b+1 ≤ max a (b+1)+1 by omega)
            unfold reserve unitCost
            omega

theorem robustify {obs : H → Q → Bool} {t : H → T} {S : H → Prop} {d : Nat}
    (clean : Clean obs t S d) (e : Nat) (V : Space H)
    (inv : ∀ h r, V h r → S h ∧ r ≤ e) :
    Wins obs t (unitCost Q) V (treeCost d e) := by
  induction clean generalizing e V with
  | done unique =>
    exact Wins.stop (fun h k i j u v => unique h k (inv h i u).1 (inv k j v).1)
  | @branch S d q _ ih =>
    have eq : treeCost (d+1) e = reserve d e e := by
      simp only [treeCost,reserve,Nat.succ_mul,show max e e = e by omega]
      omega
    rw [eq]
    exact repeat_until_forced obs t q d S ih e e V (by simpa using inv)

def total {X : Type} (xs : List X) (f : X → Nat) : Nat := (xs.map f).sum

theorem total_add {X : Type} (xs : List X) (p q : X → Nat) :
    total xs (fun x => p x + q x) = total xs p + total xs q := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [total, List.map_cons,List.sum_cons] at *
    omega

theorem total_low {X : Type} (xs : List X) (p : X → Nat) (e : Nat)
    (low : total xs p < xs.length * (e+1)) : ∃ x ∈ xs, p x ≤ e := by
  induction xs with
  | nil => simp [total] at low
  | cons x xs ih =>
    by_cases ok : p x ≤ e
    · exact ⟨x, by simp, ok⟩
    · change p x + total xs p < (xs.length+1)*(e+1) at low
      rw [Nat.succ_mul] at low
      obtain ⟨k,m,l⟩ := ih (by omega)
      exact ⟨k,List.mem_cons_of_mem _ m,l⟩

/-- Follow the path on which replies match the center world. Before every
    rival has spent more than e, the center has its entire error budget left. -/
theorem star_progress {obs : H → Q → Bool} {t : H → T} {V : Space H}
    {n : Nat} (root : H) (xs : List H) (e : Nat)
    (diff : ∀ h ∈ xs, t h ≠ t root)
    (sparse : ∀ q, total xs (fun h => mismatch (obs h q) (obs root q)) ≤ 1)
    (w : Wins obs t (unitCost Q) V n) (p : H → Nat)
    (center : V root e)
    (rivals : ∀ h ∈ xs, p h ≤ e → V h (e-p h))
    (low : total xs p < xs.length*(e+1)) :
    treeCost xs.length e ≤ n + total xs p := by
  induction w generalizing p with
  | stop unique =>
    obtain ⟨h,m,le⟩ := total_low xs p e low
    exact False.elim (diff h m (unique _ _ _ _ (rivals h m le) center))
  | @ask V n q fits next ih =>
    have affordable : 1 ≤ n := fits
    let bump := fun h => mismatch (obs h q) (obs root q)
    let p' := fun h => p h + bump h
    have step : total xs p' ≤ total xs p + 1 := by
      unfold p'
      rw [total_add]
      exact Nat.add_le_add_left (sparse q) _
    by_cases more : total xs p' < xs.length*(e+1)
    · have r' : ∀ h ∈ xs, p' h ≤ e →
          after obs V q (obs root q) h (e-p' h) := by
        intro h m le
        by_cases eq : obs h q = obs root q
        · simp [p',bump,mismatch,eq] at le ⊢
          exact Or.inl ⟨eq,rivals h m le⟩
        · have dec : p' h = p h + 1 := by simp [p',bump,mismatch,eq]
          apply Or.inr
          refine ⟨eq,?_⟩
          rw [show e-p' h+1 = e-p h by omega]
          exact rivals h m (by omega)
      have bound := ih (obs root q) p' (Or.inl ⟨rfl,center⟩) r' more
      simp only [unitCost] at bound
      omega
    · obtain ⟨h,m,le⟩ := total_low xs p e low
      have need := adversary_pair (fun _ => Nat.zero_lt_succ 0)
        (Wins.ask q fits next) h root _ _ (rivals h m le) center (diff h m)
      unfold treeCost
      omega

theorem star_lower {obs : H → Q → Bool} {t : H → T} {e n : Nat}
    (root : H) (xs : List H) (nonempty : 0 < xs.length)
    (diff : ∀ h ∈ xs, t h ≠ t root)
    (sparse : ∀ q, total xs (fun h => mismatch (obs h q) (obs root q)) ≤ 1)
    (w : Wins obs t (unitCost Q) (initial H e) n) :
    treeCost xs.length e ≤ n := by
  have empty : total xs (fun _ => 0) = 0 := by
    clear nonempty diff sparse
    induction xs with
    | nil => rfl
    | cons x xs ih => simp [total] at *; exact ih
  have h := star_progress root xs e diff sparse w (fun _ => 0) rfl
    (fun _ _ _ => by simp [initial]) (by rw [empty];exact Nat.mul_pos nonempty (Nat.succ_pos _))
  simpa [empty] using h

end HPG21