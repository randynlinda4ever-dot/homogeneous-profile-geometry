import HPG21.Structure
import HPG21.Calibration

/- §172. The original HPG ratio cannot determine when enough evidence
   has been collected. Calibrate its margin with the remaining allowance. -/
set_option autoImplicit false
namespace HPG21.Evidence
open HPG21.Calibration

/-- Cross-multiplied 2z > 1 + (a+b)r/(a²+b²). No floating point.
    The empty case never clears the threshold. -/
def clears (a b r : Nat) : Prop :=
  magnitude a b + (a+b)*r < 2*(a*a)

theorem margin_exact (a b r : Nat) : clears a b r ↔ b+r < a := by
  unfold clears magnitude
  have diff : a*a + (a+b)*b = b*b + (a+b)*a := by
    simp only [Nat.add_mul]
    rw [Nat.mul_comm a b]
    omega
  by_cases pos : 0 < a+b
  · have pair : (a+b)*(b+r) < (a+b)*a ↔ b+r < a :=
      Nat.mul_lt_mul_left pos
    rw [← pair,Nat.mul_add]
    omega
  · have az : a = 0 := by omega
    have bz : b = 0 := by omega
    simp [az,bz]

/-- Under a feasible bounded-substitution model the calibrated HPG gate
    clears precisely when no further calibration query is necessary. -/
theorem stop_iff (d : Nat) (hits : Nat → Nat) (rows budget a b : Nat)
    (diff : a ≠ b) (top : ∀ c, hits c ≤ hits a)
    (runner : ∀ c, c ≠ a → hits c ≤ hits b)
    (feasible : rows ≤ budget + hits a) :
    Wins (read d) id (unitCost Nat) (survivors hits rows budget) 0 ↔
      clears (hits a) (hits b) (budget + hits a - rows) := by
  rw [two_best d hits rows budget a b 0 diff top runner,margin_exact]
  omega

/-- With e=2, the counts 2:1 and 4:2 both give z=4/5. Only the second
    excludes the runner-up. The leading allowances are respectively 1 and 0. -/
theorem same_coordinate_different_decision :
    sameZ 2 1 4 2 ∧ ¬ clears 2 1 (2+2-3) ∧ clears 4 2 (2+4-6) := by
  rw [projective_exact,margin_exact,margin_exact]
  decide

/-- No predicate invariant under sameZ can implement even this binary rule
    for all feasible nonempty vote histories at a fixed e=2. -/
theorem no_ratio_only :
    ¬ ∃ decideZ : Nat → Nat → Prop,
        (∀ a b c d, 0 < b → 0 < d → sameZ a b c d → decideZ a b = decideZ c d) ∧
        (∀ a b, 0 < b → b ≤ a → b ≤ 2 → (decideZ a b ↔ clears a b (2+a-(a+b)))) := by
  rintro ⟨f,invariant,correct⟩
  obtain ⟨same,no,yes⟩ := same_coordinate_different_decision
  apply no
  apply (correct 2 1 (by decide) (by decide) (by decide)).mp
  rw [invariant 2 1 4 2 (by decide) (by decide) same]
  exact (correct 4 2 (by decide) (by decide) (by decide)).mpr yes

end HPG21.Evidence