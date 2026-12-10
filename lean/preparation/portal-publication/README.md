# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s conjecture that every term of OEIS A393867 is odd

## Original statement

    Is $a(n)$ odd for every integer $n\ge 1$?

## Source or original work

    Paul D. Hanna, The On-Line Encyclopedia of Integer Sequences, A393867, entry dated 29 March 2026, second comment.

## Definitions and assumptions

    Let $p_n$ be the $n$th prime, with $p_1=2$. Let $F(x)\in\mathbb{Z}[[x]]$ be the unique series with $F(0)=1$ that satisfies
    $$
    [x^n]\,F(x)^{p_n}=p_n[x^{n-1}]\,F(x)^{p_n}\qquad(n\ge 1).
    $$
    Here $[x^k]$ extracts the coefficient of $x^k$. For each $n\ge 1$, set
    $$
    a(n)=[x^{n-1}]\frac{F'(x)}{F(x)}.
    $$
    The constant term $F(0)=1$ makes the formal quotient well defined. The Lean target also records existence and uniqueness of $F$.
