"""Local-only audit of the 76K snapshot and exact primitive quaternionic examples."""
import hashlib
import json
import re
from fractions import Fraction
from math import isqrt
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
PIN = '72fead102f663d5c7a407964a13dc0cf9d977207'
PROJECT = ROOT / 'lean/upstream/grh-lean-72fead1/grh-compact'
TREE = 'b834f80c6399db99d54ce171ba541c4a95a4f90f'
P = 535919
R = 6**2 + 39**2 + 731**2


def oid(kind, content):
    header = f'{kind} {len(content)}'.encode() + bytes(1)
    return hashlib.sha1(header + content).digest()


def tree(path):
    body = bytearray()
    for f in sorted(path.iterdir(), key=lambda x: (x.name + ('/' if x.is_dir() else '')).encode()):
        assert not f.is_symlink()
        mode, digest = (b'40000', tree(f)) if f.is_dir() else (
            b'100755' if f.stat().st_mode & 0o111 else b'100644', oid('blob', f.read_bytes()))
        body.extend(mode + b' ' + f.name.encode() + bytes(1) + digest)
    return oid('tree', body)


def strip_lean(text):
    # Nested Lean block comments, line comments, string escapes. Preserve line breaks.
    out = []
    i = depth = 0
    string = False
    while i < len(text):
        c, two = text[i], text[i:i+2]
        if depth:
            if two in ('/-', '-/'):
                depth += 1 if two == '/-' else -1
                i += 2
                continue
            if c == '\n':
                out.append(c)
        elif string:
            out.append(c)
            if c == '\\':
                i += 1
                out.append(text[i])
            elif c == '"':
                string = False
        elif two == '/-':
            depth = 1
            i += 2
            continue
        elif two == '--':
            i = text.find('\n', i)
            if i < 0:
                break
            continue
        else:
            out.append(c)
            string = c == '"'
        i += 1
    assert not depth and not string
    return ''.join(out)


def measure(source):
    clean = strip_lean(source)
    return dict(lines=len(source.splitlines()), code_lines=sum(bool(x.strip()) for x in clean.splitlines()),
                code_nonspace_chars=len(''.join(clean.split())))


def audit():
    src = PROJECT / 'src'
    digest = tree(src).hex()
    assert digest == TREE, digest
    modules = {'.'.join(f.relative_to(src).with_suffix('').parts): f.read_text()
               for f in src.rglob('*.lean')}
    imports = {name: set(re.findall(r'^import (\S+)$', strip_lean(txt), re.M))
               for name, txt in modules.items()}
    external = set.union(*imports.values()) - modules.keys()
    assert external == {'Mathlib'}, external
    sizes = {name: measure(txt) for name, txt in modules.items()}

    def closure(start, skip=None):
        seen = set()
        todo = [start]
        while todo:
            name = todo.pop()
            if name in seen or name == 'Mathlib':
                continue
            seen.add(name)
            todo.extend(sub for sub in imports[name] if (name, sub) != skip)
        return seen

    def total(names):
        return dict(files=len(names), **{key: sum(sizes[n][key] for n in names) for key in sizes['Main']})

    main = closure('Main')
    target = 'New.Rows.LiftVolumeHeight'
    caller = 'New.Endgame.LongForms'
    assert target in imports[caller]
    cut = main - closure('Main', (caller, target))
    keep = {'New.Rows.ComparisonForms', 'New.Rows.HeckeValueHeight'}
    assert imports[target] == keep
    still_lost = cut - set.union(*(closure(n) for n in keep))
    assert still_lost == {target}
    assert main == set(modules) and total(main)['code_lines'] == 76149
    # The two local inequalities and the bridge survive as proof obligations.
    def span(lo, hi):
        return measure(''.join(modules[target].splitlines(True)[lo-1:hi]))
    assert 'lemma heightLe_liftVolume_ratio ' in modules[target].splitlines()[102]
    assert 'lemma Data.integral_forms_long ' in modules[caller].splitlines()[62]
    helpers = {file: measure((ROOT/'lean'/file).read_text()) for file in
               ('ThetaIndexBound.lean', 'ThetaPairingObstruction.lean', 'TwistedVolume.lean', 'RelativeTheta.lean')}
    return dict(commit=PIN, src_tree=digest, external_modules=sorted(external),
                src=total(modules), main_import_closure=total(main),
                outside_main=sorted(set(modules)-main), standalone=helpers,
                lift_volume_module=sizes[target], theorem_c_module=sizes[caller],
                removed_edge_for_diagnostic_only=[caller, target], lost_modules=sorted(cut),
                lost_sizes=total(cut), required_imports=sorted(keep),
                lost_after_restoring_inputs=sorted(still_lost),
                restored_input_sizes=total(cut-still_lost), target_bridge=span(103,127),
                theorem_c_wrapper=measure(''.join(modules[caller].splitlines(True)[62:71])),
                verified_lines_removed=76149-total(main)['code_lines'])


def order(x):
    x = Fraction(x)
    assert x
    num, den = x.numerator, x.denominator
    v = 0
    while num % P == 0:
        v += 1
        num //= P
    while den % P == 0:
        v -= 1
        den //= P
    return v


def example(s, k):
    # Θ = (s,1,nq)^t, G=(1,0,0)^t, q=6i+39j+731k. The middle unit is fixed.
    def gram(n):
        return s*s + 1 + R*n*n
    if k == 0:
        n = 0
    else:
        n = pow(s*s+1, (P+1)//4, P)
        assert gram(n) % P == 0
        for j in range(1, k):
            modulus = P**j
            n += modulus * ((-(gram(n)//modulus)*pow(2*R*n, -1, P)) % P)
        if gram(n) % (P**(k+1)) == 0:
            n += P**k
    b = gram(n)
    assert order(b) == k
    volume, g = b**2, s*s
    compressed = Fraction(g, b)**2
    assert volume*compressed == g**2
    return volume, g, compressed


def cancellation():
    assert P == R+1 and P % 8 == 7 and all(P%i for i in range(2, isqrt(P)+1))
    models = {}
    for base_gamma, twist_gamma in ((1, P), (P, 1)):
        # The untwisted compression determinant is a p-unit in each direction.
        v0, g0, c0 = example(base_gamma, order(base_gamma**2))
        assert order(c0) == 0
        rows = []
        for k in range(33):
            v, g, c = example(twist_gamma, k)
            terms = (c/c0, Fraction(g0, g)**2, Fraction(v0, v))
            assert terms[0]*terms[1] == terms[2]
            # Select only above P, equal to one elsewhere. For each term y,
            # K=P**(-ord(y)) has |K y|=1 at P and |K|=1 away from P.
            costs = [-order(y) for y in terms]
            assert all(order(Fraction(P)**cost * y) == 0 for y, cost in zip(terms, costs))
            assert costs[0] + costs[1] == costs[2]
            assert costs == [2*k-4*order(twist_gamma),
                             4*(order(twist_gamma)-order(base_gamma)), 2*k-4*order(base_gamma)]
            rows.append([k, *costs])
        models[f'gamma_{base_gamma}_to_{twist_gamma}'] = rows
    return dict(prime=P, columns=['depth','compression','scalar_power','total'],
                units='log(p), signed sharp height allowances; synthetic families', models=models)


if __name__ == '__main__':
    print(json.dumps(dict(proof=audit(), cancellation=cancellation()), indent=2))
