import Std

/- §§157–159. Lossless projective data, cross-domain operations, limits on induction. -/
set_option autoImplicit false
namespace HPG21

def magnitude (a b : Nat) := a*a + b*b
/-- Cross-multiplied equality of a²/(a²+b²). Valid inputs have positive magnitude. -/
def sameZ (a b c d : Nat) : Prop :=
  a*a*magnitude c d = c*c*magnitude a b

theorem projective_exact (a b c d : Nat) :
    sameZ a b c d ↔ a*d = b*c := by
  unfold sameZ magnitude
  rw [Nat.mul_add, Nat.mul_add, Nat.mul_comm (c*c) (a*a), Nat.add_left_cancel_iff]
  have p : a*a*(d*d) = a*d*(a*d) := by ac_rfl
  have q : c*c*(b*b) = b*c*(b*c) := by ac_rfl
  rw [p,q,Nat.mul_self_inj]

theorem projective_scale (a b k : Nat) : sameZ (k*a) (k*b) a b :=
  (projective_exact _ _ _ _).mpr (by ac_rfl)

theorem keep_scale (a b c d : Nat) (valid : 0 < magnitude a b)
    (z : sameZ a b c d) (m : magnitude a b = magnitude c d) :
    a = c ∧ b = d := by
  unfold sameZ at z
  rw [← m] at z
  have x := Nat.mul_self_inj.mp (Nat.mul_right_cancel valid z)
  subst c
  unfold magnitude at m
  exact ⟨rfl, Nat.mul_self_inj.mp (Nat.add_left_cancel m)⟩

/-- A transition system can use a many-to-one representation if steps commute. -/
def walk {X C : Type} (step : X → C → X) (x : X) (cs : List C) : X :=
  cs.foldl step x

theorem transfer_walk {X Y C D : Type}
    (f : X → Y) (code : C → D) (p : X → C → X) (q : Y → D → Y)
    (commutes : ∀ x c, f (p x c) = q (f x) (code c))
    (x : X) (cs : List C) :
    f (walk p x cs) = walk q (f x) (cs.map code) := by
  induction cs generalizing x with
  | nil => rfl
  | cons c cs ih =>
    change f (walk p (p x c) cs) = walk q (q (f x) (code c)) (List.map code cs)
    rw [ih,commutes]

theorem transfer_readout {X Y C D T : Type}
    (f : X → Y) (code : C → D) (p : X → C → X) (q : Y → D → Y)
    (commutes : ∀ x c, f (p x c) = q (f x) (code c))
    (r : X → T) (s : Y → T) (preserves : ∀ x, r x = s (f x))
    (x : X) (cs : List C) :
    r (walk p x cs) = s (walk q (f x) (cs.map code)) := by
  rw [preserves,transfer_walk f code p q commutes]

/-- There is no sound deterministic extrapolation from a finite transcript
    for unrestricted numeric functions at a genuinely unobserved input. -/
theorem alternative {X : Type} [DecidableEq X] (f : X → Nat) (sample : List X)
    (x : X) (new : x ∉ sample) :
    ∃ g : X → Nat, sample.map f = sample.map g ∧ f x ≠ g x := by
  let g := fun u => if u = x then f x + 1 else f u
  refine ⟨g,List.map_inj_left.mpr ?_,by simp [g]⟩
  intro u mem
  have ne : u ≠ x := by intro eq; subst u; exact new mem
  simp [g,ne]

theorem power_characterization (f : Nat → Nat) (d : Nat) :
    (∀ x k, 0 < x → 0 < k → f (k*x) = (k^d)*f x) ↔
    ∀ x, 0 < x → f x = (x^d)*f 1 := by
  constructor
  · intro scale x hx
    simpa using scale 1 x (by decide) hx
  · intro shape x k hx hk
    rw [shape _ (Nat.mul_pos hk hx),shape x hx,Nat.mul_pow,Nat.mul_assoc]

end HPG21