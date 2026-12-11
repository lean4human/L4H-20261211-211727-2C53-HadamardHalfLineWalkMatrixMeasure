# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Matrix measure for the Hadamard open quantum walk on the half-line

## Original statement

    Does the open quantum walk obtained by splitting the two-dimensional Hadamard coin admit a matrix measure on the half-line in the matrix orthogonal polynomial setting of the paper?
    
    More precisely, does there exist a positive $4\times 4$ matrix-valued Borel measure $W$ on $\mathbb R$, with finite moments of every order, and a sequence of real $4\times 4$ matrix polynomials $(Q_n)_{n\ge 0}$ satisfying the recurrence of the walk below, such that all moment Hankel matrices of $W$ are positive definite and the polynomials are mutually orthogonal? Writing $M_k=\int_{\mathbb R}x^k\,dW(x)$, the requirements on the measure and the polynomials are
    $$
    (M_{a+b})_{a,b=0}^{m}\succ 0\quad\text{for every }m\ge 0,\qquad
    \int_{\mathbb R}Q_i(x)\,dW(x)\,Q_j(x)^T=0_{4\times 4}
    \quad\text{for all }i,j\ge 0\text{ with }i\ne j.
    $$
    
    Here positivity of $W$ means that its value on each Borel set is a real symmetric positive semidefinite matrix. The integrals are taken entrywise using matrix multiplication in the indicated order.

## Source or original work

    Thomas S. Jacq and Carlos F. Lardizabal. Open Quantum Random Walks on the Half-Line: The Karlin–McGregor Formula, Path Counting and Foster’s Theorem. Journal of Statistical Physics, volume 169, pages 547–594, 2017. DOI 10.1007/s10955-017-1876-x. Section Seven, item three, first question, page twenty-three of the third arXiv version.

## Definitions and assumptions

    The sites are the nonnegative integers. Use the absorbing boundary of Section Three, so a left step out of site zero leaves the system. The fixed split coin is
    $$
    R=\frac{1}{\sqrt 2}\begin{pmatrix}1&1\\0&0\end{pmatrix},
    \qquad
    L=\frac{1}{\sqrt 2}\begin{pmatrix}0&0\\1&-1\end{pmatrix}.
    $$
    With row-order vectorization of the internal matrices, the block representations of $X\mapsto RXR^*$ and $X\mapsto LXL^*$ are $[R]=R\otimes R$ and $[L]=L\otimes L$, respectively. In the paper's block transition matrix the diagonal is zero, the upper off-diagonal is $[R]$, and the lower off-diagonal is $[L]$. Both off-diagonal blocks are singular.
    
    In this case, the paper's three-term polynomial recurrence requires the following identities for every real $x$, with $Q_{-1}(x)=0$.
    $$
    Q_0(x)=I_4,\qquad xQ_0(x)=[R]Q_1(x),\qquad
    xQ_n(x)=[R]Q_{n+1}(x)+[L]Q_{n-1}(x)\quad\text{for all }n\ge 1.
    $$
