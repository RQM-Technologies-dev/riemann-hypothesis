# A relative operator for the twisted volume estimate

[Lean derivation](../lean/RelativeTheta.lean) · [Numerical and exact tests](../experiments/relative_theta.py) · [Verification record](../results/relative-theta.json) · [Earlier volume comparison](theta-index-and-volume.md)

**Result.** One fixed space suffices for comparing the twists at each lift stage. The mixed map alone cannot bound the height, even with exact quaternionic symmetry. Retaining the lift Gram matrix gives a direct height witness with the same costs as the unrounded comparison. The argument below distinguishes the standalone Lean statements from their application to the compact proof at commit `72fead1`.

## 1. What to double

Fix one lift stage. Write $\Theta_\vartheta:U\to V_\vartheta$ for `goodLift` and $G_\vartheta:T\to V_\vartheta$ for the comparison map. Here $T$ is the space of tables and $D=\dim_{\mathbb C}U$. The [comparison theorem](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Rows/ComparisonForms.lean#L194-L206) supplies

$$
M_\vartheta=\Theta_\vartheta^\dagger G_\vartheta=\gamma_\vartheta A,\qquad
A:T\twoheadrightarrow U,\qquad \gamma_\vartheta\ne0.
$$

Use orthonormal coordinates for the complex identities. On the external sum of a space with its conjugate set $J(x,y)=(-\bar y,\bar x)$ and $\widehat M=\operatorname{diag}(M,\bar M)$. Then $J^2=-I$ and $J_U\widehat M=\widehat M J_T$. A self-adjoint version on the entire finite-dimensional doubled domain is

$$
\widehat{\mathcal D}_M=
\widehat{\begin{pmatrix}0&M\\M^\dagger&0\end{pmatrix}}.
$$

This is the usual quaternionic structure on a doubled complex representation. Each singular value occurs twice. The determinant of a doubled square matrix is the squared absolute value of the original determinant. This does not give a halving of the arithmetic cost or a quaternionic structure on the original local lattice. See the [same-place obstruction](theta-pairing-audit.md).

## 2. What the mixed map loses

Set $p=535919$ and $q=6i+39j+731k$, so $|q|^2=p-1$. Use right quaternionic spaces, $G=(1,0)^t$ and $\Theta_n=(1,nq)^t$. In the ordinary complex representation,

$$
M_n=I_2,\quad G^\dagger G=I_2,\quad
B_n=\Theta_n^\dagger\Theta_n=b_n I_2,\quad b_n=1+(p-1)n^2.
$$

Thus even the entire mixed map and $G$ together leave the lift volume $b_n^2$ undetermined. For every $k\ge1$ choose $n$ with $v_p(b_n)=k$. Start at $n=1$. The derivative $2(p-1)n$ is a unit modulo $p$. Of the $p$ choices of next digit exactly one raises the valuation, and another stops it at $k$. This proves the claim at every depth.

Use the index-dependent family that chooses this example above $p$ and $\Theta_0$ elsewhere. Its inverse volume ratio $y$ is $b_n^{-2}$ above $p$ and 1 elsewhere. For $K=p^{2k}$ the product $Ky$ is a unit at every finite embedding. In [the source height convention](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Heights/Heights.lean#L18-L23) the exact least height allowance is

$$
2k\log p.
$$

Indeed $K$ is a witness with zero finite cost. Dividing any competing witness by $K$ gives a witness for the constant family 1 with the bound reduced by $\log K$. The [product formula](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Heights/Heights.lean#L63-L68) excludes a negative bound. Lean's `sharp` proves this last argument under the product-formula hypothesis.

This is a counterexample to a general estimate from $M$, $G$ and quaternionic symmetry alone. It is not an automorphic family. The linear maps even have integral coordinates, but their orthogonal projections can have large denominators. Here $A=I_2$ and $\gamma=1$, so the scalar height contributes zero.

## 3. Use one comparison space for every twist

Let $h>0$ be the hook factor, $B=\Theta^\dagger\Theta$, and $P=\Theta B^{-1}\Theta^\dagger$. In the basis of the lift image given by the columns of $\Theta$, [the source operator](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Rows/LiftVolumeHeight.lean#L23-L37) $hPGG^\dagger$ is represented by

$$
R=hB^{-1}MM^\dagger.
$$

Swap the order of the factors to define the relative operator

$$
\boxed{K_\vartheta=h M_\vartheta^\dagger B_\vartheta^{-1} M_\vartheta
 = h G_\vartheta^\dagger P_\vartheta G_\vartheta,\qquad
 E=\operatorname{im}A^\dagger.}
$$

Its quaternionic version is $\widehat K_\vartheta$ on $E\oplus\bar E$. The undoubled $K_\vartheta$ is positive definite on $E$ and zero on $E^\perp$. Its determinant must be taken **on $E$**. This space is independent of the twist because the nonzero scalar $\gamma_\vartheta$ does not change the range of $M_\vartheta^\dagger$.

The equality $K M^\dagger=M^\dagger R$ intertwines the two representations. If $W$ is a basis matrix of $E$ and $F$ reads those coordinates, the matrix $FM^\dagger$ is invertible and conjugates $R$ to $FKW$. Write $c_\vartheta=\det(FK_\vartheta W)$, $v_\vartheta=\det B_\vartheta$ and $g_\vartheta=|\gamma_\vartheta|^2$. Then

$$
v_\vartheta c_\vartheta=g_\vartheta^D \det(hAA^\dagger),\qquad
\frac{v_0}{v_\vartheta}=\frac{c_\vartheta}{c_0}
\left(\frac{g_0}{g_\vartheta}\right)^D .
$$

Here 0 denotes the untwisted datum. The common determinant cancels. Lean checks the intertwining, determinant and ratio algebra. The use of orthonormal coordinates does not assert that those bases are integral.

## 4. Direct height witness

Let $H$ witness the inverse scalar family $g_0/g_\vartheta$ at cost $s$. Suppose $|\sigma c_0|\le e^a$ for every complex embedding and $|\iota c_{\vartheta(\iota)}|\le e^{e_p}$ above $p$, with eventual partial sums of $e_p$ at most $b$. Use **one witness** $c_0H^D$. At every selected embedding the key identity is

$$
(c_0H^D)\frac{v_0}{v_\vartheta}
=c_\vartheta\left(H\frac{g_0}{g_\vartheta}\right)^D .
$$

If $H$ has archimedean budget $\alpha$ and finite budgets $f_p$, this gives $a+D\alpha$ at infinity and $e_p+Df_p$ at finite places. Therefore

$$
\boxed{\operatorname{HeightLe}\left(a+b+Ds,\ \iota\mapsto
 v_0/v_{\vartheta(\iota)}\right).}
$$

Lean's `joint_height` proves this implication for an explicit version of the height definition parameterized by the prime map and finite absolute values. There is no need to take a square root of a doubled determinant in a local field.

### How the source supplies the inputs

These are source-level mathematical deductions, outside the standalone Lean replay. The determinant equality already allows the two existing determinant bounds to be reused. The following also explains how they can be expressed directly on $E$.

- **Infinity.** For $\zeta\in E$ the source guarantees $G_0\zeta$ is tested. Put $w=K_0\zeta$ and choose table coordinates $\eta=\overline{\sigma^{-1}(\overline{\sigma w})}$. In the source table coordinates the Weyl Gram matrix is rational, so $\sigma\langle\eta,w\rangle=\|\sigma w\|^2$ and $\|\sigma'\eta\|=\|\sigma w\|$, where $\sigma'=\mathrm{conj}\circ\sigma\circ\mathrm{conj}$. Apply [conjugate Cauchy–Schwarz](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/Lib/Adelic/CuspForms/LevelForms.lean#L164-L173) to $h\langle G_0\eta,P_0G_0\zeta\rangle$, the [tested projection bound](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Selmer/FitTwists.lean#L92-L100) to the second entry and the comparison estimate to both. This yields $\|\sigma w\|^2\le e^{2rB_0}\|\sigma w\|\,\|\sigma\zeta\|$. Thus the determinant on $\sigma E$ has magnitude at most $e^{2DrB_0}$. This argument uses an operator norm directly in place of the source's eigenvalue-by-eigenvalue estimate. It never assumes that $\sigma$ commutes with conjugation.
- **Finite places.** Use the [same hook-scaled functionals](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Rows/LiftVolumeHeight.lean#L47-L71) $\ell_a(\zeta)=\langle f_a,\zeta\rangle$ on $E$. The [maximum-minor basis lemma](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/Lib/General/LinearAlgebra/CommonEigenvectors.lean#L19-L31) gives $z_j$ with coordinate forms $\ell_{a_i}$ and $|\iota\ell_a(z_j)|\le1$. The matrix of $K$ has entries $\langle G f_{a_i},P G(hz_j)\rangle$. As in the source, the left inputs are integral at all embeddings above the prime, and the hook in $\ell_a$ gives integrality of the right inputs at the selected embedding. They are tested since $hz_j\in E$. Now [DenominatorLe](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Selmer/FitTwists.lean#L47-L55) gives $e_p=Dr\beta_p$. The basis may vary with the place. Its determinant result is invariant. The common $E$ allows this choice without selecting a basis of each moving lift image.
- **Scalar.** The [Hecke comparison](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Rows/HeckeValueHeight.lean#L220-L225) and $\sum\beta_p\le B_0$ give $a=2DrB_0$, $b=DrB_0$, $s=10mx^{999}+k(6B_0-U)$, with $U$ the source direction cost.

The one-lift height cost is therefore $D[(3r+6k)B_0+10mx^{999}-kU]$. In the [earlier comparison](theta-index-and-volume.md) the product of these estimates, chain constants and row completion give

$$
D\left[H_{\rm main}-(3r+6k)mB_0-m^2(10+t)x^{999}-b_{\rm scale}\right]\le V+2\delta .
$$

The proof still needs the Hecke ratio estimate, the denominator theorem, tested projections and the product formula. The simplification is the fixed domain, direct operator-norm argument and one height witness. There is no new numerical saving over the unrounded comparison. Ordinary complex matrices give the same calculation.

## Verification and scope

The [standalone Lean file](../lean/RelativeTheta.lean) checks the doubled structure, fixed-space algebra, witness and sharpness lemmas. The [experiment](../experiments/relative_theta.py) compares orthonormal compression, lift coordinates and fixed table coordinates on 192 synthetic complex cases, then checks the integer example through depth 32. Neither the arithmetic specialization nor a replacement of the upstream [one-lift theorem](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Rows/LiftVolumeHeight.lean#L103-L127) has been replayed. No full-project dependency or runtime reduction is claimed.

Run from the research repository with a prepared compact Mathlib environment and NumPy installed.

```sh
repo="$PWD"
(cd "$HOME/.cache/rqm-theta/compact-72fead1" && lake env lean "$repo/lean/RelativeTheta.lean")
python3 experiments/relative_theta.py
```
