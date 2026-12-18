"""Peak memory and time of each theorem of a Lean file, checked alone (C16, C16-a, C16-b).

For each theorem named (or the file without any proof, `-`), writes a copy of the file in which
every other `decide +kernel` and `decide_each [...]` is `sorry`, checks it with
`scripts/dev/lake.sh env lean` under `/usr/bin/time -v`, and prints the peak resident memory and
the CPU time (not wall time, which includes waiting for the build lock). Build the file's imports
first (`scripts/dev/lake.sh build <its imports>`).

    uv run scripts/dev/theorem_peaks.py BioLean/Stress/Attack/Neurogenesis.lean - A_kinds B_leave_one_out
"""

import argparse
import re
import subprocess
import tempfile
from pathlib import Path

PROOF = re.compile(r"decide_each(\s*\[[^\]]*\])?|decide \+kernel")
THEOREM = re.compile(r"^(?:private )?theorem (\S+)")


def alone(text: str, keep: str) -> str:
    """The file with every proof outside theorem `keep` replaced by `sorry`."""
    out, inside = [], False
    for line in text.splitlines(keepends=True):
        m = THEOREM.match(line)
        if m:
            inside = m.group(1) == keep
        elif line[:1] not in ("", " ", "\n"):
            inside = False
        out.append(line if inside else PROOF.sub("sorry", line))
    return "".join(out)


def measure(path: Path, keep: str) -> tuple[float, float]:
    root = Path(subprocess.check_output(["git", "rev-parse", "--show-toplevel"], text=True).strip())
    with tempfile.NamedTemporaryFile("w", suffix=".lean", delete=False) as f:
        f.write(alone(path.read_text(), keep))
    r = subprocess.run(
        ["/usr/bin/time", "-v", str(root / "scripts/dev/lake.sh"), "env", "lean", f.name],
        cwd=root, capture_output=True, text=True,
    )
    Path(f.name).unlink()
    errors = [line for line in r.stdout.splitlines() if ": error:" in line]
    if errors:
        raise SystemExit(f"{keep}: {errors[0]}")
    kb = int(re.search(r"Maximum resident set size \(kbytes\): (\d+)", r.stderr).group(1))
    cpu = sum(float(re.search(rf"{k} time \(seconds\): (\S+)", r.stderr).group(1)) for k in ("User", "System"))
    return kb / 2**20, cpu


def main() -> None:
    p = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    p.add_argument("file", type=Path)
    p.add_argument("theorems", nargs="+", help="theorem names; '-' for the file with no proof")
    a = p.parse_args()
    for t in a.theorems:
        gib, cpu = measure(a.file, t)
        print(f"{t}\t{gib:.1f} GiB\t{cpu:.0f} s CPU", flush=True)


if __name__ == "__main__":
    main()
