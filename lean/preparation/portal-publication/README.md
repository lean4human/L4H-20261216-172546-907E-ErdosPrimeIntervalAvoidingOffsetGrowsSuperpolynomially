# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Erdős Problem 451 on the superpolynomial growth of the least offset avoiding a prime interval

## Original statement

    For every positive integer $d$, there is a positive integer threshold $n_0$ such that every integer $n$ with $n\ge n_0$ satisfies
    
    $$m_n>n^d.$$

## Source or original work

    Paul Erdős, Some unconventional problems in number theory, Acta Math. Acad. Sci. Hungar. 33 (1979), pp. 71–80. Section 3, printed page 78, PDF page 8. In the paragraph on the least offset of a block avoiding prime factors between its length and twice its length, see the first inequality after “I would expect that”.

## Definitions and assumptions

    For each positive integer $n$, let $m_n$ be the least nonnegative integer $m\ge n$ such that no prime $p$ with $n<p<2n$ divides
    
    $$\prod_{i=1}^{n}(m+i).$$
    
    Such an offset exists. Choose $m\ge n$ so that $m+n+1$ is a multiple of every prime in the interval. Its $n$ predecessors have nonzero residues modulo each of those primes.
