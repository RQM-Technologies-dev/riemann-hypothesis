"""Measure the project closure of riemannHypothesis in two compiled Lean trees."""
import argparse
import filecmp
from pathlib import Path
import re
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent
IMPORT = re.compile(r"^\s*(?:(?:public|meta)\s+)*import\s+([^\n]+)", re.MULTILINE)


def inventory(project):
    return {'.'.join(p.relative_to(project / 'src').with_suffix('').parts): p
            for p in (project / 'src').rglob('*.lean')}


def make_plan(before, after, manifest):
    old, trial = inventory(before), inventory(after)
    for project, files in ((before, old), (after, trial)):
        if "Main" not in files:
            raise FileNotFoundError(project / "src/Main.lean")
    order = []
    visiting, done = set(), set()

    def visit(name):
        if name in done or (name not in old and name not in trial):
            return
        if name in visiting:
            raise ValueError(f'Import cycle through {name}')
        visiting.add(name)
        for source in dict.fromkeys(p for p in (old.get(name), trial.get(name)) if p):
            # The pinned release uses ordinary, top-level, single-line imports.
            # Read just its header, including comments before imports.
            in_comment = 0
            with source.open() as handle:
                for line in handle:
                    line = line.split('--', 1)[0].strip()
                    if in_comment or line.startswith('/-'):
                        in_comment += line.count('/-') - line.count('-/')
                        continue
                    if not line or line in ('prelude', 'module'):
                        continue
                    match = IMPORT.fullmatch(line)
                    if not match:
                        break
                    for dep in match[1].split():
                        visit(dep)
        visiting.remove(name)
        done.add(name)
        order.append(name)

    visit('Main')
    with manifest.open('w') as out:
        for name in reversed(order):
            rel = Path(*name.split('.')).with_suffix('.olean')
            paths = [(project / '.lake/build/lib/lean' / rel) if name in files else None
                     for project, files in ((before, old), (after, trial))]
            for path in paths:
                if path and not path.is_file():
                    raise FileNotFoundError(path)
            a, b = paths
            if a and b and (a.samefile(b) or filecmp.cmp(a, b, shallow=False)):
                print('=', a, sep='\t', file=out)
            else:
                for mark, path in zip(('-', '+'), paths):
                    if path:
                        print(mark, path, sep='\t', file=out)
    return len(order)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('original', type=Path)
    parser.add_argument('candidate', type=Path)
    args = parser.parse_args()
    base, trial = args.original.resolve(), args.candidate.resolve()
    with tempfile.TemporaryDirectory(prefix='rh-closure-') as tmp:
        out = Path(tmp)
        manifest = out / 'modules.tsv'
        print(f'{make_plan(base, trial, manifest)} project modules', flush=True)
        toolchain = Path(subprocess.check_output(['lean', '--print-prefix'], cwd=base, text=True).strip())
        source = HERE / 'ClosureDelta.lean'
        subprocess.run([toolchain / 'bin/lean', f'--root={HERE}', '-c', out / 'audit.c', source], cwd=base, check=True)
        exe = out / 'audit'
        subprocess.run([toolchain / 'bin/leanc', '-O3', '-o', exe, out / 'audit.c'], cwd=base, check=True)
        subprocess.run([exe, manifest, 'riemannHypothesis', out / 'external-names'], check=True)


if __name__ == '__main__':
    main()
