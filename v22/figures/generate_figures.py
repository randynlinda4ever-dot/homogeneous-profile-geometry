#!/usr/bin/env python3
"""Generate deterministic, self-contained SVG figures for the HPG v22 dossier.

Only the Python standard library is used. No raster diffusion, external images,
web fonts, remote assets, or non-deterministic layout tools are involved.
"""
from __future__ import annotations

import math
from html import escape
from pathlib import Path

OUT = Path(__file__).resolve().parent
NAVY = "#15263f"
BLUE = "#2f6baf"
TEAL = "#1d8a83"
GOLD = "#d59b2d"
RED = "#bc5b50"
PURPLE = "#7561a8"
INK = "#243248"
MUTED = "#66758a"
PALE = "#f4f7fb"
LINE = "#d9e1ec"
WHITE = "#ffffff"
GREEN = "#3c8d65"


def header(title: str, subtitle: str, w: int, h: int) -> list[str]:
    return [
        '<?xml version="1.0" encoding="UTF-8"?>',
        f'<svg xmlns="http://www.w3.org/2000/svg" width="{w}" height="{h}" viewBox="0 0 {w} {h}" role="img" aria-label="{escape(title)}">',
        '<defs>',
        '<marker id="arrow" markerWidth="10" markerHeight="8" refX="8" refY="4" orient="auto"><path d="M0,0 L8,4 L0,8 z" fill="#8190a5"/></marker>',
        '<marker id="arrowBlue" markerWidth="10" markerHeight="8" refX="8" refY="4" orient="auto"><path d="M0,0 L8,4 L0,8 z" fill="#2f6baf"/></marker>',
        '</defs>',
        f'<rect x="0" y="0" width="{w}" height="{h}" fill="{WHITE}"/>',
        f'<text x="38" y="42" font-family="Inter,Segoe UI,Arial,sans-serif" font-size="25" font-weight="700" fill="{NAVY}">{escape(title)}</text>',
        f'<text x="38" y="72" font-family="Inter,Segoe UI,Arial,sans-serif" font-size="13" fill="{MUTED}">{escape(subtitle)}</text>',
    ]


def footer(parts: list[str], w: int, h: int, note: str) -> None:
    parts.append(f'<text x="38" y="{h-18}" font-family="Inter,Segoe UI,Arial,sans-serif" font-size="10" fill="{MUTED}">{escape(note)}</text>')
    parts.append("</svg>")


def rect(parts: list[str], x: float, y: float, w: float, h: float, fill: str = PALE,
         stroke: str = LINE, radius: int = 14, sw: float = 1.5) -> None:
    parts.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{radius}" fill="{fill}" stroke="{stroke}" stroke-width="{sw}"/>')


def txt(parts: list[str], x: float, y: float, s: str, size: int = 14,
        color: str = INK, weight: int = 400, anchor: str = "start") -> None:
    parts.append(f'<text x="{x}" y="{y}" text-anchor="{anchor}" font-family="Inter,Segoe UI,Arial,sans-serif" font-size="{size}" font-weight="{weight}" fill="{color}">{escape(s)}</text>')


def line(parts: list[str], x1: float, y1: float, x2: float, y2: float,
         color: str = LINE, width: float = 2, dash: str | None = None,
         arrow: bool = False) -> None:
    extra = f' stroke-dasharray="{dash}"' if dash else ""
    extra += ' marker-end="url(#arrow)"' if arrow else ""
    parts.append(f'<line x1="{x1}" y1="{y1}" x2="{x2}" y2="{y2}" stroke="{color}" stroke-width="{width}"{extra}/>')


def circle(parts: list[str], cx: float, cy: float, r: float, fill: str = WHITE,
           stroke: str = LINE, sw: float = 2) -> None:
    parts.append(f'<circle cx="{cx}" cy="{cy}" r="{r}" fill="{fill}" stroke="{stroke}" stroke-width="{sw}"/>')


def path(parts: list[str], d: str, stroke: str = BLUE, width: float = 3,
         fill: str = "none", dash: str | None = None) -> None:
    extra = f' stroke-dasharray="{dash}"' if dash else ""
    parts.append(f'<path d="{d}" fill="{fill}" stroke="{stroke}" stroke-width="{width}" stroke-linecap="round" stroke-linejoin="round"{extra}/>')


def save(name: str, parts: list[str]) -> None:
    (OUT / name).write_text("\n".join(parts) + "\n", encoding="utf-8")


def foundations_map() -> None:
    w, h = 1240, 600
    p = header("HPG: from exact values to structural guarantees",
               "A conceptual map of the major mathematical strands; arrows indicate research connections, not automatic implications.", w, h)
    boxes = [
        (40, 130, 250, 132, BLUE, "1  Homogeneous values", ["Pairs modulo nonzero scale", "Finite values, infinity, bottom", "Exact exceptional arithmetic"]),
        (350, 130, 250, 132, TEAL, "2  Observation profiles", ["Admissible graph closure", "Synchronized limit fibers", "Stability and realizability"]),
        (660, 130, 250, 132, PURPLE, "3  Finite information", ["Schedules and anchor mass", "Hamming separation", "Robust target recovery"]),
        (970, 130, 230, 132, GOLD, "4  Weighted structure", ["Routing and cut prices", "Tensor kernels and relations", "Algebraic symmetry"]),
    ]
    for x, y, bw, bh, color, title, rows in boxes:
        rect(p, x, y, bw, bh, fill=WHITE, stroke=color, sw=2.2)
        txt(p, x+16, y+30, title, 16, color, 700)
        for j, row in enumerate(rows):
            txt(p, x+16, y+63+j*21, row, 12, MUTED)
    for x1, x2 in [(292, 344), (602, 654), (912, 964)]:
        line(p, x1, 196, x2, 196, MUTED, 2, arrow=True)
    rect(p, 180, 342, 880, 144, fill=PALE, stroke=LINE, radius=18)
    txt(p, 620, 378, "Shared proof discipline", 19, NAVY, 700, "middle")
    items = [
        "retain domains",
        "synchronize witnesses",
        "state exact hypotheses",
        "separate theorem from application",
    ]
    for j, label in enumerate(items):
        xx = 280 + j*220
        rect(p, xx, 406, 180, 42, fill=WHITE, stroke=LINE, radius=10)
        txt(p, xx+90, 432, label, 11, INK, 600, "middle")
    for x in [165, 475, 785, 1085]:
        line(p, x, 265, 620, 337, "#a9b5c5", 1.4, dash="5 5")
    txt(p, 620, 540, "Formal core  •  conditional results  •  analytical research  •  open frontier", 14, TEAL, 600, "middle")
    footer(p, w, h, "Illustrative overview; consult the theorem catalogue and limitations register for exact logical dependencies.")
    save("hpg-foundations-map.svg", p)


def projective_wheel() -> None:
    w, h = 1040, 620
    p = header("Homogeneous pairs and the projective circle",
               "The projective part is a circle under the canonical coordinate; bottom is the zero pair and sits outside that circle.", w, h)
    cx, cy, r = 315, 335, 210
    circle(p, cx, cy, r, fill="#fbfdff", stroke=BLUE, sw=3)
    line(p, cx-r-35, cy, cx+r+35, cy, "#aeb9c8", 1.4)
    line(p, cx, cy-r-35, cx, cy+r+35, "#aeb9c8", 1.4)
    # p=[x:1] maps to ((x^2-1)/(x^2+1), 2x/(x^2+1)).
    pts = [
        (-1, 0, "x = 0  →  [0:1]", BLUE),
        (0, 1, "x = 1  →  [1:1]", TEAL),
        (1, 0, "∞  →  [1:0]", GOLD),
        (0, -1, "x = −1  →  [−1:1]", PURPLE),
    ]
    for ux, uy, label, col in pts:
        xx, yy = cx+ux*r, cy-uy*r
        circle(p, xx, yy, 7, fill=col, stroke=WHITE, sw=2)
    txt(p, cx, cy-r-48, "canonical unit-circle image C([a:b])", 13, NAVY, 600, "middle")
    txt(p, cx, cy+13, "projective coordinates", 11, MUTED, 400, "middle")
    txt(p, cx-r-10, cy+28, "−1", 11, MUTED, 400, "middle")
    txt(p, cx+r+10, cy+28, "1", 11, MUTED, 400, "middle")
    txt(p, cx+13, cy-r-5, "1", 11, MUTED)
    txt(p, cx+13, cy+r+4, "−1", 11, MUTED)
    # Labels outside circle
    txt(p, 70, 565, "Finite x maps by", 12, INK, 600)
    txt(p, 70, 588, "((x²−1)/(x²+1), 2x/(x²+1))", 13, BLUE, 600)
    rect(p, 690, 160, 290, 160, fill="#fffaf0", stroke=GOLD, radius=16, sw=2)
    txt(p, 715, 198, "Bottom element", 18, GOLD, 700)
    circle(p, 745, 253, 20, fill=RED, stroke=RED)
    txt(p, 780, 250, "[0:0]", 18, NAVY, 700)
    txt(p, 715, 286, "The zero pair is not a", 12, MUTED)
    txt(p, 715, 305, "projective direction.", 12, MUTED)
    rect(p, 690, 360, 290, 145, fill=PALE, stroke=LINE, radius=16)
    txt(p, 715, 398, "Chordal distance", 16, TEAL, 700)
    txt(p, 715, 437, "d([p],[q]) = |Δ(p,q)|", 14, INK, 600)
    txt(p, 715, 462, "                 / √(N(p)N(q))", 13, INK)
    txt(p, 715, 487, "for nonzero pairs p and q.", 11, MUTED)
    footer(p, w, h, "All circle points represent projective classes; the central red marker is a separate bottom value.")
    save("projective-wheel.svg", p)


def graph_closure() -> None:
    w, h = 1100, 620
    p = header("Graph closure turns oscillation into a profile",
               "For f(t)=sin(1/t), the cluster fiber above t=0 is the full interval [−1,1].", w, h)
    x0, y0, plotw, ploth = 110, 145, 700, 360
    # axes
    line(p, x0, y0+ploth, x0+plotw+20, y0+ploth, NAVY, 1.8)
    line(p, x0, y0-15, x0, y0+ploth, NAVY, 1.8)
    # y ticks
    for val in [-1, -0.5, 0, 0.5, 1]:
        yy = y0 + ploth*(1-val)/2
        line(p, x0-6, yy, x0+plotw, yy, "#e9eef4", 1)
        txt(p, x0-18, yy+4, f"{val:g}", 11, MUTED, 400, "end")
    txt(p, x0+plotw/2, y0+ploth+42, "t", 14, INK, 600, "middle")
    txt(p, x0-35, y0-25, "f(t)", 13, INK, 600)
    txt(p, x0-4, y0+ploth+25, "0", 11, MUTED, 500, "middle")
    txt(p, x0+plotw, y0+ploth+25, "1", 11, MUTED, 500, "middle")
    # curve from t=.025 to 1
    coords=[]
    for k in range(1, 2401):
        t = 0.025 + 0.975*k/2400
        v = math.sin(1/t)
        xx = x0 + plotw*t
        yy = y0 + ploth*(1-v)/2
        coords.append((xx, yy))
    d = "M " + " L ".join(f"{x:.2f},{y:.2f}" for x,y in coords)
    path(p, d, BLUE, 2.0)
    # closure fiber over t=0
    yy_top, yy_bot = y0, y0+ploth
    line(p, x0, yy_top, x0, yy_bot, RED, 7)
    circle(p, x0, y0+ploth/2, 7, fill=RED, stroke=WHITE, sw=1.5)
    txt(p, 155, 120, "oscillating graph", 12, BLUE, 600)
    line(p, 255, 124, 325, 165, BLUE, 1.5, arrow=True)
    rect(p, 850, 180, 210, 230, fill="#fff7f5", stroke=RED, radius=16, sw=2)
    txt(p, 875, 219, "Profile fiber", 18, RED, 700)
    txt(p, 875, 263, "L_f(0) = [−1,1]", 18, NAVY, 700)
    txt(p, 875, 311, "Every y in [−1,1]", 12, MUTED)
    txt(p, 875, 333, "is attained along a", 12, MUTED)
    txt(p, 875, 355, "sequence tₙ → 0.", 12, MUTED)
    txt(p, 875, 385, "One fiber; all cluster values.", 10, TEAL, 600)
    footer(p, w, h, "The red vertical segment is the complete graph-closure fiber, not a sampled set of limit values.")
    save("graph-closure-profile.svg", p)


def topn_example() -> None:
    w, h = 1120, 620
    p = header("Finite-n anchor mass: an exact information calculation",
               "Illustrative schedule with one subject, five distinct inputs, and n=2 admissible anchor values.", w, h)
    vals = [("x₁",5),("x₂",3),("x₃",3),("x₄",1),("x₅",1)]
    xstart, ybase, bw, gap, scale = 120, 390, 110, 32, 45
    for i,(name,val) in enumerate(vals):
        x=xstart+i*(bw+gap)
        col = TEAL if i<2 else BLUE
        rect(p,x,ybase-val*scale,bw,val*scale,fill=col,stroke=col,radius=8,sw=1)
        txt(p,x+bw/2,ybase-val*scale-17,str(val),16,col,700,"middle")
        txt(p,x+bw/2,ybase+28,name,14,INK,600,"middle")
        if i<2:
            txt(p,x+bw/2,ybase+52,"anchor",10,TEAL,600,"middle")
    line(p, xstart-20, ybase, 920, ybase, NAVY, 1.6)
    txt(p, 120, 130, "Input frequencies", 14, MUTED, 600)
    rect(p, 770, 135, 280, 255, fill=PALE, stroke=LINE, radius=16)
    txt(p, 798, 175, "Total scheduled slots", 13, MUTED, 500)
    txt(p, 798, 210, "N = 13", 24, NAVY, 700)
    txt(p, 798, 258, "Top-2 anchor mass", 13, MUTED, 500)
    txt(p, 798, 292, "M = 5 + 3 = 8", 20, TEAL, 700)
    txt(p, 798, 340, "Effective information", 13, MUTED, 500)
    txt(p, 798, 374, "Ieff = 13 − 8 = 5", 19, PURPLE, 700)
    rect(p, 140, 480, 850, 72, fill="#f0f8f4", stroke=GREEN, radius=14, sw=1.6)
    txt(p, 565, 509, "For e = 2 substitutions:  2e = 4 < 5 = Ieff  →  unique target", 15, GREEN, 700, "middle")
    footer(p, w, h, "This example illustrates the calibrated-family theorem; the model must still satisfy n-crossing and n-interpolation.")
    save("finite-n-anchor-example.svg", p)


def tensor_diagram() -> None:
    w, h = 1180, 640
    p = header("Finite relation spaces control tensor-sum kernels",
               "The complete relation space embeds into the term-coordinate space; its tensor image is exactly the kernel.", w, h)
    rect(p, 45, 155, 320, 116, fill="#f2f7ff", stroke=BLUE, sw=2)
    txt(p, 70, 195, "Term-coordinate space", 17, BLUE, 700)
    txt(p, 70, 235, "⊕ᵢ (Uᵢ ⊗ B)", 21, NAVY, 600)
    rect(p, 815, 155, 320, 116, fill="#f1f8f7", stroke=TEAL, sw=2)
    txt(p, 840, 195, "Ambient tensor space", 17, TEAL, 700)
    txt(p, 840, 235, "A ⊗ B", 21, NAVY, 600)
    line(p, 365, 213, 806, 213, BLUE, 2.5, arrow=True)
    txt(p, 585, 194, "Σᵤ ⊗ idᴮ", 13, BLUE, 700, "middle")

    rect(p, 45, 390, 320, 112, fill="#faf7ff", stroke=PURPLE, sw=2)
    txt(p, 70, 430, "Relation tensor", 17, PURPLE, 700)
    txt(p, 70, 468, "R(U) ⊗ B", 21, NAVY, 600)
    line(p, 205, 385, 205, 279, PURPLE, 2.5, arrow=True)
    txt(p, 222, 335, "ιᵣ ⊗ idᴮ", 12, PURPLE, 700)

    rect(p, 445, 335, 640, 188, fill=PALE, stroke=LINE, radius=18)
    txt(p, 765, 378, "Exact kernel identity", 18, NAVY, 700, "middle")
    txt(p, 765, 423, "ker(Σᵤ ⊗ idᴮ)", 19, TEAL, 700, "middle")
    txt(p, 765, 458, "=", 17, MUTED, 600, "middle")
    txt(p, 765, 493, "im(ιᵣ ⊗ idᴮ)", 19, PURPLE, 700, "middle")

    txt(p, 765, 560, "The finite-family tensor-sum kernel is the preimage of this relation image.", 12, MUTED, 500, "middle")
    footer(p, w, h, "The quotient-coordinate intersection formula adds the exact coordinate maps and surjectivity hypotheses.")
    save("tensor-relation-space.svg", p)

def weighted_cut() -> None:
    w, h = 1180, 650
    p = header("Weighted cut profile: subset mass and squared mass",
               "A five-vertex rational example with F={1,2}; all displayed statistics are exactly computed.", w, h)
    pts = [(160,250),(300,160),(310,350),(690,155),(710,340)]
    weights = [3,2,1,2,1]
    left = {0,1}
    # pair links, with cross links emphasized
    for i in range(5):
        for j in range(i+1,5):
            x1,y1=pts[i]; x2,y2=pts[j]
            cross=(i in left)!=(j in left)
            col=GOLD if cross else "#b9c5d4"
            line(p,x1,y1,x2,y2,col,3 if cross else 1.4,dash=None)
    for i,((x,y),wt) in enumerate(zip(pts,weights)):
        col=BLUE if i in left else TEAL
        circle(p,x,y,26+wt*2,fill=col,stroke=WHITE,sw=2)
        txt(p,x,y+5,str(wt),16,WHITE,700,"middle")
        txt(p,x,y+54,f"v{i+1}  (w={wt})",11,INK,600,"middle")
    rect(p, 835, 125, 305, 360, fill=PALE, stroke=LINE, radius=18)
    txt(p, 860, 165, "Exact subset statistics", 16, NAVY, 700)
    lines=[
        ("Total weight W", "9"),
        ("Subset weight A", "5"),
        ("Squared mass Q", "13"),
        ("Cross demand A(W−A)", "20"),
        ("Internal ordered A²−Q", "12"),
    ]
    for j,(lab,val) in enumerate(lines):
        yy=210+j*47
        txt(p,860,yy,lab,11,MUTED)
        txt(p,1110,yy,val,14,TEAL if j<3 else INK,700,"end")
        line(p,860,yy+13,1110,yy+13,"#e4eaf1",1)
    txt(p, 835, 526, "α = 1/4", 13, MUTED, 600)
    txt(p, 835, 555, "deficit = αWA − A²/2 + (1/2−α)Q = 2", 12, PURPLE, 700)
    rect(p, 80, 500, 660, 66, fill="#fff9ec", stroke=GOLD, radius=14)
    txt(p, 410, 528, "Gold edges cross the chosen cut; gray edges stay inside a side.", 12, INK, 600, "middle")
    footer(p, w, h, "This is an algebraic cut-profile identity example, not a tensor-rank or asymptotic lower bound.")
    save("weighted-cut-profile.svg", p)


def orbit_compression() -> None:
    w, h = 1180, 620
    p = header("Orbit-compressed averaging uses distinct decompositions",
               "A finite group may have repeated images of the whole ordered decomposition; average over the distinct orbit.", w, h)
    rect(p, 40, 210, 220, 150, fill="#f2f7ff", stroke=BLUE, sw=2)
    txt(p, 150, 255, "Group G", 21, BLUE, 700, "middle")
    txt(p, 150, 294, "6 elements", 13, MUTED, 500, "middle")
    txt(p, 150, 326, "acts on a 2-term list", 11, MUTED, 500, "middle")
    # group element nodes
    gx=[360,360,360,360,360,360]
    gy=[150,205,260,315,370,425]
    for i,(x,y) in enumerate(zip(gx,gy),1):
        circle(p,x,y,15,fill=BLUE,stroke=WHITE,sw=1)
        txt(p,x,y+4,f"g{i}",9,WHITE,700,"middle")
    line(p,260,285,336,285,BLUE,2,arrow=True)
    # orbit result group boxes
    orbit=[(590,170,"D₁"),(590,285,"D₂"),(590,400,"D₃")]
    for x,y,label in orbit:
        rect(p,x,y,190,66,fill="#f1f8f7",stroke=TEAL,sw=2,radius=12)
        txt(p,x+95,y+39,label,20,TEAL,700,"middle")
    # arrows from group nodes to distinct D results
    mapping=[0,1,2,0,1,2]
    for (x,y),m in zip(zip(gx,gy),mapping):
        ox,oy,_=orbit[m]
        line(p,x+18,y,ox-8,oy+33,"#99a7ba",1.3,arrow=True)
    rect(p, 850, 195, 285, 200, fill="#faf7ff", stroke=PURPLE, sw=2, radius=16)
    txt(p, 875, 237, "Distinct orbit size", 14, MUTED)
    txt(p, 875, 273, "m = 3", 23, PURPLE, 700)
    txt(p, 875, 319, "Original terms n = 2", 13, INK, 600)
    txt(p, 875, 350, "Compressed count mn = 6", 13, TEAL, 700)
    txt(p, 590, 520, "Average each orbit decomposition with coefficient 1/m; the total still reconstructs the fixed target.", 13, NAVY, 600, "middle")
    footer(p, w, h, "Abstract finite-group theorem. A concrete Galois/tree application needs its own action and equivariance maps.")
    save("orbit-compression.svg", p)


def gtc_swaps() -> None:
    w, h = 1240, 650
    p = header("Rank-transposition research: a six-vertex path example",
               "The full edge-difference multiset exposes duplicates and missing ranks; a repair may temporarily lose distinct values.", w, h)
    frames=[
        (55,170,"Initial near-graceful labeling",[0,4,3,1,2,5],[4,1,2,1,3],4),
        (445,170,"After two swaps",[2,4,3,1,5,0],[2,1,2,4,5],4),
        (835,170,"After three swaps",[2,4,3,0,5,1],[2,1,3,5,4],5),
    ]
    for x,y,title,labels,diffs,distinct in frames:
        rect(p,x,y,350,270,fill=PALE,stroke=LINE,radius=16)
        txt(p,x+175,y+34,title,15,NAVY,700,"middle")
        # Path vertices
        base_x=x+35
        yy=y+105
        for i in range(5):
            line(p,base_x+i*56,yy,base_x+(i+1)*56,yy,"#9eacbf",2)
        for i,val in enumerate(labels):
            circle(p,base_x+i*56,yy,18,fill=BLUE,stroke=WHITE,sw=2)
            txt(p,base_x+i*56,yy+5,str(val),13,WHITE,700,"middle")
        txt(p,x+20,y+162,"Labels",10,MUTED,600)
        txt(p,x+20,y+184,"["+", ".join(map(str,labels))+"]",12,INK,600)
        txt(p,x+20,y+215,"Edge differences",10,MUTED,600)
        txt(p,x+20,y+238,"["+", ".join(map(str,diffs))+"]",12,INK,600)
        txt(p,x+310,y+238,f"{distinct}/5",12,TEAL if distinct==5 else GOLD,700,"end")
    line(p,405,305,438,305,GOLD,2.2,arrow=True)
    line(p,795,305,828,305,GOLD,2.2,arrow=True)
    rect(p, 180, 500, 880, 72, fill="#fff9ec", stroke=GOLD, radius=14)
    txt(p,620,529,"Distinct-difference profile:  4  →  3  →  4  →  5",17,GOLD,700,"middle")
    footer(p, w, h, "The example refutes universal one-/two-swap repair and monotone-plateau heuristics; it does not refute the GTC.")
    save("gtc-rank-transpositions.svg", p)


def operation_matrices() -> None:
    w,h=1120,560
    p=header("Homogeneous operations are matrix actions",
              "A single pair representation handles finite values and exceptional coordinates without denominator charts.",w,h)
    rows=[
        ("Addition","[[d,c],[0,d]]","(ad+bc, bd)",BLUE),
        ("Subtraction","[[d,−c],[0,d]]","(ad−bc, bd)",TEAL),
        ("Multiplication","[[c,0],[0,d]]","(ac, bd)",PURPLE),
        ("Division","[[d,0],[0,c]]","(ad, bc)",GOLD),
        ("Reciprocal","[[0,1],[1,0]]","(b, a)",RED),
        ("Negation","[[-1,0],[0,1]]","(−a, b)",NAVY),
    ]
    x0,y0=75,135
    widths=[245,360,340]
    txt(p,x0,y0,"Operation",13,MUTED,700)
    txt(p,x0+widths[0]+20,y0,"Matrix acting on p",13,MUTED,700)
    txt(p,x0+widths[0]+widths[1]+40,y0,"Raw homogeneous output",13,MUTED,700)
    for i,(name,matrix,out,col) in enumerate(rows):
        yy=y0+47+i*58
        rect(p,x0-10,yy-24,970,46,fill=WHITE if i%2 else PALE,stroke=LINE,radius=8,sw=1)
        txt(p,x0+5,yy+5,name,14,col,700)
        txt(p,x0+widths[0]+20,yy+5,matrix,14,INK,600)
        txt(p,x0+widths[0]+widths[1]+40,yy+5,out,14,INK,600)
    rect(p,75,520,970,32,fill="#f1f8f7",stroke=TEAL,radius=8)
    txt(p,560,541,"Composition:  Tₘ(Tₙ(p)) = Tₘₙ(p)",13,TEAL,700,"middle")
    footer(p,w,h,"Matrices may depend on operands evaluated at subexpressions; preserve guards and selected intermediate outputs.")
    save("homogeneous-operation-matrices.svg",p)


def main() -> None:
    OUT.mkdir(parents=True, exist_ok=True)
    foundations_map()
    projective_wheel()
    graph_closure()
    topn_example()
    tensor_diagram()
    weighted_cut()
    orbit_compression()
    gtc_swaps()
    operation_matrices()
    generated = sorted(x.name for x in OUT.glob("*.svg"))
    print(f"Generated {len(generated)} SVG figures in {OUT}")
    for name in generated:
        print(f"  {name}  ({(OUT/name).stat().st_size} bytes)")


if __name__ == "__main__":
    main()