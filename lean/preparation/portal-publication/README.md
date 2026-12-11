# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Asgarli–Yip Conjecture 5.6 on maximum cliques through a subfield

## Original statement

    Assume that $\omega(X)=\sqrt{q}=p^{rt}$, where $\omega(X)$ is the clique number of $X$. Then exactly two maximum cliques of $X$ contain the subfield $\mathbb{F}_{p^t}$ of $\mathbb{F}_q$.

## Source or original work

    Shamil Asgarli and Chi Hoi Yip, The subspace structure of maximum cliques in pseudo-Paley graphs from unions of cyclotomic classes, arXiv version 5 (22 July 2024). Section 5.1, Conjecture 5.6, page 16. Definition 1.1 and equation (1), pages 1–2.

## Definitions and assumptions

    Let $p$ be an odd prime and let $d$ and $r$ be positive integers with $r$ even. Let $t$ be the smallest positive integer such that $p^t\equiv -1\pmod{2d}$, and put $q=p^{2rt}$. Then $2d$ divides $q-1$.
    
    Fix a generator $g$ of $\mathbb{F}_q^\times$ and set $C_j=g^j\langle g^{2d}\rangle$ for $0\le j<2d$. Let $I\subseteq\{0,1,\ldots,2d-1\}$ satisfy $|I|=d$, $0\in I$, and $I\ne\{2j:0\le j<d\}$. Put $D=\bigcup_{j\in I}C_j$.
    
    Let $X=\operatorname{PP}(q,2d,I)$ be the Cayley graph on the additive group of $\mathbb{F}_q$ with connection set $D$. Distinct vertices $x$ and $y$ are adjacent when $x-y\in D$.
