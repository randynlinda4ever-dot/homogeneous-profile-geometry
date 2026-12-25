# Provenance, licensing, and verification boundaries

**Snapshot:** 24 December 2026  
**Project:** Homogeneous Profile Geometry (HPG)

This is the repository's canonical provenance and license-scope record. Release inventory belongs in [the v22 publication record](v22/PUBLICATION_STATUS.md); source-family attributions are listed in [the v22 external-source notices](v22/EXTERNAL_SOURCE_ATTRIBUTION_AND_CHANGE_NOTICES_R20.md); exact dependency notices are retained under [v22/lean/ThirdPartyLicenses/](v22/lean/ThirdPartyLicenses/README.md).

## Human contribution and supervised AI work

The project owner, Levi Haidar, states that he is the sole human contributor to HPG and that AI agents assisted under his supervision with research, drafting, mathematical implementation, formalization, and release preparation. Agent-1, Agent-2, and Agent-3 are project workstream labels for supervised AI-agent activity; they are not additional human co-authors.

The v22 origin register classifies the registered Lean modules as supervised-agent mathematical implementations and the import-check files as AI-assisted verification fixtures. The eight GTC modules under v22/lean/Scratch/ are separately classified as supervised-agent research sources. The associated publication-preparation register contains 27 AI-assisted or mechanically generated records. These classifications document the recorded workflow; they do not claim that an AI system is a human author or that every generated expression is copyrightable.

The project owner specifically confirms that WeightedCutProfile.lean came through the supervised Agent-2 workflow. Its source-lineage evidence is less complete than for the other registered modules; the workflow label is not a claim of human authorship or copyright ownership.

## HPG license scope

The root [LICENSE](LICENSE) and the v22 source-package [LICENSE](v22/lean/LICENSE) contain a scoped MIT notice.

The MIT grant applies only to original HPG-owned human-authored expression, and only to the extent the project owner holds the relevant rights. It does **not** assert copyright in expression generated wholly by an AI system without qualifying human authorship. The per-file v22 origin record explicitly does not claim MIT coverage for wholly agent-generated expression. Readers should not interpret the presence of a repository LICENSE as a blanket MIT grant over every generated Lean declaration, every file, or every research idea.

The license does not relicense third-party source code, papers, datasets, examples, embedded content, or dependencies. Their upstream terms remain in force.

## Third-party dependencies and notices

The v22 Lean project pins Lean 4.22.0 and Mathlib 4.22.0 through its toolchain and Lake files. It uses the dependencies recorded in v22/lean/lake-manifest.json. The package retains 12 exact upstream root/nested license or permission texts under [v22/lean/ThirdPartyLicenses/](v22/lean/ThirdPartyLicenses/README.md).

ProofWidgets remains a pinned upstream Lake dependency, but its npm lockfile, npm-installed packages, generated widget bundle, fonts, and widget assets are excluded from this HPG source package. The project does not claim to classify or redistribute the individual licenses for those excluded npm packages.

External mathematical results and theorem/formula adaptations discussed in the v22 research documents have source-specific attribution and change notices in [v22/EXTERNAL_SOURCE_ATTRIBUTION_AND_CHANGE_NOTICES_R20.md](v22/EXTERNAL_SOURCE_ATTRIBUTION_AND_CHANGE_NOTICES_R20.md). The internal R20 source review did not identify verbatim external proof prose, copied external code, or external figures/assets in the checked HPG content. That is a bounded, evidence-based review—not a legal opinion or a line-by-line comparison of every cited source.

## Published source boundaries

The public v22 Lean package includes:

- 18 registered core Lean source roots under v22/lean/src/.
- 8 independent import-check fixtures under v22/lean/tests/.
- 8 GTC research-only modules under v22/lean/Scratch/, explicitly outside the registered core.
- The pinned Lake project files and the retained third-party license texts.

The full historical master dossier, internal R20 candidate archive, private workpapers, and full machine-readable audit registers are not part of this public repository. The v21 formal baseline remains separately available under formal/.

## Verification record

The R20 clean-room reproduction record reports a successful Lean 4.22.0 Lake build of HPGV22Core and HPGV22Tests, strict warning-as-error replay of 18/18 core roots and 8/8 import roots, and a proof-escape scan with no explicit axiom, sorry, or admit hits in the registered source/test set. The eight GTC Scratch modules were separately reported as passing strict warning-as-error compilation. These are project-internal reproduction results.

The repository's GitHub Actions workflow repeats the v21 build/audit and v22 build/strict replay on source changes. A workflow configuration is not itself proof of a passing run; the live [Actions results](https://github.com/randynlinda4ever-dot/homogeneous-profile-geometry/actions) are authoritative.

## Review status and mathematical limits

The project owner waived the seven planned independent external review roles. No independent mathematical, technical, or dossier peer review was performed. Internal builds, source comparisons, and archive checks must not be described as peer review or external certification.

The open and partial research claims remain qualified in [v22/LIMITATIONS.md](v22/LIMITATIONS.md). In particular, the Graceful Tree Conjecture remains unresolved. The ordered top-n selector remains opt-in and conditional on its exact-support premise; synthetic Lean-interpreter measurements are not native-code or production performance claims.

This record is an attribution and scope statement, not legal advice or a guarantee that every possible rights issue has been resolved.
