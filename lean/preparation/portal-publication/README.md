# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The balanced book as the eventual unique second Zagreb maximizer (Wang–Newton–Wang, Conjecture 6.1)

## Original statement

    For every integer \(q\ge 3\), does there exist an integer \(N\ge q+2\) such that, for every integer \(n\ge N\), the balanced book \(H_{n,q}\) is the unique maximizer up to isomorphism of the second Zagreb spectral radius among connected simple graphs of order \(n\) with cyclomatic number \(q\)?
    
    The Lean target asserts that \(H_{n,q}\) has order \(n\), is connected and has cyclomatic number \(q\), and that every graph \(G\) in the comparison class satisfies
    \[
    \rho(G)\le \rho(H_{n,q}), \qquad
    \rho(G)=\rho(H_{n,q}) \ \Longleftrightarrow\ G\cong H_{n,q}.
    \]

## Source or original work

    Juan Wang, Tony Newton, and Genjie Wang, The Maximum Second Zagreb Spectral Radius of Trees, Unicyclic Graphs and Bicyclic Graphs, arXiv:2611.05057v2 (2026). DOI 10.48550/arXiv.2611.05057. §6, Conjecture 6.1, printed p. 15.

## Definitions and assumptions

    All graphs are finite and simple. For a connected graph \(G\) with \(n\) vertices and \(m\) edges, its cyclomatic number is \(m-n+1\). If \(A(G)\) is its adjacency matrix and \(D(G)\) its diagonal degree matrix, then its second Zagreb matrix is \(Z(G)=D(G)A(G)D(G)\). Its \((u,v)\)-entry is \(d_ud_v\) on an edge and zero otherwise. Write \(\rho(G)\) for the largest eigenvalue of \(Z(G)\), which equals its spectral radius because the matrix is nonnegative and symmetric.
    
    To form \(H_{n,q}\) for \(n\ge q+2\), take two adjacent spine vertices and \(q\) independent vertices each adjacent to both spine vertices. Attach \(\lceil(n-q-2)/2\rceil\) new leaves to the first spine vertex and \(\lfloor(n-q-2)/2\rfloor\) new leaves to the second. The Lean comparison uses graphs on \(\mathrm{Fin}(n)\), which labels every graph of order \(n\).

## Source attribution

Authors: Juan Wang, Tony Newton, Genjie Wang

Location: arXiv:2611.05057v2, §6, Conjecture 6.1 (printed p. 15). The graph H_{n,q} is defined in §1 (printed p. 2).

Wang, Newton, and Wang establish the extremal classification for q = 0, 1, 2 in Theorem 1.1. The fixed TrureTuring theorem balancedHubGraph_unique_maximizer proves feasibility, maximality, and uniqueness up to isomorphism for every q ≥ 3 and every n ≥ 10^14(q+1)^2.

Previous manuscript commit: `bdafeb33a23160124bb61587af43b271daee7d27`

## 中文题面

对每个整数 \(q\ge 3\)，是否存在整数 \(N\ge q+2\)，使得对每个整数 \(n\ge N\)，在所有 \(n\) 阶、圈秩为 \(q\) 的连通简单图中，平衡书图 \(H_{n,q}\) 是第二 Zagreb 谱半径的唯一极大图，其中唯一性按图同构计？

Lean 目标断言 \(H_{n,q}\) 有 \(n\) 个顶点、连通且圈秩为 \(q\)，并且比较类中的每个图 \(G\) 都满足
\[
\rho(G)\le \rho(H_{n,q}), \qquad
\rho(G)=\rho(H_{n,q}) \ \Longleftrightarrow\ G\cong H_{n,q}.
\]
