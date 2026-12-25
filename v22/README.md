# HPG v22 — public research and Lean source

HPG v22 extends the research programme beyond the earlier robust-identification baseline into finite-parameter calibration, weighted inequalities and routing, tensor/kernel structure, algebraic symmetry, weighted cut profiles, and exploratory rank-transposition work related to the Graceful Tree Conjecture.

## Find the mathematics

Start with the **[HPG v22 theorem catalogue](THEOREM_CATALOGUE.md)** for researcher-facing mathematical statements, definitions, hypotheses, conclusions, and conditionality. The [complete declaration index](DECLARATION_INDEX.md) lists all 220 named declarations across the 18 registered core roots with source-line links. Then use the [complete mathematics and source guide](MATHEMATICS.md) to navigate the full package and the eight separate GTC Scratch modules. The repository-wide [HPG mathematics index](../MATH_INDEX.md) links v21 and v22 mathematics from one place; the [v22 research dossier](HPG_v22_Public_Dossier.md) provides the broader research overview.

## Comprehensive foundations-to-frontier dossier

The new **[HPG v22 Comprehensive Research Dossier](COMPREHENSIVE_RESEARCH_DOSSIER.md)** brings together the original homogeneous/projective foundations, synchronized observation profiles, finite-n robust identification, the five exact v21 identification results, and the current v22 weighted, tensor, algebraic-symmetry, and GTC research. It marks formalized, conditional, analytical, partial, and open results separately.

The dossier includes nine reproducible SVG diagrams. They are generated from explicit mathematical examples using only Python's standard library—no diffusion imagery or external assets. Rebuild them from this directory with:

~~~sh
python figures/generate_figures.py
python verify_comprehensive_dossier.py
~~~

The [source snapshot and reconciliation note](COMPREHENSIVE_DOSSIER_SOURCE_SNAPSHOT.md) records the exact public main baseline used for the dossier. The portable [verification script](verify_comprehensive_dossier.py) checks the embedded diagrams, source-map links, and key numerical examples.

## Independent review

See the repository's [human review guide](../REVIEW_GUIDE.md) for the recommended reading order, theorem-audit checklist, source map, and verification procedure.

## Read the research and status

1. [Theorem catalogue — mathematical statements](THEOREM_CATALOGUE.md)
2. [Complete declaration index — all 220 named declarations](DECLARATION_INDEX.md)
3. [Complete mathematics/source guide](MATHEMATICS.md)
4. [Comprehensive foundations-to-frontier dossier](COMPREHENSIVE_RESEARCH_DOSSIER.md)
5. [Concise mathematical research dossier](HPG_v22_Public_Dossier.md)
6. [Limitations and open questions](LIMITATIONS.md)
7. [Publication status](PUBLICATION_STATUS.md)
8. [External-source attribution and change notices](EXTERNAL_SOURCE_ATTRIBUTION_AND_CHANGE_NOTICES_R20.md)
9. [Third-party notices](THIRD_PARTY_NOTICES.md)

## Inspect and build the Lean source

The public Lean source package is in [lean/](lean/README.md). It contains the 18 registered core source roots, 8 independent import-check fixtures, the separately marked 8-module GTC Scratch research set, pinned Lean/Lake configuration, and retained third-party license texts.

From the repository root:

```sh
cd v22/lean
lake build HPGV22Core HPGV22Tests
bash scripts/strict-replay.sh
```

The Scratch modules are research-only and are not registered as part of HPGV22Core or HPGV22Tests. They do not constitute a proof or disproof of the Graceful Tree Conjecture.

## Release boundaries

The full historical master dossier, internal R20 candidate archive, private workpapers, and full machine-readable audit registers are not included. The root [PROVENANCE.md](../PROVENANCE.md) explains the human/AI contribution record, MIT scope, third-party dependency boundaries, and verification/review limits.

No external peer review or independent certification is claimed. The OPEN/PARTIAL status of mathematical dependencies is preserved in [LIMITATIONS.md](LIMITATIONS.md).
