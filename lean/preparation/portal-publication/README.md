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

## Source attribution

Authors: Farzin Salek, Masahito Hayashi, Andreas Winter

Location: §IV.B, Example 5, final paragraph on printed and PDF p. 14. The channel definitions are on p. 13. The equal-prior parallel error and Chernoff limit are defined in §IV.A, p. 11.

Harrow et al. defined the channel pair. Salek, Hayashi and Winter give a base-two lower bound of 1 and an upper bound of approximately 13.83, and conjecture that the lower bound is sharp. TrureTuring refutes the conjecture in the cited fixed declaration.

Previous manuscript commit: `603ce35caaffc0beb458eb2a4cbb4a01395af368`

## 中文题面

设 $\mathcal M,\overline{\mathcal M}$ 为例 5 中的两个纠缠破坏信道。输入为量子比特 $A,C$，输出为量子比特 $B$。记计算基为 $\lvert0\rangle,\lvert1\rangle$，Hadamard 基为 $\lvert\pm\rangle=(\lvert0\rangle\pm\lvert1\rangle)/\sqrt{2}$。对按 $A,C$ 排列的乘积密度矩阵 $\rho\otimes\gamma$，两个信道由下式给出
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
将两个映射按复线性延拓。对 $n\ge 1$，令 $\Delta_n=\mathcal M^{\otimes n}-\overline{\mathcal M}^{\otimes n}$。等先验概率下，并行使用 $n$ 次的最小判别错误概率为
$$
P_{e,\mathbb P}^{(n)}=\tfrac12\left(1-\tfrac12\lVert\Delta_n\rVert_\diamond\right),
\qquad
\lVert\Delta_n\rVert_\diamond
=\sup_{\substack{\sigma\succeq 0\\\operatorname{Tr}\sigma=1}}
\bigl\lVert(\Delta_n\otimes\operatorname{id}_{R})(\sigma)\bigr\rVert_1 .
$$
其中 $\sigma$ 遍历 $(A\otimes C)^{\otimes n}\otimes R$ 上的所有量子态，参考系统 $R$ 的维数为 $4^n$，$\lVert\cdot\rVert_1$ 表示迹范数。

问并行量子 Chernoff 指数
$$
C^{\mathbb P}(\mathcal M,\overline{\mathcal M})
= \lim_{n\to\infty}-\frac{1}{n}\log_2 P_{e,\mathbb P}^{(n)}
$$
是否等于 $1$？极限在扩展实数中取，约定 $-\log_2 0=+\infty$。

## Mathematical value

The conjecture asks whether the two pure outputs from the tensor product of two zero basis vectors give the optimal asymptotic parallel discrimination rate. Two adaptive uses suffice to distinguish the channels without error.

## 中文价值说明

该猜想问，两份零基向量的张量积作为输入时得到的两种纯输出态，是否给出最优的渐近并行判别速率。这对信道可用两次自适应调用无误区分。
