# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Erdős’s conjectured bound on unit equilateral triangles in six dimensions

## Original statement

    Is it true that, for every positive integer $n$, a set of $3n$ distinct points in six-dimensional Euclidean space determines at most $n^3$ equilateral triangles of side length one?

## Source or original work

    Paul Erdős, On Some Problems of Elementary and Combinatorial Geometry (1975), Section 2, page 104.

## Definitions and assumptions

    A triangle is an unordered three-element subset of the point set. All three pairwise Euclidean distances must be exactly $1$.

## Source attribution

Authors: Paul Erdős

Location: Section 2, page 104, the specific six-dimensional unit-equilateral-triangle question in the paragraph following the area question.

Erdős credits Lenz’s construction for the original lower bound. The counterexample uses six scaled coordinate basis vectors. The same inequality also fails for arbitrarily large point sets by choosing a unit chord in one of the Lenz circles.

Previous manuscript commit: `cae77b8613239cd03cfa82b0514982b4fdf055ee`

## 中文题名

埃尔德什的六维单位等边三角形计数上界猜想

## 中文题面

对每个正整数 $n$，六维欧氏空间中任意 $3n$ 个不同点所确定的边长为一的等边三角形是否至多有 $n^3$ 个？

## 中文假设

三角形按点集的无序三元素子集计数，三个点对的欧氏距离都须恰好为 $1$。

## 中文来源说明

Paul Erdős，《初等与组合几何中的若干问题》，1975 年，第 2 节第 104 页。

## Mathematical value

The target records the specific proposed upper bound with a fixed side length and dimension. A finite counterexample decides the conjecture.

## 中文价值说明

这个目标固定单位边长、空间维数和原文提出的数量上界。一个有限点集即可检验并否证该猜想。
