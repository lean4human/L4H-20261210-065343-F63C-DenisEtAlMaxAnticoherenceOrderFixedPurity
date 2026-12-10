# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Maximum total anticoherence order at fixed global purity

## Original statement

    For every spin $j=N/2$ and every fixed global purity $p$ in the stated range, determine the greatest order $t$ of total anticoherence attainable by a state of purity exactly $p$. Use order $0$ when no positive order is attainable.
    
    Give a uniform exact procedure that takes $N$ and $1\le t\le N$ and returns a purity threshold $q_{N,t}\in[1/(N+1),1]$. Specify each threshold by an integer polynomial and a rational open interval in which it is the unique real root. Prove that for every allowed $p$,
    $$
    \bigl(\exists\,\rho\succeq0,\ \operatorname{Tr}\rho=1,\ 
    \operatorname{Tr}(\rho^2)=p,\ \rho_t=I_{t+1}/(t+1)\bigr)
    \quad\Longleftrightarrow\quad p\le q_{N,t}.
    $$
    The largest attainable order is then $\max\bigl(\{0\}\cup\{t\in\{1,\ldots,N\}:p\le q_{N,t}\}\bigr)$.

## Source or original work

    Jérôme Denis, Tara Lacaille, John Martin and Eduardo Serrano-Ensástiga, “Total, quantum, and classical measures of anticoherence for mixed spin states”, arXiv:2605.29436v1 (28 May 2026), DOI 10.48550/arXiv.2605.29436. § V.B, “Maximal anticoherence order for mixed states at fixed purity”, opening paragraph, printed and PDF p. 11, right column. The authors ask for the maximal order $t$ that a mixed spin state can attain at fixed global purity.

## Definitions and assumptions

    Let $N=2j$ be a positive integer. A spin-$j$ density matrix $\rho$ is positive semidefinite with trace one on $\mathcal H_j\cong\mathbb C^{N+1}$. Its global purity is $p=\operatorname{Tr}(\rho^2)$. Allow $1/(N+1)\le p\le1$, with $p=1$ the pure-state endpoint displayed in Figure 3.
    
    Embed $\mathcal H_j$ as the fully symmetric subspace of $N$ qubits, and let $\rho_t$ be the reduced state on the symmetric subspace of the first $t$ qubits, obtained by tracing out the last $N-t$ qubits. For $1\le t\le N$, a state has total $t$-anticoherence precisely when $\rho_t=I_{t+1}/(t+1)$.
