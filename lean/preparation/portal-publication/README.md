# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Polynomial-time computation of a maximum paired coalition partition

## Original statement

    Does there exist a deterministic algorithm that, for every finite simple undirected graph $G$, returns a paired coalition partition with the maximum possible number of parts when one exists, and reports that none exists otherwise? The same algorithm must halt on every input and use at most $c(1+L)^d$ steps for some fixed constants $c,d\in\mathbb{N}$, where $L$ is the length of the encoded input.
    
    A vertex set $S$ is paired dominating if every vertex lies in $S$ or has a neighbor in $S$, and the induced subgraph $G[S]$ has a perfect matching. Two disjoint vertex sets $A$ and $B$ form a paired coalition if neither is paired dominating and $A\cup B$ is paired dominating. A paired coalition partition divides the vertex set into nonempty, pairwise disjoint parts. Each part has a distinct partner in the same partition with which it forms a paired coalition. The order of the partition is its number of parts. The paired coalition number $\operatorname{PC}(G)$ is this maximum order, with value zero when no such partition exists.

## Source or original work

    Samadzadeh, Mojdeh and Nadimi, Paired coalition in graphs, 2024, Section Six, page twenty, the polynomial time question in Problem Six.

## Definitions and assumptions

    Use the full adjacency matrix of $G$, preceded by a unary vertex count, as the input encoding. The Lean target uses a deterministic single-tape Turing machine. Its output has a flag for whether a partition exists. When one exists, the machine encodes the number of parts and gives one row of membership bits for each part.
