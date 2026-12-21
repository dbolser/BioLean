"""Model calls through the `claude` CLI, cached on disk, with a pending route for when the CLI cannot run.

Every script that asks a model one question with a JSON schema (`claude -p`) goes through `ModelCalls`. Answers are
cached as JSON files, so a rerun costs nothing. When the CLI cannot log in (or should not be paid for), a script run
with a pending file records each uncached call instead of making it, and the call raises `Pending`:

    1. run     the script with its `--pending FILE` option: uncached calls go to FILE (key, cache file, model,
               system prompt, prompt, schema); the rows that need them are skipped.
    2. answer  subagents (the Agent tool, one model per call's `model`) read FILE and write a JSON list of
               {"key", "answer"}, each answer fitting its call's schema. `split` cuts FILE into batches for them.
    3. fill    `uv run python -m biolean.model_calls fill FILE ANSWERS --model haiku` checks each answer against its
               call's schema and model, and caches it (cost 0, model "haiku (agent)"). An answer that quotes words
               its own call's prompt does not hold was written for another call (a subagent filed it under the wrong
               key, as G-INHBB-03 and -04 in PR 125): it is not cached, so the call stays pending.
    4. rerun   the script as in step 1: the calls now hit the cache. Repeat until no call is pending.

A call may carry a draw index (`draw`, default 0): draw n > 0 of the same call is cached beside draw 0 under its own
file (`<key>-d<n>.json`), so a script can take several independent answers to one prompt (G1.12f's judge votes)
while draw 0 keeps every answer cached before draws existed. `split` never puts two draws of one call in a batch.

The cache file of each call (and the field its answer goes in) is in FILE, so `fill` works for every script without
knowing which one wrote it. A script with its own older cache layout passes `locate` (call to cache file) and `field`
(the record's answer field), so answers it cached before the helper existed stay valid.
"""
from __future__ import annotations

import argparse
import hashlib
import json
import os
import pathlib
import re
import subprocess
import sys
import tempfile
import threading
from dataclasses import dataclass
from typing import Any, Callable


@dataclass
class Reply:
    output: dict[str, Any]
    cost: float
    model: str


class Pending(Exception):
    """A model call with no cached answer, made in pending mode: it was recorded, not run."""


def claude_cli(model: str, system: str, prompt: str, schema: dict[str, Any], timeout: int = 900) -> Reply:
    """One `claude -p` call with no tools and no settings: the structured output, its cost in USD and the model used.

    The prompt goes on stdin: as an argument, one over 128 KiB (six full-text papers) fails with E2BIG (G3.12m)."""
    cmd = [
        "claude", "-p",
        "--model", model,
        "--system-prompt", system,
        "--tools", "",
        "--setting-sources", "",
        "--no-session-persistence",
        "--output-format", "json",
        "--json-schema", json.dumps(schema),
    ]  # fmt: skip
    proc = subprocess.run(cmd, input=prompt, check=False, capture_output=True, text=True, timeout=timeout,
                          cwd=tempfile.gettempdir())
    if proc.returncode != 0:
        # The CLI reports failures such as an expired login in its JSON result on stdout, not stderr.
        raise RuntimeError(f"claude exited {proc.returncode}: {(proc.stderr or proc.stdout)[-500:]}")
    out = json.loads(proc.stdout)
    so = out.get("structured_output") or json.loads(out["result"])
    return Reply(so, float(out.get("total_cost_usd", 0.0)), ",".join(sorted(out.get("modelUsage", {}))) or model)


class ModelCalls:
    """Cached model calls under `cache_dir/model/`, keyed by (version, model, system, prompt); `version` names the
    prompts, so changing them starts a fresh cache. `pending()` switches to pending mode (see the module docstring).

    `locate(model, system, prompt, schema)` replaces that key with a script's own cache file, and `field` names the
    record's answer field (default "answer"), for a script whose answers were cached before this helper."""

    def __init__(self, cache_dir: pathlib.Path, version: str, run=claude_cli,
                 locate: Callable[[str, str, str, dict[str, Any]], pathlib.Path] | None = None, field: str = "answer"):  # fmt: skip
        self.cache_dir, self.version, self.run = pathlib.Path(cache_dir), version, run
        self.locate, self.field = locate, field
        self.calls: list[dict[str, Any]] | None = None  # pending mode when not None
        self._lock = threading.Lock()

    def path(self, model: str, system: str, prompt: str, schema: dict[str, Any] | None = None,
             draw: int = 0) -> pathlib.Path:  # fmt: skip
        if self.locate is not None:
            p = pathlib.Path(self.locate(model, system, prompt, schema or {}))
        else:
            key = json.dumps([self.version, "model", [model, system, prompt]], sort_keys=True)
            p = self.cache_dir / "model" / f"{hashlib.sha256(key.encode()).hexdigest()[:20]}.json"
        return p.with_name(f"{p.stem}-d{draw}{p.suffix}") if draw else p

    def pending(self) -> None:
        self.calls = []

    def __call__(self, model: str, system: str, prompt: str, schema: dict[str, Any], run=None,
                 draw: int = 0) -> Reply:  # fmt: skip
        """`run` (default: the instance's) makes the call when it is neither cached nor pending; `draw` > 0 asks for
        another independent answer to the same call, cached on its own."""
        p = self.path(model, system, prompt, schema, draw)
        if isinstance(r := read_json(p), dict) and self.field in r:  # a damaged file is a miss, not a crash
            return Reply(r[self.field], r["cost"], r["model"])
        if self.calls is not None:
            with self._lock:
                if all(c["key"] != p.stem for c in self.calls):
                    self.calls.append({"key": p.stem, "cache": str(p.resolve()), "model": model, "system": system,
                                       "prompt": prompt, "schema": schema, "field": self.field, "draw": draw})  # fmt: skip
            raise Pending(p.stem)
        r = (run or self.run)(model, system, prompt, schema)
        write_cache(p, r, self.field)
        return r

    def write_pending(self, path: pathlib.Path) -> int:
        """Write the recorded calls to `path` (none: an empty list) and return how many there are."""
        calls = self.calls or []
        pathlib.Path(path).parent.mkdir(parents=True, exist_ok=True)
        pathlib.Path(path).write_text(json.dumps(calls, indent=1, ensure_ascii=False), encoding="utf-8")
        return len(calls)


def write_atomic(p: pathlib.Path, text: str) -> None:
    """Write `text` to `p` so that a crash leaves either the old file or the whole new one, never an empty or cut-off
    file: a temp file of the writer's own beside `p`, flushed to disk, then renamed over `p`."""
    p.parent.mkdir(parents=True, exist_ok=True)
    tmp = p.with_name(f"{p.name}.{os.getpid()}.{threading.get_ident()}.tmp")  # one per writer, apart from *.json globs
    try:
        with open(tmp, "w", encoding="utf-8") as f:
            f.write(text)
            f.flush()
            os.fsync(f.fileno())
        tmp.replace(p)
    finally:
        tmp.unlink(missing_ok=True)  # only left behind when the write or rename failed
    try:  # make the rename itself durable (best effort: not every filesystem can fsync a directory)
        fd = os.open(p.parent, os.O_RDONLY)
        try:
            os.fsync(fd)
        finally:
            os.close(fd)
    except OSError:
        pass


def read_json(p: pathlib.Path) -> Any | None:
    """The JSON in cache file `p`, or None when it is missing, empty, cut off or unreadable: a damaged cache file is a
    miss, so the caller fetches again and the next `write_atomic` replaces it (a crash used to leave empty files)."""
    try:
        return json.loads(p.read_text(encoding="utf-8"))
    except (OSError, ValueError):  # FileNotFoundError, a bad directory entry, JSONDecodeError, UnicodeDecodeError
        return None


def write_cache(p: pathlib.Path, r: Reply, field: str = "answer") -> None:
    write_atomic(p, json.dumps({field: r.output, "model": r.model, "cost": r.cost}, ensure_ascii=False))


_TYPES = {"boolean": bool, "string": str, "array": list, "object": dict, "integer": int, "number": (int, float)}


def invalid(ans: Any, schema: dict[str, Any], where: str = "answer") -> str:
    """Why `ans` does not fit `schema` (the subset of JSON Schema our scripts use), or ''."""
    t = schema.get("type")
    if t and (not isinstance(ans, _TYPES[t]) or (t in ("integer", "number") and isinstance(ans, bool))):
        return f"{where}={ans!r} not a {t}"
    if "enum" in schema and ans not in schema["enum"]:
        return f"{where}={ans!r} not in {schema['enum']}"
    if t == "object":
        if missing := set(schema.get("required", ())) - ans.keys():
            return f"{where} lacks {sorted(missing)}"
        props = schema.get("properties", {})
        for k, v in ans.items():
            if k not in props:
                return f"{where} has unknown field {k}"
            if why := invalid(v, props[k], f"{k}"):
                return why
    if t == "array" and not schema.get("minItems", 0) <= len(ans) <= schema.get("maxItems", len(ans)):
        return f"{where} has {len(ans)} items, not {schema.get('minItems', 0)} to {schema.get('maxItems', 'any')}"
    if t == "array" and "items" in schema:
        for i, v in enumerate(ans):
            if why := invalid(v, schema["items"], f"{where}[{i}]"):
                return why
    return ""


_QUOTED = re.compile(r"(?<![\w])'([^']+)'(?![\w])|\"([^\"]+)\"|“([^”]+)”|‘([^’]+)’")
_FOLD = str.maketrans({"‐": "-", "‑": "-", "–": "-", "—": "-", "−": "-", "’": "'", "‘": "'", "“": '"', "”": '"'})
_N = 4  # words in a shingle


def _words(text: str) -> list[str]:
    """Lower-case words, numbers left out (a quoting model often drops citation numbers such as "[46]" or ",62,64")."""
    return [w for w in re.findall(r"[^\W_]+", text.translate(_FOLD).lower()) if not w.isdigit()]


def _shingles(words: list[str]) -> set[tuple[str, ...]]:
    return {tuple(words[i : i + _N]) for i in range(len(words) - _N + 1)}


# Fields that by contract copy from the call's prompt: an extracted quote, or a checker's reason citing the quote it
# checked. Other fields (search queries, written facts) may put their own phrases in quote marks.
GROUNDED = frozenset({"quote", "reason"})


def strings(ans: Any) -> list[str]:
    """Every string in an answer, depth first."""
    if isinstance(ans, str):
        return [ans]
    if isinstance(ans, dict):
        return [s for v in ans.values() for s in strings(v)]
    if isinstance(ans, list):
        return [s for v in ans for s in strings(v)]
    return []


def grounded(ans: Any) -> list[str]:
    """The strings an answer holds under a `GROUNDED` key, at any depth."""
    if isinstance(ans, dict):
        return [s for k, v in ans.items() for s in (strings(v) if k in GROUNDED else grounded(v))]
    if isinstance(ans, list):
        return [s for v in ans for s in grounded(v)]
    return []


def unquoted(ans: Any, text: str) -> list[str]:
    """The passages an answer puts in quote marks, under a `GROUNDED` key (or in a bare string), that `text` (the call's
    system prompt and prompt) does not hold: a
    passage of 4 or more words, split at ellipses and at an editor's square brackets ("block[s]"), is held when at least
    half of its runs of 4 words are in `text`, case, punctuation and numbers aside, so a dropped citation or two words
    swapped still pass. An answer filed under another call's key quotes that call's passage, so it shows here."""
    have, out = _shingles(_words(text)), []
    for s in grounded(ans) if isinstance(ans, (dict, list)) else strings(ans):
        for m in _QUOTED.finditer(s):
            for piece in re.split(r"\.\.\.|…|\[[^\]]*\]|[\[\]]", next(g for g in m.groups() if g is not None)):
                grams = _shingles(_words(piece))
                if grams and 2 * len(grams & have) < len(grams):
                    out.append(" ".join(piece.split()))
    return out


def fill(pending: pathlib.Path, answers: pathlib.Path, model: str, model_used: str | None = None,
         suspect: list[str] | None = None) -> int:  # fmt: skip
    """Cache answers to pending calls made outside the script: `answers` is a JSON list of {key, answer}. Only calls that
    asked for `model` may be filled, and each answer must fit its call's schema; on any error nothing is cached. An
    answer that quotes a passage its call's prompt does not hold (`unquoted`) is not cached, nor is the answer of any
    call in the batch whose prompt holds that passage (the two were likely swapped): each goes in `suspect` with why,
    and its call stays pending for the next round."""
    pend = {p["key"]: p for p in json.loads(pathlib.Path(pending).read_text(encoding="utf-8"))}
    todo: dict[str, tuple[pathlib.Path, Reply, str]] = {}
    held: dict[str, str] = {}
    for x in json.loads(pathlib.Path(answers).read_text(encoding="utf-8")):
        if x["key"] not in pend:
            raise ValueError(f"{x['key']}: not a pending call")
        c = pend[x["key"]]
        if c["model"] != model:
            raise ValueError(f"{x['key']}: asked for {c['model']}, not {model}")
        if why := invalid(x["answer"], c["schema"]):
            raise ValueError(f"{x['key']}: {why}")
        if miss := unquoted(x["answer"], c["system"] + "\n" + c["prompt"]):
            held[x["key"]] = f"quotes {miss[0]!r}, not in its prompt"
            for k, other in pend.items():
                if k != x["key"] and not unquoted(f'"{miss[0]}"', other["system"] + "\n" + other["prompt"]):
                    held.setdefault(k, f"its prompt holds {miss[0]!r}, quoted in the answer for {x['key']}")
        todo[x["key"]] = (pathlib.Path(c["cache"]), Reply(x["answer"], 0.0, model_used or f"{model} (agent)"),
                          c.get("field", "answer"))  # fmt: skip
    if suspect is not None:
        suspect += [f"{k}: {why}" for k, why in held.items() if k in todo]
    for k, (p, r, field) in todo.items():
        if k not in held:
            write_cache(p, r, field)
    return len(todo.keys() - held.keys())


BRIEF = """You stand in for a model that a script would have called through `claude -p`. Read the JSON file {batch}: a list
of calls, each with "key", "system" (the system prompt), "prompt" and "schema" (a JSON Schema for the answer). Answer
each call on its own, as if "system" were your only instructions and "prompt" the only message: use no tools, files or
knowledge beyond what that call's system prompt allows, and do not let one call's answer influence another. Each answer
must be a JSON object that fits its schema exactly (required fields, enums, no extra fields). Write all answers to
{answers} as a JSON list of {{"key": ..., "answer": {{...}}}}, one per call, in any order, using the Write tool. Reply
with only the number of answers written."""


def split(pending: pathlib.Path, out: pathlib.Path, size: int) -> list[pathlib.Path]:
    """Cut a pending file into batches of `size` calls of one model each (`out/<model>-<n>.json`), one per subagent.
    A batch holds one draw index only, so no subagent sees the same call twice and the draws stay independent."""
    calls = json.loads(pathlib.Path(pending).read_text(encoding="utf-8"))
    out.mkdir(parents=True, exist_ok=True)
    paths = []
    for m in sorted({c["model"] for c in calls}):
        n = 0
        for d in sorted({c.get("draw", 0) for c in calls if c["model"] == m}):
            mine = [{k: c[k] for k in ("key", "system", "prompt", "schema")}
                    for c in calls if c["model"] == m and c.get("draw", 0) == d]  # fmt: skip
            for i in range(0, len(mine), size):
                n += 1
                p = out / f"{m}-{n:02d}.json"
                p.write_text(json.dumps(mine[i : i + size], indent=1, ensure_ascii=False), encoding="utf-8")
                paths.append(p)
    return paths


def main(argv: list[str] | None = None) -> None:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    sub = ap.add_subparsers(dest="cmd", required=True)
    f = sub.add_parser("fill", help="cache subagents' answers to pending calls")
    f.add_argument("pending", type=pathlib.Path)
    f.add_argument("answers", type=pathlib.Path)
    f.add_argument("--model", required=True, help="the model the filled calls asked for (haiku, opus)")
    f.add_argument("--model-used", help='the model that answered, as recorded (default: --model plus " (agent)")')
    s = sub.add_parser("split", help="cut a pending file into per-model batches for subagents")
    s.add_argument("pending", type=pathlib.Path)
    s.add_argument("out", type=pathlib.Path)
    s.add_argument("--size", type=int, default=20)
    a = ap.parse_args(argv)
    if a.cmd == "fill":
        suspect: list[str] = []
        try:
            n = fill(a.pending, a.answers, a.model, a.model_used, suspect)
        except ValueError as e:
            sys.exit(str(e))
        total = sum(c["model"] == a.model for c in json.loads(a.pending.read_text(encoding="utf-8")))
        print(f"cached {n} of {total} pending {a.model} answers")
        for line in suspect:
            print(f"not cached (answer for another call?): {line}", file=sys.stderr)
    else:
        for p in split(a.pending, a.out, a.size):
            print(f"{p}\n  brief for a {p.name.rsplit('-', 1)[0]} subagent:\n"
                  + BRIEF.format(batch=p, answers=p.with_suffix(".answers.json")))


if __name__ == "__main__":
    main()
