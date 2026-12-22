import HPG21.Power

/- §171. Calibrate a new scale after the exponent has been identified.
   Coefficients and inputs are coded one below their positive values.
   A live state includes the remaining substitution allowance of each candidate. -/
set_option autoImplicit false
namespace HPG21.Calibration

def read (d c x : Nat) := (c+1) * (x+1)^d

theorem distinguish (d x : Nat) {c b : Nat} (ne : c ≠ b) :
    read d c x ≠ read d b x := by
  intro eq
  exact ne (Nat.succ.inj (Nat.mul_right_cancel (Nat.pow_pos (Nat.succ_pos x)) eq))

theorem full_gap (d : Nat) (qs : List Nat) {c b : Nat} (ne : c ≠ b) :
    gap (qs.map (read d c)) (qs.map (read d b)) = qs.length := by
  induction qs with
  | nil => rfl
  | cons x xs ih => simp [gap,mismatch,distinguish d x ne,ih,Nat.add_comm]

/-- For known d, worst-case cost is zero with at most one candidate.
    Otherwise it is one plus the largest sum of allowances on distinct candidates
    whenever the allowances are bounded. No adaptive policy can improve this. -/
theorem calibration_exact (d : Nat) (V : Space Nat) (n : Nat) :
    Wins (read d) id (unitCost Nat) V n ↔
    ∀ c b i j, V c i → V b j → c ≠ b → i+j < n := by
  constructor
  · intro w c b i j p q ne
    exact adversary_pair (fun _ => Nat.zero_lt_succ 0) w c b i j p q ne
  · intro pairs
    have w := schedule_wins (read d) id V (List.replicate n 0) (by
      intro c b i j p q ne
      have diff : c ≠ b := ne
      rw [full_gap _ _ diff,List.length_replicate]
      exact pairs _ _ _ _ p q diff)
    simpa using w

theorem new_subject (d e n : Nat) :
    Wins (read d) id (unitCost Nat) (initial Nat e) n ↔ 2*e+1 ≤ n := by
  rw [calibration_exact]
  constructor
  · intro h
    have := h 0 1 e e rfl rfl (by decide)
    omega
  · intro fit c b i j p q _
    change i = e at p
    change j = e at q
    omega

/-- One surviving coefficient gets a vote exactly when the observation is its
    predicted value. The remaining allowance records votes minus the threshold. -/
def survivors (hits : Nat → Nat) (rows remaining : Nat) : Space Nat :=
  fun c r => rows + r = remaining + hits c

/-- The two largest vote counts for different coefficients determine exactly
    what must still be spent. Zeros represent unseen coefficients. -/
theorem two_best (d : Nat) (hits : Nat → Nat) (rows remaining a b n : Nat)
    (diff : a ≠ b) (top : ∀ c, hits c ≤ hits a)
    (runner : ∀ c, c ≠ a → hits c ≤ hits b) :
    Wins (read d) id (unitCost Nat) (survivors hits rows remaining) n ↔
      (remaining + hits b < rows ∨
        (remaining + hits a - rows) + (remaining + hits b - rows) < n) := by
  rw [calibration_exact]
  constructor
  · intro pairs
    by_cases low : remaining + hits b < rows
    · exact Or.inl low
    · have := top b
      exact Or.inr (pairs a b _ _ (by unfold survivors; omega) (by unfold survivors; omega) diff)
  · intro bound c f i j p q ne
    unfold survivors at p q
    have h := top c
    have k := top f
    by_cases ca : c = a
    · have := runner f (by intro fa; exact ne (ca.trans fa.symm))
      omega
    · have := runner c ca
      omega

end HPG21.Calibration