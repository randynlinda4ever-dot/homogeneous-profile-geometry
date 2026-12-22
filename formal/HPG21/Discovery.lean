import Std

/- §§160–161. Verified inference of scaling symmetries for a restricted grammar.
   Numerators and denominators use positive constants and positive integer inputs.
   Only products, sums and the two coordinates are primitive. -/
set_option autoImplicit false
namespace HPG21.Discovery
inductive Term where
  | x | y
  | const (n : Nat) -- n+1, so every literal is positive
  | add (a b : Term)
  | mul (a b : Term)
  deriving Repr, DecidableEq

def eval (u v : Nat) : Term → Nat
  | .x => u
  | .y => v
  | .const n => n + 1
  | .add a b => eval u v a + eval u v b
  | .mul a b => eval u v a * eval u v b

def degree (r s : Nat) : Term → Nat
  | .x => r
  | .y => s
  | .const _ => 0
  | .add a _ => degree r s a
  | .mul a b => degree r s a + degree r s b

def graded (r s : Nat) : Term → Bool
  | .x | .y | .const _ => true
  | .add a b => graded r s a && graded r s b && decide (degree r s a = degree r s b)
  | .mul a b => graded r s a && graded r s b

theorem positive (t : Term) {x y : Nat} (hx : 0 < x) (hy : 0 < y) :
    0 < eval x y t := by
  induction t with
  | x => exact hx
  | y => exact hy
  | const n => exact Nat.succ_pos n
  | add _ _ u v => exact Nat.add_pos_left u _
  | mul _ _ u v => exact Nat.mul_pos u v

theorem scale_term (t : Term) (r s : Nat) (ok : graded r s t = true) (x y k : Nat) :
    eval (k^r*x) (k^s*y) t = k^(degree r s t) * eval x y t := by
  induction t with
  | x => rfl
  | y => rfl
  | const n => simp [eval,degree]
  | add a b ia ib =>
    simp only [graded,Bool.and_eq_true,decide_eq_true_iff] at ok
    simp only [eval, degree, Nat.mul_add, ia ok.1.1, ib ok.1.2, ok.2]
  | mul a b ia ib =>
    simp only [graded,Bool.and_eq_true] at ok
    simp only [eval,degree,ia ok.1,ib ok.2,Nat.pow_add]
    ac_rfl

/-- The learned output power is up - down. No division or truncating subtraction. -/
def witness (p q : Term) (r s up down : Nat) : Bool :=
  graded r s p && graded r s q &&
    decide (down + degree r s p = up + degree r s q)

def Law (p q : Term) (r s up down : Nat) : Prop :=
  ∀ x y k : Nat, 0 < x → 0 < y → 0 < k →
    0 < eval x y q ∧ 0 < eval (k^r*x) (k^s*y) q ∧
    k^down * eval (k^r*x) (k^s*y) p * eval x y q =
    k^up * eval x y p * eval (k^r*x) (k^s*y) q

theorem witness_sound (p q : Term) (r s up down : Nat)
    (ok : witness p q r s up down = true) : Law p q r s up down := by
  simp only [witness,Bool.and_eq_true,decide_eq_true_iff] at ok
  intro x y k hx hy hk
  refine ⟨positive q hx hy, positive q (Nat.mul_pos (Nat.pow_pos hk) hx)
    (Nat.mul_pos (Nat.pow_pos hk) hy), ?_⟩
  rw [scale_term p r s ok.1.1, scale_term q r s ok.1.2,
    ← Nat.mul_assoc, ← Nat.pow_add, ok.2, Nat.pow_add]
  ac_rfl

/-- A counterexample at one valid point refutes a universally quantified claim. -/
theorem refute (p q : Term) (r s up down x y k : Nat)
    (hx : 0 < x) (hy : 0 < y) (hk : 0 < k)
    (bad : k^down * eval (k^r*x) (k^s*y) p * eval x y q ≠
      k^up * eval x y p * eval (k^r*x) (k^s*y) q) :
    ¬ Law p q r s up down := fun rule => bad (rule x y k hx hy hk).2.2

/-- Independent checks compose for consecutive rescalings. -/
theorem compose (p q : Term) (r s u d r' s' u' d' : Nat)
    (first : Law p q r s u d) (second : Law p q r' s' u' d') :
    Law p q (r+r') (s+s') (u+u') (d+d') := by
  intro x y k hx hy hk
  let X := k^r*x
  let Y := k^s*y
  have fx : 0 < X := Nat.mul_pos (Nat.pow_pos hk) hx
  have fy : 0 < Y := Nat.mul_pos (Nat.pow_pos hk) hy
  have h := first x y k hx hy hk
  have g := second X Y k fx fy hk
  have xp : k^(r+r')*x = k^r'*X := by unfold X; rw [Nat.pow_add]; ac_rfl
  have yp : k^(s+s')*y = k^s'*Y := by unfold Y; rw [Nat.pow_add]; ac_rfl
  rw [xp,yp]
  refine ⟨h.1,g.2.1,?_⟩
  have one : k^d * eval X Y p * eval x y q = k^u * eval x y p * eval X Y q := h.2.2
  have two := g.2.2
  rw [Nat.pow_add,Nat.pow_add]
  apply Nat.mul_right_cancel (positive q fx fy)
  calc
    _ = (k^d * eval x y q) * (k^d' * eval (k^r'*X) (k^s'*Y) p * eval X Y q) := by ac_rfl
    _ = (k^d * eval x y q) * (k^u' * eval X Y p * eval (k^r'*X) (k^s'*Y) q) := by rw [two]
    _ = (k^d * eval X Y p * eval x y q) * (k^u' * eval (k^r'*X) (k^s'*Y) q) := by ac_rfl
    _ = _ := by rw [one]; ac_rfl

/-- Transfer to a shorter explanatory term only after a global equality proof.
    The equality is checked on the original expression, never inferred from samples. -/
theorem via_shorter (p q f : Term) (r s up down : Nat)
    (identity : ∀ x y, eval x y p = eval x y f * eval x y q)
    (ok : witness f (.const 0) r s up down = true) : Law p q r s up down := by
  intro x y k hx hy hk
  have fit := (witness_sound f (.const 0) r s up down ok x y k hx hy hk).2.2
  simp only [eval, Nat.zero_add, Nat.mul_one] at fit
  refine ⟨positive q hx hy, positive q (Nat.mul_pos (Nat.pow_pos hk) hx)
    (Nat.mul_pos (Nat.pow_pos hk) hy), ?_⟩
  rw [identity,identity x y]
  calc
    _ = (k^down * eval (k^r*x) (k^s*y) f) *
        (eval (k^r*x) (k^s*y) q * eval x y q) := by ac_rfl
    _ = _ := by rw [fit]; ac_rfl

/-- Transport a scaling law across an independently proved equality of fractions.
    A cancelled factor may itself have no scaling symmetry. -/
theorem via_ratio (p q a b : Term) (r s up down : Nat)
    (identity : ∀ x y, eval x y p * eval x y b = eval x y a * eval x y q)
    (law : Law a b r s up down) : Law p q r s up down := by
  intro x y k hx hy hk
  let X := k^r*x
  let Y := k^s*y
  have fx : 0 < X := Nat.mul_pos (Nat.pow_pos hk) hx
  have fy : 0 < Y := Nat.mul_pos (Nat.pow_pos hk) hy
  obtain ⟨pos,scaled,fit⟩ := law x y k hx hy hk
  refine ⟨positive q hx hy,positive q fx fy,?_⟩
  apply Nat.mul_right_cancel (Nat.mul_pos pos scaled)
  change k^down * eval X Y a * eval x y b = k^up * eval x y a * eval X Y b at fit
  calc
    _ = (eval X Y p * eval X Y b) * (k^down * eval x y q * eval x y b) := by
      unfold X Y; ac_rfl
    _ = (eval X Y a * eval X Y q) * (k^down * eval x y q * eval x y b) := by rw [identity]
    _ = (k^down * eval X Y a * eval x y b) * (eval X Y q * eval x y q) := by ac_rfl
    _ = (k^up * eval x y a * eval X Y b) * (eval X Y q * eval x y q) := by rw [fit]
    _ = (eval x y a * eval x y q) * (k^up * eval X Y q * eval X Y b) := by ac_rfl
    _ = (eval x y p * eval x y b) * (k^up * eval X Y q * eval X Y b) := by rw [identity]
    _ = _ := by unfold X Y; ac_rfl

end HPG21.Discovery