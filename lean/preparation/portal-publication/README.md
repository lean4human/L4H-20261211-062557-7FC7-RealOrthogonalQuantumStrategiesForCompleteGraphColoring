# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Can real orthogonal strategies attain the quantum value of complete-graph coloring with the same entanglement?

## Original statement

    For every pair of integers $n,m$ with $2\le m<n$ and every real $p$ with $0<p<1$, consider the following complete-graph coloring game. The referee gives Alice and Bob an ordered pair of inputs $(x,y)\in[n]^2$, with $[n]=\{0,\ldots,n-1\}$. Each diagonal pair has probability $p/n$, and each off-diagonal pair has probability $(1-p)/(n(n-1))$. Without communicating after receiving their inputs, the players return colors $a,b\in[m]$. They win exactly when $(x=y)\iff(a=b)$.
    
    Let $\omega_q(n,m,p)$ be the supremum of the winning probabilities of quantum strategies with any finite local dimensions, a shared bipartite pure state and a local projective measurement with $m$ labeled outcomes for each input.
    
    Can Alice and Bob attain $\omega_q(n,m,p)$ with a shared pure state having exactly $\log_2 m$ ebits of entanglement and only real orthogonal local transformations before measurement?

## Source or original work

    Will Bolduc and Michael Jennings, Quantum Coloring Games on Complete Graphs, 2026. Section Five, subsection One, final paragraph, printed page twenty-eight.

## Definitions and assumptions

    In the restricted strategy, each player applies a real orthogonal matrix for their input, measures in the computational basis and assigns each coordinate outcome a color. The assignment may depend on the player's input. Grouping basis outcomes with the same color implements a projective measurement with the specified color labels.
    
    For a normalized pure state with squared Schmidt coefficients $\lambda_k$, its entanglement in ebits is $-\sum_k\lambda_k\log_2\lambda_k$, with $0\log_2 0=0$. The reference amount comes from the $m$-dimensional maximally entangled state used by the authors. Winning probability uses the Born rule and the referee's distribution above.
