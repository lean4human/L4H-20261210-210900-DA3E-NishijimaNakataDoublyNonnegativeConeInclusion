# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Nishijima–Nakata conjecture on generalized doubly nonnegative cone inclusion

## Original statement

    Prove that for every direct product $K$ of a nonnegative orthant and finitely many second-order cones, the Nishijima–Nakata generalized doubly nonnegative cone is contained in the Burer–Dong generalized doubly nonnegative cone.
    $$
    \mathrm{DNN}^{\mathrm{NN}}(K)\subseteq\mathrm{DNN}^{\mathrm{BD}}(K).
    $$

## Source or original work

    Mitsuhiro Nishijima and Kazuhide Nakata, Generalizations of doubly nonnegative cones and their comparison, Journal of the Operations Research Society of Japan 67 (2024). DOI 10.15807/jorsj.67.84. arXiv:2204.12119v4, Section 5.1, Conjecture 5.1, p. 24.

## Definitions and assumptions

    Let $p,r,k_1,\ldots,k_r$ be nonnegative integers. Put $n=p+\sum_{j=1}^r(k_j+1)$ and
    $$
    K=\mathbb R_+^p\times\prod_{j=1}^r
    \bigl\{(t,z)\in\mathbb R\times\mathbb R^{k_j}:\|z\|_2\le t\bigr\}.
    $$
    A block with $k_j=0$ is a nonnegative half-line. Define the Jordan square $q$ by squaring each orthant coordinate and mapping each second-order block $(t,z)$ to $(t^2+\|z\|_2^2,2tz)$.
    
    Write $\mathbb S^n$ for the real symmetric matrices, $\mathbb S_+^n$ for the positive semidefinite ones, and $\Sigma_{n,4}$ for the convex hull of squares of homogeneous real quadratic polynomials in $n$ variables. Define the zeroth approximation and its trace dual by
    $$
    \begin{aligned}
    \mathcal K_{\mathrm{NN},0}(K)
      &=\{A\in\mathbb S^n:q(x)^{\mathsf T}Aq(x)\in\Sigma_{n,4}\},\\
    \mathrm{DNN}^{\mathrm{NN}}(K)
      &=\{X\in\mathbb S^n:\operatorname{tr}(XA)\ge0
           \text{ for every } A\in\mathcal K_{\mathrm{NN},0}(K)\}.
    \end{aligned}
    $$
    Here membership in $\Sigma_{n,4}$ is a condition on the polynomial in $x$. Let $K^*$ be the dual under the standard Euclidean inner product and let $\operatorname{Ext}(K^*)$ be the set of its nonzero extreme ray generators. The BD-type cone is
    $$
    \mathrm{DNN}^{\mathrm{BD}}(K)
      =\{X\in\mathbb S^n_+:Xs\in K
           \text{ for every }s\in\operatorname{Ext}(K^*)\}.
    $$

## Source attribution

Authors: Mitsuhiro Nishijima, Kazuhide Nakata

Location: arXiv:2204.12119v4, Section 5.1, Conjecture 5.1, p. 24

Nishijima and Nakata posed the conjecture and proved the single second-order cone case in Proposition 4.12. The BD-type cone is due to Burer and Dong. The pinned Trureturing Blueprint records a Lean proof for products.

Previous manuscript commit: `f3da4c6a3ad609c69186764e98ab216040af0648`

## 中文题面

证明对任意由非负正交锥与有限个二阶锥组成的直积 $K$，Nishijima–Nakata 型广义双重非负锥包含于 Burer–Dong 型广义双重非负锥，即
$$
\mathrm{DNN}^{\mathrm{NN}}(K)\subseteq\mathrm{DNN}^{\mathrm{BD}}(K).
$$
