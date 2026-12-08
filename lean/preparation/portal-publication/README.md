# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Binary morphisms with fixed points containing arbitrarily long palindromes and antipalindromes (Ambrož et al., §7(v))

## Original statement

    Which morphisms generate fixed points containing infinitely many palindromes and arbitrarily long antipalindromes, as the Thue–Morse morphism does?
    
    Let $\varphi$ be a morphism of the free monoid on $\{0,1\}$. Its action on a one-sided infinite word $u=u_0u_1\cdots$ is the concatenation $\varphi(u_0)\varphi(u_1)\cdots$ when that concatenation is infinite. A finite word $w$ is a palindrome if $w=w^{\mathrm{rev}}$, and an antipalindrome if $w=E(w^{\mathrm{rev}})$, where $E$ exchanges $0$ and $1$ letter by letter.
    
    The Lean formulation asks for an effective characterization. Is there a computable criterion on the pair of finite words $(\varphi(0),\varphi(1))$ that holds exactly when there is a fixed point $u=\varphi(u)$ in which both palindromic and antipalindromic contiguous factors have unbounded length?

## Source or original work

    Petr Ambrož, Ondřej Kadlec, Zuzana Masáková and Edita Pelantová. Palindromic length of words and morphisms in class P. arXiv:1812.00711v2 (2018). Theoretical Computer Science 780 (2019), 74–83. DOI 10.1016/j.tcs.2019.02.024. §7(v), printed p. 15 of arXiv:1812.00711v2. Definitions in §2, pp. 3–4, and §6, p. 13.

## Definitions and assumptions

    The Lean target uses the binary exchange from §6 and fixed-point equality from §2. Its domain contains every pair of binary letter images, including empty images when the fixed-point concatenation is infinite. The quantifier asks for at least one fixed point witnessing both properties. Primitivity and aperiodicity are unrestricted.
