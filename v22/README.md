# HPG v22 Comprehensive Research Dossier

This directory contains the expanded public-facing HPG v22 mathematical dossier and its deterministic code-generated SVG figures.

## Contents

- `COMPREHENSIVE_RESEARCH_DOSSIER.md` — full foundations-to-frontier exposition.
- `figures/` — SVG diagrams generated from mathematical examples.
- `figures/generate_figures.py` — pure-Python standard-library generator for all included SVGs.
- `SOURCE_SNAPSHOT.md` — version baseline and source reconciliation notes.

## Rebuild the figures

From this directory, with Python 3:

~~~sh
python figures/generate_figures.py
python verify_comprehensive_dossier.py
~~~

The generator uses only the Python standard library and deterministic SVG output. The diagrams are not diffusion-generated and use no external image assets.

## Mathematical authority

The latest public v22 source baseline is the repository main commit recorded in the dossier. Exact theorem hypotheses and proofs are in the linked v22 Lean source; the theorem catalogue and declaration index are the primary public maps. The historical projective/profile foundation is included as research context, with its status separated from the registered v22 Lean theorem package.

## Suggested reading order

1. Sections 1–4: foundations and homogeneous/projective arithmetic.
2. Sections 5–10: admissible domains, graph closure, stability, and historical profile geometry.
3. Sections 11–15: information, robust identification, and calibration.
4. Sections 16–21: weighted routing, cuts, tensor kernels, and algebraic symmetry.
5. Sections 22–24: GTC and the broader research frontier.
6. Sections 25–29: verification, source map, glossary, formula table, and references.
