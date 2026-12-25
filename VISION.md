# The HPG vision

## A mathematical framework for understanding structured systems

Homogeneous Profile Geometry (HPG) begins with a recurring mathematical problem: a system may have many possible internal states, many representations, and many interacting constraints, yet only some properties need to be identified or certified.

The central challenge is to understand the structure of those possibilities exactly.

HPG aims to develop a reusable language for answering questions about:

- what information distinguishes two states;
- which constraints create hidden dependencies;
- how many independent degrees of freedom remain;
- which properties survive symmetry and changes of representation;
- what exact bounds govern uncertainty, resources, or optimization;
- how mathematical conclusions can be independently verified.

The ambition is not to collect unrelated tricks. It is to discover structural principles that apply across different mathematical settings.

## From identification to structure

The HPG v21 foundation studies robust identification, adaptive experiments, shared parameter laws, and exact calibration costs. The curated HPG v22 public release adds formalized work on weighted routing, tensor relations and kernels, finite group-orbit compression, algebraic systems, weighted cut profiles, and triangle inequalities. The v22 theorem catalogue and limitations register distinguish unconditional results from conditional statements and research-only material.

These results illustrate a common method: define the admissible explanations, characterize when two explanations can produce the same observations, and derive an exact condition for guaranteed identification.

The broader programme asks what happens when the objects being identified are themselves structured:

- collections of subspaces and their intersections;
- sums of interacting tensor components;
- finite graphs, trees, and networks;
- algebraic families with symmetry;
- quadratic forms and spectral constraints;
- computational systems with redundant or dependent components.

The goal is to move from isolated identification theorems toward a general theory of structure, dependence, invariance, and exact bounds.

## The research pillars

### 1. Generality across finite systems

A theorem should hold for every admissible finite size and whole-number parameter, not merely a list of tested examples. Boundary cases—including empty, singleton, and degenerate cases—must be handled explicitly or excluded by stated hypotheses.

### 2. Exact dependency and representation analysis

HPG seeks methods for identifying which components contribute independent information and which are constrained by the others. The long-term target is exact structural and dimension analysis, including multi-component and tensor settings.

### 3. Symmetry, invariants, and algebraic structure

Many systems contain equivalent configurations. HPG aims to characterize when symmetry can reduce a problem, preserve a desired property, or support an exact algebraic representation.

### 4. Positivity, spectral structure, and optimization

The programme investigates mathematical certificates and sharp bounds for structured optimization problems. A theorem must state the precise conditions under which a positivity or spectral conclusion follows.

### 5. Efficient algorithms from mathematical structure

The intended computational direction is to exploit proven structure—such as sparsity, symmetry, decompositions, and canonical forms—to reduce unnecessary work. An algebraic identity alone is not an efficiency result; algorithmic claims require complexity analysis and reproducible benchmarks.

### 6. Formal verification as part of publication

The long-term standard is to connect important written theorems to machine-checkable Lean declarations, independent imports, pinned dependencies, and explicit axiom audits. Formal verification should clarify exactly what has been proved, not serve as decoration.

## Why AI is a possible application

AI systems contain interacting representations, specialized components, optimization procedures, uncertain observations, and claims that may need verification. Those features create mathematical questions about dependency, redundancy, information flow, stability, and correctness.

HPG could eventually contribute tools for:

- analyzing whether model components represent overlapping or independent information;
- studying coordination and resource allocation across specialized modules;
- deriving guarantees for restricted mathematical or computational operations;
- building proof-aware systems that distinguish verified conclusions from plausible proposals.

This is a research direction, not an existing performance claim. HPG is not itself an AI model, and no claim of improved model accuracy, efficiency, or reasoning should be made without a reproducible comparison against appropriate baselines.

## What HPG is—and is not

HPG is:

- a mathematical research programme;
- a proof-first approach to structured systems;
- a growing collection of exact theorems and formalizations;
- an effort to connect abstract structure with useful computation.

HPG is not currently:

- a finished universal theory;
- a replacement for established mathematics without comparative proof;
- a claim that every research direction listed here is solved;
- an experimentally validated AI architecture.

## The standard of progress

Progress means more than producing a plausible formula or passing a small test.

A result should have:

1. precise definitions and domains;
2. complete quantifiers and assumptions;
3. a proof that covers all stated cases;
4. explicit boundary-case treatment;
5. an accurate account of prior work and novelty;
6. a Lean correspondence when formal verification is claimed;
7. reproducible computational evidence when efficiency or application is claimed.

The public repository now contains two reproducible Lean projects: the HPG v21 baseline under [formal/](formal/README.md) and the HPG v22 package under [v22/lean/](v22/lean/README.md). The v22 package includes 18 registered core source roots, 8 independent import-check fixtures, and 8 separately marked GTC research modules. The full historical master dossier and internal R20 audit archive remain private. New results belong in the established catalogue only after they meet the relevant mathematical and verification standards.

## The destination

The long-term destination is a mathematical toolkit that can take a structured problem, expose its dependencies and invariants, determine exact limits and guarantees, and produce conclusions that can be checked independently.

That destination is ambitious. The way to reach it is deliberately conservative: publish what is proved, label what is conditional, preserve what remains open, and make every important claim inspectable.
