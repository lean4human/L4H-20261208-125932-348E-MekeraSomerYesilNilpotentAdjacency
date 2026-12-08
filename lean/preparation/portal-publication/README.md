# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mekera, Somer and Yeşil’s question on nilpotent adjacency in annihilator digraphs

## Original statement

    Let $R$ be an associative ring with noncommutative multiplication. A multiplicative identity is optional. The vertices of its annihilator digraph $\overrightarrow{\mathrm{AG}}(R)$ are the nonzero elements $z$ for which some $t\ne 0$ in $R$ satisfies $zt=0$ or $tz=0$.
    
    For distinct vertices $x,y$, there is an arc $x\to y$ if and only if some $t\in R$ satisfies
    $$
    t(xy)=0,\quad tx\ne 0,\quad ty\ne 0.
    $$
    or some $t\in R$ satisfies
    $$
    (xy)t=0,\quad xt\ne 0,\quad yt\ne 0.
    $$
    
    Must every pair of distinct nonzero nilpotent elements $x,y$ be adjacent, meaning that at least one of the arcs $x\to y$ and $y\to x$ exists?

## Source or original work

    Mekera, Somer and Yeşil, arXiv:2608.09243v2, §7, p. 17, second paragraph. Section 2 defines the vertices and Definition 4.1 defines the arcs.

## Definitions and assumptions

    An element $x$ is nilpotent if $x^m=0$ for some integer $m\ge 1$. The exponents for the two elements may differ. The last nonzero power of a nonzero nilpotent is a nonzero annihilator, so each such element is a vertex. The Lean target uses carriers in Type and represents exponent $n+1$ by index $n\in\mathbb{N}$.
