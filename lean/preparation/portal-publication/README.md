# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Salek–Hayashi–Winter’s conjecture on the Harrow channels’ parallel quantum Chernoff exponent

## Original statement

    Let $\mathcal M,\overline{\mathcal M}$ be the two entanglement-breaking channels of Example 5, from the two qubits $A,C$ to the qubit $B$. Let $\lvert 0\rangle,\lvert 1\rangle$ be the computational basis and $\lvert\pm\rangle=(\lvert0\rangle\pm\lvert1\rangle)/\sqrt{2}$ the Hadamard basis. On product density matrices $\rho\otimes\gamma$ in the order $A,C$, the channels are given by
    $$
    \begin{aligned}
    \mathcal M(\rho\otimes\gamma)
    &= \lvert0\rangle\langle0\rvert\,\langle0\rvert\gamma\lvert0\rangle\\
    &\qquad {}+ \lvert0\rangle\langle0\rvert\,\langle1\rvert\gamma\lvert1\rangle\,\langle0\rvert\rho\lvert0\rangle\\
    &\qquad {}+ \tfrac{I_B}{2}\,\langle1\rvert\gamma\lvert1\rangle\,\langle1\rvert\rho\lvert1\rangle,\\
    \overline{\mathcal M}(\rho\otimes\gamma)
    &= \lvert+\rangle\langle+\rvert\,\langle0\rvert\gamma\lvert0\rangle\\
    &\qquad {}+ \lvert1\rangle\langle1\rvert\,\langle1\rvert\gamma\lvert1\rangle\,\langle+\rvert\rho\lvert+\rangle\\
    &\qquad {}+ \tfrac{I_B}{2}\,\langle1\rvert\gamma\lvert1\rangle\,\langle-\rvert\rho\lvert-\rangle.
    \end{aligned}
    $$
    Extend both maps by complex linearity. For $n\ge 1$, put $\Delta_n=\mathcal M^{\otimes n}-\overline{\mathcal M}^{\otimes n}$. The optimal equal-prior error for $n$ parallel uses is
    $$
    P_{e,\mathbb P}^{(n)}=\tfrac12\left(1-\tfrac12\lVert\Delta_n\rVert_\diamond\right),
    \qquad
    \lVert\Delta_n\rVert_\diamond
    =\sup_{\substack{\sigma\succeq 0\\\operatorname{Tr}\sigma=1}}
    \bigl\lVert(\Delta_n\otimes\operatorname{id}_{R})(\sigma)\bigr\rVert_1 .
    $$
    Here $\sigma$ ranges over states on $(A\otimes C)^{\otimes n}\otimes R$, where $R$ has dimension $4^n$, and $\lVert\cdot\rVert_1$ is the trace norm.
    
    Is the parallel quantum Chernoff exponent
    $$
    C^{\mathbb P}(\mathcal M,\overline{\mathcal M})
    = \lim_{n\to\infty}-\frac{1}{n}\log_2 P_{e,\mathbb P}^{(n)}
    $$
    equal to $1$? The limit is taken in the extended reals, with $-\log_2 0=+\infty$.

## Source or original work

    Farzin Salek, Masahito Hayashi and Andreas Winter, Usefulness of adaptive strategies in asymptotic quantum channel discrimination, arXiv:2011.06569v3 (17 March 2024). Phys. Rev. A 105, 022419 (2022), DOI 10.1103/PhysRevA.105.022419. §IV.B, Example 5, final paragraph on printed and PDF p. 14. The channel definitions are on p. 13. The equal-prior parallel error and Chernoff limit are defined in §IV.A, p. 11.

## Definitions and assumptions

    The channel pair is fixed as in Example 5. Each hypothesis has prior probability $1/2$. For each positive integer $n$, all joint input states on the $n$ channel inputs and an input-sized reference are allowed.
