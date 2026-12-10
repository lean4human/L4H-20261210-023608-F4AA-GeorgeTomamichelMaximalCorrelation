# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    George–Tomamichel’s question on unit geometric maximal correlation with smaller arithmetic maximal correlation

## Original statement

    Does there exist a bipartite quantum state $\rho_{AB}$ on finite-dimensional complex Hilbert spaces $A$ and $B$ such that
    
    $$
    \mu_{\mathrm{AM}}(A:B)_\rho < 1
    \qquad\text{and}\qquad
    \mu_{\mathrm{GM}}(A:B)_\rho = 1\,?
    $$
    
    Here $\mu_{\mathrm{AM}}$ and $\mu_{\mathrm{GM}}$ are the arithmetic and geometric quantum maximal correlation coefficients defined using Hermitian local observables.

## Source or original work

    Ian George and Marco Tomamichel pose this question as the first bullet of §VII, p. 66, in arXiv:2505.15281v3.

## Definitions and assumptions

    The state $\rho_{AB}$ is a positive semidefinite operator of trace one. Its marginals are $\rho_A=\operatorname{Tr}_B\rho_{AB}$ and $\rho_B=\operatorname{Tr}_A\rho_{AB}$, which may be singular. For a marginal $\sigma$ and a local operator $Z$, define
    
    $$
    J_{\mathrm{AM},\sigma}(Z)=\tfrac12(\sigma Z+Z\sigma),
    \qquad
    J_{\mathrm{GM},\sigma}(Z)=\sigma^{1/2}Z\sigma^{1/2},
    $$
    
    where $\sigma^{1/2}$ is the positive semidefinite square root. For each choice $M\in\{\mathrm{AM},\mathrm{GM}\}$, the coefficient $\mu_M(A:B)_\rho$ is the supremum of
    
    $$
    \left|\operatorname{Tr}\!\left[(X\otimes Y^*)\rho_{AB}\right]\right|
    $$
    
    over all Hermitian $X$ on $A$ and $Y$ on $B$ satisfying
    
    $$
    \begin{aligned}
    \operatorname{Tr}(\rho_A X)&=\operatorname{Tr}(\rho_B Y)=0,\\
    \operatorname{Tr}\!\left[X^*J_{M,\rho_A}(X)\right]
    &=\operatorname{Tr}\!\left[Y^*J_{M,\rho_B}(Y)\right]=1 .
    \end{aligned}
    $$
    
    The Lean formulation uses the real supremum of feasible values and takes it to be $0$ when the feasible set is empty.
