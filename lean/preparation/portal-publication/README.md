# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Channel-Haar moment norm monotonicity under concatenation

## Original statement

    For positive integers $d,d_E,t$, let $U$ be Haar distributed on $\mathrm U(dd_E)$. With a fixed pure environment state $\nu_E=|0\rangle\langle0|$ on $\mathbb C^{d_E}$, define the channel
    $$
    \Lambda_U(X)=\operatorname{Tr}_E\!\left[U(X\otimes \nu_E)U^\dagger\right],\qquad X\in M_d(\mathbb C).
    $$
    Let $\widehat T_{d,d_E}^{(t)}$ be the matrix of the averaged map $\mathbb E_U[\Lambda_U^{\otimes t}]$ in the tensor-product matrix-unit basis. Its $k$-th power gives the order-$t$ moment of $k$ independently sampled channel-Haar (cHaar) channels composed in succession.
    
    Is it true that for every $d,d_E,t\ge 1$ and $1\le k\le k'$,
    $$
    \bigl\|(\widehat T_{d,d_E}^{(t)})^{k'}\bigr\|_{\mathrm{HS}}^2
    \le
    \bigl\|(\widehat T_{d,d_E}^{(t)})^{k}\bigr\|_{\mathrm{HS}}^2\,?
    $$

## Source or original work

    Matthew Duschenes, Diego García-Martín, Zoë Holmes and M. Cerezo, Moments of Quantum Channel Ensembles, PRX Quantum 7, 033050 (2026), DOI 10.1103/grdp-jph9, arXiv:2511.12700v2 (9 September 2026). Appendix B, Conjecture 1 (Hierarchy of Haar, cHaar, Depolarize Ensembles), p. 32, Eq. (B93), second inequality.

## Definitions and assumptions

    The system and environment have dimensions $d$ and $d_E$. Within each tensor power $\Lambda_U^{\otimes t}$ all copies share the same Haar draw. The squared Hilbert–Schmidt norm is $\|M\|_{\mathrm{HS}}^2=\operatorname{Tr}(M^\dagger M)=\sum_{r,c}|M_{r,c}|^2$.
