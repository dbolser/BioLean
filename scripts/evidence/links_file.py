"""G3.28-b, C21-a: what every links-file writer keeps when it rewrites a file.

A links file (`data/evidence/*links.json`, the format `link_evidence.py` reads) is written by a generator
(`skeleton_links.py`, `symptom_placement.py links`, `parkinsons_step_links.py`) and then added to by hand:
`sentence_search.py seed` appends hand-found papers to a link's `seed_pmids` and records the sentence each was found
for in `seed_sentences` ({pmid: [sentence, ...]}). A rerun of the generator keeps both (`keep_seeds`), and writes the
file at the indent it already has (`write`), so a rerun that changes nothing rewrites nothing.
"""

from __future__ import annotations

import json
from pathlib import Path
from typing import Any


def indent_of(text: str) -> int:
    """The indent a JSON file was written with (its writers use 1 or 2)."""
    second = text.split("\n", 2)[1] if text.count("\n") > 1 else ""
    return len(second) - len(second.lstrip(" ")) or 1


def read(path: Path) -> dict[str, dict[str, Any]]:
    """The links an existing file holds, by id ({} for no file): the `old` every writer keeps hand edits from."""
    return {x["id"]: x for x in json.loads(path.read_text(encoding="utf-8"))["links"]} if path.exists() else {}


def write(path: Path, data: dict[str, Any], indent: int = 1) -> None:
    """`data` as JSON, at the indent the file already has (`indent` for a new file)."""
    if path.exists():
        indent = indent_of(path.read_text(encoding="utf-8"))
    path.write_text(json.dumps(data, indent=indent, ensure_ascii=False) + "\n", encoding="utf-8")


# Fields a person adds to a generated link that no generator writes: `link_evidence.py` reads them (G3.15k-b).
HAND_FIELDS = ("query_filter",)


def keep_seeds(link: dict[str, Any], old: dict[str, Any] | None) -> dict[str, Any]:
    """`link` as a generator wrote it, plus what the file's earlier version of it had that a person added: its old
    `seed_pmids` first, in their order, then any seed `link` adds (each once); the old and new `seed_sentences`
    merged by PMID, placed after `seed_pmids`; and its `HAND_FIELDS`, at the end. So a rerun keeps a seed spliced in by
    hand (`sentence_search.py seed`, G3.28-b) and rewrites an unchanged link byte for byte. `link` has `seed_pmids`."""
    if not old:
        return link
    seeds = list(dict.fromkeys([*old.get("seed_pmids", []), *link["seed_pmids"]]))
    sentences: dict[str, list[str]] = {}
    for src in (old, link):
        for pmid, found in src.get("seed_sentences", {}).items():
            sentences[pmid] = list(dict.fromkeys([*sentences.get(pmid, []), *found]))
    out: dict[str, Any] = {}
    for k, v in link.items():  # in `seed_pmids`' place, so the key order is the generator's
        if k != "seed_sentences":
            out[k] = seeds if k == "seed_pmids" else v
        if k == "seed_pmids" and sentences:
            out["seed_sentences"] = sentences
    return out | {k: old[k] for k in HAND_FIELDS if k in old and k not in link}
