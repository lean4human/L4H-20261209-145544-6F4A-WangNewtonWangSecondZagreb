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

Location: Section Six, Conjecture Six Point One, on printed page fifteen of arXiv:2611.05057v2. Section One on printed page two defines the balanced book.

In Theorem One Point One, Juan Wang, Tony Newton, and Genjie Wang classify the extremal graphs for cyclomatic numbers zero, one, and two. A theorem by the Trureturing contributors in the fixed revision proves that for every fixed cyclomatic number of at least three, the balanced book belongs to the comparison class and maximizes the second Zagreb spectral radius, with equality exactly up to graph isomorphism. The theorem applies whenever the order is at least ten to the fourteenth power multiplied by the square of one more than the cyclomatic number.

Previous manuscript commit: `c0a96e2c552230b06caa36bc6ac9d4c8b2e666ca`

## 中文题面

对每个整数 \(q\ge 3\)，是否存在整数 \(N\ge q+2\)，使得对每个整数 \(n\ge N\)，在所有 \(n\) 阶、圈秩为 \(q\) 的连通简单图中，平衡书图 \(H_{n,q}\) 是第二 Zagreb 谱半径的唯一极大图，其中唯一性按图同构计？

Lean 目标断言 \(H_{n,q}\) 有 \(n\) 个顶点、连通且圈秩为 \(q\)，并且比较类中的每个图 \(G\) 都满足
\[
\rho(G)\le \rho(H_{n,q}), \qquad
\rho(G)=\rho(H_{n,q}) \ \Longleftrightarrow\ G\cong H_{n,q}.
\]

## Mathematical value

The conjecture asks whether, for every fixed cyclomatic number of at least three, the balanced book is the unique maximizer up to graph isomorphism of the second Zagreb spectral radius among connected simple graphs once the order is sufficiently large.

## 中文价值说明

这个猜想考察对每个至少为三的固定圈秩，阶数充分大时，平衡书图是否总是第二 Zagreb 谱半径唯一的极大图，唯一性按图同构计。
