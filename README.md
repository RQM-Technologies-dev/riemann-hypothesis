# The Riemann Hypothesis, from primes to zeros

**What can a zero of a function tell us about the primes?** A zero of the Riemann zeta function contributes a wave to a formula for counting primes and their powers. Where the zero sits tells us how fast that wave grows.

Write a nontrivial zero as $\rho=\beta+i\gamma$. The **Riemann Hypothesis** says that every such zero lies on the same vertical line,

$$
\operatorname{Re}(\rho)=\beta=\frac12.
$$

Why one-half? The factor $x^\rho$ in the counting formula has magnitude $x^\beta$. At $x=10^8$, a zero on the line gives a magnitude of $10{,}000$. A hypothetical zero at $\beta=3/4$ gives $1{,}000{,}000$. The full counting error combines many waves, each with its own coefficient and phase. The challenge is to control that sum well enough to rule out every zero off the line.

## Follow the proof in five illustrated lessons

These lessons assume some familiarity with complex numbers and linear algebra. You can work through them in your browser with pencil and paper.

![Proof map connecting a chain of theta lifts and arithmetic estimates to a smoothed prime-power sum and the location of zeta zeros.](docs/figures/proof-map.png)

Read the map **from the bottom up** to see which questions the proof has to answer. Then follow the arrows down to see how the answers fit together.

1. **[How can a zero affect a prime count?](docs/zeros-and-primes.md)** Move a hypothetical zero sideways and compare the growth of two waves with the same frequency.
2. **[What does the proof actually count?](docs/smoothed-prime-powers.md)** Add up the prime powers through 10. Find out why 2 contributes sixteen times as much as 8 after smoothing.
3. **[Why repeat a theta lift?](docs/chain-of-theta-lifts.md)** Follow a function through a chain of spaces and see what each repetition can contribute.
4. **[Where does divisibility enter the lifts?](docs/divisibility-in-theta-lifts.md)** Apply a sum-and-difference rule twice. Prove that both outputs are even for every integer input.
5. **[When is the divisibility gain enough?](docs/divisibility-size-and-level.md)** Use a number line to see when the only possible answer is zero, and when a nonzero answer becomes possible again.

**[Interactive lessons](https://rqm-technologies-dev.github.io/riemann-hypothesis/)** · [Inside the theta kernel](https://rqm-technologies-dev.github.io/riemann-hypothesis/theta-kernel.html) shows when symmetry makes terms cancel. In [Follow the prime 3](https://rqm-technologies-dev.github.io/riemann-hypothesis/prime-three.html), count the factors along one path, then see how many survive the full sum. Both run in your browser.

## How the three main theorems fit together

The compact proof compares two bounds on the same geometric volume. Imagine vectors forming a parallelogram. Short sides limit its area from above. If the vectors have integer coordinates and are independent, their determinant is a nonzero integer, so the area is at least one. The proof develops a much more powerful version of this comparison in higher dimensions.

| Theorem | Question | What it supplies |
|---|---|---|
| A. Short forms | How small can we make the lifted vectors? | An upper bound that depends on the error in a weighted count of prime powers. |
| B. Enough forms | Do those vectors cover enough of the space? | An independent family spanning nearly all the dimensions, with a bound on its arithmetic cost. |
| C. Integral forms are long | How small can the volume actually be? | A lower bound from arithmetic constraints on the same family. |

Here is the key cancellation in a simplified model. Suppose the lower and upper bounds on a normalized logarithmic volume $V$ are

$$
H-E_1 \le V \le H-m\mathcal R+E_2.
$$

The common term $H$ drops out, leaving

$$
\mathcal R \le \frac{E_1+E_2}{m}.
$$

The chain has roughly $\sqrt{x}$ lifts. Dividing by $m$ gives a square-root gain **only if the costs stay under control**. In the full proof, $\mathcal R$ combines prime-counting errors at two scales. A separate analytic argument turns the resulting one-sided estimate into a restriction on zeros.

[Work through the full inequality](docs/compact-inequality.md) · [Read the analytic step in Lean](lean/upstream/grh-lean-72fead1/grh-compact/src/New/Endgame/OneSidedCriterion.lean)

## Read the formal proof

Levent Alpöge developed the proof with Claude. [Alpöge’s four-page account](https://alpo.ge/remark.pdf) gives an overview. The [original Lean theorem](https://github.com/leanprover-community/riemann-hypothesis/blob/712a6aef8fe265fb6f3a5fa1f3101a017aec8fe9/src/Main.lean#L4) and [joint verification statement](https://leanprover-community.github.io/blog/posts/riemann-hypothesis/) explain what was checked.

This repository includes a [pinned copy](lean/upstream/grh-lean-72fead1/SOURCE.md) of [Luke Sernau and collaborators’ compact edition](https://github.com/lsernau/grh-lean/tree/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact). It covers the classical hypothesis and its generalization to Dirichlet L-functions. Start with the [theorem statements](lean/upstream/grh-lean-72fead1/grh-compact/src/Statements.lean), then read the [guide](lean/upstream/grh-lean-72fead1/grh-compact/GUIDE.md) and the [central comparison](lean/upstream/grh-lean-72fead1/grh-compact/src/New/Main.lean).

## What our experiments taught us

RQM Technologies investigated whether quaternionic spectral geometry (QSG) could shorten Theorem C. One small example explains the limit we found.

**Try it.** Take $G=(1,0)$ and $\Theta=(1,t)$ for real $t$. What changes when $t$ moves from 0 to 2?

<details>
<summary>Check your answer</summary>

The dot product $\Theta\cdot G$ stays at 1. But the squared length $\Theta\cdot\Theta=1+t^2$ grows from 1 to 5. Knowing how much of a vector points along $G$ leaves its perpendicular component undetermined. In the arithmetic problem, that missing information can change the denominators we need to bound.

</details>

We found a way to compare all twists on one fixed space. A shared scalar cancels exactly, but the remaining volume can still carry large denominators. We also derived tighter error estimates under explicit hypotheses and checked the standalone implications in Lean. Applying all of those estimates to the original theta constructions remains a paper argument.

**The compact proof remains at 76,149 lines of Lean code across 794 files.** Our experiments produced no verified reduction in that count. The teaching examples and research files are separate from the pinned proof.

[Research findings and compression audit](docs/theta-closeout.md) · [Relative operator](docs/relative-theta.md) · [Lean estimates](docs/theta-index-and-volume.md) · [Full research archive](RESEARCH-INDEX.md)
