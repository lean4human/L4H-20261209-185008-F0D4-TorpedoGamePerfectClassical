# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The Torpedo Game conjecture on perfect classical strategies for all dimensions at least five

## Original statement

    In the dimension-$d$ Torpedo Game, the referee chooses the triple $(x,z,q)$ uniformly from $\mathbb{Z}_d^2\times Q_d$, where $Q_d=\{\infty\}\cup\mathbb{Z}_d$ and $\infty$ is a separate symbol. Alice sees $(x,z)$ and sends one message $j\in\mathbb{Z}_d$. Bob sees $j$ and $q$ and returns $c\in\mathbb{Z}_d$. They win when $c\ne L(q,x,z)$, where
    
    $$
    L(q,x,z)=
    \begin{cases}
    x & q=\infty,\\
    qx-z & q\in\mathbb{Z}_d.
    \end{cases}
    $$
    
    For a classical strategy with shared seed $\lambda$ drawn from a distribution $\mu$ on a finite set $\Lambda$, write $E_\lambda(j\mid x,z)$ for the encoding probabilities and $D_\lambda(c\mid j,q)$ for the decoding probabilities. The winning probability is
    
    $$
    P_d(\mu,E,D)=\frac{1}{d^2(d+1)}
    \sum_{x,z\in\mathbb{Z}_d}\sum_{q\in Q_d}\sum_{\lambda\in\Lambda}\mu(\lambda)
    \sum_{j\in\mathbb{Z}_d}E_\lambda(j\mid x,z)
    \sum_{\substack{c\in\mathbb{Z}_d\\ c\ne L(q,x,z)}}D_\lambda(c\mid j,q).
    $$
    
    Let $\theta_d^{\mathrm C}$ be the maximum winning probability over these strategies. The conjecture is
    
    $$
    \theta_d^{\mathrm C}=1 \qquad\text{for every integer }d\ge5.
    $$

## Source or original work

    Pierre-Emmanuel Emeriau, Mark Howard and Shane Mansfield. Quantum Advantage in Information Retrieval. arXiv:2007.15643v2, 19 November 2020. §III.B.b, pp. 7–8, Conjecture, Eq. (11) on p. 8. The conjecture is restated in §V, p. 11.

## Definitions and assumptions

    All arithmetic in $L$ is in the residue ring $\mathbb{Z}/d\mathbb{Z}$. The shared seed is independent of the referee’s triple. For each $\lambda,x,z$, $E_\lambda(\cdot\mid x,z)$ is a probability distribution on $\mathbb{Z}_d$, and for each $\lambda,j,q$, $D_\lambda(\cdot\mid j,q)$ is a probability distribution on $\mathbb{Z}_d$.
