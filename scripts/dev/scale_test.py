#!/usr/bin/env python3
"""Generate and measure synthetic Reactome-shaped Lean modules under lake.sh env."""

import argparse
import os
from pathlib import Path
import re
import signal
import subprocess
import tempfile
import time
from typing import TextIO

CLAIMS_PER_REACTION = 10
REACTIONS_PER_LIST = 2_000
MAX_SECONDS = 30 * 60
MAX_RSS_KIB = 16_000_000_000 // 1024


def reaction(index: int) -> str:
    return f"""
def r{index} : Reaction :=
  let r : E .process := ⟨"C1:reaction-{index}", "Synthetic reaction {index}"⟩
  let compartment : E .component := ⟨"C1:compartment-{index % 12}", "Compartment"⟩
  let substrate := at_ (⟨"C1:substrate-{index}", "Substrate"⟩ : E .chemical) compartment
  let product := at_ (⟨"C1:product-{index}", "Product"⟩ : E .chemical) compartment
  let protein := at_ (⟨"C1:protein-{index}", "Protein"⟩ : E .protein) compartment
  let catalyst := at_ (⟨"C1:complex-{index}", "Catalyst"⟩ : E .component) compartment
  let function : E .function := ⟨"C1:function-{index % 48}", "Function"⟩
  ⟨r, [paper {100_000_001 + index * 2} 2000, paper {100_000_002 + index * 2} 2001],
   [inC r substrate, outC r product, .consumes r substrate 2, .produces r product 2,
    occursIn r compartment, partP catalyst protein, .count catalyst protein 2,
    enablesX catalyst r, isFunction r function, .effect protein .pos (.process r)]⟩
"""


def write_reaction_list(source: TextIO, name: str, indices: range) -> None:
    source.write(f"\ndef {name} : List Reaction := #[\n")
    for first in range(indices.start, indices.stop, 10):
        last = min(first + 10, indices.stop)
        source.write("  " + ", ".join(f"r{i}" for i in range(first, last)))
        source.write(",\n" if first + 10 < indices.stop else "\n")
    source.write("].toList\n")


def write_module(directory: Path, name: str, indices: range) -> None:
    with (directory / f"{name}.lean").open("w") as source:
        source.write(f"""import BioLean.Examples.ReactomeProbe

-- Synthetic benchmark. The identifiers and literature references are made up.
namespace {name}
open BioLean BioLean.ReactomeProbe
set_option maxHeartbeats 0

def paper (pmid year : Nat) : Evidence :=
  {{ pmid, year, kind := .review, eco := some "ECO:0000304", note := "Synthetic C1 reference" }}
""")
        for index in indices:
            source.write(reaction(index))
        if len(indices) <= REACTIONS_PER_LIST:
            write_reaction_list(source, "reactions", indices)
        else:
            # Bound the size of each literal so the single-module baseline can reach the
            # resource limits without raising Lean's elaborator recursion limit.
            batches = []
            for start in range(indices.start, indices.stop, REACTIONS_PER_LIST):
                batch = f"batch{start}"
                stop = min(start + REACTIONS_PER_LIST, indices.stop)
                write_reaction_list(source, batch, range(start, stop))
                batches.append(batch)
            source.write(f"\ndef reactions : List Reaction := [{', '.join(batches)}].flatten\n")

        source.write(f"""
def statements : List Statement := reactions.flatMap Reaction.statements

#guard statements.length == {len(indices) * CLAIMS_PER_REACTION}
#guard statements.all fun s => s.evidence.any (·.pmid != 0)
end {name}
""")


def timer_child(timer_pid: int) -> int | None:
    children = Path(f"/proc/{timer_pid}/task/{timer_pid}/children")
    try:
        pids = children.read_text().split()
    except (FileNotFoundError, ProcessLookupError):
        return None
    return int(pids[0]) if pids else None


def lean_high_water_kib(pid: int) -> int:
    # VmHWM also catches spikes between samples.
    try:
        status = Path(f"/proc/{pid}/status").read_text()
    except (FileNotFoundError, ProcessLookupError):
        return 0
    match = re.search(r"^VmHWM:\s+(\d+)", status, re.MULTILINE)
    return int(match[1]) if match else 0


def build_module(directory: Path, name: str, env: dict[str, str], deadline: float) -> tuple[int, str]:
    report = directory / f"{name}.time"
    command = [
        "/usr/bin/time", "-v", "-o", str(report),
        "lean", "--root=.", "-DautoImplicit=false",
        "-o", f"{name}.olean", "-i", f"{name}.ilean", "-c", f"{name}.c", f"{name}.lean",
    ]
    stopped = ""
    with subprocess.Popen(command, cwd=directory, env=env, start_new_session=True) as build:
        try:
            while build.poll() is None:
                child = timer_child(build.pid)
                if child is not None and lean_high_water_kib(child) >= MAX_RSS_KIB:
                    stopped = "16 GB RSS limit"
                elif time.monotonic() >= deadline:
                    stopped = "30 minute limit"
                if stopped and child is not None:
                    # Leave GNU time alive to report the child's peak RSS after killing Lean.
                    try:
                        os.kill(child, signal.SIGKILL)
                    except ProcessLookupError:
                        pass
                    build.wait()
                    break
                time.sleep(0.05)
        finally:
            if build.poll() is None:
                os.killpg(build.pid, signal.SIGKILL)

    metrics = report.read_text()
    elapsed = re.search(r"Elapsed \(wall clock\) time .*?: (\S+)", metrics)
    rss = re.search(r"Maximum resident set size \(kbytes\): (\d+)", metrics)
    if elapsed is None or rss is None:
        raise RuntimeError(metrics)
    peak = int(rss[1])
    if peak >= MAX_RSS_KIB:
        stopped = "16 GB RSS limit"
    elif time.monotonic() >= deadline:
        stopped = "30 minute limit"
    result = stopped or ("ok" if build.returncode == 0 else f"exit {build.returncode}")
    print(f"{name}: {elapsed[1]} wall, {peak:,} KiB peak RSS, {result}", flush=True)
    return peak, result


def benchmark(directory: Path, statements: int, module_size: int) -> int:
    reactions = statements // CLAIMS_PER_REACTION
    per_module = module_size // CLAIMS_PER_REACTION
    modules = []
    for index, start in enumerate(range(0, reactions, per_module)):
        name = f"Shard{index}"
        write_module(directory, name, range(start, min(start + per_module, reactions)))
        modules.append(name)

    if len(modules) > 1:
        # Compile an umbrella module too, with the same public statement-list shape as the probe.
        imports = "".join(f"import {name}\n" for name in modules)
        lists = ",\n  ".join(f"{name}.statements" for name in modules)
        (directory / "All.lean").write_text(
            f"{imports}\nnamespace C1\ndef statements : List BioLean.Statement := [\n"
            f"  {lists}\n].flatten\nend C1\n"
        )
        modules.append("All")

    env = os.environ | {"LC_ALL": "C", "LEAN_PATH": f"{directory}{os.pathsep}{os.environ['LEAN_PATH']}"}
    start = time.monotonic()
    peak = 0
    print(f"{statements:,} statements, up to {module_size:,} per module", flush=True)
    for name in modules:
        module_peak, result = build_module(directory, name, env, start + MAX_SECONDS)
        peak = max(peak, module_peak)
        if result != "ok":
            break
    print(f"Total: {time.monotonic() - start:.2f}s wall, {peak:,} KiB peak RSS, {result}")
    return 0 if result == "ok" else 1


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("statements", type=int)
    parser.add_argument("--module-size", type=int, help="statements per module (default: one module)")
    args = parser.parse_args()
    module_size = args.statements if args.module_size is None else args.module_size
    if any(size <= 0 or size % CLAIMS_PER_REACTION for size in (args.statements, module_size)):
        parser.error(f"statement counts must be positive multiples of {CLAIMS_PER_REACTION}")
    if "LEAN_PATH" not in os.environ:
        parser.error("run with scripts/dev/lake.sh env python scripts/dev/scale_test.py")
    with tempfile.TemporaryDirectory(prefix="biolean-c1-") as directory:
        return benchmark(Path(directory), args.statements, module_size)


if __name__ == "__main__":
    raise SystemExit(main())
