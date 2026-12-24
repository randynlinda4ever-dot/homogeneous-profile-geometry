import Mathlib.LinearAlgebra.TensorProduct.Basis
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.LinearAlgebra.TensorProduct.RightExactness
import Mathlib.LinearAlgebra.TensorProduct.Pi

set_option maxHeartbeats 600000

open scoped TensorProduct

namespace HPGMultiTermSyzygy

variable {K M N Q : Type*}
variable [Field K]
variable [AddCommGroup M] [Module K M]
variable [AddCommGroup N] [Module K N]
variable [AddCommGroup Q] [Module K Q]

/-- Tensoring an injective map with an arbitrary vector space over a field
preserves injectivity. The proof uses coordinates in a basis of the tensor
factor, so it does not require finite-dimensionality. -/
theorem rTensor_injective_of_injective
    (f : M →ₗ[K] N) (hf : Function.Injective f) :
    Function.Injective (LinearMap.rTensor Q f) := by
  classical
  let b := Module.Free.chooseBasis K Q
  let eM : M ⊗[K] Q ≃ₗ[K] _ →₀ M :=
    TensorProduct.equivFinsuppOfBasisRight (R := K) (M := M) (N := Q) b
  let eN : N ⊗[K] Q ≃ₗ[K] _ →₀ N :=
    TensorProduct.equivFinsuppOfBasisRight (R := K) (M := N) (N := Q) b
  have hcoord : ∀ x i, eN (LinearMap.rTensor Q f x) i = f (eM x i) := by
    intro x
    induction x using TensorProduct.induction_on with
    | zero =>
        intro i
        simp [eM, eN]
    | tmul m q =>
        intro i
        simp [eM, eN]
    | add x y hx hy =>
        intro i
        simp [eM, eN, hx i, hy i, map_add]
  intro x y hxy
  apply eM.injective
  ext i
  have hi := congrArg (fun z => eN z i) hxy
  change eN (LinearMap.rTensor Q f x) i =
    eN (LinearMap.rTensor Q f y) i at hi
  rw [hcoord x i, hcoord y i] at hi
  exact hf hi

/-- Exactness of tensoring a kernel inclusion with any vector space. The
codomain of the original map is first restricted to its range; this avoids
any surjectivity assumption on the original map. -/
theorem rTensor_ker_rangeRestrict
    (f : M →ₗ[K] N) :
    LinearMap.ker (LinearMap.rTensor Q f.rangeRestrict) =
      LinearMap.range (LinearMap.rTensor Q ((LinearMap.ker f).subtype)) := by
  have hsurj : Function.Surjective f.rangeRestrict := by
    rw [← LinearMap.range_eq_top]
    exact LinearMap.range_rangeRestrict f
  have hexact : Function.Exact ((LinearMap.ker f).subtype) f.rangeRestrict := by
    rw [LinearMap.exact_iff, LinearMap.ker_rangeRestrict]
    exact LinearMap.exact_iff.mp (LinearMap.exact_subtype_ker_map f)
  exact LinearMap.exact_iff.mp (rTensor_exact Q hexact hsurj)

/-- Tensor products over a field preserve every kernel, not only kernels
of surjective maps. This is the arbitrary-linear-map version of the exact
relation-space reduction used in Addendum D. -/
theorem rTensor_ker
    (f : M →ₗ[K] N) :
    LinearMap.ker (LinearMap.rTensor Q f) =
      LinearMap.range (LinearMap.rTensor Q ((LinearMap.ker f).subtype)) := by
  let g : M →ₗ[K] LinearMap.range f := f.rangeRestrict
  let h : LinearMap.range f →ₗ[K] N := (LinearMap.range f).subtype
  have hfg : f = h.comp g := rfl
  have hinj : Function.Injective (LinearMap.rTensor Q h) :=
    rTensor_injective_of_injective h (Submodule.subtype_injective _)
  have hcomp : LinearMap.rTensor Q f =
      (LinearMap.rTensor Q h).comp (LinearMap.rTensor Q g) := by
    change LinearMap.rTensor Q (h.comp g) =
      (LinearMap.rTensor Q h).comp (LinearMap.rTensor Q g)
    exact LinearMap.rTensor_comp Q h g
  have hker : LinearMap.ker (LinearMap.rTensor Q f) =
      LinearMap.ker (LinearMap.rTensor Q g) := by
    rw [hcomp]
    ext x
    simp only [LinearMap.mem_ker, LinearMap.comp_apply]
    constructor
    · intro hx
      apply hinj
      simpa using hx
    · intro hx
      simp [hx]
  rw [hker, rTensor_ker_rangeRestrict]


/-- The left-tensor analogue of rTensor_injective_of_injective. -/
theorem lTensor_injective_of_injective
    (f : M →ₗ[K] N) (hf : Function.Injective f) :
    Function.Injective (LinearMap.lTensor Q f) := by
  let c₁ := TensorProduct.comm K Q M
  let c₂ := TensorProduct.comm K N Q
  have hcomp :
      LinearMap.lTensor Q f =
        c₂.toLinearMap.comp
          ((LinearMap.rTensor Q f).comp c₁.toLinearMap) := by
    ext q m
    simp [c₁, c₂, LinearMap.lTensor]
  intro x y hxy
  have hxy' := hxy
  rw [hcomp] at hxy'
  apply c₂.injective at hxy'
  exact c₁.injective (rTensor_injective_of_injective f hf hxy')

#print axioms lTensor_injective_of_injective

#print axioms lTensor_injective_of_injective
#print axioms rTensor_injective_of_injective
#print axioms rTensor_ker_rangeRestrict
#print axioms rTensor_ker



section GeneralConstraints

variable {ι : Type*}
variable (W X : ι → Type*)
variable [(i : ι) → AddCommGroup (W i)]
variable [(i : ι) → Module K (W i)]
variable [(i : ι) → AddCommGroup (X i)]
variable [(i : ι) → Module K (X i)]

/-- Coordinatewise tensor constraints applied to one shared tensor. -/
def constraintsMap
    (f : (i : ι) → M →ₗ[K] W i)
    (g : (i : ι) → Q →ₗ[K] X i) :
    M ⊗[K] Q →ₗ[K] ((i : ι) → W i ⊗[K] X i) :=
  LinearMap.pi fun i => TensorProduct.map (f i) (g i)

/-- The kernel of a family of coordinatewise tensor maps is the intersection
of their individual kernels. This statement does not require a finite index. -/
theorem ker_constraintsMap
    (f : (i : ι) → M →ₗ[K] W i)
    (g : (i : ι) → Q →ₗ[K] X i) :
    LinearMap.ker (constraintsMap W X f g) =
      ⨅ i, LinearMap.ker (TensorProduct.map (f i) (g i)) := by
  ext x
  simp only [LinearMap.mem_ker, Submodule.mem_iInf]
  change (fun i => (TensorProduct.map (f i) (g i)) x) = 0 ↔
    ∀ i, (TensorProduct.map (f i) (g i)) x = 0
  constructor
  · intro hx i
    have hxi := congrFun hx i
    simpa using hxi
  · intro hx
    funext i
    exact hx i

/-- Under coordinatewise surjectivity on both factors, the common kernel is
the intersection of the two factor-kernel tensor images. -/
theorem ker_constraintsMap_eq_iInf
    (f : (i : ι) → M →ₗ[K] W i)
    (g : (i : ι) → Q →ₗ[K] X i)
    (hf : ∀ i, Function.Surjective (f i))
    (hg : ∀ i, Function.Surjective (g i)) :
    LinearMap.ker (constraintsMap W X f g) =
      ⨅ i,
        (LinearMap.range (LinearMap.lTensor M
          ((LinearMap.ker (g i)).subtype)) ⊔
         LinearMap.range (LinearMap.rTensor Q
          ((LinearMap.ker (f i)).subtype))) := by
  rw [ker_constraintsMap]
  apply iInf_congr
  intro i
  have hfe : Function.Exact ((LinearMap.ker (f i)).subtype) (f i) := by
    exact LinearMap.exact_subtype_ker_map (f i)
  have hge : Function.Exact ((LinearMap.ker (g i)).subtype) (g i) := by
    exact LinearMap.exact_subtype_ker_map (g i)
  exact TensorProduct.map_ker hfe (hf i) hge (hg i)

end GeneralConstraints

section TermCoordinate

variable {K ι A B : Type*}
variable [Field K]
variable [AddCommGroup A] [Module K A]
variable [AddCommGroup B] [Module K B]

/-- Coordinatewise inclusion of term tensors into the larger spaces U_i ⊗ B. -/
def tensorTermCoordinates
    (U : ι → Submodule K A) (V' : ι → Submodule K B) :
    (∀ i, U i ⊗[K] V' i) →ₗ[K] (∀ i, U i ⊗[K] B) where
  toFun x := fun i => LinearMap.lTensor (U i) (V' i).subtype (x i)
  map_add' x y := by
    funext i
    simp
  map_smul' c x := by
    funext i
    simp

/-- Tensoring an inclusion with a vector space over a field is injective,
hence every coordinatewise term inclusion is injective. -/
lemma tensorTermCoordinates_injective
    (U : ι → Submodule K A) (V' : ι → Submodule K B) :
    Function.Injective (tensorTermCoordinates U V' : _ →ₗ[K] _) := by
  intro x y h
  funext i
  exact lTensor_injective_of_injective (V' i).subtype
    (Submodule.subtype_injective (V' i)) (congrFun h i)

/-- The image of the product of the term inclusions consists exactly of
families whose i-th coordinate lies in the corresponding tensor image. -/
lemma mem_range_tensorTermCoordinates_iff
    (U : ι → Submodule K A) (V' : ι → Submodule K B)
    (x : ∀ i, U i ⊗[K] B) :
    x ∈ LinearMap.range (tensorTermCoordinates U V') ↔
      ∀ i, x i ∈ LinearMap.range (LinearMap.lTensor (U i) (V' i).subtype) := by
  constructor
  · rintro ⟨y, rfl⟩ i
    exact ⟨y i, rfl⟩
  · intro hx
    classical
    have hx' : ∀ i, ∃ y : U i ⊗[K] V' i,
        LinearMap.lTensor (U i) (V' i).subtype y = x i := by
      intro i
      exact LinearMap.mem_range.mp (hx i)
    choose y hy using hx'
    refine ⟨y, ?_⟩
    ext i
    exact hy i

end TermCoordinate

section FiniteFamily

variable {ι A B : Type*}
variable [Fintype ι]
variable [AddCommGroup A] [Module K A]
variable [AddCommGroup B] [Module K B]

/-- The sum-of-subspaces map from the finite product of left factors to the
ambient left space. -/
def sumSubspacesMap (U : ι → Submodule K A) :
    (∀ i, U i) →ₗ[K] A := by
  classical
  refine
    { toFun := fun x => ∑ i, (x i : A)
      map_add' := ?_
      map_smul' := ?_ }
  · intro x y
    simp [Finset.sum_add_distrib]
  · intro c x
    simp [Finset.smul_sum]

/-- Complete left relation space: all coordinate tuples whose sum is zero. -/
def relationSpace (U : ι → Submodule K A) : Submodule K (∀ i, U i) :=
  LinearMap.ker (sumSubspacesMap U)

/-- The i-th coordinate of a left relation. -/
def relationCoordinate (U : ι → Submodule K A) (i : ι) :
    relationSpace U →ₗ[K] U i :=
  (LinearMap.proj i).comp (relationSpace U).subtype


/-- Finite products commute with tensoring on the right. This is assembled
from Mathlib's right-product equivalence and tensor commutativity because
Mathlib 4.22 exposes the former as piRight. -/
noncomputable def tensorPiLeftEquiv
    (U : ι → Submodule K A) :
    ((∀ i, U i) ⊗[K] B) ≃ₗ[K] (∀ i, U i ⊗[K] B) := by
  classical
  exact
    (TensorProduct.comm K (∀ i, U i) B).trans
      ((TensorProduct.piRight K K B (ι := ι) (fun i => (U i : Type _))).trans
        (LinearEquiv.piCongrRight fun i => TensorProduct.comm K B (U i)))

/-- Embed the finite family of term tensors into the tensor of the product of
left spaces with the shared right space. -/
noncomputable def tensorTermEmbedding
    (U : ι → Submodule K A) (V' : ι → Submodule K B) :
    (∀ i, U i ⊗[K] V' i) →ₗ[K] ((∀ i, U i) ⊗[K] B) :=
  (tensorPiLeftEquiv U).symm.toLinearMap.comp
    (tensorTermCoordinates U V')

/-- The embedding of all term tensors into the ambient product tensor space
is injective. -/
lemma tensorTermEmbedding_injective
    (U : ι → Submodule K A) (V' : ι → Submodule K B) :
    Function.Injective (tensorTermEmbedding U V') :=
  ((tensorPiLeftEquiv U).symm.injective).comp
    (tensorTermCoordinates_injective U V')

/-- Canonical finite tensor-sum map: first place every term in its own
coordinate, then sum the left coordinates into A. -/
noncomputable def tensorSumMap
    (U : ι → Submodule K A) (V' : ι → Submodule K B) :
    (∀ i, U i ⊗[K] V' i) →ₗ[K] (A ⊗[K] B) :=
  (LinearMap.rTensor B (sumSubspacesMap U)).comp
    (tensorTermEmbedding U V')

/-- The kernel of the tensor-sum map is the preimage of the kernel of the
tensorized left sum map. -/
theorem ker_tensorSumMap
    (U : ι → Submodule K A) (V' : ι → Submodule K B) :
    LinearMap.ker (tensorSumMap U V') =
      Submodule.comap (tensorTermEmbedding U V')
        (LinearMap.ker (LinearMap.rTensor B (sumSubspacesMap U))) := by
  ext x
  rfl

/-- Tensoring the sum map identifies its kernel with the tensor product of the
complete relation space and the right-hand vector space. No finite-dimensional
hypothesis is used. -/
theorem ker_tensorized_sumSubspacesMap
    (U : ι → Submodule K A) :
    LinearMap.ker (LinearMap.rTensor B (sumSubspacesMap U)) =
      LinearMap.range
        (LinearMap.rTensor B ((relationSpace U).subtype)) := by
  exact rTensor_ker (sumSubspacesMap U)


/-- The original finite tensor-sum kernel is exactly the preimage, under
the injective term embedding, of the tensorized complete left-relation space. -/
theorem ker_tensorSumMap_eq_preimage_relationTensor
    (U : ι → Submodule K A) (V' : ι → Submodule K B) :
    LinearMap.ker (tensorSumMap U V') =
      Submodule.comap (tensorTermEmbedding U V')
        (LinearMap.range
          (LinearMap.rTensor B ((relationSpace U).subtype))) := by
  rw [ker_tensorSumMap, ker_tensorized_sumSubspacesMap]

/-- The complete relation tensor embeds into the kernel of the tensorized
sum map, by restricting its codomain to that kernel. -/
noncomputable def relationTensorToKernel
    (U : ι → Submodule K A) :
    relationSpace U ⊗[K] B →ₗ[K] LinearMap.ker (LinearMap.rTensor B (sumSubspacesMap U)) := by
  let f := LinearMap.rTensor B ((relationSpace U).subtype)
  let g := LinearMap.rTensor B (sumSubspacesMap U)
  have hzero : (sumSubspacesMap U).comp (relationSpace U).subtype = 0 := by
    ext r
    exact (LinearMap.mem_ker.mp r.property)
  have hcomp : g.comp f = 0 := by
    rw [← LinearMap.rTensor_comp]
    simp [hzero]
  refine LinearMap.codRestrict _ f ?_
  intro x
  apply LinearMap.mem_ker.mpr
  have hx := congrArg (fun h : (relationSpace U ⊗[K] B) →ₗ[K] A ⊗[K] B => h x) hcomp
  simpa [LinearMap.comp_apply] using hx

/-- The tensor of the complete left relation space is linearly equivalent to
the kernel of the tensorized sum map. -/
noncomputable def relationTensorEquiv
    (U : ι → Submodule K A) :
    relationSpace U ⊗[K] B ≃ₗ[K]
      LinearMap.ker (LinearMap.rTensor B (sumSubspacesMap U)) := by
  apply LinearEquiv.ofBijective (relationTensorToKernel U)
  constructor
  · intro x y h
    have hxy := congrArg Subtype.val h
    exact rTensor_injective_of_injective (relationSpace U).subtype
      (Submodule.subtype_injective _) hxy
  · intro y
    have hy : y.val ∈
        LinearMap.range (LinearMap.rTensor B ((relationSpace U).subtype)) := by
      simpa [ker_tensorized_sumSubspacesMap U] using y.property
    rcases LinearMap.mem_range.mp hy with ⟨x, hx⟩
    refine ⟨x, ?_⟩
    apply Subtype.ext
    simpa [relationTensorToKernel] using hx

#print axioms relationTensorToKernel
#print axioms relationTensorEquiv

/-- The quotient-coordinate map which detects whether the i-th relation
coordinate lies in the prescribed right subspace V i. -/
def relationCoordinateConstraint
    (U : ι → Submodule K A) (V : ι → Submodule K B) (i : ι) :
    relationSpace U ⊗[K] B →ₗ[K]
      (LinearMap.range (relationCoordinate U i) ⊗[K] (B ⧸ V i)) :=
  TensorProduct.map
    (relationCoordinate U i).rangeRestrict
    (V i).mkQ

/-- All coordinate quotient constraints simultaneously. -/
def relationConstraintsMap
    (U : ι → Submodule K A) (V : ι → Submodule K B) :
    relationSpace U ⊗[K] B →ₗ[K]
      ((i : ι) → (LinearMap.range (relationCoordinate U i) ⊗[K] (B ⧸ V i))) :=
  LinearMap.pi fun i => relationCoordinateConstraint U V i


/-- The relation tensor written in the finite product of coordinate tensor
spaces. Its i-th coordinate is the tensor of the i-th relation projection. -/
def relationTensorCoordinates
    (U : ι → Submodule K A) :
    relationSpace U ⊗[K] B →ₗ[K] (∀ i, U i ⊗[K] B) :=
  LinearMap.pi fun i => LinearMap.rTensor B (relationCoordinate U i)

/-- The same quotient constraints as relationConstraintsMap, but with the
first factor left in U_i rather than codomain-restricted to range(p_i). -/
def relationConstraintsMapFull
    (U : ι → Submodule K A) (V : ι → Submodule K B) :
    relationSpace U ⊗[K] B →ₗ[K] ((i : ι) → U i ⊗[K] (B ⧸ V i)) :=
  LinearMap.pi fun i =>
    TensorProduct.map (relationCoordinate U i) (V i).mkQ

/-- A coordinate tensor satisfies the quotient constraint exactly when it
comes from U_i tensor V_i. This is Mathlib's lTensor_mkQ kernel identity. -/
theorem ker_relationConstraintsMapFull_eq_comap_termRange
    (U : ι → Submodule K A) (V : ι → Submodule K B) :
    LinearMap.ker (relationConstraintsMapFull U V) =
      Submodule.comap (relationTensorCoordinates U)
        (LinearMap.range (tensorTermCoordinates U V)) := by
  change LinearMap.ker
    (LinearMap.pi (fun i =>
      TensorProduct.map (relationCoordinate U i) (V i).mkQ)) = _
  rw [LinearMap.ker_pi]
  ext x
  simp only [Submodule.mem_iInf, LinearMap.mem_ker, Submodule.mem_comap]
  rw [mem_range_tensorTermCoordinates_iff]
  constructor
  · intro hx i
    have hcomp :
        TensorProduct.map (relationCoordinate U i) (V i).mkQ =
          (LinearMap.lTensor (U i) (V i).mkQ).comp
            (LinearMap.rTensor B (relationCoordinate U i)) :=
      (LinearMap.lTensor_comp_rTensor (relationSpace U) (relationCoordinate U i) (V i).mkQ).symm
    have hzero := hx i
    rw [hcomp, LinearMap.comp_apply] at hzero
    rw [← lTensor_mkQ (U i) (V i)]
    exact LinearMap.mem_ker.mpr hzero
  · intro hx i
    have hmem := hx i
    rw [← lTensor_mkQ (U i) (V i)] at hmem
    have hzero := LinearMap.mem_ker.mp hmem
    have hcomp :
        TensorProduct.map (relationCoordinate U i) (V i).mkQ =
          (LinearMap.lTensor (U i) (V i).mkQ).comp
            (LinearMap.rTensor B (relationCoordinate U i)) :=
      (LinearMap.lTensor_comp_rTensor (relationSpace U) (relationCoordinate U i) (V i).mkQ).symm
    rw [hcomp, LinearMap.comp_apply]
    exact hzero

/-- The kernel of the full family of coordinate quotient constraints is the
intersection of the tensorized relation-kernel and right-subspace images.
This is the arbitrary finite-family intersection formula in HPG coordinates. -/
theorem ker_relationConstraintsMap
    (U : ι → Submodule K A) (V : ι → Submodule K B) :
    LinearMap.ker (relationConstraintsMap U V) =
      ⨅ i,
        (LinearMap.range
          (LinearMap.lTensor (relationSpace U)
            ((LinearMap.ker (V i).mkQ).subtype)) ⊔
         LinearMap.range
          (LinearMap.rTensor B
            ((LinearMap.ker (relationCoordinate U i).rangeRestrict).subtype))) := by
  let f : (i : ι) → relationSpace U →ₗ[K]
      LinearMap.range (relationCoordinate U i) :=
    fun i => (relationCoordinate U i).rangeRestrict
  let g : (i : ι) → B →ₗ[K] B ⧸ V i := fun i => (V i).mkQ
  have hf : ∀ i, Function.Surjective (f i) := by
    intro i
    dsimp [f]
    rw [← LinearMap.range_eq_top]
    exact LinearMap.range_rangeRestrict _
  have hg : ∀ i, Function.Surjective (g i) := by
    intro i
    exact Submodule.mkQ_surjective (V i)
  change LinearMap.ker (constraintsMap
      (fun i => LinearMap.range (relationCoordinate U i))
      (fun i => B ⧸ V i) f g) = _
  simpa [f, g, LinearMap.ker_rangeRestrict, Submodule.ker_mkQ] using
    (ker_constraintsMap_eq_iInf
      (W := fun i => LinearMap.range (relationCoordinate U i))
      (X := fun i => B ⧸ V i) f g hf hg)

#print axioms sumSubspacesMap
#print axioms ker_tensorized_sumSubspacesMap
#print axioms ker_tensorSumMap_eq_preimage_relationTensor
#print axioms relationConstraintsMap
#print axioms relationConstraintsMapFull
#print axioms relationTensorCoordinates
#print axioms ker_relationConstraintsMapFull_eq_comap_termRange
#print axioms ker_relationConstraintsMap
#print axioms tensorPiLeftEquiv
#print axioms tensorTermCoordinates
#print axioms tensorTermCoordinates_injective
#print axioms tensorTermEmbedding
#print axioms tensorTermEmbedding_injective
#print axioms tensorSumMap
#print axioms ker_tensorSumMap

end FiniteFamily

end HPGMultiTermSyzygy