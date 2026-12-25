# Provenance, licensing, and verification boundaries

**Snapshot:** 24 December 2026  
**Project:** Homogeneous Profile Geometry (HPG)

This is the repository's canonical record for owner-origin statements, supervised AI work, and HPG license scope. The current release inventory and external-review status are maintained in [v22 publication status](v22/PUBLICATION_STATUS.md). Exact build evidence is in [v22 reproduction and verification](v22/REPRODUCTION.md).

## Human contribution and supervised AI work

The project owner, Levi Haidar, states that he is the sole human contributor to HPG and that AI agents assisted under his supervision with research, drafting, mathematical implementation, formalization, and release preparation. Agent-1, Agent-2, and Agent-3 are project workstream labels for supervised AI-agent activity; they are not additional human co-authors.

The v22 origin register classifies the registered Lean modules as supervised-agent mathematical implementations and the import-check files as AI-assisted verification fixtures. The eight GTC modules under v22/lean/Scratch/ are separately classified as supervised-agent research sources. The associated publication-preparation register contains 27 AI-assisted or mechanically generated records. These classifications document the recorded workflow; they do not claim that an AI system is a human author or that every generated expression is copyrightable.

The project owner specifically confirms that WeightedCutProfile.lean came through the supervised Agent-2 workflow. Its source-lineage evidence is less complete than for the other registered modules; the workflow label is not a claim of human authorship or copyright ownership.

## HPG license scope

The root [LICENSE](LICENSE) and the v22 source-package [LICENSE](v22/lean/LICENSE) contain a scoped MIT notice.

The MIT grant applies only to original HPG-owned human-authored expression, and only to the extent the project owner holds the relevant rights. It does **not** assert copyright in expression generated wholly by an AI system without qualifying human authorship. The per-file v22 origin record explicitly does not claim MIT coverage for wholly agent-generated expression. Readers should not interpret the presence of a repository LICENSE as a blanket MIT grant over every generated Lean declaration, every file, or every research idea.

The license does not relicense third-party source code, papers, datasets, examples, embedded content, or dependencies. Their upstream terms remain in force.

## Third-party sources and dependencies

The v22 Lean project pins Lean 4.22.0 and Mathlib 4.22.0 through its toolchain and Lake files. The package retains 12 exact upstream root/nested license or permission texts under [v22/lean/ThirdPartyLicenses/](v22/lean/ThirdPartyLicenses/README.md). ProofWidgets remains a pinned upstream Lake dependency, but its npm lockfile, npm-installed packages, generated widget bundle, fonts, and widget assets are excluded from this HPG source package.

External mathematical results and theorem/formula adaptations discussed in the v22 research documents have source-specific attribution and change notices in [v22/EXTERNAL_SOURCE_ATTRIBUTION_AND_CHANGE_NOTICES_R20.md](v22/EXTERNAL_SOURCE_ATTRIBUTION_AND_CHANGE_NOTICES_R20.md).

## Supporting source review

The [R20 source-to-expression review](v22/SOURCE_PROVENANCE_AND_REUSE_REVIEW_R20.md) records the evidence, source-family comparisons, provenance classifications, access limitations, and archive-integrity checks. It is a targeted evidence review—not a legal opinion, a literal line-by-line comparison of every cited source, or a guarantee that every possible rights issue has been resolved.

This provenance record describes the project's declared process and rights boundary; it is not legal advice.
