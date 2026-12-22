import HPG21.Discovery
set_option autoImplicit false
namespace HPG21.Catalog
open HPG21.Discovery

theorem claim_267b4a55f28cadc61ae1 : Law (.mul .x .x) (.add (.mul .x .x) (.mul .y .y)) 1 1 0 0 :=
  witness_sound _ _ _ _ _ _ (by decide)

theorem claim_38c359fe2bbeb779d639 : Law (.mul .x .x) (.add (.mul .x .x) (.mul (.mul .y .y) .y)) 3 2 0 0 :=
  witness_sound _ _ _ _ _ _ (by decide)

theorem claim_fccce1bbf63e369bdd8d : Law (.mul .x (.mul .y .y)) (.const 1) 0 1 2 0 :=
  witness_sound _ _ _ _ _ _ (by decide)

theorem claim_6ebe12ec09cba8315b5e : Law (.mul .x (.mul .y .y)) (.const 1) 1 0 1 0 :=
  witness_sound _ _ _ _ _ _ (by decide)

theorem claim_f27d690fcf3680d291e7 : Law (.mul .x (.mul .y .y)) (.const 1) 1 1 3 0 :=
  witness_sound _ _ _ _ _ _ (by decide)

theorem claim_f6da8239f96d2f1c96a6 : Law (.mul .x (.mul .y .y)) (.const 1) 1 2 5 0 :=
  witness_sound _ _ _ _ _ _ (by decide)

theorem claim_a14f116c197554d00cdf : Law (.mul .x (.mul .y .y)) (.const 1) 1 3 7 0 :=
  witness_sound _ _ _ _ _ _ (by decide)

theorem claim_2a5710063141a4fbe6f9 : Law (.mul .x (.mul .y .y)) (.const 1) 2 1 4 0 :=
  witness_sound _ _ _ _ _ _ (by decide)

theorem claim_c6ae1952c706937f3049 : Law (.mul .x (.mul .y .y)) (.const 1) 2 3 8 0 :=
  witness_sound _ _ _ _ _ _ (by decide)

theorem claim_ed4286527a12e039377f : Law (.mul .x (.mul .y .y)) (.const 1) 3 1 5 0 :=
  witness_sound _ _ _ _ _ _ (by decide)

theorem claim_f8ea89b1fd8f812ca8bc : Law (.mul .x (.mul .y .y)) (.const 1) 3 2 7 0 :=
  witness_sound _ _ _ _ _ _ (by decide)

theorem claim_00e0a45f59aadba31907 : Law (.mul .x .y) (.add .x .y) 1 1 1 0 :=
  witness_sound _ _ _ _ _ _ (by decide)

theorem claim_502d4957b2347fcc8d58 : Law (.const 0) (.mul .x .x) 0 1 0 0 :=
  witness_sound _ _ _ _ _ _ (by decide)

theorem claim_9ae9eaf307c2f402c1cc : Law (.const 0) (.mul .x .x) 1 0 0 2 :=
  witness_sound _ _ _ _ _ _ (by decide)

theorem claim_60fdc86c8caefa110fcb : Law (.const 0) (.mul .x .x) 1 1 0 2 :=
  witness_sound _ _ _ _ _ _ (by decide)

theorem claim_4024fb039b1ba479ad17 : Law (.const 0) (.mul .x .x) 1 2 0 2 :=
  witness_sound _ _ _ _ _ _ (by decide)

theorem claim_c16dafedfabb4a198ad6 : Law (.const 0) (.mul .x .x) 1 3 0 2 :=
  witness_sound _ _ _ _ _ _ (by decide)

theorem claim_e20646f92b070c6cb506 : Law (.const 0) (.mul .x .x) 2 1 0 4 :=
  witness_sound _ _ _ _ _ _ (by decide)

theorem claim_151e3b0fef2fbfaf7387 : Law (.const 0) (.mul .x .x) 2 3 0 4 :=
  witness_sound _ _ _ _ _ _ (by decide)

theorem claim_c5fe6d421c4549391b56 : Law (.const 0) (.mul .x .x) 3 1 0 6 :=
  witness_sound _ _ _ _ _ _ (by decide)

theorem claim_22b50d8c1423c318b897 : Law (.const 0) (.mul .x .x) 3 2 0 6 :=
  witness_sound _ _ _ _ _ _ (by decide)

theorem claim_1a89260a9baf2b2cbf5d : Law (.add .x (.const 0)) (.const 0) 0 1 0 0 :=
  witness_sound _ _ _ _ _ _ (by decide)

theorem claim_6d53d39ed2360606da91 : ¬ Law (.add .x (.mul .y .y)) (.add (.mul .x .x) .y) 1 1 0 0 :=
  refute _ _ _ _ _ _ 1 2 2 (by decide) (by decide) (by decide) (by decide)

theorem claim_9d87ea87b61244862995 : Law (.mul (.add .x (.const 0)) .y) (.add .x (.const 0)) 0 1 1 0 :=
  witness_sound _ _ _ _ _ _ (by decide)

theorem claim_15144567a1fed8fea83d : Law (.mul (.add .x (.const 0)) .y) (.add .x (.const 0)) 1 0 0 0 :=
  via_shorter _ _ .y _ _ _ _
    (by intro x y; simp only [eval] <;> grind) (by decide)

theorem claim_09459a51aafc06199c7d : Law (.mul (.add .x (.const 0)) .y) (.add .x (.const 0)) 1 1 1 0 :=
  via_shorter _ _ .y _ _ _ _
    (by intro x y; simp only [eval] <;> grind) (by decide)

theorem claim_977b1403775004cadebc : Law (.mul (.add .x (.const 0)) .y) (.add .x (.const 0)) 1 2 2 0 :=
  via_shorter _ _ .y _ _ _ _
    (by intro x y; simp only [eval] <;> grind) (by decide)

theorem claim_7d1445bc77642dea98fe : Law (.mul (.add .x (.const 0)) .y) (.add .x (.const 0)) 1 3 3 0 :=
  via_shorter _ _ .y _ _ _ _
    (by intro x y; simp only [eval] <;> grind) (by decide)

theorem claim_794babc7affb231afed2 : Law (.mul (.add .x (.const 0)) .y) (.add .x (.const 0)) 2 1 1 0 :=
  via_shorter _ _ .y _ _ _ _
    (by intro x y; simp only [eval] <;> grind) (by decide)

theorem claim_37d8c3000ec461a18d83 : Law (.mul (.add .x (.const 0)) .y) (.add .x (.const 0)) 2 3 3 0 :=
  via_shorter _ _ .y _ _ _ _
    (by intro x y; simp only [eval] <;> grind) (by decide)

theorem claim_5e799c43800060961610 : Law (.mul (.add .x (.const 0)) .y) (.add .x (.const 0)) 3 1 1 0 :=
  via_shorter _ _ .y _ _ _ _
    (by intro x y; simp only [eval] <;> grind) (by decide)

theorem claim_cfbf32d3dd672b533de6 : Law (.mul (.add .x (.const 0)) .y) (.add .x (.const 0)) 3 2 2 0 :=
  via_shorter _ _ .y _ _ _ _
    (by intro x y; simp only [eval] <;> grind) (by decide)

theorem claim_59017c2c0acfb4a1129d : Law (.add .y (.mul .x .y)) (.add .x (.const 0)) 0 1 1 0 :=
  witness_sound _ _ _ _ _ _ (by decide)

theorem claim_38258e01e20ed3fe2419 : Law (.add .y (.mul .x .y)) (.add .x (.const 0)) 1 0 0 0 :=
  via_shorter _ _ .y _ _ _ _
    (by intro x y; simp only [eval] <;> grind) (by decide)

theorem claim_1a91c8d9fe668e3d6b57 : Law (.add .y (.mul .x .y)) (.add .x (.const 0)) 1 1 1 0 :=
  via_shorter _ _ .y _ _ _ _
    (by intro x y; simp only [eval] <;> grind) (by decide)

theorem claim_46492802c2d417b748dd : Law (.add .y (.mul .x .y)) (.add .x (.const 0)) 1 2 2 0 :=
  via_shorter _ _ .y _ _ _ _
    (by intro x y; simp only [eval] <;> grind) (by decide)

theorem claim_b3e062a218cab5246be0 : Law (.add .y (.mul .x .y)) (.add .x (.const 0)) 1 3 3 0 :=
  via_shorter _ _ .y _ _ _ _
    (by intro x y; simp only [eval] <;> grind) (by decide)

theorem claim_abc3fe2f168a252e83ee : Law (.add .y (.mul .x .y)) (.add .x (.const 0)) 2 1 1 0 :=
  via_shorter _ _ .y _ _ _ _
    (by intro x y; simp only [eval] <;> grind) (by decide)

theorem claim_e1b372944f94ec21486c : Law (.add .y (.mul .x .y)) (.add .x (.const 0)) 2 3 3 0 :=
  via_shorter _ _ .y _ _ _ _
    (by intro x y; simp only [eval] <;> grind) (by decide)

theorem claim_3c9216b01b80903c3ba0 : Law (.add .y (.mul .x .y)) (.add .x (.const 0)) 3 1 1 0 :=
  via_shorter _ _ .y _ _ _ _
    (by intro x y; simp only [eval] <;> grind) (by decide)

theorem claim_b9f098a93b692b48eebb : Law (.add .y (.mul .x .y)) (.add .x (.const 0)) 3 2 2 0 :=
  via_shorter _ _ .y _ _ _ _
    (by intro x y; simp only [eval] <;> grind) (by decide)

theorem claim_806cfc34e78b86df14b1 : Law (.mul (.add .x (.const 0)) .x) (.mul (.add .x (.const 0)) (.add .x .y)) 1 1 0 0 :=
  via_ratio _ _ .x (.add .x .y) _ _ _ _
    (by intro x y; simp only [eval] <;> grind)
    (witness_sound _ _ _ _ _ _ (by decide))

end HPG21.Catalog