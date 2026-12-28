# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Uniform liquid gap for triangular lattice quantum dimers on tori of arbitrary aspect ratio

## Original statement

    Do there exist $g>0$ and an integer $L\ge 32$ such that on every triangular torus of side lengths $m,n\ge L$ with $mn$ even, every strictly positive eigenvalue $E$ of the unit-rate lozenge Hamiltonian $H^{(4)}$ satisfies $E\ge g$? Both constants must be independent of the aspect ratio $\max(m,n)/\min(m,n)$.

## Source or original work

    Yuanda Xu asks whether the short side alone can guarantee the liquid spectral gap at the Rokhsar–Kivelson point. Moessner and Sondhi proposed the gapped liquid phase, and Ralko and coauthors studied the excitation spectrum numerically. Xu proves a gap for the standard model at bounded aspect ratios.

## Definitions and assumptions

    Take integer periods and vertices $V=(\mathbb Z/m\mathbb Z)\times(\mathbb Z/n\mathbb Z)$. Join vertices with difference in $\pm D$, where $D=\{(1,0),(0,1),(1,-1)\}$. A covering $M$ is a perfect matching. For each $x\in V$ and each unordered pair of distinct directions $u,v\in D$, use the lozenge $R$ with cyclic vertex list $(x,x+u,x+u+v,x+v)$. It is active when two opposite sides belong to $M$. Exchange those two edges for the other two to obtain $M^R$. On complex functions of coverings take the isotropic Rokhsar–Kivelson Hamiltonian
    $$ (H^{(4)}f)(M)=\sum_{R\text{ active at }M}\bigl(f(M)-f(M^R)\bigr). $$
    Each active lozenge flips at rate one. All coverings are included. A frozen covering has an empty sum. There are no longer moves or perturbations.
