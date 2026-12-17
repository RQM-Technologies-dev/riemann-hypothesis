"""Exact QSG stress test for the *separate* lift spectra in the volume comparison."""
from fractions import Fraction as F
from math import isqrt

P = 535919
# q = 6i + 39j + 731k. The lower block will be a real multiple of q.
R = 6**2 + 39**2 + 731**2


def order(x):
    assert x
    n, d = x.numerator, x.denominator
    v = 0
    while n % P == 0:
        v += 1
        n //= P
    while d % P == 0:
        v -= 1
        d //= P
    return v


def check():
    assert R == P-1 and all(P % n for n in range(2, isqrt(P)+1))
    assert P % 18480 == 18479 and pow(P, 4619, 9239) == 9238
    # Quaternionic column U = (a,bq)ᵀ in H². G = (1,0)ᵀ is fixed.
    # Multiply U by the block rotation [[c,dq],[dq,c]].
    c, d = F(2-P, P), F(2, P)
    assert c*c + R*d*d == 1
    a, b = F(1), F(0)
    for k in range(33):
        gram = a*a + R*b*b
        assert gram == 1   # both complex singular values equal one
        # U*G = a I₂. Pulling the compressed GG* back through U gives a² I₂.
        compressed_det = (a*a)**2
        assert gram**2 * compressed_det == (a*a)**2
        assert order(a) == -k and order(compressed_det) == -4*k
        # In the reduced two-real-coordinate model use the metric diag(1,R).
        # P_U = U U*, and trace(P_U G G*) equals its one nonzero eigenvalue.
        proj = ((a*a, R*a*b), (a*b, R*b*b))
        for i in range(2):
            for j in range(2):
                assert sum(proj[i][s]*proj[s][j] for s in range(2)) == proj[i][j]
        assert proj[0][0]**2 == compressed_det
        if k in (0, 1, 2, 8, 32):
            print(f'k={k:2}   det(U*U)=1   v_p(det compression)={order(compressed_det)}')
        a, b = c*a - R*d*b, d*a + c*b


if __name__ == '__main__':
    check()
