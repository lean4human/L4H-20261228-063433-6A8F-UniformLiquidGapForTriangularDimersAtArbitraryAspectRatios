# Uniform liquid gap for triangular lattice quantum dimers on tori of arbitrary aspect ratio

## Original statement

Do there exist $g>0$ and an integer $L\ge 32$ such that on every triangular torus of side lengths $m,n\ge L$ with $mn$ even, every strictly positive eigenvalue $E$ of the unit-rate lozenge Hamiltonian $H^{(4)}$ satisfies $E\ge g$? Both constants must be independent of the aspect ratio $\max(m,n)/\min(m,n)$.

## Source or original work

Yuanda Xu asks whether the short side alone can guarantee the liquid spectral gap at the Rokhsar–Kivelson point. Moessner and Sondhi proposed the gapped liquid phase, and Ralko and coauthors studied the excitation spectrum numerically. Xu proves a gap for the standard model at bounded aspect ratios.

## Definitions and assumptions

Take integer periods and vertices $V=(\mathbb Z/m\mathbb Z)\times(\mathbb Z/n\mathbb Z)$. Join vertices with difference in $\pm D$, where $D=\{(1,0),(0,1),(1,-1)\}$. A covering $M$ is a perfect matching. For each $x\in V$ and each unordered pair of distinct directions $u,v\in D$, use the lozenge $R$ with cyclic vertex list $(x,x+u,x+u+v,x+v)$. It is active when two opposite sides belong to $M$. Exchange those two edges for the other two to obtain $M^R$. On complex functions of coverings take the isotropic Rokhsar–Kivelson Hamiltonian
$$ (H^{(4)}f)(M)=\sum_{R\text{ active at }M}\bigl(f(M)-f(M^R)\bigr). $$
Each active lozenge flips at rate one. All coverings are included. A frozen covering has an empty sum. There are no longer moves or perturbations.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Section 18. The liquid gap for lozenge flips at arbitrary aspect ratios

https://arxiv.org/pdf/2612.02204v4

Paper 6b31a2ff05bc58848664dcf1 / 3 / liquid

SHA-256: 3f2dfa1e017d4d90ba992dfe5bbfd3e4f8c55ad1089944aec7b89b14dd3b89f0

Section 18, page 77, Problem (5), final clause on the pure-lozenge liquid gap

and does the pure-lozenge liquid gap of Theorem 12.1 extend uniformly to arbitrary aspect ratios?
