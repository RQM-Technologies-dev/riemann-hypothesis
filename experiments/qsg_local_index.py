"""Exact rank-two local index checks. Run with Python 3, no dependencies."""
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement
from math import inf, isqrt

D, P = 9239, 23
ZERO, ONE = (F(0), F(0)), (F(1), F(0))
IDENTITY = (ONE, ZERO)


def conj(x):
    return x[0], -x[1]


def neg(x):
    return -x[0], -x[1]


def add(x, y):
    return x[0] + y[0], x[1] + y[1]


def mul(x, y):
    return x[0]*y[0] - D*x[1]*y[1], x[0]*y[1] + x[1]*y[0]


def val(x):
    if not x:
        return inf
    n, d, v = x.numerator, x.denominator, 0
    while n % P == 0:
        n //= P
        v += 1
    while d % P == 0:
        d //= P
        v -= 1
    return v


def order(z):
    # Inert odd P. Reduction of 1, sqrt(-D) is a residue-field basis.
    return min(map(val, z))


def adj(q):
    return conj(q[0]), neg(q[1])


def product(q, r):
    a, b = q
    c, d = r
    return add(mul(a, c), neg(mul(b, conj(d)))), add(mul(a, d), mul(b, conj(c)))


def depth(q):
    return -min(map(order, q))


def cayley(a, b):
    norm = a*a + D*b*b
    return (F(norm-1, norm+1), F(0)), (F(2*a, norm+1), F(2*b, norm+1))


def minor_index(blocks):
    cols = []
    for a, b in (IDENTITY,) + blocks:
        cols.extend(((a, neg(conj(b))), (b, conj(a))))
    return -min(order(add(mul(a, d), neg(mul(b, c))))
                for (a, b), (c, d) in combinations(cols, 2))


def pivot_index(blocks):
    family = (IDENTITY,) + blocks
    pivot = max(family, key=depth)
    return max(depth(product(adj(pivot), q)) for q in family)


def check():
    assert all(D % i for i in range(2, isqrt(D)+1)) and D == 18480//2-1
    assert pow(-D, (P-1)//2, P) == P-1
    u = cayley(11, 1)
    assert depth(u) == 1
    for family, expected in [((u,), 1), ((u, u), 1), ((u, adj(u)), 2)]:
        assert pivot_index(family) == minor_index(family) == expected
    powers = []
    q = IDENTITY
    for k in range(1, 17):
        q = product(q, u)
        powers.append(q)
        family = tuple(powers)
        assert minor_index(family) == pivot_index(family) == k
        both = family + tuple(map(adj, powers))
        assert minor_index(both) == pivot_index(both) == 2*k
    units = [cayley(a, b) for b in range(1, 6) for a in range(P)
             if (a*a+D*b*b+1) % P == 0]
    assert any(product(u, q) != product(q, u) for q in units)
    assert all(product(adj(q), q) == IDENTITY for q in units)
    pool = units + [adj(q) for q in units] + [product(u, u), IDENTITY,
                ((F(1, P), F(0)), ZERO), (ZERO, ZERO)]
    count = 0
    for size in range(4):
        for family in combinations_with_replacement(pool, size):
            assert pivot_index(family) == minor_index(family), family
            count += 1
    print(f'{count} families agree with all minors. U, (U,U), (U,U*) cost 1, 1, 2.')


if __name__ == '__main__':
    check()
