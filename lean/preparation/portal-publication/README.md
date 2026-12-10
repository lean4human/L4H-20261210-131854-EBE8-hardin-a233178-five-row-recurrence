# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin’s empirical recurrence for the five-row arrays of OEIS A233178

## Original statement

    For each positive integer $n$, let $a(n)$ be the number of $5\times n$ arrays $x=(x_{i,j})$ with entries in $\{0,1,2,3,4,5\}$, indexed by $0\le i<5$ and $0\le j<n$, that satisfy all of the following conditions.
    
    - The top-left entry is $x_{0,0}=0$.
    - Whenever $(i,j)$ and $(i',j+1)$ are cells and $|i-i'|\le 1$, their entries are unequal and their sum is different from $5$.
    - In increasing order of $in+j$, each occurrence of $2$, $3$ or $4$ has an earlier $1$, and each occurrence of $3$ also has an earlier $2$. Values may be absent.
    
    Does the following equality in $\mathbb{Z}$ hold for every integer $n>11$?
    $$
    \begin{aligned}
    a(n)={}&192\,a(n-1)+31744\,a(n-2)\\
    &-3178496\,a(n-3)-170917888\,a(n-4)\\
    &+13992198144\,a(n-5)+99857989632\,a(n-6)\\
    &-17660905521152\,a(n-7)+211106232532992\,a(n-8)\\
    &+2533274790395904\,a(n-9)-40532396646334464\,a(n-10).
    \end{aligned}
    $$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A233178 (entry dated 5 December 2013), revision 6, NAME and FORMULA.

## Definitions and assumptions

    The count is defined at positive integer widths. The recurrence is tested for $n>11$, with signed arithmetic in $\mathbb{Z}$.
