# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Arndt’s OEIS A293452 torus column sandpile conjecture (corrected index)

## Original statement

    For each integer $n\ge 2$, take an $n\times 1$ torus with sites $(i,0)$, where $i$ is taken modulo $n$. Initially each site has four grains except for the sink $(0,0)$, which starts empty and absorbs all grains sent to it.
    
    A legal toppling chooses a site $(i,0)$ holding at least four grains, removes four grains from it, and sends one grain to each of $(i-1,0)$, $(i+1,0)$, $(i,0)$, and $(i,0)$. Count all four occurrences, including coincidences. A configuration is stable if every site holds fewer than four grains.
    
    Show that there exists a legal toppling sequence from the initial configuration to a stable configuration, and that every such sequence has length
    $$
    T(n,1)=A023855(n-1)=\sum_{j=1}^{\lfloor n/2\rfloor} j(n-j).
    $$
    
    The OEIS entry prints $A023855(n)$. Its EXAMPLE gives $T(2,1)=1$, whereas $A023855(2)=2$. The formula above uses the corrected index.

## Source or original work

    Joerg Arndt, OEIS A293452 (2017), FORMULA and EXAMPLE. The toppling rule is specified in OEIS A249872.

## Definitions and assumptions

    The column has length $n\ge 2$, with one sink and four grains initially at each other site. Neighbor occurrences are counted with multiplicity, including the two horizontal occurrences at the same site when $n=2$.
