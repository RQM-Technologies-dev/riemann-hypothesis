# Where does divisibility enter the theta lifts?

[Lesson 3](chain-of-theta-lifts.md) followed a form through a chain of unitary groups. At the far end of that chain, Alpöge needs an arithmetic fact about the **output of the iterated lift**. In items 8–10 of his account, he describes obtaining multiplicity from the chain, estimating norms and levels, and proving a lower bound on divisibility. A lower bound tells you how much division the arithmetic data can absorb while staying integral. Here is what that means in a two-coordinate model. [Alpöge’s account, items 8–10 and 14](https://alpo.ge/remark.pdf#page=4)

## Two passes with pencil and paper

Start with any pair of integers. One pass of our model replaces the pair by its **sum and difference**. For example, start at $(3,2)$.

![Starting at (3,2), one sum-and-difference pass gives (5,1). A second pass gives (6,4). Only the last pair can be divided by two in both coordinates.](figures/lift-divisibility.png)

The first pass gives $(3+2,3-2)=(5,1)$. Dividing both entries by two here would give fractions. The second pass gives $(5+1,5-1)=(6,4)$. This time both entries are divisible by two. Could that be luck?

Write the starting pair as $(a,b)$. After one pass the entries are $a+b$ and $a-b$. After two passes they are

$$\big((a+b)+(a-b),\ (a+b)-(a-b)\big)=(2a,2b).$$

In the first coordinate the two copies of $b$ cancel; in the second the two copies of $a$ cancel. **Every** two-pass output lies in the even lattice $2\mathbb Z^2$, the grid of points with both coordinates even. That is a divisibility lower bound. The input $(3,2)$ also shows its limit: the first output coordinate after two passes is 6, so a common factor of four cannot be guaranteed.

## Follow the prime 3

A single contribution can be highly divisible even when the full sum has fewer factors. **Pause when you see eight factors of 3.** How many do you expect to survive after adding the other contributions?

[Download the interactive animation](https://github.com/RQM-Technologies-dev/riemann-hypothesis/raw/refs/heads/main/docs/interactive/prime-three.html) and open the saved HTML file in a browser. Choose **All paths** to check your prediction. The preview below follows the same calculation.

![Four factors of 3 enter at each step. The selected path contributes 6561, but the sum of all paths of degree 18 is 4653, divisible by 9 and not by 27.](figures/prime-three.gif)

### Where do the factors come from?

Use the Gaussian integers $a+bi$, with $a,b$ integers and $i^2=-1$. In [Rubinstein’s classical example after Lemma O18](https://math.uwaterloo.ca/~mrubinst/alpoge_claude_grh/zeta-paper_v2.pdf#page=183), differentiating four times brings down $(a+bi)^4$. Division by four accounts for the four rotations that preserve the lattice. We keep the squared distance as the exponent of a formal variable $q$ so we can track each contribution.

$$
A(q)=\frac14\sum_{a,b\in\mathbb Z}(a+bi)^4 q^{a^2+b^2}.
$$

At squared distance 9, the points are $3,-3,3i,-3i$. All four fourth powers equal $3^4$. The coefficient of $q^9$ is therefore $81$. Apply the same scalar kernel twice, starting at 1. Multiplying the two degree-nine terms gives $81^2 q^{18}=3^8 q^{18}$.

<details>
<summary>Check all paths to degree 18</summary>

The coefficient of $q^{18}$ in $A(q)^2$ sums every pair of degrees adding to 18. For unequal degrees the table includes both orders.

| Degrees | Combined contribution |
| --- | ---: |
| 9 and 9 | 6,561 |
| 8 and 10 | −7,168 |
| 5 and 13 | 6,664 |
| 2 and 16 | −2,048 |
| 1 and 17 | 644 |
| **Total** | **4,653** |

Since $4653=3^2\cdot517$ and 517 leaves remainder 1 on division by 3, the full coefficient has exactly **two** factors of 3. A common bound on every summand would survive addition. A bound on one summand alone gives no such guarantee.

</details>

This two-step calculation extends the classical rank-one example. Its exponents belong to formal coefficients. The higher-rank proof requires its own local estimates. The animation’s final chapters show [a separate local estimate](https://math.uwaterloo.ca/~mrubinst/alpoge_claude_grh/zeta-paper_v2.pdf#page=13) and how corrected gains enter a bound for the whole chain.

[Download the companion animation on theta kernels](https://github.com/RQM-Technologies-dev/riemann-hypothesis/raw/refs/heads/main/docs/interactive/theta-kernel.html) to compare second and fourth derivatives. The [prime trace](interactive/prime-three.html) and [kernel animation](interactive/theta-kernel.html) both run offline.

## What does this buy?

Suppose a calculation asks you to divide the final output by two. The identity above lets you do that for every integer input and recover an integer pair. Divisibility answers a different question from ordinary size. The pairs $(6,4)$ and $(7,1)$ both have coordinate sum 10, yet only the first survives division by two inside the integer lattice.

In Alpöge’s argument the maps are theta lifts, and the lower bound for the iterated lift requires arithmetic estimates. The sum-and-difference rule is a teaching model: it isolates why proving a common factor provides information beyond counting the lifts or estimating their size. Its factor of two comes from the displayed identity. The actual proof must establish its own divisibility and compare it with the cost of the lifts. [Alpöge’s account, items 9–10 and 14–15](https://alpo.ge/remark.pdf#page=4)

**Try it.** After four passes, what common factor is guaranteed? Can you guarantee eight?

<details>
<summary>Check your reasoning</summary>

Two passes double both coordinates. Applying that identity twice gives $(4a,4b)$, so four is guaranteed. Starting from $(3,2)$ gives $(12,8)$, and 12 is not divisible by eight.

</details>

[Previous: why repeat a theta lift?](chain-of-theta-lifts.md) · [Next: weigh divisibility against size and level](divisibility-size-and-level.md) · [Return to the proof map](../README.md)
