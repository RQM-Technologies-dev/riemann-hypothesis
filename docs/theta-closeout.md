# Closeout of the compact RH proof investigation

**Decision on 17 December 2026. Keep the 76,149-line source as the proof.** The QSG work gives a fixed comparison space and conditional estimates. It removes zero verified lines from the pinned proof. Close this compression route.

[Reproducible audit](../experiments/theta_closeout.py) · [Measured results and all 66 cases](../results/theta-closeout.json) · [Relative operator](relative-theta.md) · [Index and volume estimates](theta-index-and-volume.md) · [Lattice obstruction](theta-pairing-audit.md)

## Which cancellation is automatic?

At one lift stage let $B_i=\Theta_i^\dagger\Theta_i$, $v_i=\det B_i$, $M_i=\Theta_i^\dagger G_i=\gamma_i A$ and $g_i=\gamma_i\bar\gamma_i$. The subscript 0 denotes the untwisted choice. Let $D$ be the complex dimension and $E=\operatorname{im}A^\dagger$. On this common space the relative operator is

$$
K_i=h M_i^\dagger B_i^{-1}M_i
=g_i h A^\dagger B_i^{-1}A.
$$

The scalar factor therefore cancels **exactly** after normalization. For $c_i=\det_E K_i$,

$$
\frac{c_i}{g_i^D}=\frac{\det(hAA^\dagger)}{v_i},\qquad
\frac{c_i}{c_0}\left(\frac{g_0}{g_i}\right)^D=\frac{v_0}{v_i}.
$$

At any selected embedding, with additive valuation $\nu$, the signed denominator exponent of the product equals

$$
-\nu(c_i/c_0)-D\nu(g_0/g_i)=\nu(v_i)-\nu(v_0).
$$

Full local integrality of the product is equivalent to $\nu(v_i)\le\nu(v_0)$. For a single normalized determinant the corresponding criterion is $\nu(v_i)\le\nu(\det(hAA^\dagger))$. Thus removing $\gamma$ from the operator moves the problem back to controlling the volume. The algebra gives no bound on that valuation difference.

The [actual one-lift proof](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Rows/LiftVolumeHeight.lean#L103-L127) already multiplies the compression certificate by the inverse Hecke ratio to power $D$. The [fit-family hypotheses](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Selmer/FitTwists.lean#L256-L263) supply denominator and height estimates. The function named $\gamma$ under `denominator_le` is a real cost schedule, distinct from the complex comparison scalar in [exists_comparison_forms](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Rows/ComparisonForms.lean#L194-L206). No common divisibility identity follows from those two names. The [height definition](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Heights/Heights.lean#L18-L23) also includes one global witness and bounds at every archimedean conjugate. Pointwise cancellation of raw factors alone need not improve that certificate.

## A primitive family with fixed mixed map

Take $p=535919$, $q=6i+39j+731k$ with $|q|^2=p-1$. On right quaternionic spaces use $G=(1,0,0)^t$ and $\Theta_{s,n}=(s,1,nq)^t$. The coordinates are integral and the middle coordinate gives an integral left inverse. The two-column complex representation consequently has full rank even after reduction. With hook factor 1,

$$
M=sI_2,\quad B=bI_2,\quad b=s^2+1+(p-1)n^2,\quad
v=b^2,\quad c=s^4/b^2.
$$

Fix $s=p$ throughout the twisted family and use $(s,n)=(1,0)$ at the base. At depth $k$ choose $n$ with $\nu_p(b)=k$. Depth zero uses $n=0$. Positive depths start from $n=1\bmod p$. For $s=1$ the corresponding root satisfies $n^2=2\bmod p$, available since $p\equiv7\bmod8$. At either root the derivative $2(p-1)n$ is a unit. Of the next $p$ digits one continues the lift and the others stop at the current depth. Thus any depth is possible with **exactly the same** $M$, $A$, $G$ and $\gamma$ across the twists.

Select the twisted example only above $p$ and set each ratio to one elsewhere. The table gives signed least height allowances in units of $\log p$. For a rational ratio $y$ at $p$, $p^{-\nu_p(y)}$ times the family is a local unit everywhere. The product formula makes the bound sharp by [RelativeTheta.sharp](../lean/RelativeTheta.lean). Negative entries are allowed by the source's signed convention.

| Depth | Compression ratio | Inverse scalar power | Combined |
|---:|---:|---:|---:|
| 0 | −4 | 4 | 0 |
| 1 | −2 | 4 | 2 |
| 2 | 0 | 4 | 4 |
| 3 | 2 | 4 | 6 |
| 32 | 60 | 4 | 64 |

The reverse experiment uses the base $s=p$ at depth 2 and twists with $s=1$. The three costs are $2k,-4,2k-4$. Even a negative scalar contribution leaves unbounded residual cost. Both directions attain the sum of the individual sharp bounds, so no uniform strict improvement follows from pairing them. The audit checks depths 0 through 32 in both directions by integer and rational arithmetic.

These examples test the factorization, quaternionic symmetry and primitive integral coordinates. They are synthetic examples, with no claim to satisfy the full automorphic hypotheses. They rule out a shortcut from these properties alone. They do not exclude extra congruences in the actual theta family.

## Does the research shorten the Lean proof?

The [pinned project](https://github.com/lsernau/grh-lean/tree/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact) has Git `src` tree `b834f80c6399db99d54ce171ba541c4a95a4f90f`. The local tree matches. The audit strips nested block comments, line comments and blank lines, retaining strings. The import traversal starts at `Main` and stops at Mathlib. This measures module reachability, not which declarations the kernel uses.

| Scope | Code lines | Non-whitespace code characters |
|---|---:|---:|
| All 794 source files, all reachable | 76,149 | 4,511,672 |
| Six files reached only via the lift-volume import | 685 | 41,944 |
| Five restored by the comparison-form and Hecke inputs | 596 | 36,546 |
| Remaining lift-volume module | 89 | 5,398 |
| Standalone RelativeTheta research file | 157 | 5,066 |

The import deletion was simulated on the graph only. The resulting graph would omit required definitions. Restoring the two required imports leaves only [LiftVolumeHeight](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Rows/LiftVolumeHeight.lean) on this path. Its 89 lines include both local estimates. Its final assembly takes 25 lines, and [Theorem C itself](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/New/Endgame/LongForms.lean#L63-L71) takes seven code lines in addition to its supporting lemmas.

The standalone file contains extra tests and lemmas, and has fewer non-whitespace characters than the 89-line file. It assumes the local estimates that the original proves. Neither raw line count nor characters give a like-for-like replacement. All four standalone research files together contain 497 code lines outside the proof's import graph. The [earlier projector experiments](theta-witnesses.md) targeted another upstream lineage. Their local savings do not apply to this snapshot.

The fixed-space identity and direct height witness remain useful for exposition. The sharper index and unrounded volume estimates are conditional numerical improvements. The source still requires the comparison forms, the inverse Hecke ratio, the finite denominator estimate and tested projections. The relative operator supplies no independent substitute. The currently verified compact source is unchanged.

## Evidence

Run `python3 experiments/theta_closeout.py` from the research repository for the source-tree check, counts, diagnostic import removal and exact cancellation examples. The [standalone Lean record](../results/relative-theta.json) lists the pinned Mathlib revision, file hashes and axiom reports. All 11 reports matched on a fresh Lean 4.35.0 replay. The [index and volume record](../results/theta-index-and-volume-2026-12-17.json) concerns standalone implications as well. No modified compact project was built, no kernel-size reduction was measured and no upstream replacement was published.
