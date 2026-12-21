"""A crash can leave an empty or cut-off file in the shared evidence cache (23 zero-byte files after a server restart,
G3.30a-cystinosis-next-d). Such a file is a miss, and every write is atomic. Offline, in a tmp dir."""
from __future__ import annotations

import json
import pathlib
import sys

import pytest

from biolean import model_calls as mc

ROOT = pathlib.Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts/evidence"))
import link_evidence as le  # noqa: E402

DAMAGED = [b"", b'{"url": "u", "bo', b"\xff\xfe\x00 not utf-8", b"   \n"]


@pytest.mark.parametrize("junk", DAMAGED)
def test_read_json_treats_a_damaged_file_as_missing(tmp_path: pathlib.Path, junk: bytes) -> None:
    p = tmp_path / "x.json"
    assert mc.read_json(p) is None  # missing
    p.write_bytes(junk)
    assert mc.read_json(p) is None
    p.write_text('{"a": 1}')
    assert mc.read_json(p) == {"a": 1}


@pytest.mark.parametrize("junk", DAMAGED)
def test_cache_get_misses_on_a_damaged_file_and_put_repairs_it(tmp_path: pathlib.Path, junk: bytes) -> None:
    cache = le.Cache(tmp_path)
    cache.put("http", "abcdef", {"body": "ok"})
    p = cache.path("http", "abcdef")
    p.write_bytes(junk)
    assert cache.get("http", "abcdef") is None
    cache.put("http", "abcdef", {"body": "again"})
    assert cache.get("http", "abcdef") == {"body": "again"}


@pytest.mark.parametrize("junk", DAMAGED)
def test_europe_pmc_refetches_a_damaged_http_file(tmp_path: pathlib.Path, junk: bytes) -> None:
    cache, asked = le.Cache(tmp_path), []
    url = f"{le.EPMC}/PMC1/fullTextXML"

    def fetch(u: str) -> str:
        asked.append(u)
        return "<article/>"

    epmc = le.EuropePMC(cache, fetch)
    assert epmc._get(url) == "<article/>"
    cache.path("http", le._key(url)).write_bytes(junk)  # the restart
    assert epmc._get(url) == "<article/>" and asked == [url, url]  # asked again, no JSON error
    assert epmc._get(url) == "<article/>" and len(asked) == 2  # and the repaired file hits


@pytest.mark.parametrize("junk", DAMAGED)
def test_model_calls_ask_again_when_the_cached_answer_is_damaged(tmp_path: pathlib.Path, junk: bytes) -> None:
    ran = []

    def run(model: str, system: str, prompt: str, schema: dict) -> mc.Reply:
        ran.append(prompt)
        return mc.Reply({"x": len(ran)}, 0.01, "m")

    calls = mc.ModelCalls(tmp_path, "v1", run=run)
    assert calls("m", "s", "p", {}).output == {"x": 1}
    calls.path("m", "s", "p", {}).write_bytes(junk)
    assert calls("m", "s", "p", {}).output == {"x": 2}  # not a crash: the call is made again and the file replaced
    assert calls("m", "s", "p", {}).output == {"x": 2} and len(ran) == 2
    calls.path("m", "s", "p2", {}).parent.mkdir(parents=True, exist_ok=True)
    calls.path("m", "s", "p2", {}).write_bytes(junk)
    calls.pending()  # a damaged file is pending, like a missing one
    with pytest.raises(mc.Pending):
        calls("m", "s", "p2", {})


def test_cached_model_same_as_ignores_a_damaged_call_file(tmp_path: pathlib.Path) -> None:
    """`CachedModel` looks up the "same" record only when the exact call is not cached; a zero-byte call file is not."""
    cache = le.Cache(tmp_path)

    class Fake:
        name = "c"

        def __init__(self) -> None:
            self.n = 0

        def __call__(self, system: str, prompt: str, schema: dict, same_as=None) -> le.Reply:
            self.n += 1
            return le.Reply({"n": self.n}, 0.0, "fake")

    inner = Fake()
    m = le.CachedModel(inner, cache)
    first = m("sys", "old prompt", {}, same_as="what")
    m.calls.path("c", "sys", "new prompt", {}).parent.mkdir(parents=True, exist_ok=True)
    m.calls.path("c", "sys", "new prompt", {}).write_bytes(b"")  # a crash left the new prompt's file empty
    assert m("sys", "new prompt", {}, same_as="what").output == first.output and inner.n == 1


def test_writes_are_atomic_and_leave_no_temp_files(tmp_path: pathlib.Path, monkeypatch: pytest.MonkeyPatch) -> None:
    p = tmp_path / "a" / "k.json"
    mc.write_atomic(p, '{"v": 1}')
    assert json.loads(p.read_text()) == {"v": 1}
    # a crash while writing leaves the old file whole and no temp file behind
    def boom(self: pathlib.Path, target: pathlib.Path) -> None:
        raise OSError("killed before the rename")

    monkeypatch.setattr(pathlib.Path, "replace", boom)
    with pytest.raises(OSError):
        mc.write_atomic(p, '{"v": 2}')
    monkeypatch.undo()
    assert json.loads(p.read_text()) == {"v": 1} and [q.name for q in p.parent.iterdir()] == ["k.json"]


def test_the_data_is_flushed_before_the_rename(tmp_path: pathlib.Path, monkeypatch: pytest.MonkeyPatch) -> None:
    order: list[str] = []
    real_fsync, real_replace = mc.os.fsync, pathlib.Path.replace
    monkeypatch.setattr(mc.os, "fsync", lambda fd: (order.append("fsync"), real_fsync(fd))[1])
    monkeypatch.setattr(pathlib.Path, "replace", lambda self, t: (order.append("replace"), real_replace(self, t))[1])
    le.Cache(tmp_path).put("http", "abcd", {"body": "x"})
    assert order[:2] == ["fsync", "replace"]


def test_write_cache_and_cache_put_share_the_atomic_writer(tmp_path: pathlib.Path) -> None:
    mc.write_cache(tmp_path / "m" / "k.json", mc.Reply({"a": 1}, 0.5, "m"), "output")
    assert json.loads((tmp_path / "m" / "k.json").read_text()) == {"output": {"a": 1}, "model": "m", "cost": 0.5}
    assert not list(tmp_path.rglob("*.tmp"))
