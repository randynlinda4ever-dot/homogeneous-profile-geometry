# Homogeneous Profile Geometry (HPG)

**A proof-first mathematical research programme for structure, information, and computation.**

[![Lean 4.22.0](https://img.shields.io/badge/Lean-4.22.0-6f4f9b.svg)](formal/lean-toolchain)
[![Formal baseline](https://img.shields.io/badge/formal%20baseline-v21-blue.svg)](formal/README.md)
[![Documentation snapshot](https://img.shields.io/badge/public%20snapshot-v22%20docs-informational.svg)](v22/README.md)

HPG studies how complex systems are structured, what can be inferred from partial or imperfect information, which constraints govern their possible states, and how those conclusions can be proved exactly.

> **Release boundary:** this repository contains the reproducible HPG v21 Lean baseline and curated HPG v22 documentation. The HPG v22 documentation is not a release of the internal v22 Lean source tree.

## Start here

| If you want to… | Start with |
|---|---|
| Understand the programme and its direction | [Vision](VISION.md) |
| See the current public release scope | [HPG v22 publication overview](v22/README.md) |
| Read the published mathematical results | [Theorems and proofs](THEOREMS.md) |
| Reproduce the published Lean formalization | [Formal project guide](formal/README.md) |
| Understand exactly what was verified | [Verification guide](VERIFICATION.md) |
| See what is proved, conditional, partial, or open in v22 | [Limitations and non-claims](v22/LIMITATIONS.md) |
| See the planned research direction | [Public roadmap](ROADMAP.md) |
| Cite this repository | [Citation metadata](CITATION.cff) and [v22 release citation](v22/CITATION.md) |

## Public release map

### HPG v21 — reproducible formal baseline

The root [THEOREMS.md](THEOREMS.md), [VERIFICATION.md](VERIFICATION.md), and [formal/](formal/README.md) describe the published v21 mathematical foundation. The Lean project contains 15 source modules, pins Lean 4.22.0, and includes a strict theorem/axiom audit runner.

### HPG v22 — curated documentation

The [v22 directory](v22/README.md) contains the curated research dossier, limitations, publication status, provenance, source-to-expression review, external attribution, AI-origin and licensing disclosures, third-party notices, and reproduction boundaries.

The v22 public update is documentation-only. It does not include the full historical master dossier, internal R20 archive, internal machine-readable origin registers, or internal v22 Lean source tree. The root `formal/` directory remains the v21 baseline.

## Research directions

- Finite-parameter calibration and robust identification.
- Weighted inequalities, routing, and cut profiles.
- Tensor, kernel, and multi-term dependency structure.
- Algebraic symmetry, invariants, and finite group actions.
- Spectral, positivity, and optimization questions.
- Formal verification and computational methods grounded in explicit mathematical structure.
- Exploratory applications to inverse problems, networks, scientific software, and AI representation analysis.

These are research directions, not blanket claims that every problem is solved or that applications have demonstrated performance. Consult [the v22 limitations](v22/LIMITATIONS.md) for the precise public claim boundary. The Graceful Tree Conjecture remains unresolved.

## Reproduce the published formal baseline

Requirements: [Lean 4.22.0](https://lean-lang.org/) and its bundled Lake tool.

```sh
cd formal
lake build
python tools/audit_lean.py
```

The audit compiles the 15 published source modules with warnings treated as errors, checks the audited theorem declarations' axiom dependencies against the documented foundational set, and runs a negative control. See [VERIFICATION.md](VERIFICATION.md) for scope and interpretation.

A GitHub Actions workflow runs the build and audit when the formal sources or their verification documentation change. CI checks the v21 formal baseline; it does not build or certify the internal v22 source tree.

## Repository structure

```text
.
├── .github/
│   └── workflows/       # Lean verification CI
├── formal/              # Published HPG v21 Lean project
│   ├── HPG21/           # Formal source modules
│   └── tools/           # Strict theorem/axiom audit
├── v22/                 # Curated HPG v22 public documentation
├── CITATION.cff         # Machine-readable repository citation
├── CONTRIBUTING.md      # Mathematical and verification standards
├── LICENSE              # Scoped HPG MIT notice
├── ROADMAP.md           # Public research roadmap
├── THEOREMS.md          # Published theorem statements and proofs
├── VERIFICATION.md      # Formal verification guide
└── VISION.md            # Research vision
```

## Contributing

Contributions should state definitions, domains, quantifiers, assumptions, complete proofs, verification correspondence, and limitations. See [CONTRIBUTING.md](CONTRIBUTING.md). Do not present bounded computation, successful compilation, or an empirical observation as a proof of an unrestricted mathematical statement.

## License and attribution

The root [LICENSE](LICENSE) applies only to original HPG-owned human-authored expression, to the extent the project owner holds the relevant rights. It does not relicense third-party papers, code, datasets, dependencies, or other separately licensed materials. See [v22/THIRD_PARTY_NOTICES.md](v22/THIRD_PARTY_NOTICES.md) and [v22/AI_ORIGIN_AND_MIT_BOUNDARY_R20.md](v22/AI_ORIGIN_AND_MIT_BOUNDARY_R20.md) for the detailed boundaries.
