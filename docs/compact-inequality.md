# From divisibility to volume in the compact proof

The first part reconstructs the compact Lean argument on paper. The second gives a rank-two quaternionic calculation for one of its costs. The calculation has not been identified with the actual theta family.

Source links below refer to [the compact edition at 72fead1](https://github.com/lsernau/grh-lean/tree/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact). The [older paired-index investigation](../quaternionic-descent.md) concerns a different version and a different local quotient.

## 1. Where the primes enter

Fix admissible data. Write $D>0$ for the row dimension, $c$ for the column dimension, $m$ for the number of lifts, $\ell=\log b$, $\mathcal B=fa\ell^3$, $L=\ell\mathcal B$, and $H=mk\,\mathrm{dirCost}$. Here $f$ counts infinite places, $a$ is the large order used in the construction and $k$ is the source rank. Write $T$ and $t$ for the counts of top and thick places.

Let $R_M(z)$ be the smoothed error for the chosen auxiliary prime $d$,

$$
R_M(z)=\sum_{\substack{\nu\le z\\\nu\equiv1\bmod M}}
\Lambda(\nu)(1-\chi_d(\nu))(1/\nu-1/z)
-\frac{\log z}{\varphi(M)}-C_{d,M}.
$$

Here $\chi_d$ is the Legendre symbol modulo $d$ and the constant is the real part of the regularized logarithmic derivative mean at 1. The quantity multiplied by $m$ is **a combination at two scales**,

$$
\mathcal R=a\{t[R_{N_0}(x)-R_{N_0}(x_1)]+T R_1(x_1)\}.
$$

This is [remainder_eq](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Endgame/ShortAndEnough.lean#L86), using [primeError](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Endgame/PrimeError.lean#L36). The difference cancels the constant for $N_0$.

At a nonsplit prime $p<x_1$ the [local request](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Curve/LiveSum.lean#L16-L29) for divisibility has the form

$$
A_p(y,\sigma)=\frac{1-\chi_d(p)}2
\sum_{\substack{e\ge1\\ e\ {\rm odd}\ \text{or}\ p=d}}
(y/p^e-w(-p^e\sigma))_+,
$$

$$
g_p=m\left(\sum_{\tau\ {\rm top}} A_p(a,\tau)
+k\sum_\sigma A_p(w(\sigma),\sigma)\right).
$$

Here $w$ is the nominal weight, either $a/x$ or $a/x_1$, and the argument of $w$ denotes the place action. Set $g_p=0$ outside that prime set. The logarithm of a prime power contributes its exponent times $\log p$. This is how local divisibility yields the weighted sums.

Let $e_p$ be the [allowed loss](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Columns/SizeEstimates.lean#L81-L92), with $\sum e_p\log p\le\mathcal B$. Put $\beta_p=\lceil g_p-e_p\rceil$. The [local divisibility lemma](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Columns/LocalStatement.lean#L280-L290) supplies a submodule of index exponent at most $c e_p$ on which the ramified inputs give outputs divisible to depth $\beta_p$, uniformly for the stated twists. This is a major arithmetic input.

Use $q=\prod_p p^{-\beta_p}$. At finite places this scaling spends the divisibility. At every archimedean embedding it changes the logarithm of the squared norm by $-2\sum_p\beta_p\log p$. Thus prime orders become a size saving. The [level estimate](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Endgame/ShortAndEnough.lean#L41-L71) cancels the large excess of jet size over the expected prime sum. The residual term is $-m\mathcal R$. This is the first point where a proposed substitute must reproduce the correct arithmetic weights.

## 2. The comparison

**[A. Short forms](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Endgame/ShortAndEnough.lean#L134-L143).** A spanning set of integral ramified columns gives translated, projected rows $y$ after scaling by $q$. For every conjugate $\sigma$ their untwisted lifts satisfy

$$
\|\Theta_1 y\|_\sigma^2\le e^h,\qquad h=H-m\mathcal R+L.
$$

For any finite family from $s$ translates the log index allowance is $\delta\le sc\mathcal B$. More precisely, [IndexLe](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Endgame/ShortAndEnough.lean#L128-L132) requires integral combinations with determinant of absolute value at least $\exp(-e'_p)$ at each allowed place and twist, with the sum of the $e'_p$ over every finite set at most $\delta$. The combinations may vary with place and twist.

**[B. Enough forms](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Endgame/ShortAndEnough.lean#L170-L176).** Select $s$ translates with $sc\le5D\log(1+b^2)$ spanning at least $(1-4/b^2)D$ dimensions. The nonzero common scalar preserves the span. Extract $n$ independent rows. By the Gram determinant inequality, the squared covolume is at most the product of the squared lengths, so [A and B together](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Endgame/LongForms.lean#L75-L92) give

$$
(1-4/b^2)D\le n\le D,\quad
V=nh,\quad \delta\le5D\log(1+b^2)\mathcal B,
$$

where $V$ is a common upper bound on the log squared covolume.

**[C. Integral forms are long](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Endgame/LongForms.lean#L16-L73).** For the same family,

$$
D(H-3L)\le V+2\delta.
$$

To see why, write $Z_\iota$ for the twisted volume divided by the untwisted one, using the selected twist for each embedding. The estimates on $Z$ and $Z^{-2}$ have upper bounds $V+2\delta+Db$ and $2D(2L-H)$ respectively. Their product $Z^2Z^{-2}=1$ and the product formula give

$$
0\le 2(V+2\delta+Db)+2D(2L-H).
$$

This yields $D(H-2L-b)\le V+2\delta$ before using $b\le L$. The statement depends on the twist selection, volume factorization, and completion of the rows. Ordinary positivity of a determinant alone would not give it.

### Cancel the common height

Substitute $V=nh$ and write $nh=Dh+(D-n)(-h)$. Dividing by $D$ gives

$$
m\mathcal R\le4L+\frac{D-n}{D}(-h)+\frac{2\delta}{D}.
$$

The sign matters. Dropping the missing dimensions without checking $h$ would be invalid. The [crude bound](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Endgame/ShortAndEnough.lean#L73-L83) gives $-h\le |H|+m|\mathcal R|\le b^2x^{99}$. Thus [the compact proof](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Main.lean#L121-L145) obtains

$$
\boxed{m\mathcal R\le4L+4x^{99}+10\log(1+b^2)\mathcal B
\le fa\ell^5.}
$$

For the [selected second scale](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Main.lean#L149-L166), $R_{N_0}(x_1)-(T/t)R_1(x_1)\le x^{-10^6}$. Divide by $m\cdot a\cdot t$ to get

$$
R_{N_0}(x)\le \frac{f\ell^5}{m t}+x^{-10^6}.
$$

With $m\ge\sqrt x$, $f=\varphi(N_0)T$, $t\ge T/\ell$ and $\ell=x^\epsilon$, the source gets $x^{-1/2+8\epsilon}$ eventually. The [one-sided criterion](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Endgame/OneSidedCriterion.lean#L11-L36) uses quadratic twists and Landau's lemma to exclude zeros on the right. Reflection then gives the line.

### A smaller bound already implicit in the comparison

Keep $2L+b$ in C. The same algebra yields

$$
m\mathcal R\le 3L+b+4x^{99}+10\log(1+b^2)\mathcal B
\le (23+o(1))fa\ell^4.
$$

Indeed $a\ge xb$, $b=\exp(x^\epsilon)$ for fixed admissible $\epsilon>0$, and $\log(1+b^2)=2\ell+o(1)$. With the same window this gives at most $(23+o(1))\varphi(N_0)x^{-1/2+5\epsilon}+x^{-10^6}$ for fixed modulus. This saves a power of $\ell$ relative to the rounded display. It changes neither the square-root exponent in the limit nor the arithmetic work required. This refinement is a paper deduction.

## 3. A quaternionic test of the index in A

The compact argument [adds index costs over translates](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Core/ModuleIndex.lean#L43-L49). Over a discrete valuation ring $O$ with uniformizer $\pi$ and fraction field $K$, take a matrix $F$ of scaled, lifted columns in a common integral target basis. For $n$ columns define

$$
E(F)=\operatorname{length}_O((O^r+FO^n)/O^r).
$$

This equals the minimum valuation of the determinant of an integral change of columns making all columns integral. Indeed the kernel of $O^n\to K^r/O^r$ induced by $F$ is the repair lattice. Its quotient has length $E$, and a basis of the kernel attains the minimum by Smith form. For a normalized valuation $v(p)=1$ the cost in log units is $E\log p$ in the unramified case, or $E\log p/e$ for ramification index $e$ if lengths are counted in uniformizer units.

For several blocks, the quotient is the sum of their images modulo the integral target. The sum of separate lengths can overcount overlapping images. We can compute the exact cost in a paired rank-two target.

### One reference block suffices

Take an inert odd prime in an imaginary quadratic field and work over its local ring. The involution preserves valuation. Represent a quaternion by

$$
Q(a,b)=\begin{pmatrix}a&b\\-\bar b&\bar a\end{pmatrix},\qquad
Q^*Q=(a\bar a+b\bar b)I.
$$

Here $*$ is conjugate transpose, also the adjugate in this representation. Write $\lambda(Q)=-\min(v(a),v(b))$, with $\lambda(0)=-\infty$. Adjoin $Q_0=I$ to $Q_1,\ldots,Q_s$. Choose $P$ among them maximizing $\lambda$. Then

$$
\boxed{E([Q_1|\cdots|Q_s])=\max_{0\le j\le s}\lambda(P^*Q_j).}
$$

**Proof.** The negative minimum valuation of the two-column minors of $[I|Q_1|\cdots|Q_s]$ is $E$ by Smith form. Pick a column $u$ of $P$ with an entry of maximal absolute value, in coordinate $i$. Every column $v$ can be written $v=\alpha_v u+w_v$ with $\alpha_v=v_i/u_i\in O$ and $(w_v)_i=0$. All $w_v$ lie on one line. Consequently

$$
\det(v,z)=\alpha_v\det(u,z)-\alpha_z\det(u,v).
$$

The ultrametric inequality shows that a largest minor uses $u$. The entries of $P^*Q_j$ are precisely the signed minors pairing a column of $P$ with a column of $Q_j$. This proves the formula, including the case $P=I$.

This is a linear scan after choosing a reference block. The same pivot works on ordinary two-row matrices. Quaternionic notation packages the relative products and does not improve the asymptotic cost against that baseline.

### Equal norms, unequal costs at a nonsplit prime

Use $N_0=18480$, $d=9239$ and $p=23$. These satisfy the [basic parameter congruence](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Data/Different.lean) and $-d$ is a nonsquare modulo 23. Put $z=11+\sqrt{-9239}$, $z\bar z=9360$ and

$$
U=Q\left(\frac{9359}{9361},\frac{2z}{9361}\right).
$$

Then $U^*U=I$, $9361=23\cdot407$ and $\lambda(U)=1$. The trace $2\cdot9359/9361$ has valuation $-1$. Cayley–Hamilton gives $U^2=(\operatorname{tr}U)U-I$, so $\lambda(U^2)=2$. In fact the same recurrence gives $\lambda(U^j)=|j|$ for every integer $j$, since for positive powers the leading term has strictly larger depth and adjoints preserve depth.

| Family | Separate costs added | True joint cost |
|---|---:|---:|
| $U,U$ | 2 | 1 |
| $U,U^{-1}$ | 2 | 2 |
| $U,U^2,\ldots,U^k$ | $k(k+1)/2$ | $k$ |
| $U^{\pm1},\ldots,U^{\pm k}$ | $k(k+1)$ | $2k$ |

For powers the answer is the largest exponent minus the smallest, including 0. All blocks have reduced norm one. Relative arithmetic orientation controls the cost. These matrices are examples over a relevant field, not samples from the theta construction.

Run `python3 experiments/qsg_local_index.py` for the [exact rational checks](../experiments/qsg_local_index.py) against every two-column minor in 1,771 families and the two power series through $k=16$.

### What would transfer to the compact proof?

Fix the same independent family from B at each test, and vary the allowed place and twist as in A. A sufficient condition is a common integral target decomposition into rank-two coordinate pairs, with the lifted columns expressible in the displayed blocks. If only individual vectors occur, one can adjoin their partners under $J(x,y)=(-\bar y,\bar x)$ in each pair. In a stable integral basis the enlarged image is $W+JW$ modulo the lattice, of length between $\operatorname{length} W$ and twice that value. Projecting to different target pairs and summing their costs is an upper bound by injection, possibly a large overestimate. A single projection is only a lower bound.

For each prime take a uniform upper bound $C_p$ on the resulting sum of pair costs in $p$-normalized valuation units over all required embeddings and twists. Then $\delta\le\sum_p C_p\log p$ would suffice. To improve the original index allowance this must beat $5D\log(1+b^2)\mathcal B$ after all basis, projection and extension costs. An $O(D\mathcal B)$ bound would remove its translate logarithm, although the $L$ terms in A and C would still remain.

The source uses valuation rings at arbitrary embeddings and a general [projected translate](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Rows/MonomialCoefficientVector.lean#L38-L57). No compatible integral pairing with a small total cost has been established here. The determinant pivot itself works over valuation fields by the same elimination, but a discrete length model requires appropriate finite descent or a direct valuation argument. The prime-dependent divisibility lemma and the twisted volume estimate remain necessary. A practical next test is to derive a common integral pair from the actual projected maps and bound their relative products uniformly before summing over primes.
