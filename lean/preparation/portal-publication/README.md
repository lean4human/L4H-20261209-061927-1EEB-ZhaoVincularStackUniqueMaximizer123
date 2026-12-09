# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Unique maximizer for the 1-23-avoiding stack (Zhao’s Conjecture 4.19)

## Original statement

    For each integer $n\ge 2$, put $\pi^\star=(n-1)(n-2)\cdots 1\,n$. Prove or disprove that $\pi^\star$ uniquely maximizes the number of preimages under $\mathrm{SC}_{1\underline{23}}$ over $S_n$. In other words, for every $\pi\in S_n$ distinct from $\pi^\star$,
    $$
    \bigl|\mathrm{SC}_{1\underline{23}}^{-1}(\pi)\bigr|
    <
    \bigl|\mathrm{SC}_{1\underline{23}}^{-1}(\pi^\star)\bigr|.
    $$

## Source or original work

    William Zhao, Stack-Sorting with Stacks Avoiding Vincular Patterns, arXiv:2410.17057v1 (19 October 2024). §4.1.4, Conjecture 4.19, first sentence, printed p. 19 (PDF page 19). The second sentence is equivalent by the value complement in Lemma 2.1.

## Definitions and assumptions

    Let $S_n$ be the set of permutations of $\{1,\ldots,n\}$ written as words. A stack word $w$, read from top to bottom, contains $1\underline{23}$ (also written $1\text{-}23$) if some positions $i<j<j+1$ satisfy $w_i<w_j<w_{j+1}$. The underline requires the last two positions of the occurrence to be adjacent.
    
    The map $\mathrm{SC}_{1\underline{23}}$ reads the input from left to right with an initially empty stack. Push the next entry if the resulting stack avoids $1\underline{23}$. Otherwise pop the top entry to the output and retry the same input entry. Once the input is exhausted, pop the remaining stack to the output. Count preimages among the inputs in $S_n$.
