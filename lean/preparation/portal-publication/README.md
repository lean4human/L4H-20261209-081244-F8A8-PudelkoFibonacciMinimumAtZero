# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Pudelko’s Conjecture 8 on the Fibonacci minimum at index zero under bounded initialization

## Original statement

    Does the probability $P_N(0)$ that the absolute value of a bilaterally indexed Fibonacci sequence attains its global minimum at index $0$ converge to $1/4$ as $N\to\infty$, when the initial pair is chosen uniformly from the integer points of $[-N,N]^2$?
    
    The proposition to prove or disprove is
    $$
    \forall \varepsilon\in\mathbb Q_{>0}\ \exists N_0\in\mathbb N\ \forall N\in\mathbb N,\quad
    N\ge N_0\ \Longrightarrow\ \left|P_N(0)-\frac14\right|<\varepsilon.
    $$

## Source or original work

    Marc T. Pudelko, Modular Periodicity of Random Initialized Recurrences, arXiv:2510.24882v5, 9 April 2026. §3, PDF p. 8, Conjecture 8, the n = 0 row of (13) and the bounded-initialization remark, equation (14).

## Definitions and assumptions

    For $N\in\mathbb N$, put $S_N=[-N,N]^2\cap\mathbb Z^2$. For each $(x,y)\in S_N$, let $a\colon\mathbb Z\to\mathbb Z$ have $a_0=x$, $a_1=y$, and $a_{k+2}=a_{k+1}+a_k$ for every $k\in\mathbb Z$. The recurrence determines $a$ in both directions. Define
    $$
    P_N(0)=\frac{\#\{(x,y)\in S_N:\ |a_0|\le |a_k|\text{ for every }k\in\mathbb Z\}}{(2N+1)^2}.
    $$
    The square includes its boundary, each pair has the same weight, and a tie for the minimum at index $0$ counts. The probabilities are rational, and positive rational tolerances suffice for the usual limit.
