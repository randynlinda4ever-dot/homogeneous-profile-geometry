import Std

/- HPG 21, §§151–152. Minimax questions with an adversarial bounded-error teacher.
   The reply alphabet must include every permitted reply. Every query has positive cost. -/
set_option autoImplicit false
namespace HPG21
variable {Q A H T : Type}

/-- V h r means that world h is still possible with r errors remaining. -/
abbrev Space (H : Type) := H → Nat → Prop

def after (obs : H → Q → A) (V : Space H) (q : Q) (a : A) : Space H :=
  fun h r => (obs h q = a ∧ V h r) ∨ (obs h q ≠ a ∧ V h (r+1))

def Agrees (target : H → T) (V : Space H) : Prop :=
  ∀ h k i j, V h i → V k j → target h = target k

/-- At an empty version space this specification is vacuous. The runtime
    must explicitly return out-of-class, never fabricate a target. -/
inductive Wins (obs : H → Q → A) (target : H → T) (cost : Q → Nat) :
    Space H → Nat → Prop where
  | stop {V n} (s : Agrees target V) : Wins obs target cost V n
  | ask {V n} (q : Q) (fits : cost q ≤ n)
      (next : ∀ a, Wins obs target cost (after obs V q a) (n - cost q)) :
      Wins obs target cost V n

/-- A certificate against every possible next question, not just the selected one. -/
inductive Barrier (obs : H → Q → A) (target : H → T) (cost : Q → Nat) :
    Space H → Nat → Prop where
  | block {V n} (conflict : ¬ Agrees target V)
      (reply : ∀ q, cost q ≤ n → A)
      (each : ∀ q (le : cost q ≤ n), Barrier obs target cost (after obs V q (reply q le)) (n-cost q)) :
      Barrier obs target cost V n

variable {obs : H → Q → A} {target : H → T} {cost : Q → Nat}
variable {V : Space H} {n : Nat}

theorem barrier_sound (w : Wins obs target cost V n) :
    ¬ Barrier obs target cost V n := by
  induction w with
  | stop s =>
    intro b
    cases b with
    | block clash _ _ => exact clash s
  | ask q fits _ ih =>
    intro b
    cases b with
    | block _ reply each => exact ih (reply q fits) (each q fits)

theorem barrier_complete (positive : ∀ q, 0 < cost q)
    (loss : ¬ Wins obs target cost V n) : Barrier obs target cost V n := by
  classical
  induction n using Nat.strongRecOn generalizing V with
  | ind n ih =>
    have fail : ∀ q, cost q ≤ n → ∃ a, ¬ Wins obs target cost (after obs V q a) (n-cost q) :=
      fun q fits => Classical.not_forall.mp (fun h => loss (.ask q fits h))
    refine Barrier.block (fun s => loss (.stop s))
      (fun q le => Classical.choose (fail q le)) ?_
    intro q fits
    have lt : n - cost q < n := by have := positive q; omega
    exact ih _ lt (Classical.choose_spec (fail q fits))

theorem exact_dual (positive : ∀ q, 0 < cost q) :
    Barrier obs target cost V n ↔ ¬ Wins obs target cost V n :=
  ⟨fun b w => barrier_sound w b, barrier_complete positive⟩

theorem wins_monotone {m : Nat} (w : Wins obs target cost V n) (le : n ≤ m) :
    Wins obs target cost V m := by
  induction w generalizing m with
  | stop s => exact .stop s
  | ask q fits _ ih =>
    exact .ask q (Nat.le_trans fits le) (fun a => ih a (Nat.sub_le_sub_right le _))

theorem least_cost (w : Wins obs target cost V (n+1))
    (b : Barrier obs target cost V n) :
    ∀ m, Wins obs target cost V m ↔ n+1 ≤ m := by
  intro m
  constructor
  · intro wm
    exact Nat.lt_of_not_ge (fun le => barrier_sound (wins_monotone wm le) b)
  · exact wins_monotone w

/-- Compress histories by their remaining possibilities, never by the top answer. -/
theorem restrict_wins (w : Wins obs target cost V n) (U : Space H)
    (sub : ∀ h r, U h r → V h r) : Wins obs target cost U n := by
  induction w generalizing U with
  | stop s => exact .stop (fun h k i j u v => s h k i j (sub h i u) (sub k j v))
  | ask q fits _ ih =>
    apply Wins.ask q fits
    intro a
    apply ih a
    intro h r h'
    rcases h' with ⟨eq,hv⟩ | ⟨ne,hv⟩
    · exact Or.inl ⟨eq,sub _ _ hv⟩
    · exact Or.inr ⟨ne,sub _ _ hv⟩

theorem transfer_policy {H' : Type} {obs' : H' → Q → A} {target' : H' → T}
    (map : H' → H) (V' : Space H')
    (sameProbe : ∀ h q, obs' h q = obs (map h) q)
    (sameTarget : ∀ h, target' h = target (map h))
    (preserve : ∀ h r, V' h r → V (map h) r)
    (policy : Wins obs target cost V n) : Wins obs' target' cost V' n := by
  induction policy generalizing V' with
  | stop s =>
    apply Wins.stop
    intro h k i j u v
    rw [sameTarget, sameTarget]
    exact s _ _ _ _ (preserve _ _ u) (preserve _ _ v)
  | ask q fits _ ih =>
    apply Wins.ask q fits
    intro a
    apply ih a
    intro h r live
    unfold after at *
    rw [sameProbe] at live
    rcases live with ⟨e,p⟩ | ⟨e,p⟩
    · exact Or.inl ⟨e,preserve _ _ p⟩
    · exact Or.inr ⟨e,preserve _ _ p⟩

end HPG21