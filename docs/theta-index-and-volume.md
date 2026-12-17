# The index bound and the twisted volume comparison

[Lean index estimates](../lean/ThetaIndexBound.lean) · [Lean determinant and height identities](../lean/TwistedVolume.lean) · [Exact QSG test](../experiments/twisted_volume.py) · [Previous audit](theta-pairing-audit.md)

These standalone Lean results cover numerical estimates, uniform assembly from local witnesses and the algebra of the comparison. They do not yet construct the local witnesses on the compact theta spaces. Source links use the downloaded commit.

## 1. Uniform index bound

Set $\ell=\log b$, $u=\ell^{1/6}$, $Y=x_1$, and $\mathcal B=fa\ell^3$. Let $P$ be the served primes below $Y$ and $N$ the exceptional level. The number of translates times the column dimension is denoted by $c$. The row dimension is $D$.

The source [uses the same allowed loss for divisibility and index](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Columns/LocalStatement.lean#L280-L307). Preserve exactly the same rational scaling and divisibility threshold. For the determinant allowance retain the [individual marked Hecke estimates](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Columns/MarkedPrimeType.lean#L12-L18) before [the rounding step](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Columns/LocalStatement.lean#L230-L240).

For each allowed embedding and twist the full mark $S$ can vary. Its conjugate orbits partition $T$ top places. Each orbit has at least $m$ elements and the two halves have equal size. The lemma `pair_totals` gives $m|S|\le T$ and $\sum A_i=aT/2$ from those hypotheses. The number-theoretic orbit argument is [in the earlier audit](theta-pairing-audit.md#count-each-orbit-once).

Write $j_p=\lceil 2mfa/p\rceil$. The lemma `marked` proves the finite inequality

$$
m\sum_{i\in S}\left(128A_i\frac{\ell}{mp}+\frac{j_p}{x^{14}}+x^{40}\right)
\le \frac{65aT\ell}{p}.
$$

Its explicit scale condition is $2mfa+Y(1+x^{54})\le a\ell x^{14}$. For fixed base data this holds eventually by [the magnitude estimates](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Data/Magnitudes.lean#L151-L157), $m\le2\sqrt x$, $a\ge xb$ and $\log Y\le u$. This last specialization is a paper step. The lemma uses the ceiling itself and therefore includes the rounding error.

The uniform allowance no longer depends on the choice of mark. At $N$ keep [the Fourier estimate](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Seesaw/LiftCharacters.lean#L128-L131) of $4mfb$ per column. At all remaining primes the local proof permits exponent zero. The theorem `Scales.assemble` gives a single schedule valid over every finite set of primes and all local choices. The predicate `ok p j e` stands for existence of a repair of log cost at most $e$. Its inputs are monotonicity and separate local repair witnesses, with the marked witness allowed to depend on $j$. There is no assumption of a global index bound. This mirrors the order of quantifiers in [Data.IndexLe](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Endgame/ShortAndEnough.lean#L128-L132).

The formal proof uses the harmonic bound, $\log N\le30m\ell$, $T\le f$ and $c\le5D\log(1+b^2)\le15D\ell$. It yields

$$
\delta\le c\left[65aT\ell\sum_{p\in P}\frac{\log p}{p}+4mfb\log N\right]
\le9150Dfa\ell^2u^2.
$$

The two terms cost at most $130fa\ell u^2$ and $480fa\ell u^2$ before multiplying by $c$. Thus $9150=15(130+480)$. The finite relative estimate is $\delta u^4\le9150D\mathcal B$, so $\delta/(D\mathcal B)\to0$ when $u\to\infty$. Lean checks the finite inequalities including the rewrite $\ell^2u^2=\ell^{7/3}$. The limit is a paper deduction.

## 2. What the doubled operator can recover

Use finite-dimensional complex Hilbert spaces with the full space as domain. For a rectangular lift $A$, the standard self-adjoint block operator is

$$
\mathscr D_A=\begin{pmatrix}0&A^*\\A&0\end{pmatrix}.
$$

The Lean lemma `spectral` proves by Schur complement that

$$
\det(I+z\mathscr D_A)=\det(I-z^2 A^*A).
$$

This avoids taking the determinant of a singular doubled operator. The highest coefficient recovers the signed Gram determinant for an injective lift. The lemma `mixed` permits an independent second leg $B$ and gives $\det\begin{pmatrix}0&-B\\A&I\end{pmatrix}=\det(BA)$. This packages mixed information but does not bound it.

In [the actual comparison](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Rows/LiftVolumeHeight.lean#L23-L37) set $L=\operatorname{im}A$. The crucial operator is $h P_L G G^*|_L$, where $h$ is the hook factor and $G$ is the comparison map. The source uses $A^*G=\gamma R$ for a fixed surjection $R$ and a twist-dependent scalar $\gamma$. The spectrum of $A^*A$ omits the position of $L$ relative to $G$.

### Exact quaternionic stress test

Take $p=535919$, $q=6i+39j+731k$, so $q^2=-(p-1)$. Let $c=(2-p)/p$ and $d=2/p$. The quaternionic unitary matrix

$$
M=\begin{pmatrix}c&dq\\dq&c\end{pmatrix}
$$

has $c^2+(p-1)d^2=1$. Use $G=(1,0)^t$ and $A_n=M^nG$ as maps of right quaternionic modules. These maps respect the standard quaternionic structure on their complex representations. Both have Gram matrix $I_2$. Yet $A_n^*G=a_n I_2$, where $a_0=1$, $a_1=c$ and $a_{n+1}=2ca_n-a_{n-1}$. Since $v_p(c)=-1$ and $p$ is odd, induction gives $v_p(a_n)=-n$ by unequal valuations. With hook factor 1 the compressed determinant is $a_n^4$, of valuation $-4n$.

The exact test covers $0\le n\le32$. This is a counterexample to deriving the compressed determinant allowance from the individual spectra and quaternionic symmetry alone. The example has the scalar factorization above but is not a family of automorphic theta lifts. Its growing denominators illustrate why the source keeps the projection and Hecke height inputs.

## 3. Tighten C without changing the operator

The [proof of the one-lift estimate](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Rows/LiftVolumeHeight.lean#L103-L127) combines the following costs per row, where $B_0=\mathcal B/(mk)$, $X=x^{999}$ and $U=\mathrm{dirCost}$.

| Source | Cost per row |
|---|---:|
| [Comparison forms at infinity](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Rows/ComparisonForms.lean#L200-L206) | $2rB_0$ |
| [Finite projection denominators](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Rows/LiftVolumeHeight.lean#L43-L51) summed over primes using the fit-family bound | $rB_0$ |
| [Inverse Hecke ratio](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Rows/HeckeValueHeight.lean#L223-L225) | $10mX+k(6B_0-U)$ |

Keep this sum through all $m$ lifts. [The chain constants](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Rows/RowVolume.lean#L32-L39) contribute $2m^2tX$ per row in the inverse-square bound by [CostsSquares](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Exchange/CostOfSquares.lean#L14-L18). Here $t=5r$ denotes a rank, distinct from the count of thick places in the preceding notes. Squaring the row ratio, multiplying by the inverse squared ratio and applying the product formula divides this last allowance by two.

The lemma `paired_comparison` works with abstract multiplicative height bounds and explicit cancellation. It gives the following conditional inequality, with $H=mkU$.

$$
D\left(H-(3r+6k)mB_0-m^2(10+t)X-b\right)\le V+2\delta.
$$

Combining the [unrounded A and B estimates](theta-pairing-audit.md#combine-the-unrounded-estimates) with this C gives the Lean lemma `central`,

$$
m\mathcal R\le (3r+11k)mB_0+m^2(10+t)x^{999}+b+5x^{99}+2\delta/D.
$$

For fixed base parameters, $k=r+1-m$, $r\asymp x^5$, $m\asymp\sqrt x$, $\ell=x^\epsilon$ and $a\ge x\exp(x^\epsilon)$. Consequently $r/k\to1$, all displayed polynomial terms and $b$ are $o(\mathcal B)$, and the index term is $o(\mathcal B)$ by part 1. This gives the paper bound

$$
m\mathcal R\le(14+o(1))fa(\log b)^3.
$$

The logarithmic improvement comes from retaining the original estimates. It does not change the limiting square-root exponent. No shortening of the compact Lean dependency graph is claimed.


## Boundary between the standalone lemmas and the compact project

For the index specialization take the local choices at $p$ to be empty if $p$ is composite, and otherwise the embeddings and twists of level coprime to $p$. The repair predicate for a fixed selected family $y$ of size $n$ is

$$
\exists M\in M_n(O_j),\quad e^{-e_p}\le |j(\det M)|_p,\qquad
\Theta_\vartheta\left(\sum_k M_{ik}y_k\right)\in L_j\quad\text{for every }i.
$$

Increasing $e_p$ weakens the determinant condition. The hypotheses of `assemble` require a repair at each prime, before summing over primes. The marked case must use the unrounded exponent in the product of Hecke operators, then the same pullback and finite-sum operations used in [the original proof of short forms](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Endgame/ShortAndEnough.lean#L154-L168). The existing rounded conclusion alone is insufficient. The choices in `assemble` can vary with the embedding and twist while the schedule $e_p$ cannot.

For the volume specialization use the commutative monoid of complex families indexed by the selected prime embeddings. The three factors are the twisted-to-untwisted volume ratio, the product of inverse single-lift ratios, and the inverse squared absolute constant ratio to power $D$. [Volume factorization](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Rows/RowVolume.lean#L32-L39) gives the exact cancellation. The numerical cost for the chain must be supplied **before** weakening it to $D(\ell\mathcal B-H)$. The constants likewise enter before weakening their cost to $2D\ell\mathcal B$.

The source interpretations in these two paragraphs and the asymptotic estimates remain outside the standalone Lean check. No code in the downloaded snapshot was edited.

## Reproduction

The [2026-12-17 replay record](../results/theta-index-and-volume-2026-12-17.json) includes file hashes and the axiom reports for eleven checked declarations. All report only the three standard axioms.

The [check script](../lean/check_theta_estimates.sh) expects a prepared Lean project with the pinned Mathlib dependency already built. From the research repository run

```sh
lean/check_theta_estimates.sh "$HOME/.cache/rqm-theta/compact-72fead1"
python3 experiments/twisted_volume.py
```

The build directory above is the local copy used for verification. For a separate setup copy the compact project to a fresh directory, run `lake exe cache get` there, and pass its path to the script. Lean is pinned to 4.35.0 and Mathlib to `56a005855ea17e0b0958f73ec801ae140b0a1679`.
