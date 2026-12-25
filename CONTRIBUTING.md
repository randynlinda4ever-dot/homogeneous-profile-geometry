# Contributing to HPG

HPG values precise statements, complete proofs, and a clear account of what has been verified.

## Mathematical submissions

A proposed result should include:

1. **Definitions and domain.** State the objects, admissible inputs, and all assumptions.
2. **Quantifiers.** Make the ranges of every natural-number parameter and finite-system size explicit.
3. **Exact statement.** Distinguish necessary conditions, sufficient conditions, and equivalences.
4. **Proof.** Give a complete argument, including boundary cases and degenerate configurations.
5. **Verification map.** Identify the Lean declarations that correspond to the result and state exactly what was checked.
6. **Limitations.** Record any hypotheses needed for the conclusion and avoid claims that go beyond them.

## Generality

A result involving a parameter n should hold for every admissible whole-number value of n, unless a different range is explicitly part of the theorem. A proof for a fixed example, a finite search, or a bounded numerical range is useful evidence but is not a proof of an unrestricted statement.

## Presentation

Use consistent notation, define symbols before use, and make the proof independently readable. In published Markdown, write equations with ordinary Unicode symbols (for example ∀, ∈, ≠, ≤, ⇒, ℕ, ℝ, ∑, and ∏), using Unicode subscripts and superscripts where available. Do not use dollar-delimited math or backslash-prefixed LaTeX commands. Separate mathematical guarantees from implementation details and empirical measurements. Cite relevant prior work and distinguish an extension of an existing result from a new theorem.

## Independent review workflow

For a complete repository map, recommended reading order, Lean reproduction commands, mathematical audit checklist, and review-report format, see the [independent human review guide](REVIEW_GUIDE.md).

## Review standard

Before publication, check the statement, proof, notation, examples, Lean correspondence, and rendered Markdown. Corrections should be made transparently, with the affected theorem and verification status updated together.
