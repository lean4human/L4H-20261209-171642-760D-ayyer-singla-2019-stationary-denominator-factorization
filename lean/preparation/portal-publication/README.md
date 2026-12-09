# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ayyer–Singla’s stationary denominator factorization question for finite commutative rings

## Original statement

    For a finite commutative ring $R$ with identity, consider the Markov chain that updates a state $y\in R$ by adding a uniform element of $R$ with probability $\alpha$, or by multiplying by a uniform element of $R$ with probability $1-\alpha$, where $0<\alpha\le 1$. Does the least common denominator of the stationary probabilities, viewed as rational functions of the parameter, always split into linear factors over $\mathbb{Q}$?
    
    More precisely, for each $R$, can one choose $D\in\mathbb{Q}[X]$ and $N_x\in\mathbb{Q}[X]$ for every $x\in R$ such that $D(a)>0$ for every real $a>0$, and for each $0<\alpha\le 1$ the stationary distribution exists, is unique, and satisfies $\pi_\alpha(x)=N_x(\alpha)/D(\alpha)$ for every $x$? Require that
    $$
    \operatorname{lcm}_{x\in R}\operatorname{den}\!\left(\frac{N_x(X)}{D(X)}\right)
    $$
    split over $\mathbb{Q}$. Here $\operatorname{den}$ is the monic denominator after reduction in $\mathbb{Q}(X)$, and a nonzero constant counts as an empty product of linear factors.

## Source or original work

    Arvind Ayyer and Pooja Singla, Random motion on finite rings, I: commutative rings, arXiv:1605.05089v4 (2019), §7, p. 23.

## Definitions and assumptions

    The one-step transition probability from $y$ to $x$ is
    $$
    P_\alpha(y,x)=\frac{\alpha\,|\{r\in R:y+r=x\}|}{|R|}
    +\frac{(1-\alpha)\,|\{r\in R:yr=x\}|}{|R|}.
    $$
    For each $\alpha$ in the interval, a stationary distribution is a function $\pi_\alpha:R\to\mathbb{R}$ with nonnegative entries, $\sum_{x\in R}\pi_\alpha(x)=1$, and $\pi_\alpha(x)=\sum_{y\in R}\pi_\alpha(y)P_\alpha(y,x)$ for every $x\in R$.
