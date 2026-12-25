# HPG v22 — public research and Lean source

HPG v22 extends the research programme beyond the earlier robust-identification baseline into finite-parameter calibration, weighted inequalities and routing, tensor/kernel structure, algebraic symmetry, weighted cut profiles, and exploratory rank-transposition work related to the Graceful Tree Conjecture.

## Find the actual mathematics

Start with the **[complete HPG v22 mathematics guide](MATHEMATICS.md)**. It inventories all 18 registered Lean source roots and all eight separate GTC Scratch research modules, summarizes their mathematical contributions, and links directly to the declarations and proof source. The repository-wide [HPG mathematics index](../MATH_INDEX.md) links v21 and v22 mathematics from one place; the [v22 research dossier](HPG_v22_Public_Dossier.md) provides the broader research overview.

## Read the research

1. [Mathematical dossier](HPG_v22_Public_Dossier.md)
2. [Limitations and open questions](LIMITATIONS.md)
3. [Publication status](PUBLICATION_STATUS.md)
4. [External-source attribution and change notices](EXTERNAL_SOURCE_ATTRIBUTION_AND_CHANGE_NOTICES_R20.md)
5. [Third-party notices](THIRD_PARTY_NOTICES.md)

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

The full historical master dossier, internal R20 archive, private workpapers, and full machine-readable audit registers are not included. The root [PROVENANCE.md](../PROVENANCE.md) explains the human/AI contribution record, MIT scope, third-party dependency boundaries, and verification/review limits.

No external peer review or independent certification is claimed. The OPEN/PARTIAL status of mathematical dependencies is preserved in [LIMITATIONS.md](LIMITATIONS.md).
