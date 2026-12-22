import HPG21.Finite
import HPG21.Identification

/- §165. A small adaptive separation and an alias. Query "side" first and then
   specialize. No fixed pair of queries separates all four targets. -/
set_option autoImplicit false
namespace HPG21.Example
inductive Query where | side | left | right
  deriving DecidableEq
inductive Key where | a | aliasA | b | c | d
  deriving DecidableEq

def ask : Key → Query → Bool
  | .a, _ | .aliasA, _ => false
  | .b, .left => true
  | .c, .side | .d, .side | .d, .right => true
  | _, _ => false

def label : Key → Nat
  | .a | .aliasA => 0
  | .b => 1
  | .c => 2
  | .d => 3

def start : Rows Key := [(.a,0),(.aliasA,0),(.b,0),(.c,0),(.d,0)]
def menu : List Query := [.side,.left,.right]
def price (_ : Query) := 1
def check (n : Nat) := checkTree ask label price menu [false,true] n n start

theorem means (n : Nat) : check n = true ↔ Wins ask label price (denotes start) n :=
  checker_exact ask label price menu [false,true]
    (by intro q; cases q <;> decide) (by intro a; cases a <;> decide)
    (fun _ => Nat.zero_lt_succ 0) n n start (Nat.le_refl n)

theorem optimum : ∀ m, Wins ask label price (denotes start) m ↔ 2 ≤ m := by
  have w := (means 2).mp (by decide)
  have b : ¬ Wins ask label price (denotes start) 1 := by
    rw [← means]
    decide
  exact least_cost w (barrier_complete (fun _ => Nat.zero_lt_succ 0) b)

theorem fixed_pair_fails (q r : Query) :
    ∃ h k, label h ≠ label k ∧ ask h q = ask k q ∧ ask h r = ask k r := by
  cases q <;> cases r
  · exact ⟨.a,.b,by decide⟩
  · exact ⟨.c,.d,by decide⟩
  · exact ⟨.a,.b,by decide⟩
  · exact ⟨.c,.d,by decide⟩
  · exact ⟨.a,.c,by decide⟩
  · exact ⟨.a,.c,by decide⟩
  · exact ⟨.a,.b,by decide⟩
  · exact ⟨.a,.c,by decide⟩
  · exact ⟨.a,.c,by decide⟩

theorem fixed_three (h k : Key) (diff : label h ≠ label k) :
    menu.map (ask h) ≠ menu.map (ask k) := by
  cases h <;> cases k <;> first | decide | exact False.elim (diff rfl)

end HPG21.Example