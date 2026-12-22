# Formal verification

HPG uses Lean to check selected mathematical statements and supporting lemmas. Formal status is reported at the level of explicit declarations, with the mathematical and computational scope kept distinct.

## Verification environment

The current formal verification record reports:

- **Lean:** 4.22.0
- **Public theorem declarations:** 129
- **Modules:** 15
- **Dependency audit:** the audited dependencies were within the declared dependency set.

The declaration count includes generated instances and refutations. It is a count of public theorem declarations, not a count of independent mathematical discoveries.

## Published theorem mapping

| Published result | Lean declarations |
|---|---|
| Exact target separation under bounded substitutions | overlap_iff, separation_iff, prefix_budget, target_coarsening |
| Adaptive feasibility and robust question planning | Decision, Finite, Robust theorem groups |
| Shared power-law exponent identification | fixed_exact, adaptive_exact |
| Exact reserve for an incomplete power-law schedule | repair_lower, extend_design, continuation_exact |
| Exact calibration cost for a new subject | calibration_exact, new_subject, two_best |

The written statements and proof arguments are in [THEOREMS.md](THEOREMS.md).

## What formal verification establishes

A Lean proof establishes that the encoded proposition follows from its encoded definitions, assumptions, and dependencies. It provides a precise check of the formal mathematical argument.

It does not, by itself, establish that:
- an application has selected the right hypothesis class;
- real observations satisfy the stated input and error assumptions;
- a parser or data pipeline faithfully represents the intended problem; or
- a software implementation behaves correctly outside the proved specification.

## Reproducibility

This repository currently publishes the mathematical statements, written proofs, and declaration mapping. It does not yet contain a self-contained Lean project or an automated build workflow, so the reported Lean build cannot be reproduced from this repository alone. A reproducible formal release should include the Lean source, dependency lock information, and a build command or continuous-integration check.

## Standard for formal claims

Formal claims should identify the exact theorem or lemma checked, the definitions and assumptions it depends on, the Lean and dependency versions, and whether the complete result or only a supporting component was formalized. The scope of a checked declaration should never be extended beyond its actual proposition.
