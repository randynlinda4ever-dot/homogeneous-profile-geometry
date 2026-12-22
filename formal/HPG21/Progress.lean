import HPG21.Decision

/- §§162–164. Compression with a back-map and a compositional learning ledger.
   These guarantees apply only to the states, probe semantics, tests and costs supplied. -/
set_option autoImplicit false
namespace HPG21

/-- After merging aliases, each discarded row must have a surviving proxy
    with identical behavior and at least the same remaining error allowance. -/
def Covered {H A Q T : Type} (obs : H → Q → A) (t : H → T) (V W : Space H) : Prop :=
  ∀ h r, V h r → ∃ k j, W k j ∧ r ≤ j ∧ t h = t k ∧ ∀ q, obs h q = obs k q

variable {H A Q T : Type} {o : H → Q → A} {t : H → T} {V W : Space H}

theorem covered_after (p : Covered o t V W) (q : Q) (a : A) :
    Covered o t (after o V q a) (after o W q a) := by
  intro h r live
  rcases live with ⟨eq,v⟩ | ⟨ne,v⟩
  · obtain ⟨k,j,w,le,e,b⟩ := p h r v
    exact ⟨k,j,Or.inl ⟨(b q).symm.trans eq,w⟩,le,e,b⟩
  · obtain ⟨k,j,w,le,e,b⟩ := p h (r+1) v
    cases j with
    | zero => omega
    | succ j => exact ⟨k,j,Or.inr ⟨fun eq => ne ((b q).trans eq),w⟩,by omega,e,b⟩

theorem covered_wins {c : Q → Nat} {n : Nat} (p : Covered o t V W)
    (w : Wins o t c W n) : Wins o t c V n := by
  induction w generalizing V with
  | stop agree =>
    apply Wins.stop
    intro h k i j u v
    obtain ⟨_,_,a,_,e,_⟩ := p _ _ u
    obtain ⟨_,_,b,_,f,_⟩ := p _ _ v
    exact e.trans ((agree _ _ _ _ a b).trans f.symm)
  | ask q le _ ih => exact .ask q le (fun a => ih a (covered_after p q a))

/-- Keeping just a largest-budget row per (target, reply vector) is lossless
    for worst-case feasibility at every price, including after any prefix. -/
theorem prune_exact (p : Covered o t V W) (sub : ∀ h r, W h r → V h r)
    (c : Q → Nat) (n : Nat) : Wins o t c V n ↔ Wins o t c W n :=
  ⟨fun w => restrict_wins w W sub, covered_wins p⟩

theorem compress_exact {H C A Q T : Type}
    (obs : H → Q → A) (co : C → Q → A) (t : H → T) (ct : C → T)
    (V : Space H) (W : Space C) (encode : H → C) (representative : C → H)
    (preserveQ : ∀ h q, obs h q = co (encode h) q)
    (preserveT : ∀ h, t h = ct (encode h))
    (forward : ∀ h r, V h r → W (encode h) r)
    (back : ∀ c r, W c r → V (representative c) r)
    (sectionLaw : ∀ c, encode (representative c) = c)
    (cost : Q → Nat) (budget : Nat) :
    Wins obs t cost V budget ↔ Wins co ct cost W budget := by
  constructor
  · intro w
    apply transfer_policy representative W _ _ back w
    · intro c q
      rw [preserveQ,sectionLaw]
    · intro c
      rw [preserveT,sectionLaw]
  · exact transfer_policy encode V preserveQ preserveT forward

/-- The interval around a pair of logits permits a protected update if
    even the two worst errors cannot consume the margin. -/
theorem protect_margin {win alt win' alt' lo hi : Int}
    (lower : win - lo ≤ win') (upper : alt' ≤ alt + hi)
    (clear : lo + hi < win - alt) : alt' < win' := by omega

structure Charge where
  labels : Nat
  work : Nat
  deriving Repr, DecidableEq

def Charge.plus (x y : Charge) : Charge := ⟨x.labels+y.labels, x.work+y.work⟩
def Charge.total (x : Charge) (price : Nat) := x.labels + price*x.work

structure Record (I : Type) where
  -- Codes and errors use the same units across a series of updates.
  modelBits : Nat
  residualBits : Nat
  transferErrors : Nat
  protectedErrors : I → Nat

def loss {I : Type} (penalty : Nat) (r : Record I) :=
  r.modelBits + r.residualBits + penalty*r.transferErrors

def Improves {I : Type} (price penalty rate : Nat) (r s : Record I) (c : Charge) : Prop :=
  (∀ i, s.protectedErrors i ≤ r.protectedErrors i) ∧
  s.transferErrors ≤ r.transferErrors ∧
  loss penalty s + rate*c.total price ≤ loss penalty r

theorem charge_add (x y : Charge) (price : Nat) :
    (x.plus y).total price = x.total price + y.total price := by
  simp only [Charge.total, Charge.plus, Nat.mul_add]
  omega

theorem improvements_compose {I : Type} {price penalty rate : Nat} {r s t : Record I}
    {c d : Charge} (u : Improves price penalty rate r s c)
    (v : Improves price penalty rate s t d) :
    Improves price penalty rate r t (c.plus d) := by
  refine ⟨fun i => Nat.le_trans (v.1 i) (u.1 i), Nat.le_trans v.2.1 u.2.1, ?_⟩
  rw [charge_add, Nat.mul_add]
  have a := u.2.2
  have b := v.2.2
  omega

/-- A positive price for progress caps cumulative spending by the initial loss. -/
theorem spending_bound {I : Type} {price penalty rate : Nat} {r s : Record I} {c : Charge}
    (improved : Improves price penalty rate r s c) (pos : 0 < rate) :
    c.total price ≤ loss penalty r := by
  have paid := improved.2.2
  have h := Nat.mul_le_mul_right (c.total price) (show 1 ≤ rate from pos)
  rw [Nat.one_mul] at h
  omega

/-- Optimizing a scalar score alone does not enforce retention. -/
theorem cheaper_can_forget :
    ∃ r s : Record Unit, loss 4 s < loss 4 r ∧ ¬ Improves 1 4 1 r s ⟨1,1⟩ := by
  refine ⟨⟨100,10,0,fun _ => 0⟩,⟨50,10,0,fun _ => 1⟩,by decide,?_⟩
  intro u
  exact (by decide : ¬ (1 ≤ 0)) (u.1 ())

end HPG21