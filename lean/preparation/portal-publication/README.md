# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Unbounded total rainbow connection with bounded arc and vertex parameters (Lei–Liu–Magnant–Shi, Problem 10, first question)

## Original statement

    Is there an infinite family $\mathcal D$ of finite simple strongly connected digraphs on which $\overrightarrow{\mathrm{trc}}(D)$ is unbounded and $\max\{\overrightarrow{\mathrm{rc}}(D),\overrightarrow{\mathrm{rvc}}(D)\}$ is uniformly bounded?
    
    Equivalently, is there an integer $B\ge 1$ such that for every integer $M\ge 0$ there is such a digraph $D$ with $\overrightarrow{\mathrm{rc}}(D)\le B$, $\overrightarrow{\mathrm{rvc}}(D)\le B$ and $\overrightarrow{\mathrm{trc}}(D)>M$?

## Source or original work

    Hui Lei, Henry Liu, Colton Magnant and Yongtang Shi, Total rainbow connection of digraphs, arXiv:1701.04283v2 (2017). §2, Problem 10, first question, printed p. 11 (PDF p. 11). Section 1, pp. 1–3, gives the digraph and colouring conventions.

## Definitions and assumptions

    A digraph has no loops or repeated arcs. Both opposite arcs between two vertices are allowed. Each parameter is the least palette size for which every ordered vertex pair is joined by a directed path satisfying its rainbow condition.
    
    For $\overrightarrow{\mathrm{rc}}(D)$, colour the arcs and require pairwise distinct colours on the path's arcs. For $\overrightarrow{\mathrm{rvc}}(D)$, colour the vertices and require pairwise distinct colours on the path's internal vertices. For $\overrightarrow{\mathrm{trc}}(D)$, colour the arcs and vertices from one palette and require pairwise distinct colours across the path's arcs and internal vertices together. The paths are ordinary directed paths. The arc and vertex conditions may use different paths for the same ordered pair.
