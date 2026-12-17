"""Exact small checks of marked orbits and scalar escape. No theta values simulated."""
from math import isqrt


def prime(p):
    return p >= 2 and all(p % i for i in range(2, isqrt(p) + 1))


def check_scalar(p):
    # For X²-X+p, the two roots reduce to 0 and 1. Lift the first root.
    z, modulus = 0, p
    for k in range(2, 9):
        f = z*z - z + p
        z += (-f // modulus * pow(2*z - 1, -1, p) % p) * modulus
        modulus *= p
        assert (z*z - z + p) % modulus == 0
        assert z % p == 0 and z % (p*p) != 0 and (1-z) % p != 0


def check_orbit(p, d, base, m, s):
    # Input parameters for the local calculation, not full admissible data.
    assert prime(p) and prime(d) and d == base//2 - 1
    assert pow(p, (d-1)//2, d) == d-1
    assert -p % base == 1 and p % m not in (1, m-1)
    assert m == 2**(s//22) and s % 22 == 0
    k = 0
    while 3**(k+1) <= s:
        k += 1
    tower = 3**(k+5) * 2**s
    modulus = tower * base
    # -p lies in the kernel of reduction to the base, of order tower.
    order = tower
    for q in (2, 3):
        while order % q == 0 and pow(-p, order//q, modulus) == 1:
            order //= q
    assert pow(-p, order, modulus) == 1 and order % m == 0
    assert all(pow(-p, order//q, modulus) != 1 for q in (2, 3) if order % q == 0)
    pairs = tower // order
    assert pairs * (order//2) * 2 == tower and m*pairs <= tower
    return pairs, order


if __name__ == '__main__':
    primes = [p for p in range(2, 1000) if prime(p)]
    for p in primes:
        check_scalar(p)
    print(f'Scalar witnesses checked at {len(primes)} primes through precision p^8.')
    # The earlier example at 23 has even order modulo 5, hence is not served.
    assert pow(-23, 2, 5) == 4
    for p in (18480*k-1 for k in range(1, 501)):
        if prime(p) and pow(p, 4619, 9239) == 9238 and p % 16384 not in (1, 16383):
            for e in (14, 15, 20):
                pairs, size = check_orbit(p, 9239, 18480, 2**e, 22*e)
                print(f'p={p}, m={2**e}, pairs={pairs}, orbit bits={size.bit_length()}')
