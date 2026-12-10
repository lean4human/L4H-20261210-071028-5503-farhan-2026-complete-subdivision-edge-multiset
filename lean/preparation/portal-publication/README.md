# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Edge multiset dimension of once-subdivided complete graphs (Farhan et al., Problem 24)

## Original statement

    Let $n\ge 3$ be an integer. Form $G=K_n^1$ by inserting one new vertex into every edge of the complete graph $K_n$. For a landmark set $S\subseteq V(G)$ and an edge $e=\{u,v\}\in E(G)$, let $M_S(e)$ be the multiset consisting of $\min\{d_G(z,u),d_G(z,v)\}$ for each $z\in S$, where $d_G$ is shortest-path distance in $G$. Each landmark contributes one entry, so repeated distances retain their multiplicities.
    
    The edge multiset dimension $\operatorname{edim}_m(G)$ is the smallest cardinality of a landmark set $S$ for which the multisets $M_S(e)$ are pairwise distinct over all edges $e\in E(G)$. It is $\infty$ if no such set exists.
    
    Is $\operatorname{edim}_m(K_n^1)=\infty$ for every integer $n\ge 3$? Equivalently, must every $S\subseteq V(K_n^1)$ give two distinct edges $e,f$ of $K_n^1$ with $M_S(e)=M_S(f)$?

## Source or original work

    Mohammad Farhan, Sandi Klavžar, Dorota Kuziak, Ismael G. Yero, Multiset resolvability parameters in graphs: A survey with new results and open problems, arXiv:2607.10311v1 (2026). §7.4, Problem 24, printed and PDF p. 27. The edge multiset dimension and the subdivision are defined in §6.1, pp. 20–21.

## Definitions and assumptions

    The graph is the finite, connected, simple graph $K_n^1$ for an integer $n\ge 3$. The landmark set may be any subset of its full vertex set, which includes all original vertices and all inserted vertices.
