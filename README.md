# Homogeneous Profile Geometry (HPG)

**A proof-first mathematical research programme for structure, information, and computation.**

[![Lean verification](https://github.com/randynlinda4ever-dot/homogeneous-profile-geometry/actions/workflows/lean.yml/badge.svg)](https://github.com/randynlinda4ever-dot/homogeneous-profile-geometry/actions/workflows/lean.yml)
[![Lean 4.22.0](https://img.shields.io/badge/Lean-4.22.0-6f4f9b.svg)](formal/lean-toolchain)
[![HPG v22 source](https://img.shields.io/badge/HPG-v22%20Lean%20source-blue.svg)](v22/lean/README.md)

HPG studies how complex systems are structured, what can be inferred from partial or imperfect information, which constraints govern their possible states, and how those conclusions can be proved exactly.

## Go straight to the mathematics

**[Open the HPG mathematics index](MATH_INDEX.md)** — direct links to the v21 theorem catalogue, the new [HPG v22 theorem catalogue](v22/THEOREM_CATALOGUE.md) with readable mathematical statements and hypotheses, all registered v22 Lean source roots, and proof-build instructions. If you want the actual mathematics rather than a project overview, start there. You can also jump directly to the [v21 theorem statements and proof arguments](THEOREMS.md), [v22 complete mathematical/source guide](v22/MATHEMATICS.md), [v21 Lean formalization](formal/README.md), or [v22 Lean source](v22/lean/README.md).

## A flagship theorem: the sharp threshold for target recovery

Suppose each possible world $h$ predicts a finite answer word $w_h$, and a transcript may contain at most $e_h$ substitutions when explained by that world. Let $t(h)$ be the target associated with $h$, and let $D_H$ denote Hamming distance.

The target is uniquely determined by every transcript compatible with at least one world **if and only if**

$$
\boxed{
t(h) \ne t(k)
\quad\Longrightarrow\quad
D_H(w_h,w_k) > e_h + e_k
}
$$

for every pair of worlds $h,k$.

The strict inequality is sharp. For example, if one explanation permits one incorrect response and another permits two, their predicted answer words must differ in at least four positions. If they differ in only three, a transcript can lie within both error allowances, so the target cannot always be recovered.

The theorem distinguishes **targets**, not necessarily hidden worlds: two different worlds with the same target do not need to be distinguished. Read the full proof in [THEOREMS.md, Theorem 1](THEOREMS.md#1-exact-target-identification-under-bounded-substitutions), and inspect its Lean declarations in [Identification.lean](formal/HPG21/Identification.lean).

## For AI and machine-learning researchers

HPG is a mathematical research programme, not an AI model or a demonstrated improvement to an existing model. Its possible relevance to AI is exploratory: the work studies structure, dependencies, invariants, information, optimization, and formal guarantees that may help frame questions about model representations and systems of interacting components. No AI accuracy, reasoning, or efficiency gain is claimed. See [Why AI is a possible application](VISION.md#why-ai-is-a-possible-application) and the [v22 research dossier](v22/HPG_v22_Public_Dossier.md).

A useful reading order for a first-time reviewer is: this overview, [the published theorem catalogue](THEOREMS.md), [the v22 research dossier](v22/HPG_v22_Public_Dossier.md), [the limitations and open questions](v22/LIMITATIONS.md), then the relevant Lean source and [verification instructions](VERIFICATION.md) or [v22 reproduction guide](v22/REPRODUCTION.md).

## Open the proofs in your browser

[**Open HPG in GitHub Codespaces**](https://codespaces.new/randynlinda4ever-dot/homogeneous-profile-geometry)

The repository includes a configured Lean development container. Codespaces creates a browser-based VS Code environment and installs the pinned Lean toolchain; the setup builds the HPG v22 source package. GitHub account and Codespaces availability are required.

## Source and formalization

| Version | What is published | Build |
|---|---|---|
| **HPG v22** | Registered Lean core, import-check fixtures, and separately marked GTC research modules | [v22/lean/README.md](v22/lean/README.md) |
| **HPG v21** | Earlier self-contained Lean formal baseline, theorem catalogue, and strict axiom audit | [formal/README.md](formal/README.md) |

Build HPG v22 from the repository root:

```sh
cd v22/lean
lake build HPGV22Core HPGV22Tests
bash scripts/strict-replay.sh
```

The v22 project pins Lean 4.22.0 and Mathlib 4.22.0. The 18 registered core roots and 8 independent import-check roots are built separately from the 8 GTC Scratch research modules. The GTC material is not part of the registered core and does not prove or disprove the Graceful Tree Conjecture.

Build the published v21 baseline:

```sh
cd formal
lake build
python tools/audit_lean.py
```

## Explore the research

- [Cite this repository](CITATION.cff) or use the [HPG v22 release citation](v22/CITATION.md).

- [HPG v22 research overview](v22/README.md)
- [Theorem and claim limitations](v22/LIMITATIONS.md)
- [Public roadmap](ROADMAP.md)
- [Research vision](VISION.md)
- [Contribution and proof standards](CONTRIBUTING.md)
- [Independent human review guide](REVIEW_GUIDE.md)

## Provenance and licensing

The project’s human/AI contribution record, MIT scope, third-party dependency notices, and independent-review status are collected in [PROVENANCE.md](PROVENANCE.md). The detailed v22 research limitations remain in [v22/LIMITATIONS.md](v22/LIMITATIONS.md).
