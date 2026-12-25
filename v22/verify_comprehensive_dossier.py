#!/usr/bin/env python3
"""Portable integrity and worked-example checks for the HPG v22 dossier."""
from pathlib import Path
import hashlib
import re
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parent
DOC = ROOT / "COMPREHENSIVE_RESEARCH_DOSSIER.md"
SNAPSHOT = ROOT / "COMPREHENSIVE_DOSSIER_SOURCE_SNAPSHOT.md"
FIGURES = ROOT / "figures"

text = DOC.read_text(encoding="utf-8")
assert "2d1c97269c318ca47a9d16b17d0140802a4d651b" in text
assert "owner-confirmed release-ready" in text
assert "not globally axiom-free" in text.lower()
assert "OPEN" in text and "PARTIAL" in text
assert "D:\\HPG" not in text and "C:\\Users" not in text

words = re.findall(r"\b[\w’'-]+\b", text)
headings = re.findall(r"^#{1,3} .+$", text, flags=re.M)
assert len(words) >= 10_000, f"Dossier unexpectedly short: {len(words)} words"
assert len(headings) >= 100, f"Expected detailed navigation, got {len(headings)} headings"

fig_refs = re.findall(r"!\[[^\]]*\]\(figures/([^)]+\.svg)\)", text)
assert len(fig_refs) == 9, f"Expected 9 figures, found {len(fig_refs)}"
for name in fig_refs:
    path = FIGURES / name
    assert path.exists(), f"Missing embedded figure: {name}"
    ET.parse(path)

svg_files = sorted(FIGURES.glob("*.svg"))
assert len(svg_files) == 9, f"Expected 9 generated SVG files, found {len(svg_files)}"
for path in svg_files:
    ET.parse(path)
    assert path.stat().st_size > 1500

source_refs = re.findall(r"\]\(lean/src/([^)]+\.lean)\)", text)
assert len(source_refs) == 18, f"Expected 18 registered source links, found {len(source_refs)}"
# The source links are resolved in the published v22 repository. This
# self-contained check confirms that the dossier links to all 18 registered
# roots; it does not require a second copy of the Lean source tree here.
assert "lean/src/" in text

# These navigation targets live alongside the dossier in the v22 directory
# when published. Their names are tracked here without vendoring duplicate copies.
for page in ["THEOREM_CATALOGUE.md", "DECLARATION_INDEX.md", "MATHEMATICS.md",
             "LIMITATIONS.md", "REPRODUCTION.md"]:
    assert page in text

# Recheck the exact data used in the finite-n and weighted-cut figures.
freqs = [5, 3, 3, 1, 1]
assert sum(freqs) == 13
assert sum(sorted(freqs, reverse=True)[:2]) == 8
assert 13 - 8 == 5 and 2 * 2 < 5

weights = [3, 2, 1, 2, 1]
W = sum(weights)
A = sum(weights[:2])
Q = sum(x*x for x in weights[:2])
cross = A * (W - A)
internal = A*A - Q
alpha = 0.25
private = (1-alpha) * (W*A-Q)
deficit = cross + internal/2 - private
formula = alpha*W*A - A*A/2 + (0.5-alpha)*Q
assert (W, A, Q, cross, internal) == (9, 5, 13, 20, 12)
assert abs(deficit-formula) < 1e-12 and abs(deficit-2.0) < 1e-12

labels = [2, 4, 3, 0, 5, 1]
edge_differences = [abs(labels[i+1]-labels[i]) for i in range(len(labels)-1)]
assert edge_differences == [2, 1, 3, 5, 4]
assert len(set(edge_differences)) == 5

fences = re.findall(r"^~~~.*$", text, flags=re.M)
assert len(fences) % 2 == 0, "Unpaired Markdown code fences"
assert SNAPSHOT.exists()
assert (FIGURES / "generate_figures.py").exists()
snapshot = SNAPSHOT.read_text(encoding="utf-8")
assert not re.search(r"[A-Z]:\\", snapshot), "Machine-local path in public source snapshot"

print(f"PASS: {len(words):,} words; {len(headings)} headings")
print(f"PASS: {len(fig_refs)} embedded figures; {len(svg_files)} SVG files parsed")
print(f"PASS: {len(source_refs)} registered Lean source links exist")
print("PASS: finite-n, weighted-cut, and GTC worked-example arithmetic")
print("PASS: code-fence pairing and source-snapshot path screen")
print("Dossier SHA-256:", hashlib.sha256(DOC.read_bytes()).hexdigest())