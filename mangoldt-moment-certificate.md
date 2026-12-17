# A finite-order certificate for completed Mangoldt moments

Let \(0\le a\le 1/2\), \(u=a^2\), and put \(s=1/2+z\). Use the
Fourier convention \(\widehat k(t)=\int k(x)e^{itx}dx\). The moments
are \(m_{2r}=(-1)^r k_a^{(2r)}(0)\), with odd moments zero. All values
at zero width use the continuous limit.

## Regrouping the original weights

Write \(C(s)=s(s-1)\pi^{-s/2}\Gamma(s/2)/2\). In the absolutely
convergent half-plane \(\Re s>1+|\Re a|\), the Laplace transform of the
smoothed, completed Mangoldt kernel is
\[
 \partial_u[\xi(s+a)\xi(s-a)] .
\]
Indeed the logarithmic derivative in width of its zeta factors is
\(\sum_n\Lambda(n)n^{-s}\sinh(a\log n)/a\).
The two completion factors contribute
\[
 \frac{(\log C)'(s+a)-(\log C)'(s-a)}{2a}
 =\sum_{k\ge1}\frac1{(s+2k)^2-a^2}
  -\frac1{(s-1)^2-a^2}.
\]
This follows by the digamma recurrence and expansion, or by integrating
the continuous part of the completed measure. The two terms on the
right are respectively the archimedean and subtracted prime-main-term
transforms. Multiplication by the zeta factors converts the prime term
into
\[
 \tfrac12\sum_{d,e\ge1}(de)^{-s}\log^2(e/d)\,
              \operatorname{sinhc}(a\log(e/d)),
 \qquad \operatorname{sinhc}(x)=\sinh(x)/x .
\]
This is direct differentiation of the two Dirichlet series followed by
interchanging \(d,e\). Equivalently it uses
\(\sum_{k\mid n}\Lambda(k)=\log n\). The factor is positive at positive
real \(s\) for \(e\ne d\), but inverse Mellin integration is oscillatory.

Mellin inversion gives, for \(z=12+it\),
\[
 m_{2r}(a)=\frac1{2\pi}\int_{\mathbb R}(-z^2)^r
           \partial_u[\xi(s+a)\xi(s-a)]\,dt .
\]
The kernel on the line \(\Re z=0\) is the transverse-growth multiplier.
The product and its width derivative are entire in \(z\). On each fixed
vertical strip the gamma factors give exponential decay at large
imaginary part against the polynomial growth of zeta and its derivative.
Thus the contour displacement and differentiation under inversion are
valid, including at zero width. No division by a potentially vanishing
xi on the critical strip enters the argument.

## Finite computation

Use \(N=2^{18}\), replace each zeta factor by
\(S_N(s)=\sum_{n=1}^N n^{-s}=\zeta(s)-\zeta(s,N+1)\), and retain the
exact completion factors. At each quadrature node compute the even
Taylor coefficients in a formal variable \(b\) of
\[
 (-z^2)^r[C(s+b)S_N(s+b)][C(s-b)S_N(s-b)].
\]
After differentiation in \(u\), coefficient \(j\) is \(j+1\) times
coefficient \(2j+2\) of the original polynomial in \(b\).
Use \(0\le j\le35\), mesh \(h=1/16\), and \(|t|\le320\).
Conjugation lets the code sum just the nonnegative nodes. Integrate
coefficients first, then evaluate the resulting real polynomial by
interval Horner evaluation on the whole interval \(u\in[0,1/4]\).
All finite evaluations and sums use Arb balls at 170 bits. Decimal
serialization between workers carries the radii. The Hurwitz-zeta
difference evaluates exactly the specified finite sum within ball error.

## Error bounds

Put \(B=10^{32}\). For \(r\le4\), \(11\le\Re z\le13\), \(t=\Im z\),
and \(|b|=2\), the absolute value of either the finite or infinite
undifferentiated integrand above is at most \(B e^{-|t|/3}\).
The difference is bounded by \(B N^{-8.5}e^{-|t|/3}\).

For details, \(9.5\le\Re(s\pm b)\le15.5\). Both Dirichlet factors
have modulus below 2 and the tail is at most \(N^{-8.5}/8.5\) by
integral comparison. Rotating the defining gamma integral by
\(\pm\pi/4\) bounds \(|\Gamma(x+iy)|\) by
\(2^{x/2}\Gamma(x)e^{-\pi |y|/4}\). Here
\(4.75\le x\le7.75\), so log-convexity gives \(\Gamma(x)\le7!\).
This bounds each \(|C(s\pm b)|\) by
\(3\cdot10^5(|t|+20)^2e^{-|t|/3}\), allowing for the imaginary
shift by at most 2. After squaring and inserting \(|z|^{2r}\), the
remaining polynomial is at most \((|t|+20)^{12}\). Its product with
\(e^{-|t|/3}\) is bounded by \(36^{12}\) by maximization.
In particular \(4(3\cdot10^5)^2 36^{12}<B\), including the
difference-of-products estimate.

Cauchy's coefficient bound at radius 2 costs \(2^{-2j-2}\) at
coefficient \(2j+2\). Summing these costs after the width derivative
and multiplication by \(u^j\) gives a total multiplier at most
\(\tfrac14\sum_{j\ge0}(j+1)16^{-j}<1\).
Normalization by \(2\pi\) makes the integral of \(e^{-|t|/3}\) less
than one. The following are separate absolute errors per moment.

* Replacing the infinite Dirichlet series costs at most \(BN^{-8.5}\).
* Truncating the width expansion costs at most
  \(\tfrac B4\sum_{j\ge36}(j+1)16^{-j}\).
* The infinite trapezoidal mesh costs at most
  \(2B/(e^{2\pi/h}-1)\). Indeed, for the retained polynomial the
  two displaced lines at distance 1 have normalized absolute integrals
  at most \(B\). Shifting the Fourier integral to the appropriate
  line bounds the nonzero Poisson-summation modes by
  \(B e^{-2\pi |k|/h}\) each.
* Omitting mesh points with \(|t|>320\) costs at most
  \(2Be^{-320/3}\) by geometric summation.

The script checks the sum of these bounds is below \(10^{-6}\) and
adds that full radius to each moment. Interval rounding errors have
already been included separately. The determinant is evaluated with
these enlarged moment balls. This certifies finite-order inequalities
and supplies no bound uniform in the order of the moment matrix.

## Results and reproduction

Run `uv run --no-project --with python-flint==0.9.0 python certify_mangoldt_minor.py`.
The certificate gave these outward-rounded intervals.

| Quantity | Lower bound | Upper bound |
|---|---:|---:|
| \(m_0\) | 0.01571753 | 0.01590570 |
| \(m_2\) | 0.18462797 | 0.18707810 |
| \(m_4\) | 6.40986697 | 6.50616792 |
| \(m_6\) | 367.39509 | 373.72067 |
| \(m_8\) | 29433.11626 | 30019.23430 |
| Even block on \(1,t^2\) (determinant) | 0.06574003 | 0.06940063 |
| Odd block on \(t,t^3\) (determinant) | 25.49344 | 28.83320 |
| Even block on \(1,t^2,t^4\) (determinant) | 306.23116 | 609.05960 |

Since odd moments vanish, parity splits the Hankel matrix on polynomials
of degree at most four. The displayed leading minors and the positive
values of \(m_0,m_2\) imply positive definiteness by Sylvester's
criterion. This is a computer-assisted argument using numerical
interval arithmetic, with no zero table, RH hypothesis, or Lean replay.
