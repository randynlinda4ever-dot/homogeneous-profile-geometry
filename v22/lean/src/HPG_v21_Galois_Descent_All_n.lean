import Init

/-!
# HPG v21 Research Addendum A
## Galois invariance of unique cap-labelled decompositions for every n

This file formalizes the abstract finite-list argument. It does not formalize
algebraic number fields, tree tensor contractions, or the field-trace
construction. Those are mathematical hypotheses of the application.

A term is represented by its discrete cap label and its summand tensor.
An automorphism acts on the tensor coordinate and leaves the cap label fixed.
-/

universe u v w z

namespace HPGGaloisDescent

/-- A summand tensor together with its discrete cap label. -/
structure CappedTerm (Cap : Type u) (Tensor : Type v) where
  capLabel : Cap
  tensor : Tensor

/-- Coefficient action on a cap-labelled term. The cap label is unchanged. -/
def mapCappedTerm {Aut : Type w} {Cap : Type u} {Tensor : Type v}
    (tensorAction : Aut -> Tensor -> Tensor)
    (sigma : Aut) (term : CappedTerm Cap Tensor) :
    CappedTerm Cap Tensor :=
  { capLabel := term.capLabel
    tensor := tensorAction sigma term.tensor }

/-- Mapping a finite list term-by-term preserves its length. -/
theorem map_preserves_length
    {Aut : Type w} {Cap : Type u} {Tensor : Type v}
    (tensorAction : Aut -> Tensor -> Tensor)
    (sigma : Aut) (terms : List (CappedTerm Cap Tensor)) :
    (terms.map (mapCappedTerm tensorAction sigma)).length = terms.length := by
  induction terms with
  | nil => rfl
  | cons head tail ih =>
      change Nat.succ ((tail.map (mapCappedTerm tensorAction sigma)).length) =
        Nat.succ tail.length
      exact congrArg Nat.succ ih

/-- The action preserves every individual term's discrete cap label. -/
theorem map_preserves_cap
    {Aut : Type w} {Cap : Type u} {Tensor : Type v}
    (tensorAction : Aut -> Tensor -> Tensor)
    (sigma : Aut) (term : CappedTerm Cap Tensor) :
    (mapCappedTerm tensorAction sigma term).capLabel = term.capLabel := rfl

/-- The uniqueness/descent lemma.

If:
* sigma fixes the target;
* applying sigma to every summand of an admissible decomposition gives
  another admissible decomposition of the transformed target; and
* the target has a unique admissible decomposition up to permutation,

then the transformed finite list is a permutation of the original list.
The statement is independent of the list length. -/
theorem unique_decomposition_is_invariant
    {Aut : Type w} {Target : Type z}
    {Cap : Type u} {Tensor : Type v}
    (decomp : Target -> List (CappedTerm Cap Tensor) -> Prop)
    (targetAction : Aut -> Target -> Target)
    (tensorAction : Aut -> Tensor -> Tensor)
    (sigma : Aut)
    (target : Target)
    (terms : List (CappedTerm Cap Tensor))
    (fixedTarget : targetAction sigma target = target)
    (valid : decomp target terms)
    (equivariant : forall {y : Target}
      {xs : List (CappedTerm Cap Tensor)},
        decomp y xs ->
        decomp (targetAction sigma y)
          (xs.map (mapCappedTerm tensorAction sigma)))
    (unique : forall {xs ys : List (CappedTerm Cap Tensor)},
        decomp target xs ->
        decomp target ys ->
        List.Perm xs ys) :
    List.Perm
      (terms.map (mapCappedTerm tensorAction sigma))
      terms := by
  have mappedValid :
      decomp (targetAction sigma target)
        (terms.map (mapCappedTerm tensorAction sigma)) :=
    equivariant valid
  rw [fixedTarget] at mappedValid
  exact unique mappedValid valid

/-- If the original decomposition has exactly n terms, its transformed
decomposition still has exactly n terms. This includes n = 0. -/
theorem automorphic_image_has_same_term_count
    {Aut : Type w} {Cap : Type u} {Tensor : Type v}
    (tensorAction : Aut -> Tensor -> Tensor)
    (sigma : Aut)
    (n : Nat)
    (terms : List (CappedTerm Cap Tensor))
    (termCount : terms.length = n) :
    (terms.map (mapCappedTerm tensorAction sigma)).length = n := by
  exact (map_preserves_length tensorAction sigma terms).trans termCount

/-- The empty list remains empty under coefficientwise action. -/
theorem empty_decomposition_maps_to_empty
    {Aut : Type w} {Cap : Type u} {Tensor : Type v}
    (tensorAction : Aut -> Tensor -> Tensor)
    (sigma : Aut) :
    ( ([] : List (CappedTerm Cap Tensor)).map
      (mapCappedTerm tensorAction sigma)) = [] := rfl

#print axioms map_preserves_length
#print axioms map_preserves_cap
#print axioms unique_decomposition_is_invariant
#print axioms automorphic_image_has_same_term_count
#print axioms empty_decomposition_maps_to_empty

end HPGGaloisDescent