# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kim–Stanton Conjecture 8.4 on the denominator of Heine’s contiguous quotient

## Original statement

    Write
    $$
    (u;q)_r=\prod_{j=0}^{r-1}(1-uq^j),\qquad
     {}_2\phi_1(A,B;C;q,z)=\sum_{r\ge0}\frac{(A;q)_r(B;q)_r}{(C;q)_r(q;q)_r}z^r.
    $$
    Define the coefficients $\gamma'_n$ by
    $$
    \sum_{n\ge0}\gamma'_n z^n=\frac{{}_2\phi_1(aq,b;cq;q,z)}{{}_2\phi_1(a,b;c;q,z)}.
    $$
    Show that for every $n\ge0$ there is a polynomial $P'_n\in\mathbb Z[a,b,c,q]$ such that
    $$
    \frac{\gamma'_n}{1-c}
    =\frac{P'_n}{\displaystyle\prod_{k=0}^{n}(1-cq^k)^{\left\lfloor (n+1)/(k+1)\right\rfloor}}.
    $$

## Source or original work

    Jang Soo Kim and Dennis Stanton, “Three families of q-Lommel polynomials,” arXiv:2105.10096v3 (29 October 2021), §8, Conjecture 8.4, pp. 22–23.

## Definitions and assumptions

    Treat $a,b,c,q$ as algebraically independent indeterminates. All rational functions are in $K=\operatorname{Frac}(\mathbb Z[a,b,c,q])$ and the series are formal in $K[[z]]$. The empty product is $1$, so the denominator series in the quotient has constant term $1$.
