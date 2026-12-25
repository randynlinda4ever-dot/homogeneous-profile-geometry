# HPG v22 — Limitations, Open Questions, and Non-Claims

## Formalization boundary

The public registered v22 Lean package contains 18 core source roots and 8 independent import-check roots. A successful build checks those declarations under the pinned toolchain and dependencies; it does not verify every statement in the historical master dossier, unregistered candidate, or real-world application.

The migration and research-integrity records distinguish proved results, conditional claims, written-only arguments, empirical observations, historical material, and open questions.

## Open-problem status

| Topic | Status | Boundary |
|---|---|---|
| HPG-to-Phi spectral correspondence | OPEN | No concrete HPG-derived spectral object has been shown to satisfy the complete required Phi structure, operations, normalization, and boundary conditions. |
| Equal three-leaf positive-error rate | OPEN | The current interval is [1, 9/8]; neither endpoint is established as the exact rate. |
| Section 70 positive-error tensor cut | PARTIAL | Finite-n branch-count and supporting tensor/rank lemmas exist. HPG alphabet instantiation, cut-label sum to H(F), fixed-epsilon asymptotic passage, and original-Theta/quotient bridge remain open. |
| Concrete same-n Galois fixed point | OPEN | Abstract orbit results do not establish a fixed point for the concrete HPG fibre. |
| Unbounded correction/residue equality | OPEN | The universal equality remains unresolved. |
| General heterogeneous two-sided finite-tree caps | OPEN | A general theorem with exact cap semantics and degeneracies remains outstanding. |
| Full response-family characterization | OPEN | The general characterization remains unresolved. |
| Integrated efficient top-n selector | PARTIAL | The ordered-support selector is opt-in and assumes an exact enumeration of queried-input support. The powerset-based default remains. Performance evidence is synthetic and interpreter-only. |
| Full internal archive publication | NOT INCLUDED | The public repository includes the curated v22 Lean source package, but not the full historical master dossier, internal R20 archive, private workpapers, or full machine-readable audit registers. |

## Ordered top-n selector

The selector operates on a caller-supplied ordered list whose underlying set must be exactly the queried-input support. Tie-breaking is deterministic relative to that list. The theorem proves optimality under the exact-support premise. The original powerset-based `General.optimalAnchors` remains the default.

Five synthetic Lean-interpreter workloads, with five timed repetitions per method, achieved exact selected-set and score parity. Exploratory median interpreter ratios ranged from 3.369x to 595.417x; peak process working-set memory was approximately 2.45 GiB for both. These are not native-code or production benchmarks and do not establish general scaling or memory reduction.

## Axiom boundary

Some declarations use standard Lean axioms, including `propext`, `Quot.sound`, and `Classical.choice`. HPG v22 is not globally axiom-free. A source-marker scan is not a complete characterization of theorem dependencies.

## Origin and licensing

The project owner states that original HPG ideas are the owner's contributions and that mathematical implementations/created structures were produced by supervised AI agents. The owner specifically confirms that `WeightedCutProfile.lean` came through the supervised Agent-2 workflow.

R20 contains a per-file origin/license register for 114 package paths and a 27-row AI-assisted/mechanical publication-document register. These are provenance classifications, not blanket human-authorship or copyright findings. The HPG MIT scope is limited to original HPG-owned human-authored expression to the extent the owner holds the relevant rights. No MIT coverage is asserted for wholly AI-generated expression.

The source review records 710 master-block origins, 145 reference contexts, 108 direct URL checks, 37 context-only URLs, and 17 source-family attribution/change records. It did not identify verbatim external proof prose, copied external code, or external figures/assets in the checked HPG content. This is a bounded review, not a line-by-line comparison of every cited source. F-012's indexed exact-version metadata reports CC BY 4.0, but the official Hexagon page was not accessible; only a brief attributed result summary is retained.

Twelve exact-pinned Lake dependency license/permission texts were preserved. The ProofWidgets npm subtree and generated assets remain excluded.

## Independent review and non-claims

The project owner waived seven planned external reviewer roles. No independent mathematical, technical, or dossier review was performed. The waiver is not peer review or external certification.

The public mathematical claims are limited to the statements and qualifications in `HPG_v22_Public_Dossier.md`. The Graceful Tree Conjecture remains unresolved. The internal R20 archive's 114/114 byte comparisons and 113/113 checksum checks are package-integrity evidence, not a fresh clean-checkout build or blanket legal clearance.
