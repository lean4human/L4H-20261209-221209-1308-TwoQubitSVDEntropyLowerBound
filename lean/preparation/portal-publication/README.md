# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    SVD entanglement entropy lower bound for two qubits

## Original statement

    Let $\psi_1,\psi_2\in\mathbb C^2\otimes\mathbb C^2$ be unit pure states and let $\rho_A^j=\operatorname{Tr}_B(|\psi_j\rangle\langle\psi_j|)$ for $j=1,2$. Set $T_A=\operatorname{Tr}_B(|\psi_1\rangle\langle\psi_2|)$. For $T_A\ne 0$, define
    
    $$D_A=\sqrt{T_A^\dagger T_A}, \qquad \rho_A^{1|2}=\frac{D_A}{\operatorname{Tr}D_A}.$$
    
    Write $S(\rho)=-\sum_i\lambda_i\log\lambda_i$ for the von Neumann entropy of a density matrix with eigenvalues $\lambda_i$, using the natural logarithm and the convention $0\log 0=0$. Does every such pair satisfy
    
    $$S(\rho_A^{1|2})\ge \min\{S(\rho_A^1),S(\rho_A^2)\}\,?$$

## Source or original work

    Arthur J. Parzygnat, Tadashi Takayanagi, Yusuke Taki and Zixia Wei, SVD Entanglement Entropy. JHEP 12 (2023) 123. DOI 10.1007/JHEP12(2023)123. arXiv:2307.06531v2 (26 October 2023). arXiv:2307.06531v2, §3.3, printed p. 20 (PDF p. 21), and Fig. 8, printed p. 21 (PDF p. 22). See §3.4, Eq. (3.38), printed p. 22 (PDF p. 23), for the same question on the other subsystem.

## Definitions and assumptions

    Both subsystems have dimension two. The unit states may be orthogonal as long as the reduced transition $T_A$ is nonzero. In product bases, their coefficient matrices $X,Y$ have squared Frobenius norm one and $T_A=XY^\dagger$, $\rho_A^1=XX^\dagger$, $\rho_A^2=YY^\dagger$.
