# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sharp chromatic growth exponent for odd cycle-length cutoffs (Erdős Problem 626)

## Original statement

    The conjecture is that for every odd natural number $m$ the following limit holds.
    
    $$\lim_{n\to\infty}\frac{\log h^{(m)}(n)}{\log n}=\frac{2}{m+1}.$$
    
    For each odd $m$ at least three, equation (10) in Erdős’s 1969 paper gives a positive lower bound on the lower limit, and equation (12) bounds the upper limit by the proposed exponent. The case $m=1$ follows from $h^{(1)}(n)=n$. Thus the known bounds give
    
    $$0<\liminf_{n\to\infty}\frac{\log h^{(m)}(n)}{\log n}\le \limsup_{n\to\infty}\frac{\log h^{(m)}(n)}{\log n}\le \frac{2}{m+1}.$$
    
    To establish the conjecture for all odd cutoffs, the lower limit must attain the proposed exponent. In the notation above, the paper’s equation (13) proposes the stronger bound recorded as Lean4Human F55D. For each fixed integer $\ell\ge 1$, there should be constants $c_3,c_4>0$ such that for all sufficiently large $n$,
    
    $$h^{(2\ell+1)}(n)>\frac{c_4\, n^{1/(\ell+1)}}{(\log n)^{c_3}}.$$
    
    Together with equation (12) and the case $m=1$, this would imply the conjecture above. The limit alone allows losses such as a factor of $\exp(\sqrt{\log n})$ in the denominator, which grows faster than every fixed power of $\log n$.

## Source or original work

    T. F. Bloom, Erdős Problems, Problem 626, the assertion of sharpness following the odd-cutoff upper bound. The precise limit is stated in the fixed edition of Formal Conjectures. P. Erdős’s 1969 paper gives the upper bound and proposes a stronger lower bound on printed page 30.

## Definitions and assumptions

    For $m,n\in\mathbb{N}$, let $G$ range over finite simple graphs on $n$ vertices, and let $\chi(G)$ be the minimum number of colors required for a proper vertex coloring. The girth is the length of a shortest cycle, with value $+\infty$ for a forest. Set
    
    $$h^{(m)}(n)=\max\{\chi(G): |V(G)|=n,\ \operatorname{girth}(G)>m\}.$$
    
    The strict girth condition forbids cycles of length at most $m$ and allows all forests. When $m=1$ the condition is vacuous, and the complete graph gives $h^{(1)}(n)=n$. The edgeless graph gives $h^{(m)}(n)\ge 1$ for $n\ge 1$. Here $\log$ is the natural logarithm and the ratio is considered as integers $n\ge 2$ tend to infinity.
