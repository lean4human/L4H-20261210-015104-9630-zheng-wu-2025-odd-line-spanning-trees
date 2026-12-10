# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Zheng–Wu’s line-graph question on odd spanning trees

## Original statement

    Let $F$ be a finite undirected simple graph, and write $m=|E(F)|$. At each vertex of $F$, partition its incident edges into nonempty blocks. Tag each block with its root vertex. Form a graph $T$ whose vertices are the tagged blocks by joining, for each edge $uv$ of $F$, the block containing $uv$ at $u$ to the block containing $uv$ at $v$.
    
    Prove that $L(F)$ has an odd spanning tree if and only if $m$ is positive and even and there is a choice of the partitions for which $T$ is a tree and the following holds. For every vertex $b$ of $T$ of degree at least two, the induced graph $T-b$ has at least two connected components of odd order.

## Source or original work

    Jingyu Zheng and Baoyindureng Wu, Odd spanning trees of a graph, arXiv:2503.17676v1 (22 March 2025). §5(2), p. 17 (PDF page 17), final sentence, “More specifically, when does a line graph have an odd spanning tree?”

## Definitions and assumptions

    The vertices of the line graph $L(F)$ are the edges of $F$, and two distinct edges are adjacent in $L(F)$ exactly when they share an endpoint in $F$. An odd spanning tree is a nonempty connected acyclic spanning subgraph in which every vertex has odd degree. The root graph $F$ may be disconnected and may have isolated vertices. An isolated vertex contributes the empty partition.
