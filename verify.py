"""Check the 42-vertex witness and all three Lean excerpts offline."""
from itertools import combinations
from collections import Counter
from pathlib import Path
import subprocess

ROOT = Path(__file__).resolve().parent

D={5,6,8,9,10,12,13,16,18,21,22,25,27,30,31,33,34,35,37,38}
blue={(i,j) for i,j in combinations(range(42),2) if j-i in D or (j-i==2 and i%9 in {1,3,5,8})}
h=Counter(sum(e in blue for e in combinations(c,2)) for c in combinations(range(42),5))
print('K5 blue-edge histogram:',sorted(h.items()))
if sum(h.values()) != 850668 or h[0] or h[10]:
    raise SystemExit('Invalid enumeration or monochromatic K5 found')
print('Checked 850668 five-sets; zero monochromatic K5.', flush=True)
for name in ('ConsecutiveDifferences/Paley17.lean', 'R55LowerBound/Coloring42.lean',
             'R55UpperBound/RamseyStep.lean'):
    p = Path('Ramsey') / name
    if (ROOT / p).read_text() not in (ROOT / p.parent / 'Research.md').read_text():
        raise SystemExit(f'{p} differs from the research draft')
    print(p, flush=True)
    subprocess.run(['lean', '-M', '3000', str(p)], cwd=ROOT, check=True)
print('All three Lean excerpts compiled.')
