# Exact nesting near unions of stars in the Kleitman-West problem

**Robin Gounder** (Vaionex Corporation) and **Samuel Schmidt** (Vaionex Corporation and Cornell University)  
Research preprint · 30 December 2026 · [v1.1.0](https://github.com/Kohze/kleitman-west-star-unions/releases/tag/v1.1.0) · [Correspondence](mailto:robin@vaionex.com)

[PDF](https://github.com/Kohze/kleitman-west-star-unions/releases/download/v1.1.0/Exact-Nesting-Near-Unions-of-Stars.pdf) · [LaTeX](https://github.com/Kohze/kleitman-west-star-unions/blob/v1.1.0/Exact-Nesting-Near-Unions-of-Stars.tex) · [BibTeX](https://github.com/Kohze/kleitman-west-star-unions/blob/v1.1.0/Exact-Nesting-Near-Unions-of-Stars.bib) · [Download all files](https://github.com/Kohze/kleitman-west-star-unions/releases/download/v1.1.0/Exact-Nesting-Near-Unions-of-Stars-source.zip)

At fixed rank we prove exact nesting around the size of the family of all sets meeting a prescribed set of points. Both the allowable proportion of prescribed points and the window in units of n to the power r−1 are explicit. The edge deficit bounds the number of replacements needed to reach a nested family.

The nesting argument is self-contained and gives conservative constants. The application to signed orders uses Theorem 1.8 of Das, Gan and Sudakov and holds at every fixed rank at least four for sufficiently large ground sets.

## Changes in v1.1.0

Updates source and verification references for this edition. The mathematical statements are unchanged. [Previous edition](https://github.com/Kohze/kleitman-west-star-unions/releases/tag/v1.0.0).

## Formal checks

The Lean module checks the spectral arithmetic, star increments, the coarse comparison, the exchange estimate and the row identities. The selection and counting arguments remain written proofs.

[UnionStars.lean](https://github.com/Kohze/kleitman-west-star-unions/blob/v1.1.0/lean/UnionStars.lean) (16)

The [Lean log](https://github.com/Kohze/kleitman-west-star-unions/blob/v1.1.0/evidence/lean.txt) records 16 axiom reports, module source hashes and the kernel replay. The formalized declarations cover selected steps.

## Reproduce the checks

First check the unmodified source archive from its top-level directory with `python -B verify.py`. This verifies the manifest and the recorded reports. Use a fresh copy for the remaining commands because some regenerate files. Use Python 3.11 with assertions enabled. The numerical checks use only the standard library.

```text
python -B checks/star_nesting.py
```

The Python script checks individual combinatorial and spectral identities on small slices, and compares an explicit family with the signed recursion at rank four. These examples give no finite cutoff for the asymptotic application.

To repeat the kernel replay, use Lean 4.34.1 with a [built Mathlib checkout](https://github.com/leanprover-community/mathlib4/tree/d13f23b723b8a846827a245b89c10fc7d3f11612) including dependencies in .lake/packages. The optional argument `--prefix` accepts the Lean installation directory containing bin.

```text
python -B checks/replay.py --mathlib PATH_TO_BUILT_MATHLIB
```

## Build the paper

Run the following command three times with a TeX installation including newtx and microtype.

```text
pdflatex -interaction=nonstopmode -halt-on-error Exact-Nesting-Near-Unions-of-Stars.tex
```

## Generative AI disclosure

OpenAI Codex contributed substantially to the mathematical development, checking, literature search, writing, formalization and numerical tests. This preprint awaits independent mathematical and author review.
