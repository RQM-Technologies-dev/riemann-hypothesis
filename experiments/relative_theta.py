"""Fixed comparison space and quaternionic double. Synthetic inputs only."""
from math import isqrt
import numpy as np

P = 535919
R = 6**2 + 39**2 + 731**2


def adj(a):
    return a.conj().T


def double(a):
    z = np.zeros_like(a)
    return np.block([[a, z], [z, a.conj()]])


def dilation(a):
    d, t = a.shape
    return np.block([[np.zeros((d, d)), a], [adj(a), np.zeros((t, t))]])


def J(x):
    a, b = np.split(x.conj(), 2)
    return np.concatenate((-b, a))


def compare(seed, d, t, h=3):
    rng = np.random.default_rng(seed)

    def normal(rows, cols):
        return rng.normal(size=(rows, cols)) + 1j*rng.normal(size=(rows, cols))

    def check(a, b):
        np.testing.assert_allclose(a, b, rtol=1e-9, atol=1e-9)

    A = np.column_stack((np.eye(d), normal(d, t-d)))
    W = adj(A)
    F = np.eye(t)[:d]  # reads coordinates on im(A*), need not be orthogonal
    check(F @ W, np.eye(d))
    results = []
    for gamma in (1, 1+2j, -2+1j, 0.5j):
        theta = np.vstack((np.eye(d), normal(d+1, d)))
        g = np.vstack((gamma*A, np.zeros((d+1, t))))
        B = adj(theta) @ theta
        projector = theta @ np.linalg.solve(B, adj(theta))
        g += (np.eye(2*d+1) - projector) @ normal(2*d+1, t)
        M = adj(theta) @ g
        check(M, gamma*A)
        z = normal(2*t, 1)
        check(J(J(z)), -z)
        check(double(M) @ J(z), J(double(M) @ z))
        q = dilation(M)
        check(q, adj(q))
        qz = normal(2*(d+t), 1)
        check(double(q) @ J(qz), J(double(q) @ qz))
        check(np.linalg.svd(double(M), compute_uv=False),
              np.repeat(np.linalg.svd(M, compute_uv=False), 2))
        # Three ways to measure the same determinant.
        U, _ = np.linalg.qr(theta)
        original = h*adj(U) @ g @ adj(g) @ U
        relative = h*np.linalg.solve(B, M @ adj(M))
        transfer = h*adj(M) @ np.linalg.solve(B, M)
        check(transfer, h*adj(g) @ projector @ g)
        fixed = F @ transfer @ W
        check(transfer @ W, W @ fixed)
        # A basis change and the corresponding dual leave the determinant invariant.
        change = np.eye(d) + np.triu(normal(d, d), 1)
        alternate = np.linalg.solve(change, F) @ transfer @ (W @ change)
        check(np.linalg.det(alternate), np.linalg.det(fixed))
        check(double(transfer) @ J(z), J(double(transfer) @ z))
        C = np.linalg.det(fixed)
        check(C, np.linalg.det(relative))
        check(C, np.linalg.det(original))
        check(np.linalg.det(double(fixed)), abs(C)**2)
        V = np.linalg.det(B)
        check(V*C, (h*abs(gamma)**2)**d * np.linalg.det(A @ adj(A)))
        results.append((V, C, abs(gamma)**2))
    v0, c0, g0 = results[0]
    for v, c, g in results:
        check(v0/v, (c/c0)*(g0/g)**d)
    return len(results)


def exact_obstruction():
    # Θ_n = (1,nq)ᵀ and G = (1,0)ᵀ over H, q=6i+39j+731k.
    # Θ_n*G = 1 exactly. B_n=(1+R n²) I₂ in the complex representation.
    assert R == P-1 and all(P % k for k in range(2, isqrt(P)+1))
    n = 1
    for k in range(1, 33):
        mod = P**k
        b = 1+R*n*n
        assert b % mod == 0
        if b % (P*mod) == 0:
            n += mod
            b = 1+R*n*n
        assert b % mod == 0 and b % (P*mod) != 0
        # v_p of b² is 2k. The reciprocal-volume family is b^(-2) at
        # p and 1 elsewhere. Multiplying by K=p^(2k) produces only local units.
        K = mod*mod
        assert (b*b//K) % P != 0
        assert b*b % (mod*mod) == 0 and b*b % (P*mod*mod) != 0
        if k in (1, 2, 8, 32):
            print(f'k={k}, mixed=I, v_p(volume)={2*k}, v_p(compression)={-2*k}')
        n += mod*((-(b//mod)*pow(2*R*n, -1, P)) % P)


if __name__ == '__main__':
    print(sum(compare(seed, d, d+extra) for seed in range(8)
              for d in (1, 2, 4) for extra in (0, 3)), 'numerical comparisons passed')
    exact_obstruction()
