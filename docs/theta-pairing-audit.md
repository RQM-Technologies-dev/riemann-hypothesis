# Do the theta lifts preserve a quaternionic pairing?

**Conclusion.** Ordinary complex conjugation rules out a quaternionic endomorphism preserving any one of the full local lattices used here. The full block action independently rules out a commuting antilinear symmetry on the lift image. There is useful arithmetic pairing across conjugate places. Retaining those counts and the original Hecke estimates gives a smaller index allowance on paper.

This follows the [central inequality](compact-inequality.md) at [compact commit 72fead1](https://github.com/lsernau/grh-lean/tree/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact). It distinguishes an endomorphism on an existing space from a construction on a doubled space.

## What was tested

For each allowed twist $\vartheta$, the source [composes the theta lifts](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Seesaw/GradingsOfY.lean#L91-L107), [restricts the target](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Seesaw/GradingsOfY.lean#L133-L146), then [restricts the domain to good rows](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Rows/RowVolume.lean#L25-L30). Call the resulting map $\Theta_\vartheta:V\to W_\vartheta$. The rows have [positive dimension](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Filling/FillingTheorem.lean#L45) and the chain is [injective](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Exchange/ChainNorms.lean#L49-L55).

The proposed pair would satisfy $J_V^2=J_W^2=-I$, $J(av)=\bar a Jv$ and $J_W\Theta_\vartheta=\Theta_\vartheta J_V$. Thus the image must be stable. At a prime $p$ and embedding $j:\mathbb C\to\mathbb C_p$ the target module is

$$
L_j=\{w:\ G_{j,g}(w)\le1\text{ for all }g\},\qquad
G_{j,g}(aw)=|j(a)|_pG_{j,g}(w).
$$

These are the [actual Weyl gauge rules](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/Lib/Adelic/CuspForms/ClassReps.lean#L36-L64) and [integral forms](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/Lib/Adelic/CuspForms/LevelForms.lean#L175-L196). [IndexLe](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Endgame/ShortAndEnough.lean#L128-L132) uses the ring of **all complex scalars** of $j$-absolute value at most one. Restricting scalars to the quadratic field from the earlier example changes this problem.

## Obstruction 1. A conjugate-linear map is unbounded on the local module

Let $z=(1+i\sqrt{4p-1})/2$. Then $z+\bar z=1$ and $z\bar z=p$. At $j$ one root has absolute value 1 and the other $1/p$. Indeed the product has absolute value $1/p$, the sum has absolute value 1, and unequal absolute values give the larger one for the sum. Let $a$ be the reciprocal of the unit root. Then $|j(a)|_p=1$ but $|j(\bar a)|_p=p$.

There is a nonzero $w\in L_j\cap\operatorname{im}\Theta_\vartheta$ whenever $p$ is prime to the twist level. The [crude rows](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Exchange/CrudeRows.lean#L186-L195) span the principal forms, their good projections span the rows, and [projection preserves integrality](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Rows/MonomialCoefficientVector.lean#L44-L56) after the indicated nonzero scaling. Apply injectivity. These include the [twists used in C](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Selmer/FitTwistsExist.lean#L19-L26) at their selected primes.

If $J^2=-I$, then $Jw\ne0$. At some argument $g$ its gauge is positive, since the gauge evaluates the coordinates through an invertible weight action. Yet

$$
a^n w\in L_j,\qquad G_{j,g}(J(a^n w))=p^nG_{j,g}(Jw).
$$

No fixed denominator can repair this. The same proof works on the row lattice pulled back along $\Theta_\vartheta$. It also works after replacing a lattice by a nonzero bounded submodule over the same valuation ring. This obstructs even an embedding-dependent choice of ordinary complex-antilinear $J$ at a single embedding.

## Obstruction 2. The lifted image carries a nonreal scalar action

Use the [block equivariance formula](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Seesaw/GradingsOfY.lean#L109-L131) with the original block equal to identity. At one chosen place over $g_0$ take a diagonal reduction on the first added block with determinant $u$ and all other blocks identity. The residue lift exists by the same reduction section used for [groupLift](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Seesaw/GradingsOfY.lean#L148-L160). This tests the **larger block action** on algebraic forms, beyond the restricted level subgroup.

On the image the action is multiplication by $\omega_w(u)$ by [liftTame](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Seesaw/GradingsOfY.lean#L45-L47) and the [twist support and weights](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Seesaw/IndexTypes.lean#L184-L222). Twist support is prime to the chosen level primes, so twisting cannot change this factor. [The square of the character is nontrivial](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Data/ChosenPlaceLevels.lean#L84-L91). Choose a unit $u$ where its square differs from 1. The finite-order scalar $c=\omega_w(u)$ is then nonreal.

A commuting antilinear $J$ on the image would satisfy $cJw=J(cw)=\bar cJw$. Hence $Jw=0$. This second obstruction uses equivariance. Bare intertwining of two linear maps alone would not require commutation with every block action.

## What survives across places

Put $j^c=j\circ\mathrm{conj}$. The source [already pairs](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Heights/OneDeterminant.lean#L124-L149) $L_{j^c}$ with $L_j$ by a Hermitian Gram matrix, holding the selected twist fixed. It uses independent integral combinations on the two sides. There is no identification of one lattice with the other in that argument.

There is always a construction on the external sum $W\oplus\overline W$. Write $c_W:W\to\overline W$ for the canonical antilinear map. Then

$$
J(w,c_W v)=(-v,c_W w)
$$

squares to $-I$ and intertwines $\Theta\oplus\bar\Theta$ with its doubled source. It takes $L_j\oplus c_W L_{j^c}$ to $L_{j^c}\oplus c_W L_j$. The index of a direct sum adds the two local costs. This gives no automatic saving. A different descent to smaller scalar rings or a symmetry also acting on the group would require its own transport and index argument.

The [earlier example](compact-inequality.md) at 23 is inert in the small quadratic field. It is outside the served branch since $-23$ has order 4 modulo 5 and $5\mid18480$. In the served branch [marked places are split in the larger field](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Columns/JetExponentBound.lean#L97-L101). The earlier two-row pivot cannot be assumed on these modules.

## A smaller actual index allowance

This deduction uses the compact proof's estimates as mathematical inputs. No quaternionic symmetry assumption is needed. Fix the base parameters and $0<\epsilon<1/100$, and let $x$ grow along the data used in the proof, including the final choice of $x_1$. Write $\ell=\log b=x^\epsilon$, $T=\#\mathrm{tops}$, $f=\varphi(N_0)T$, $C=\dim\mathrm{Column}$, $D=\dim V$, and $\mathcal B=fa\ell^3$. Use natural logs. The [scales](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Data/AdmissibleData.lean#L24-L34), [place counts](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Data/Different.lean#L166-L176), [magnitude bounds](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Data/Magnitudes.lean#L148-L158) and [data choice](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Data/DataExist.lean#L47-L52) give

$$
m\le2\sqrt x,\quad a\ge xb,\quad \log x_1\le\ell^{1/6},\qquad
f=O_{N_0,d}(x^{11}\ell^{1/5}).
$$

### Count each orbit once

At a served prime $p<x_1$ choose a [full mark](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Exchange/CrudeModularData.lean#L75-L98). Write $o$ for the order of $-p$ modulo $N_0$ and $h$ for its order modulo $N_1$. Then $o$ is odd and $m\mid h$ by [the served-prime lemma](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Columns/JetExponentBound.lean#L19-L29). The top places over a pair $\{l,l^*\}$ form a single orbit of $(-p)^o$ of length $h/o$ by [the orbit construction](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Columns/MarkedPrimeType.lean#L19-L55). Successive places alternate between $l$ and $l^*$. Since $m$ is a power of two, $m\mid h/o$. The full mark selects exactly one member of each pair. Consequently

$$
|\Lambda|\le T/m,\qquad \sum_{l\in\Lambda}A_l=aT/2,
\qquad A_l=a\,\#\{\tau\text{ top inducing }l\}.
$$

These equalities count places, not independent eigenvectors.

### Separate the index cost from the divisibility loss

Let $j_p=\lceil 2mfa/p\rceil$. The [unrounded single-operator bound](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Columns/MarkedPrimeType.lean#L12-L18) and [product rule](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Core/ModuleIndex.lean#L56-L67) applied to the same $m$ passes as [the source](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Columns/LocalStatement.lean#L230-L240) give an index exponent at most $C I_p$, where

$$
I_p=m\sum_{l\in\Lambda}\left(\frac{128 A_l\ell}{mp}+\frac{j_p}{x^{14}}+x^{40}\right)
\le\frac{64aT\ell}{p}+T\left(\frac{j_p}{x^{14}}+x^{40}\right).
$$

Dividing the second term by $aT\ell/p$ bounds its relative contribution by

$$
\frac{2mf}{x^{14}\ell}+\frac{x_1}{a\ell}(x^{-14}+x^{40})=o(1).
$$

The first term tends to zero by the bound for $f$ and the second by $x_1\le\exp(\ell^{1/6})$, $a\ge x\exp(\ell)$. Thus $I_p\le65aT\ell/p$ uniformly for sufficiently large $x$. Keep the original scaling $q$ and the full allowed loss for the divisibility threshold. Only the determinant allowance changes.

For other primes [the local construction](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Columns/LocalStatement.lean#L285-L307) uses exponent zero except at the level $N$, where [the Fourier bound](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Seesaw/LiftCharacters.lean#L128-L131) gives $I_N=4mfb$. As [$\log N\le30m\ell$](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Seesaw/IndexTypes.lean#L160-L162), this costs at most $480fa\ell$ after weighting.

### Sum over primes and translates

The elementary harmonic bound $\sum_{p<x_1}(\log p)/p\le(\log x_1)(1+\log x_1)$ suffices. For the same $s$ translates from [Theorems A and B](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Endgame/ShortAndEnough.lean#L137-L178), $sC\le5D\log(1+b^2)$. Carrying $I_p$ through the same submodule and projection arguments yields

$$
\delta\le5D\log(1+b^2)
\left[65aT\ell\log x_1(1+\log x_1)+480fa\ell\right]
=O(Dfa\ell^{7/3})=o(D\mathcal B).
$$

This meets the earlier $O(D\mathcal B)$ target without changing the translate selection. The improvement comes mainly from retaining the unrounded Hecke estimate and separating the prime cases. Even cruder counts $|\Lambda|\le f$, $\sum A_l\le af$ give the same asymptotic order, with a larger constant. The alternating pairs refine the constant.

Substitute into [the central comparison](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Main.lean#L121-L145). Its index term $2\delta/D$ is now lower order than $\mathcal B$. With the original $L=fa\ell^4$ and $4x^{99}=o(L)$ one obtains $m\mathcal R\le(4+o(1))L$ before the final rounding. The square-root exponent is unchanged. This tightens an allowance and does not eliminate the marked-operator proof, Selmer estimates or theta lifts. No reduction in Lean dependency count has been measured.

### Combine the unrounded estimates

The same calculation lets us isolate the leading cost. In [the size part of A](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Endgame/ShortAndEnough.lean#L143-L153), retain $x^{99}$ from projection and one $\mathcal B$ each from [the short inputs](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Columns/ChainValuation.lean#L251-L252), [the chain](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Columns/LocalStatement.lean#L201-L203) and [the height estimate](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Endgame/ShortAndEnough.lean#L43-L47). The scaling and gains together contribute at most $2\mathcal B$ by the floor inequality and the original weighted loss bound. Thus we may use

$$
h'=H-m\mathcal R+5\mathcal B+x^{99}.
$$

The same missing-dimension estimate works since $-h'\le |H|+m|\mathcal R|$. Use [the two height inequalities in C](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Endgame/LongForms.lean#L16-L73) before absorbing $b$ into $L$. Then $D(H-2L-b)\le nh'+2\delta$, giving

$$
m\mathcal R\le 2L+b+5\mathcal B+5x^{99}+2\delta/D
=(2+o(1))fa\ell^4.
$$

This is an upper allowance, not a claim of sharpness. The leading $2L$ now comes from the twisted volume comparison. Further reducing the index alone cannot remove that term.

## Verification

- [Standalone Lean lemmas](../lean/ThetaPairingObstruction.lean) prove scalar escape, unboundedness from the gauge hypotheses and the scalar-action obstruction. Checked with Lean 4.20.0-rc5 and Mathlib at `3008304e7959628b0759667dd5321149ae9b8100`. All three report only `propext`, `Classical.choice` and `Quot.sound`. To repeat in a matching Mathlib environment, use `lake env lean /absolute/path/to/ThetaPairingObstruction.lean`.
- [Arithmetic checks](../experiments/theta_marked_pairs.py) run with `python3 experiments/theta_marked_pairs.py`. They check the scalar witness at 168 primes and 255 local orbit cases with $N_0=18480$, $d=9239$. They instantiate local congruences only. They do not generate full admissible data or compute theta values.
- The application to the compact definitions and the tighter index estimate are paper arguments. No Lean 4.35 compact build or upstream modification was performed.
