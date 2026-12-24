import Lake
open Lake DSL

package «hpg-v22» where
  version := v!"0.1.0"

require mathlib from git "https://github.com/leanprover-community/mathlib4" @ "v4.22.0"

lean_lib HPGV22Core where
  srcDir := "src"
  roots := #[`Main, `General, `PolynomialFamily,
    `TrianglePositiveError, `TriangleWeightedCauchy,
    `HPG_v21_Section83_Reduction, `HPG_v21_Weighted_Routing_AllN,
    `HPG_v21_Section83_AllN, `HPG_v21_Section83_IncidenceIdentity,
    `HPG_v21_Section83_SymmetricPairNormalization,
    `Section83SymmetricDemandNormalization,
    `HPG_v21_Galois_Descent_All_n, `HPGGaloisOrbitCompression,
    `HPGRationalSystemAlgebraicity_Agent3, `HeterogeneousStarCaps,
    `MultiTermSyzygy, `WeightedCutProfile, `HPGOrderedTopN]

lean_lib HPGV22Tests where
  srcDir := "tests"
  roots := #[`V22CoreImportCheck,
    `PolynomialFamilyImportCheck_Agent3,
    `Section83AllNImportCheck,
    `Section83ReductionImportCheck,
    `TrianglePositiveErrorImportCheck,
    `MultiTermSyzygyImportCheck, `WeightedCutProfileImportCheck,
    `HPGOrderedTopNImportCheck]