# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The refined Bessis–Moussa–Villani lower bound at (8,4) in every finite dimension

## Original statement

    Let $d$ be any positive integer and let $H,K\in M_d(\mathbb C)$ be Hermitian. Let $\mathcal W_{8,4}$ be the $\binom{12}{4}=495$ ordered words with eight first letters and four second letters. Write $w(e^H,e^K)$ for the product obtained by substituting $e^H$ and $e^K$ and multiplying in word order. Does
    $$
    \operatorname{Tr}\exp(8H+4K)\ \le\ \frac{1}{495}\sum_{w\in\mathcal W_{8,4}}\operatorname{Tr}\bigl(w(e^H,e^K)\bigr)
    $$
    hold for every such pair? The trace is the ordinary, unnormalized matrix trace. The left side is real because $8H+4K$ is Hermitian. Word reversal permutes the words and conjugates their traces, so the average is real.

## Source or original work

    Hägele, arXiv:2611.00129v1, §1, equation (1) and its lower inequality at (8,4). Theorem 1 covers this specialization for d ≤ 2. The general open-range statement in §1 supplies the remaining scope. §7 discusses the three-second-letter argument and specific earlier cases. Lemma 2 explains how the stronger positive-semidefinite product comparison yields the exponential lower bound.

## Definitions and assumptions

    Both matrices are complex Hermitian of the same size d × d, for every positive integer d. The two letters are their matrix exponentials. No commutativity assumption is imposed.
