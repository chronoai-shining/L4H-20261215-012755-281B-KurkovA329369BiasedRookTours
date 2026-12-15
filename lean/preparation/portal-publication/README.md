# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kurkov’s biased rook tour conjecture for OEIS A329369

## Original statement

    Let $a(n)$ be OEIS A329369, with $a(0)=1$. For $n>0$, choose any integer $m\ge 1$ with $n<2^{m-1}$, and write $n$ with $m-1$ binary digits, padding with leading zeros as needed. Then $a(n)$ counts permutations $p$ of $\{1,\ldots,m\}$ whose strict excedance set $\{i:p(i)>i\}$ is exactly $\{m-r:1\le r<m,\ \text{bit }r-1\text{ of }n\text{ is }1\}$, where bit $0$ is the least significant bit.
    
    For every positive integer $n$, take a one-row board of length $f(n)=\mathrm{A070941}(n)=\lfloor\log_2(2n)\rfloor+1$. Color its cells by the binary digits of $2n$, with the most significant digit at the left, using white for $0$ and black for $1$. From a white cell the rook can move only to the left. From a black cell it can move only to the right. Is $a(n)$ the number of open tours that end on a white cell?

## Source or original work

    Mikhail Kurkov, OEIS A329369, revision 239. Conjecture 1 was contributed on 18 May 2021. OEIS A329369, revision 239, COMMENTS, Conjecture 1, line 9 of A329369.seq. https://github.com/oeis/oeisdata/blob/e04da2424e051c6a20f500f80ae1c3d04e4b181f/seq/A329/A329369.seq#L9

## Definitions and assumptions

    A tour is an ordered visit to every cell exactly once. Each move may span any positive number of cells in the allowed direction. The starting cell is unrestricted, and the tour ends at the last listed cell without taking a closing move. The sequence has the recorded values $a(0)=a(1)=1$. The displayed board-length formula defines a board for $n>0$.
