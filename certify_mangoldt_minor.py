"""Uniform first coupled moment certificate. Run with Python and python-flint."""
import multiprocessing
from flint import arb, acb, acb_series, ctx

ORDER = 35
MAX_ROW = 4
DEN = 16
LAST = 320 * DEN
CUTOFF = 2**18


def block(bounds):
    ctx.prec = 170
    ctx.cap = 2 * ORDER + 3
    log_pi = arb.pi().log()
    sums = [[arb(0) for j in range(ORDER + 1)] for r in range(MAX_ROW + 1)]
    for k in range(*bounds):
        z = acb(12, arb(k) / DEN)
        s = acb_series([z + arb(1) / 2, 1])
        # The difference of Hurwitz zetas is the finite Dirichlet polynomial.
        finite = s.zeta() - s.zeta(CUTOFF + 1)
        xi = s * (s - 1) / 2 * (-s * log_pi / 2).exp() * (s / 2).gamma() * finite
        reverse = acb_series([(-1)**j * u for j, u in enumerate(xi.coeffs())])
        even = xi * reverse
        for r, row in enumerate(sums):
            factor = (1 if k == 0 else 2) * (-z*z)**r
            for j in range(ORDER + 1):
                row[j] += (factor * even[2*j + 2]).real * (j + 1)
    # Decimal interval strings retain the radii across worker processes.
    return [[str(v) for v in row] for row in sums]


def analytic_error():
    # See the accompanying derivation. These are bounds before Arb rounding.
    bound = arb(10)**32
    mesh = arb(1) / DEN
    tail_ratio = arb(1) / 16
    first = ORDER + 1
    width_tail = (bound / 4 * tail_ratio**first *
                  ((first + 1) / (1-tail_ratio) + tail_ratio / (1-tail_ratio)**2))
    dirichlet_tail = bound * arb(CUTOFF)**(-arb(17)/2)
    infinite_mesh_error = 2 * bound / ((2 * arb.pi() / mesh).exp() - 1)
    mesh_tail = 2 * bound * (-arb(LAST) * mesh / 3).exp()
    error = width_tail + dirichlet_tail + infinite_mesh_error + mesh_tail
    assert error < arb('1e-6')
    return error


def main():
    ctx.prec = 170
    blocks = [(k, min(k + 96, LAST + 1)) for k in range(0, LAST + 1, 96)]
    sums = [[arb(0) for j in range(ORDER + 1)] for r in range(MAX_ROW + 1)]
    with multiprocessing.Pool(6) as pool:
        for rows in pool.imap(block, blocks):
            for total, row in zip(sums, rows):
                for j, value in enumerate(row):
                    total[j] += arb(value)
    error = analytic_error()
    vals = []
    for row in sums:
        u = arb(1)/8 + arb(0, arb(1)/8)  # u = a^2 in [0,1/4]
        acc = arb(0)
        for coeff in reversed(row):
            acc = acc*u + coeff/(2*arb.pi()*DEN)
        vals.append(acc + arb(0, arb('1e-6')))
    m0, m2, m4, m6, m8 = vals
    det = m0*m4 - m2*m2
    odd_det = m2*m6 - m4*m4
    even_det = (m8*det + 2*m2*m4*m6 - m0*m6*m6 - m4*m4*m4)
    names = ['m0', 'm2', 'm4', 'm6', 'm8', 'even2', 'odd2', 'even3']
    for name, val in zip(names, vals + [det, odd_det, even_det]):
        print(name, val.lower().str(12), val.upper().str(12))
    print('analytic error allowance', error.upper().str(8))
    assert m0 > 0 and m2 > 0 and det > arb('0.0657')
    assert odd_det > 0 and even_det > 0


if __name__ == '__main__':
    main()
