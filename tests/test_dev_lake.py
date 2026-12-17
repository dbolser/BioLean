"""scripts/dev/lake.sh: links the main checkout's packages into a worktree and runs lake under the lock."""

import os
import subprocess
from pathlib import Path

SCRIPT = Path(__file__).resolve().parents[1] / "scripts" / "dev" / "lake.sh"


def git(cwd, *args):
    subprocess.run(["git", *args], cwd=cwd, check=True, capture_output=True)


def fake_bin(tmp_path):
    """A `lake` that prints its arguments and environment; a `flock` that records the lock and runs the rest."""
    bin_ = tmp_path / "bin"
    bin_.mkdir()
    (bin_ / "lake").write_text(
        '#!/bin/sh\necho "args=$*"\necho "pwd=$(pwd -P)"\n'
        'echo "cache=$LAKE_ARTIFACT_CACHE restore=$LAKE_RESTORE_ARTIFACTS threads=$LEAN_NUM_THREADS"\n'
    )
    (bin_ / "flock").write_text('#!/bin/sh\necho "lock=$1"\nshift\nexec "$@"\n')
    for f in bin_.iterdir():
        f.chmod(0o755)
    return bin_


def run(cwd, bin_, *args):
    env = {**os.environ, "PATH": f"{bin_}:{os.environ['PATH']}", "BIOLEAN_LAKE_LOCK": "/tmp/test.lock"}
    env.pop("LAKE_ARTIFACT_CACHE", None)
    r = subprocess.run(["sh", str(SCRIPT), *args], cwd=cwd, env=env, check=True, capture_output=True, text=True)
    return r.stdout, r.stderr


def make_repo(tmp_path):
    main = tmp_path / "main"
    main.mkdir()
    git(main, "init", "-q", "-b", "main")
    (main / "f").write_text("x\n")
    git(main, "add", "f")
    git(main, "-c", "user.name=t", "-c", "user.email=t@t", "commit", "-q", "-m", "init")
    (main / ".lake" / "packages").mkdir(parents=True)
    return main


def test_worktree_gets_main_packages_and_runs_under_lock(tmp_path):
    main = make_repo(tmp_path)
    wt = tmp_path / "wt"
    git(main, "worktree", "add", "-q", str(wt))
    bin_ = fake_bin(tmp_path)

    out, err = run(wt / ".", bin_, "build", "BioLean.Foo")

    link = wt / ".lake" / "packages"
    assert link.is_symlink() and link.resolve() == (main / ".lake" / "packages").resolve()
    assert "linked" in err
    assert "lock=/tmp/test.lock" in out
    assert "args=build BioLean.Foo" in out
    assert f"pwd={wt.resolve()}" in out
    assert "cache=true restore=true threads=2" in out


def test_existing_packages_and_main_checkout_left_alone(tmp_path):
    main = make_repo(tmp_path)
    bin_ = fake_bin(tmp_path)
    _, err = run(main, bin_, "build")
    assert not (main / ".lake" / "packages").is_symlink()
    assert "linked" not in err

    wt = tmp_path / "wt"
    git(main, "worktree", "add", "-q", str(wt))
    (wt / ".lake" / "packages").mkdir(parents=True)
    _, err = run(wt, bin_, "build")
    assert not (wt / ".lake" / "packages").is_symlink()
    assert "linked" not in err


def test_attack2_builds_imports_then_one_module_per_call(tmp_path):
    """`lake.sh attack2` on this repo: outside imports in one call, then each Attack2 module alone, in import order."""
    repo = SCRIPT.parents[2]
    out, _ = run(repo, fake_bin(tmp_path), "attack2")
    calls = [line.removeprefix("args=build ").split() for line in out.splitlines() if line.startswith("args=")]
    assert out.count("lock=/tmp/test.lock") == len(calls)

    files = [repo / "BioLean/Proto/AttackRules.lean", *sorted((repo / "BioLean/Stress").glob("Attack*/*.lean"))]
    imports = {
        ".".join(f.relative_to(repo).with_suffix("").parts): {
            line.split()[1] for line in f.read_text().splitlines() if line.startswith("import ")
        }
        for f in files
    }
    outside = set().union(*imports.values()) - imports.keys()
    assert set(calls[0]) == outside
    assert all(len(c) == 1 for c in calls[1:])
    order = [c[0] for c in calls[1:]]
    assert sorted(order) == sorted(imports)
    for i, m in enumerate(order):
        assert imports[m] & imports.keys() <= set(order[:i]), m
