# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Finite initial critical exponent and infinite Diophantine exponent in regular episturmian words

## Original statement

    For every integer $d>2$, does there exist an aperiodic regular episturmian word $t$ of period $d$ such that
    $$\operatorname{ice}(t)<\infty \quad\text{and}\quad \operatorname{dio}(t)=\infty?$$

## Source or original work

    Jarkko Peltomäki. Initial nonrepetitive complexity of regular episturmian words and their Diophantine exponents. European Journal of Combinatorics, volume 118, article 103942, 2024. Section Six, subsection One, page thirty-four, in the paragraph immediately after the proof of Theorem Six dot Six.

## Definitions and assumptions

    Words are right-infinite over a finite alphabet. Here aperiodic means that the word has no ultimately periodic tail. The period $d$ refers to the directive word's run letters. A directive word $\Delta=y_1y_2\cdots=x_1^{a_1}x_2^{a_2}\cdots$ is regular of period $d$ if $a_k\ge 1$ for all $k$ and $x_1x_2\cdots=(x_1\cdots x_d)^\omega$ with $x_1,\ldots,x_d$ pairwise distinct. After relabeling, the alphabet can be taken to be $\{0,\ldots,d-1\}$. There is no bound on the run lengths in the hypotheses.
    
    Starting with $u_1=\varepsilon$, let $u_{k+1}$ be the shortest palindrome with prefix $u_k y_k$, and let $c_\Delta$ be the infinite word with all the $u_k$ as prefixes. The word $t$ is episturmian with directive word $\Delta$ if its set of finite contiguous factors equals that of $c_\Delta$. It is regular of period $d$ if its directive word is regular of that period.
    
    For a nonempty finite word $V$, a fractional power $V^e$ with $e\ge 1$ is a prefix of $V^\omega$ of length $e|V|$, when this length is an integer. The initial critical exponent $\operatorname{ice}(t)$ is the supremum of the rational numbers $\rho$ for which $V^\rho$ is a prefix of $t$ for arbitrarily long prefixes $V$ of $t$. The Diophantine exponent $\operatorname{dio}(t)$ is the supremum of the real numbers $\rho$ for which $t$ has arbitrarily long prefixes $UV^e$ with $\lvert UV^e\rvert/\lvert UV\rvert\ge\rho$. Here $U$ is a finite word and may be empty.
