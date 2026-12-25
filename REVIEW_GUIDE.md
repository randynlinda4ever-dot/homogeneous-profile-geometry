# HPG repository — independent human review guide

This guide is for mathematicians, formal-methods researchers, and other reviewers who want to inspect the public HPG repository efficiently. It explains where the mathematical statements live, how they map to Lean, how to reproduce the formal checks, and how to report a precise review.

**Review principle:** the Lean declaration is authoritative for the formal theorem. Expository documents are navigation and explanation; they must not enlarge the theorem's assumptions, generality, or conclusion.

## 1. Recommended reading order

1. [Repository overview](README.md) — project scope and publication boundary.
2. [Mathematics index](MATH_INDEX.md) — entry point to both formal generations.
3. [HPG v21 theorem catalogue](THEOREMS.md) — five principal v21 results with proofs and source links.
4. [HPG v22 landing page](v22/README.md) — choose the right catalogue, dossier, source map, or verification guide.
5. [HPG v22 theorem catalogue](v22/THEOREM_CATALOGUE.md) — concise statements, assumptions, principal conclusions, and conditionality.
6. [HPG v22 comprehensive research dossier](v22/COMPREHENSIVE_RESEARCH_DOSSIER.md) — the full foundations-to-frontier mathematical narrative.
7. [HPG v22 declaration index](v22/DECLARATION_INDEX.md) — all 220 named declarations found in the 18 registered v22 core roots, linked to exact source lines.
8. [HPG v22 limitations register](v22/LIMITATIONS.md) — OPEN, PARTIAL, conditional, and excluded claims.
9. [Publication status](v22/PUBLICATION_STATUS.md) and [provenance](PROVENANCE.md) — what is included, how it originated, licensing scope, and what review has or has not occurred.
10. [Reproduction guide](v22/REPRODUCTION.md) — pinned toolchain and verification procedure.

A reviewer interested in a specific theorem can go directly from the catalogue to the linked Lean declaration and its imports.

## 2. Repository map

| Path | Purpose | Review boundary |
|---|---|---|
| `formal/` | Earlier HPG v21 Lean formal baseline | Separate project and toolchain configuration from v22 |
| `THEOREMS.md` | Human-readable v21 theorem statements | Check statements against v21 source |
| `MATH_INDEX.md` | Cross-version mathematical navigation | Index, not proof source |
| `v22/README.md` | v22 documentation landing page | Navigation across catalogues, dossier, source maps, status, and reproduction |\n| `v22/THEOREM_CATALOGUE.md` | Concise researcher-facing v22 mathematical statements | Exposition; exact types remain in Lean |\n| `v22/COMPREHENSIVE_RESEARCH_DOSSIER.md` | Full foundations-to-frontier research narrative | Broad exposition; not every claim is a registered Lean theorem |
| `v22/DECLARATION_INDEX.md` | Named declaration inventory with source-line links | Navigation inventory; not a theorem-quality assessment |
| `v22/MATHEMATICS.md` | v22 source and topic map | Scope and navigation |
| `v22/LIMITATIONS.md` | Open problems and non-claims | Read alongside any broad application claim |
| `v22/lean/src/` | 18 registered v22 core source roots | Authoritative formal declarations and proof terms |
| `v22/lean/tests/` | 8 independent import-check fixtures | Build/import checks, not eight additional theorem modules |
| `v22/lean/Scratch/` | 8 GTC rank-transposition research modules | Research-only; excluded from registered core build |
| `.github/workflows/lean.yml` | CI build and strict replay | Check the run attached to the exact commit being reviewed |

The root `formal/` project is the v21 baseline; it is not a mirror of the v22 package. The eight v22 Scratch modules are intentionally kept separate from the 18 registered core roots.

## 3. Reproduce the formal checks

### HPG v22

Use Lean 4.22.0 and the exact dependencies pinned by `v22/lean/lean-toolchain` and `v22/lean/lake-manifest.json`.

From the repository root:

```sh
cd v22/lean
lake build HPGV22Core HPGV22Tests
bash scripts/strict-replay.sh
```

The strict replay recompiles the 18 registered source roots and 8 import-check roots with warnings treated as errors and runs the package's proof-escape scan. It does not include the eight Scratch files in the core build.

### HPG v21

```sh
cd formal
lake build
python tools/audit_lean.py
```

### Check the correct CI run

Open [GitHub Actions](https://github.com/randynlinda4ever-dot/homogeneous-profile-geometry/actions), select the run for the exact commit under review, and inspect both version jobs and every step. A previous successful run does not establish that a later commit passed. Documentation changes now also trigger the workflow, but a run must finish successfully before the commit is described as CI-verified.

## 4. Mathematical review checklist

For each reviewed result:

- **Definitions:** Are all objects, spaces, maps, metrics, weights, and derived quantities defined before use?
- **Domains and types:** Are the field, coefficient ring, finite/infinite assumptions, index types, and codomains correct?
- **Quantifiers:** Are all parameters and variables quantified over the intended ranges?
- **Hypotheses:** Are nonnegativity, nonzero, injectivity, surjectivity, symmetry, support-enumeration, cardinality, and distinct-target assumptions explicit?
- **Conclusion:** Does the prose state exactly what the Lean theorem concludes—and no stronger result?
- **Boundary cases:** Are empty sets, zero weights, repeated values, ties, small dimensions, and degenerate cases handled where admissible?
- **Proof:** Does the proof term compile in the pinned project? Are there hidden assumptions or uses of classical choice?
- **Axioms:** Inspect `#print axioms` where present. Standard Lean axioms such as `propext`, `Quot.sound`, and `Classical.choice` are not automatically defects, but should be disclosed accurately.
- **Applications:** Does a proposed concrete HPG application actually instantiate every abstract hypothesis? Do not infer a spectral, Galois, tensor, or asymptotic application from an abstract lemma alone.
- **Attribution:** Are imported ideas, external sources, and third-party dependencies attributed with their own license conditions preserved?

## 5. Status vocabulary

Use the following distinctions when discussing results:

- **FORMALIZED / BUILD-PASS:** a named declaration exists in the registered Lean project and the stated build/replay succeeds for the reviewed commit.
- **CONDITIONAL:** the theorem is proved, but its conclusion depends on an explicit hypothesis or certificate that may not yet be established by HPG.
- **PARTIAL:** some components are formalized or derived, but a required bridge or generalization remains incomplete.
- **OPEN:** the stated problem or required implication has not been established.
- **RESEARCH-ONLY:** exploratory source or computation outside the registered theorem package.
- **NOT REVIEWED:** no independent mathematical review has been completed. Do not convert this into PASS.

In particular, the Section 83 spectral pair-mass cap is an additional input to the spectral upper-bound corollary; the `RateCertificate` comparisons in `TrianglePositiveError.lean` are hypotheses; the GTC Scratch work is not a proof or disproof of the Graceful Tree Conjecture; and abstract orbit compression is not itself a concrete HPG Galois fixed-point theorem. See [LIMITATIONS.md](v22/LIMITATIONS.md).

## 6. How to submit a useful review

A useful report should include:

1. **File and declaration:** exact module path, theorem/definition name, and source-line link.
2. **Claim under review:** quote or paraphrase the specific mathematical statement.
3. **Issue category:** incorrect formula, missing hypothesis, quantifier/type mismatch, proof issue, unsupported application, attribution issue, or presentation issue.
4. **Reason:** a reproducible derivation, counterexample, missing premise, or precise Lean diagnostic.
5. **Suggested correction:** the smallest change that resolves the issue without weakening or obscuring unrelated results.
6. **Environment:** commit SHA, Lean version, Mathlib/dependency revision, command, and output if the issue concerns reproduction.

Please distinguish a mathematical counterexample from a failure of exposition, a failure of a particular Lean build, and a missing application bridge. They are different kinds of findings.

## 7. Publication and review boundaries

- The public repository is a curated release, not the complete historical master dossier, internal R20 archive, or private workpapers.
- No independent mathematical peer review or external certification is claimed unless a specific review and its scope are published.
- The MIT license applies to eligible HPG-owned materials only. Third-party dependencies retain their own licenses and required notices.
- A successful Lean build certifies the checked formal declarations under their stated assumptions; it does not certify novelty, broad application, empirical performance, or every sentence of explanatory prose.

For questions about contribution standards, see [CONTRIBUTING.md](CONTRIBUTING.md). For citation details, see [CITATION.cff](CITATION.cff) and [the v22 citation record](v22/CITATION.md).
