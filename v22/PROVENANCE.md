# HPG v22 — Provenance and Contributions

The project owner states that original HPG ideas and research direction are the owner's contributions. The owner identifies Levi Haidar as the sole human contributor. Mathematical implementations and created mathematical structures in the internal v22 work were produced by supervised AI agents. Agent-1, Agent-2, and Agent-3 are project workstream labels, not additional human authors.

The owner specifically confirms that `WeightedCutProfile.lean` came through the supervised Agent-2 workflow. This describes the supervised workflow and source origin; it does not imply human authorship of the mathematical implementation.

## R20 source-to-expression records

R20 records:
- 710 valid top-level master code-block origin/expression entries;
- occurrence/context records for all 145 external-reference URLs;
- direct page/repository/API/dataset checks for 108 URLs, with 37 context-only;
- source-specific attribution and change records for 17 source families;
- origin/licensing classifications for all 114 internal candidate package paths; and
- 27 AI-assisted or mechanically generated publication-document records.

The review distinguishes external mathematical inputs from HPG-specific constructions and proof obligations, API use from copied implementation, and manuscript licenses from separate companion software licenses.

The review did not identify verbatim external proof prose, copied external code, or external figures/assets in the checked HPG content. It is targeted source-to-expression review, not a literal line-by-line comparison of every cited paper or repository. F-012 exact-version indexed metadata reports CC BY 4.0, but the official Hexagon page was not accessible to the page reader; only a brief attributed mathematical result summary is retained.

## Verification provenance

Internal evidence includes an R13 clean registered Lake build, R11 strict replay of 18 source roots and 8 import roots with byte-identity checks to R13, and separate R13 strict compilation of eight GTC research-only modules. R20 archive integrity passed 114/114 byte comparisons and 113/113 checksum/size checks. These records are not a fresh clean-checkout build of R20.

The public repository includes the curated v22 Lean source package under `lean/` as well as the separate v21 baseline under the root `formal/` directory. The full internal master, R20 candidate archive, private workpapers, and full machine-readable origin/rights registers are not included.
