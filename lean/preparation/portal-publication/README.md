# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin’s order-20 recurrence conjecture for three-column binary arrays (OEIS A240514)

## Original statement

    For each positive integer $n$, let $a(n)$ count the $n\times3$ arrays of $0$ and $1$ whose upper-left entry is $0$ and in which each cell agrees in value with a number of neighbors different from two. Neighbors are the cells immediately above, below, to the left, or to the right that lie within the array.
    
    Does the following recurrence hold for every integer $n\ge 21$?
    
    $$
    \begin{aligned}
    a(n)={}&4a(n-1)-3a(n-2)-2a(n-3)+2a(n-4)+2a(n-5)\\
    &-7a(n-6)-8a(n-7)+15a(n-8)+4a(n-9)-8a(n-10)\\
    &-4a(n-11)+15a(n-12)+8a(n-13)-7a(n-14)-2a(n-15)\\
    &+2a(n-16)+2a(n-17)-3a(n-18)-4a(n-19)-a(n-20).
    \end{aligned}
    $$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A240514. OEIS A240514, revision 6, FORMULA, the line beginning “Empirical: a(n) = 4*a(n-1)”. NAME gives the array rule and OFFSET (1,1) gives the first index. https://oeis.org/A240514

## Definitions and assumptions

    The rows and columns have fixed positions. The grid has open boundaries. The first entry in row-major order is $0$, and occurrence of $1$ is optional. The sequence starts at index $1$. The recurrence is an equality in $\mathbb{Z}$.
