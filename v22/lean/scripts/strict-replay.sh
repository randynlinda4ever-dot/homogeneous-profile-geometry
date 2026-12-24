#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
STRICT_OUT="$ROOT/.lake/strict-replay"
mkdir -p "$STRICT_OUT"
BASE_LEAN_PATH="$(lake env printenv LEAN_PATH)"
export LEAN_PATH="$STRICT_OUT:$ROOT/.lake/build/lib/lean:$BASE_LEAN_PATH"
CORE_MODULES=(Main General PolynomialFamily TrianglePositiveError TriangleWeightedCauchy HPG_v21_Section83_Reduction HPG_v21_Weighted_Routing_AllN HPG_v21_Section83_AllN HPG_v21_Section83_IncidenceIdentity HPG_v21_Section83_SymmetricPairNormalization Section83SymmetricDemandNormalization HPG_v21_Galois_Descent_All_n HPGGaloisOrbitCompression HPGRationalSystemAlgebraicity_Agent3 HeterogeneousStarCaps MultiTermSyzygy WeightedCutProfile HPGOrderedTopN)
TEST_MODULES=(V22CoreImportCheck PolynomialFamilyImportCheck_Agent3 Section83AllNImportCheck Section83ReductionImportCheck TrianglePositiveErrorImportCheck MultiTermSyzygyImportCheck WeightedCutProfileImportCheck HPGOrderedTopNImportCheck)
echo "Strictly compiling ${#CORE_MODULES[@]} core roots"
for module in "${CORE_MODULES[@]}"; do
  lean --root="$ROOT/src" -DwarningAsError=true -o "$STRICT_OUT/$module.olean" -i "$STRICT_OUT/$module.ilean" "$ROOT/src/$module.lean"
  echo "STRICT_SOURCE_$module=PASS"
done
echo "Strictly compiling ${#TEST_MODULES[@]} import-check roots"
for module in "${TEST_MODULES[@]}"; do
  lean --root="$ROOT/tests" -DwarningAsError=true -o "$STRICT_OUT/$module.olean" -i "$STRICT_OUT/$module.ilean" "$ROOT/tests/$module.lean"
  echo "STRICT_IMPORT_$module=PASS"
done
echo "Checking registered source/test files for proof escapes"
if grep -En '^[[:space:]]*(axiom|sorry|admit)([[:space:]]|$)|sorryAx' src/*.lean tests/*.lean; then
  echo "PROOF_ESCAPE_SCAN=FAIL" >&2
  exit 1
fi
echo "STRICT_SOURCES=${#CORE_MODULES[@]}"
echo "STRICT_IMPORTS=${#TEST_MODULES[@]}"
echo "PROOF_ESCAPE_SCAN=PASS"
