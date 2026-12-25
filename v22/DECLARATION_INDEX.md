# HPG v22 — complete registered declaration index

This index enumerates the named declarations found in the 18 registered `v22/lean/src/` roots: definitions, structures, theorems, and lemmas. It is a navigation aid, not a substitute for the formal types and proof terms. Each declaration links to its source line on GitHub. The eight GTC Scratch modules are excluded because they are not part of the registered core; see the [theorem catalogue](THEOREM_CATALOGUE.md#l-gtc-rank-transposition-research--separate-non-core).

**Inventory:** 220 named declarations across 18 registered source roots. The eight files in `lean/tests/` are import-check fixtures, not additional mathematical declarations.

For mathematical explanations and theorem hypotheses, see the [HPG v22 theorem catalogue](THEOREM_CATALOGUE.md). For package scope and limitations, see [MATHEMATICS.md](MATHEMATICS.md) and [LIMITATIONS.md](LIMITATIONS.md).

## General.lean

[Open source file](lean/src/General.lean)

- `def agreeingInputs` — [source line 32](lean/src/General.lean#L32)
- `def agreementSlots` — [source line 39](lean/src/General.lean#L39)
- `def designMass` — [source line 46](lean/src/General.lean#L46)
- `def anchorMass` — [source line 50](lean/src/General.lean#L50)
- `def totalAgreements` — [source line 54](lean/src/General.lean#L54)
- `def slotCount` — [source line 60](lean/src/General.lean#L60)
- `def scheduleDistance` — [source line 64](lean/src/General.lean#L64)
- `def effectiveInformation` — [source line 71](lean/src/General.lean#L71)
- `structure CalibratedFamily` — [source line 79](lean/src/General.lean#L79)
- `theorem agreement_slots_eq_mass_slots` — [source line 95](lean/src/General.lean#L95)
- `theorem agreement_card_le_anchorMass` — [source line 107](lean/src/General.lean#L107)
- `theorem total_agreements_le_anchorMass` — [source line 122](lean/src/General.lean#L122)
- `theorem interpolated_agreements_lower_bound` — [source line 138](lean/src/General.lean#L138)
- `def queriedInputs` — [source line 158](lean/src/General.lean#L158)
- `theorem designMass_inter_queriedInputs` — [source line 163](lean/src/General.lean#L163)
- `theorem exists_optimal_anchor` — [source line 176](lean/src/General.lean#L176)
- `def optimalAnchors` — [source line 204](lean/src/General.lean#L204)
- `theorem optimalAnchors_size` — [source line 209](lean/src/General.lean#L209)
- `theorem optimalAnchors_optimal` — [source line 216](lean/src/General.lean#L216)
- `theorem exact_minimum_distance` — [source line 231](lean/src/General.lean#L231)
- `theorem exact_minimum_distance_for_schedule` — [source line 257](lean/src/General.lean#L257)
- `theorem robust_unique_target` — [source line 274](lean/src/General.lean#L274)
- `theorem robust_unique_target_for_schedule` — [source line 394](lean/src/General.lean#L394)

## Main.lean

[Open source file](lean/src/Main.lean)

- `structure ResponseModel` — [source line 32](lean/src/Main.lean#L32)
- `structure World` — [source line 39](lean/src/Main.lean#L39)
- `def observe` — [source line 45](lean/src/Main.lean#L45)
- `def frequency` — [source line 50](lean/src/Main.lean#L50)
- `def modalMass` — [source line 54](lean/src/Main.lean#L54)
- `def agreementSlots` — [source line 58](lean/src/Main.lean#L58)
- `def totalAgreements` — [source line 64](lean/src/Main.lean#L64)
- `def slotCount` — [source line 69](lean/src/Main.lean#L69)
- `def scheduleDistance` — [source line 73](lean/src/Main.lean#L73)
- `def effectiveInformation` — [source line 79](lean/src/Main.lean#L79)
- `def pairwiseDisagreementSlots` — [source line 83](lean/src/Main.lean#L83)
- `def mismatchSlots` — [source line 89](lean/src/Main.lean#L89)
- `def pairwiseDisagreementCount` — [source line 94](lean/src/Main.lean#L94)
- `def totalMismatches` — [source line 99](lean/src/Main.lean#L99)
- `theorem card_filter_complement` — [source line 104](lean/src/Main.lean#L104)
- `theorem agreement_disagreement_partition` — [source line 122](lean/src/Main.lean#L122)
- `theorem pairwise_disagreement_add_agreements` — [source line 132](lean/src/Main.lean#L132)
- `theorem pairwise_disagreement_eq_scheduleDistance` — [source line 155](lean/src/Main.lean#L155)
- `theorem disagreement_card_le_mismatch_cards` — [source line 166](lean/src/Main.lean#L166)
- `theorem pairwise_disagreement_le_total_mismatches` — [source line 201](lean/src/Main.lean#L201)
- `theorem hamming_triangle_bound` — [source line 223](lean/src/Main.lean#L223)
- `theorem agreement_inputs_equal` — [source line 236](lean/src/Main.lean#L236)
- `theorem agreement_card_le_frequency` — [source line 272](lean/src/Main.lean#L272)
- `theorem total_agreements_le_modalMass` — [source line 298](lean/src/Main.lean#L298)
- `theorem calibrated_witness` — [source line 312](lean/src/Main.lean#L312)
- `theorem exact_minimum_distance` — [source line 351](lean/src/Main.lean#L351)
- `def exponentialTiltValue` — [source line 376](lean/src/Main.lean#L376)
- `theorem exponentialTilt_nonzero` — [source line 379](lean/src/Main.lean#L379)
- `theorem exponentialTilt_singleCrossing` — [source line 383](lean/src/Main.lean#L383)
- `def exponentialTiltModel` — [source line 401](lean/src/Main.lean#L401)
- `def exponentialValue` — [source line 409](lean/src/Main.lean#L409)
- `theorem exponential_nonzero` — [source line 411](lean/src/Main.lean#L411)
- `theorem exponential_singleCrossing` — [source line 414](lean/src/Main.lean#L414)
- `def exponentialModel` — [source line 429](lean/src/Main.lean#L429)
- `theorem robust_unique_target` — [source line 436](lean/src/Main.lean#L436)

## HPGOrderedTopN.lean

[Open source file](lean/src/HPGOrderedTopN.lean)

- `def removeOrderedInput` — [source line 12](lean/src/HPGOrderedTopN.lean#L12)
- `def topNOrdered` — [source line 17](lean/src/HPGOrderedTopN.lean#L17)
- `theorem removeOrderedInput_toFinset` — [source line 24](lean/src/HPGOrderedTopN.lean#L24)
- `theorem topNOrdered_subset` — [source line 30](lean/src/HPGOrderedTopN.lean#L30)
- `theorem topNOrdered_card_le` — [source line 53](lean/src/HPGOrderedTopN.lean#L53)
- `theorem topNOrdered_optimal` — [source line 76](lean/src/HPGOrderedTopN.lean#L76)
- `def inputFrequency` — [source line 172](lean/src/HPGOrderedTopN.lean#L172)
- `theorem designMass_eq_frequencySum` — [source line 177](lean/src/HPGOrderedTopN.lean#L177)
- `def orderedAnchors` — [source line 219](lean/src/HPGOrderedTopN.lean#L219)
- `theorem orderedAnchors_size` — [source line 223](lean/src/HPGOrderedTopN.lean#L223)
- `theorem orderedAnchors_optimal` — [source line 231](lean/src/HPGOrderedTopN.lean#L231)
- `theorem exact_minimum_distance_for_ordered_schedule` — [source line 259](lean/src/HPGOrderedTopN.lean#L259)

## PolynomialFamily.lean

[Open source file](lean/src/PolynomialFamily.lean)

- `theorem linear_factor_product_natDegree` — [source line 30](lean/src/PolynomialFamily.lean#L30)
- `def anchorPolynomial` — [source line 53](lean/src/PolynomialFamily.lean#L53)
- `theorem anchorPolynomial_monic` — [source line 57](lean/src/PolynomialFamily.lean#L57)
- `theorem anchorPolynomial_natDegree` — [source line 68](lean/src/PolynomialFamily.lean#L68)
- `theorem anchorPolynomial_coeff` — [source line 94](lean/src/PolynomialFamily.lean#L94)
- `theorem anchorPolynomial_eval` — [source line 105](lean/src/PolynomialFamily.lean#L105)
- `structure PolynomialWorld` — [source line 119](lean/src/PolynomialFamily.lean#L119)
- `def response` — [source line 126](lean/src/PolynomialFamily.lean#L126)
- `def polynomialFamily` — [source line 131](lean/src/PolynomialFamily.lean#L131)

## HPG_v21_Weighted_Routing_AllN.lean

[Open source file](lean/src/HPG_v21_Weighted_Routing_AllN.lean)

- `def pairCoeff` — [source line 19](lean/src/HPG_v21_Weighted_Routing_AllN.lean#L19)
- `def otherWeight` — [source line 23](lean/src/HPG_v21_Weighted_Routing_AllN.lean#L23)
- `def spokeCost` — [source line 27](lean/src/HPG_v21_Weighted_Routing_AllN.lean#L27)
- `def pairCost` — [source line 31](lean/src/HPG_v21_Weighted_Routing_AllN.lean#L31)
- `def demandCost` — [source line 35](lean/src/HPG_v21_Weighted_Routing_AllN.lean#L35)
- `theorem pairCoeff_nonneg` — [source line 39](lean/src/HPG_v21_Weighted_Routing_AllN.lean#L39)
- `theorem pairCoeff_symm` — [source line 46](lean/src/HPG_v21_Weighted_Routing_AllN.lean#L46)
- `theorem pairCoeff_row_sum` — [source line 50](lean/src/HPG_v21_Weighted_Routing_AllN.lean#L50)
- `theorem first_spoke_sum_eq` — [source line 63](lean/src/HPG_v21_Weighted_Routing_AllN.lean#L63)
- `theorem second_spoke_sum_eq` — [source line 71](lean/src/HPG_v21_Weighted_Routing_AllN.lean#L71)
- `theorem weighted_route_bound` — [source line 87](lean/src/HPG_v21_Weighted_Routing_AllN.lean#L87)
- `theorem weighted_half_tour_bound` — [source line 118](lean/src/HPG_v21_Weighted_Routing_AllN.lean#L118)

## HPG_v21_Section83_AllN.lean

[Open source file](lean/src/HPG_v21_Section83_AllN.lean)

- `theorem all_finite_weighted_net_price` — [source line 25](lean/src/HPG_v21_Section83_AllN.lean#L25)
- `theorem all_finite_spectral_upper_bound` — [source line 42](lean/src/HPG_v21_Section83_AllN.lean#L42)

## HPG_v21_Section83_IncidenceIdentity.lean

[Open source file](lean/src/HPG_v21_Section83_IncidenceIdentity.lean)

- `theorem total_weight_eq_self_add_other` — [source line 10](lean/src/HPG_v21_Section83_IncidenceIdentity.lean#L10)
- `theorem other_weight_eq_total_sub` — [source line 27](lean/src/HPG_v21_Section83_IncidenceIdentity.lean#L27)
- `theorem spoke_cost_eq_section83` — [source line 33](lean/src/HPG_v21_Section83_IncidenceIdentity.lean#L33)

## HPG_v21_Section83_Reduction.lean

[Open source file](lean/src/HPG_v21_Section83_Reduction.lean)

- `theorem weighted_net_price_reduction` — [source line 29](lean/src/HPG_v21_Section83_Reduction.lean#L29)
- `theorem balanced_mass_cap` — [source line 46](lean/src/HPG_v21_Section83_Reduction.lean#L46)
- `theorem dominant_mass_cap` — [source line 52](lean/src/HPG_v21_Section83_Reduction.lean#L52)
- `theorem section83_upper_bound_of_mass_cap` — [source line 61](lean/src/HPG_v21_Section83_Reduction.lean#L61)
- `abbrev Site` — [source line 80](lean/src/HPG_v21_Section83_Reduction.lean#L80)
- `def toyWire` — [source line 83](lean/src/HPG_v21_Section83_Reduction.lean#L83)
- `def toyLeaf` — [source line 86](lean/src/HPG_v21_Section83_Reduction.lean#L86)
- `def toySharedPrice` — [source line 89](lean/src/HPG_v21_Section83_Reduction.lean#L89)
- `theorem toyWire_nonneg` — [source line 91](lean/src/HPG_v21_Section83_Reduction.lean#L91)
- `theorem toyWire_symm` — [source line 94](lean/src/HPG_v21_Section83_Reduction.lean#L94)
- `theorem toyWire_triangle` — [source line 98](lean/src/HPG_v21_Section83_Reduction.lean#L98)
- `theorem toy_half_tour` — [source line 112](lean/src/HPG_v21_Section83_Reduction.lean#L112)
- `def toyUniformMass` — [source line 133](lean/src/HPG_v21_Section83_Reduction.lean#L133)
- `theorem toy_mass_inequality_fails` — [source line 143](lean/src/HPG_v21_Section83_Reduction.lean#L143)

## HPG_v21_Section83_SymmetricPairNormalization.lean

[Open source file](lean/src/HPG_v21_Section83_SymmetricPairNormalization.lean)

- `def unorderedPairCost` — [source line 10](lean/src/HPG_v21_Section83_SymmetricPairNormalization.lean#L10)
- `theorem pairCost_eq_unorderedPairCost` — [source line 17](lean/src/HPG_v21_Section83_SymmetricPairNormalization.lean#L17)

## Section83SymmetricDemandNormalization.lean

[Open source file](lean/src/Section83SymmetricDemandNormalization.lean)

- `def unorderedDemandCost` — [source line 10](lean/src/Section83SymmetricDemandNormalization.lean#L10)
- `theorem demandCost_eq_unorderedDemandCost` — [source line 15](lean/src/Section83SymmetricDemandNormalization.lean#L15)

## HeterogeneousStarCaps.lean

[Open source file](lean/src/HeterogeneousStarCaps.lean)

- `def truncateCaps` — [source line 19](lean/src/HeterogeneousStarCaps.lean#L19)
- `theorem truncateCaps_length` — [source line 25](lean/src/HeterogeneousStarCaps.lean#L25)
- `theorem truncateCaps_le` — [source line 33](lean/src/HeterogeneousStarCaps.lean#L33)
- `theorem truncateCaps_sum` — [source line 45](lean/src/HeterogeneousStarCaps.lean#L45)
- `theorem exists_effective_caps` — [source line 65](lean/src/HeterogeneousStarCaps.lean#L65)
- `theorem effective_dimension_le_ambient` — [source line 74](lean/src/HeterogeneousStarCaps.lean#L74)
- `theorem effective_dimension_le_demand` — [source line 79](lean/src/HeterogeneousStarCaps.lean#L79)

## MultiTermSyzygy.lean

[Open source file](lean/src/MultiTermSyzygy.lean)

- `theorem rTensor_injective_of_injective` — [source line 21](lean/src/MultiTermSyzygy.lean#L21)
- `theorem rTensor_ker_rangeRestrict` — [source line 54](lean/src/MultiTermSyzygy.lean#L54)
- `theorem rTensor_ker` — [source line 69](lean/src/MultiTermSyzygy.lean#L69)
- `theorem lTensor_injective_of_injective` — [source line 98](lean/src/MultiTermSyzygy.lean#L98)
- `def constraintsMap` — [source line 134](lean/src/MultiTermSyzygy.lean#L134)
- `theorem ker_constraintsMap` — [source line 142](lean/src/MultiTermSyzygy.lean#L142)
- `theorem ker_constraintsMap_eq_iInf` — [source line 161](lean/src/MultiTermSyzygy.lean#L161)
- `def tensorTermCoordinates` — [source line 191](lean/src/MultiTermSyzygy.lean#L191)
- `lemma tensorTermCoordinates_injective` — [source line 204](lean/src/MultiTermSyzygy.lean#L204)
- `lemma mem_range_tensorTermCoordinates_iff` — [source line 214](lean/src/MultiTermSyzygy.lean#L214)
- `def sumSubspacesMap` — [source line 244](lean/src/MultiTermSyzygy.lean#L244)
- `def relationSpace` — [source line 257](lean/src/MultiTermSyzygy.lean#L257)
- `def relationCoordinate` — [source line 261](lean/src/MultiTermSyzygy.lean#L261)
- `def tensorPiLeftEquiv` — [source line 269](lean/src/MultiTermSyzygy.lean#L269)
- `def tensorTermEmbedding` — [source line 280](lean/src/MultiTermSyzygy.lean#L280)
- `lemma tensorTermEmbedding_injective` — [source line 288](lean/src/MultiTermSyzygy.lean#L288)
- `def tensorSumMap` — [source line 296](lean/src/MultiTermSyzygy.lean#L296)
- `theorem ker_tensorSumMap` — [source line 304](lean/src/MultiTermSyzygy.lean#L304)
- `theorem ker_tensorized_sumSubspacesMap` — [source line 315](lean/src/MultiTermSyzygy.lean#L315)
- `theorem ker_tensorSumMap_eq_preimage_relationTensor` — [source line 325](lean/src/MultiTermSyzygy.lean#L325)
- `def relationTensorToKernel` — [source line 335](lean/src/MultiTermSyzygy.lean#L335)
- `def relationTensorEquiv` — [source line 354](lean/src/MultiTermSyzygy.lean#L354)
- `def relationCoordinateConstraint` — [source line 378](lean/src/MultiTermSyzygy.lean#L378)
- `def relationConstraintsMap` — [source line 387](lean/src/MultiTermSyzygy.lean#L387)
- `def relationTensorCoordinates` — [source line 396](lean/src/MultiTermSyzygy.lean#L396)
- `def relationConstraintsMapFull` — [source line 403](lean/src/MultiTermSyzygy.lean#L403)
- `theorem ker_relationConstraintsMapFull_eq_comap_termRange` — [source line 411](lean/src/MultiTermSyzygy.lean#L411)
- `theorem ker_relationConstraintsMap` — [source line 449](lean/src/MultiTermSyzygy.lean#L449)

## HPG_v21_Galois_Descent_All_n.lean

[Open source file](lean/src/HPG_v21_Galois_Descent_All_n.lean)

- `structure CappedTerm` — [source line 20](lean/src/HPG_v21_Galois_Descent_All_n.lean#L20)
- `def mapCappedTerm` — [source line 25](lean/src/HPG_v21_Galois_Descent_All_n.lean#L25)
- `theorem map_preserves_length` — [source line 33](lean/src/HPG_v21_Galois_Descent_All_n.lean#L33)
- `theorem map_preserves_cap` — [source line 46](lean/src/HPG_v21_Galois_Descent_All_n.lean#L46)
- `theorem unique_decomposition_is_invariant` — [source line 62](lean/src/HPG_v21_Galois_Descent_All_n.lean#L62)
- `theorem automorphic_image_has_same_term_count` — [source line 94](lean/src/HPG_v21_Galois_Descent_All_n.lean#L94)
- `theorem empty_decomposition_maps_to_empty` — [source line 105](lean/src/HPG_v21_Galois_Descent_All_n.lean#L105)

## HPGGaloisOrbitCompression.lean

[Open source file](lean/src/HPGGaloisOrbitCompression.lean)

- `def conjugateList` — [source line 31](lean/src/HPGGaloisOrbitCompression.lean#L31)
- `def decompositionOrbit` — [source line 36](lean/src/HPGGaloisOrbitCompression.lean#L36)
- `theorem conjugateList_sum` — [source line 42](lean/src/HPGGaloisOrbitCompression.lean#L42)
- `theorem orbit_member_sum` — [source line 55](lean/src/HPGGaloisOrbitCompression.lean#L55)
- `theorem orbit_invariant` — [source line 66](lean/src/HPGGaloisOrbitCompression.lean#L66)
- `theorem decompositionOrbit_nonempty` — [source line 79](lean/src/HPGGaloisOrbitCompression.lean#L79)
- `def orbitAverageCoefficient` — [source line 87](lean/src/HPGGaloisOrbitCompression.lean#L87)
- `structure CappedTerm` — [source line 91](lean/src/HPGGaloisOrbitCompression.lean#L91)
- `def averagedCappedTerm` — [source line 97](lean/src/HPGGaloisOrbitCompression.lean#L97)
- `theorem averagedCap_preserved` — [source line 104](lean/src/HPGGaloisOrbitCompression.lean#L104)
- `theorem averagedTerm_equivariant` — [source line 111](lean/src/HPGGaloisOrbitCompression.lean#L111)
- `theorem orbitCompressed_average_sum` — [source line 123](lean/src/HPGGaloisOrbitCompression.lean#L123)
- `theorem orbitCompressed_term_count` — [source line 161](lean/src/HPGGaloisOrbitCompression.lean#L161)
- `theorem orbit_card_le_group_card` — [source line 167](lean/src/HPGGaloisOrbitCompression.lean#L167)
- `def orbitTranslateEquiv` — [source line 174](lean/src/HPGGaloisOrbitCompression.lean#L174)

## HPGRationalSystemAlgebraicity_Agent3.lean

[Open source file](lean/src/HPGRationalSystemAlgebraicity_Agent3.lean)

- `theorem rationalSystem_has_algebraic_solution` — [source line 23](lean/src/HPGRationalSystemAlgebraicity_Agent3.lean#L23)

## WeightedCutProfile.lean

[Open source file](lean/src/WeightedCutProfile.lean)

- `def totalWeight` — [source line 7](lean/src/WeightedCutProfile.lean#L7)
- `def subsetWeight` — [source line 9](lean/src/WeightedCutProfile.lean#L9)
- `def subsetSquareWeight` — [source line 11](lean/src/WeightedCutProfile.lean#L11)
- `def outsideWeight` — [source line 14](lean/src/WeightedCutProfile.lean#L14)
- `def crossPairDemand` — [source line 17](lean/src/WeightedCutProfile.lean#L17)
- `def internalOrderedPairDemand` — [source line 20](lean/src/WeightedCutProfile.lean#L20)
- `def pairCutDemand` — [source line 23](lean/src/WeightedCutProfile.lean#L23)
- `def privateCutBudget` — [source line 26](lean/src/WeightedCutProfile.lean#L26)
- `def cutDeficit` — [source line 29](lean/src/WeightedCutProfile.lean#L29)
- `lemma outsideWeight_eq` — [source line 32](lean/src/WeightedCutProfile.lean#L32)
- `lemma crossPairDemand_eq` — [source line 39](lean/src/WeightedCutProfile.lean#L39)
- `lemma diagonalPairDemand_eq` — [source line 55](lean/src/WeightedCutProfile.lean#L55)
- `lemma internalOrderedPairDemand_eq` — [source line 67](lean/src/WeightedCutProfile.lean#L67)
- `lemma privateCutBudget_sum_eq` — [source line 100](lean/src/WeightedCutProfile.lean#L100)
- `theorem weightedCutDeficit_formula` — [source line 115](lean/src/WeightedCutProfile.lean#L115)

## TriangleWeightedCauchy.lean

[Open source file](lean/src/TriangleWeightedCauchy.lean)

- `def energyAB` — [source line 16](lean/src/TriangleWeightedCauchy.lean#L16)
- `def energyBC` — [source line 19](lean/src/TriangleWeightedCauchy.lean#L19)
- `def energyAC` — [source line 22](lean/src/TriangleWeightedCauchy.lean#L22)
- `def massAB` — [source line 25](lean/src/TriangleWeightedCauchy.lean#L25)
- `def massBC` — [source line 28](lean/src/TriangleWeightedCauchy.lean#L28)
- `def massAC` — [source line 31](lean/src/TriangleWeightedCauchy.lean#L31)
- `def triangleForm` — [source line 35](lean/src/TriangleWeightedCauchy.lean#L35)
- `theorem sum_product_factor` — [source line 40](lean/src/TriangleWeightedCauchy.lean#L40)
- `theorem triangleForm_sq_le_energy` — [source line 57](lean/src/TriangleWeightedCauchy.lean#L57)
- `theorem square_le_self_of_unit_interval` — [source line 104](lean/src/TriangleWeightedCauchy.lean#L104)
- `theorem energy_le_massAB` — [source line 108](lean/src/TriangleWeightedCauchy.lean#L108)
- `theorem energy_le_massBC` — [source line 118](lean/src/TriangleWeightedCauchy.lean#L118)
- `theorem energy_le_massAC` — [source line 128](lean/src/TriangleWeightedCauchy.lean#L128)
- `theorem triangleForm_nonneg` — [source line 137](lean/src/TriangleWeightedCauchy.lean#L137)
- `theorem fractional_triangle_bound` — [source line 154](lean/src/TriangleWeightedCauchy.lean#L154)
- `theorem normalized_capture_square_le` — [source line 225](lean/src/TriangleWeightedCauchy.lean#L225)

## TrianglePositiveError.lean

[Open source file](lean/src/TrianglePositiveError.lean)

- `def leafWeight` — [source line 23](lean/src/TrianglePositiveError.lean#L23)
- `def totalWeight` — [source line 27](lean/src/TrianglePositiveError.lean#L27)
- `def balancedLeaves` — [source line 33](lean/src/TrianglePositiveError.lean#L33)
- `theorem sum_zero_indicator` — [source line 40](lean/src/TrianglePositiveError.lean#L40)
- `theorem totalWeight_eq_sum` — [source line 52](lean/src/TrianglePositiveError.lean#L52)
- `theorem balancedLeaves_card` — [source line 63](lean/src/TrianglePositiveError.lean#L63)
- `theorem balancedLeaves_weight_one` — [source line 78](lean/src/TrianglePositiveError.lean#L78)
- `theorem balancedLeaves_weight_sum` — [source line 93](lean/src/TrianglePositiveError.lean#L93)
- `theorem leafWeight_le_half_total` — [source line 105](lean/src/TrianglePositiveError.lean#L105)
- `theorem exists_balanced_weight_profile` — [source line 113](lean/src/TrianglePositiveError.lean#L113)
- `def balancedCutValue` — [source line 149](lean/src/TrianglePositiveError.lean#L149)
- `theorem balanced_cut_value` — [source line 152](lean/src/TrianglePositiveError.lean#L152)
- `structure RateCertificate` — [source line 166](lean/src/TrianglePositiveError.lean#L166)
- `theorem rate_equality_of_certificate` — [source line 175](lean/src/TrianglePositiveError.lean#L175)
- `theorem all_n_rate_equality` — [source line 188](lean/src/TrianglePositiveError.lean#L188)
- `theorem totalWeight_closed_form` — [source line 196](lean/src/TrianglePositiveError.lean#L196)
- `theorem all_n_rate_formula` — [source line 205](lean/src/TrianglePositiveError.lean#L205)

