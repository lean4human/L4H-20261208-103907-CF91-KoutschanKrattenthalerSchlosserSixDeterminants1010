# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Koutschan–Krattenthaler–Schlosser Conjecture 23, equation (10.10), on six shifted determinants

## Original statement

    For every integer $n\ge 3$, prove the following chain of six quantities is equal.
    
    $$
    \begin{aligned}
    G_{3,0,3,3}(n)
    &=\frac{2}{3}G_{0,1,-2,-4}(n+1)
    =-\frac{1}{672}G_{1,3,-2,-8}(n+1)\\
    &=\frac{1}{63}G_{5,4,3,-5}(n)
    =\frac{4}{1002001}G_{6,6,3,-9}(n)\\
    &=-\frac{8}{5}G_{9,5,8,-2}(n-1).
    \end{aligned}
    $$

## Source or original work

    Christoph Koutschan, Christian Krattenthaler, and Michael J. Schlosser, Determinant evaluations inspired by Di Francesco’s determinant for twenty-vertex configurations, arXiv:2401.08481v1 (16 January 2024). §10, Conjecture 23, equation (10.10), p. 33; definition of G on p. 32 and equation (1.2) on p. 1.

## Definitions and assumptions

    Let $x\in\mathbb{Q}$ and $p\in\mathbb{Z}$. Use the generalized binomial coefficient of equation (1.2), with the empty product equal to $1$ when $p=0$.
    
    $$
    \binom{x}{p}=
    \begin{cases}
    \dfrac{x(x-1)\cdots(x-p+1)}{p!},&p\ge 0,\\
    0,&p<0.
    \end{cases}
    $$
    
    For integers $\alpha,\beta,\gamma,\delta$ and positive integer $m$, define the rational determinant
    
    $$
    G_{\alpha,\beta,\gamma,\delta}(m)=
    \det_{0\le i,j\le m-1}
    \left(
    2^{i+\beta}\binom{i+4j+\gamma}{4j+\alpha}
    +\binom{-i+4j+\delta}{4j+\alpha}
    \right).
    $$
    
    The matrix indices start at $0$, and the power of $2$ is evaluated in the rationals with its integer exponent. In the chain $n$ is an integer with $n\ge 3$.
