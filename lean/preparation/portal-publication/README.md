# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barker’s formulas and the empirical recurrence for OEIS A233257

## Original statement

    For each positive integer $n$, let $a(n)$ count the following $2\times n$ arrays $u$ with entries in $\{0,1,2,3,4,5\}$, indexed by $0\le r<2$ and $0\le j<n$.
    
    - The top left entry is $u_{0,0}=0$.
    - For each $0\le j<n-1$, the horizontal pairs $(u_{r,j},u_{r,j+1})$ for $r\in\{0,1\}$ and the antidiagonal pair $(u_{0,j+1},u_{1,j})$ must have distinct entries whose sum is different from $5$.
    - Read the top row from left to right and then the bottom row from left to right. Every occurrence of $2$, $3$ or $4$ must have an earlier $1$, and every occurrence of $3$ must also have an earlier $2$. Some digits may be absent.
    
    Establish Barker’s two conjectures and the empirical recurrence recorded in OEIS A233257. The ordinary generating function is
    $$
    \sum_{n\ge1}a(n)x^n=\frac{x(3-38x+88x^2)}{(1-4x)(1-12x)}.
    $$
    For every integer $n\ge2$, the closed form is
    $$
    a(n)=\frac{2^{2n-3}(4\cdot3^n+9)}{9}.
    $$
    For every integer $n\ge4$, the recurrence is
    $$
    a(n)=16a(n-1)-48a(n-2).
    $$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A233257 (6 December 2013), with Colin Barker’s conjectures of 11 October 2018. OEIS A233257, FORMULA, “Conjectures from Colin Barker, Oct 11 2018” (generating function and closed form), and the immediately preceding “Empirical” recurrence. The array and indexing are given in NAME and OFFSET.

## Definitions and assumptions

    The sequence starts at $n=1$. Its extension to $n=0$ has $a(0)=0$ because the empty array has no top left entry. The generating function is interpreted in $\mathbb{Z}[[x]]$, where both denominator factors are units. The recurrence uses integer subtraction.
