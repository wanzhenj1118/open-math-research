"""Run the public, offline checks from any working directory."""
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parent
for directory, expected in [('mistral-5-flash', 5), ('muse-ember-1-1', 3),
                            ('deepseek-v4-1-flash-1214', 2), ('gemini-4-neon', 4)]:
    base = ROOT / directory
    print(directory, flush=True)
    subprocess.run([sys.executable, 'verify.py'], cwd=base, check=True)
    files = sorted(base.glob('*/*.lean'))
    if len(files) != expected:
        raise SystemExit(f'Expected {expected} excerpts for {directory}')
    for p in files:
        if p.name == 'Original.lean' and p.read_text() not in p.with_name('Research.md').read_text():
            raise SystemExit(f'Original excerpt differs from draft: {p.name}')
        relative = p.relative_to(ROOT)
        print(relative, flush=True)
        subprocess.run(['lean', '-M', '3000', str(relative)], cwd=ROOT, check=True)
print('All four construction checks and fourteen Lean excerpts passed.')
