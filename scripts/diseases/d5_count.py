"""G3.D5-count: how many symptom joins would each D5 option add? A study; it changes no rule, meaning or link.

D5 says a quote must name the checklist sign itself, not an HPO child or parent of it. This script reads every
disease's turned-down quotes (the judged rows of `data/evidence/<slug>/{symptoms,links,steps,hand-steps}/marks.tsv`
whose `sound` is not yes) on links that end in a checklist symptom, and keeps those whose quote names an HPO
descendant ("child") or ancestor ("parent") of the sign. Two tests, either is enough: the quote holds the label or an
exact synonym of such a term (`named_relative`), or the reviewer's or checker's own reason says the quote names a
narrower or a broader sign (`reason_relative`; HPO's wording often differs from a paper's, "cutaneous abscess" for
Skin abscess). By the first test:

- target side: the link's symptom end. A child counts even when the sign's own name is inside the child's
  ("persistent fever" for fever); a row that also names the sign itself elsewhere in the quote is left out (it was
  turned down for another reason), and a parent counts only when the sign itself is not named.
- cause side: the link's other end, when that end is an HPO term too (a link from one sign to another). By the second
  test a row is on the cause side when the reason ties the narrower or broader wording to the agent, cause or step.

Naming a child is not enough to join: the quote must also state the link. A row is `firm` when a reviewer turned it
down citing D5 or a narrower or broader sign (the checker had marked it a sound support), and `stated` when the checker
that turned it down still read it as stating the link (`says_link` yes, the right direction). The rest are `named`: the
child or parent is in the quote, but the checker did not read a causal statement there. Only firm rows are counted
towards a join; a reviewer who cites D5 beside a second fault still makes a row firm, so read the signs listed.

The larger effect of a D5 change is not in the turned-down rows. A checklist sign that is not joined, while an HPO
child of it on the same checklist is, would join at once under (b): the child's sound quotes name a child of the
sign. The report counts these too (`a joined child sign`), and the reverse (only a joined parent), which no option
allows.

Per disease: symptoms now, and under (b) a sound quote naming a child sign counts for the sign on the target side,
and (c) the same but one paper short, i.e. such quotes must give one sound paper more than the link's bar. A sign whose
joined child has no marks under a link this script can read counts for (b) and not for (c).

    uv run python scripts/diseases/d5_count.py                 # the table, markdown
    uv run python scripts/diseases/d5_count.py --rows FILE     # also every candidate row, TSV
"""

from __future__ import annotations

import argparse
import csv
import json
import re
import sys
from collections import defaultdict
from dataclasses import dataclass
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parents[2]
sys.path[:0] = [str(REPO_ROOT / "scripts" / "diseases"), str(REPO_ROOT / "scripts" / "evidence"),
                str(REPO_ROOT / "scripts" / "coverage")]  # fmt: skip

import g3  # noqa: E402
import link_evidence as le  # noqa: E402
from biolean import paper_versions  # noqa: E402
from build_disease_data import DEFAULT_CACHE_DIR, HPO_OBO_URL, fetch_to_cache  # noqa: E402
from symptom_placement import Obo, kept_terms  # noqa: E402

EVIDENCE = REPO_ROOT / "data" / "evidence"
MARK_DIRS = ("symptoms", "links", "steps", "hand-steps")  # the marks the model is built from, rechecks applied
ENTITY = re.compile(r'def (\w+) : Entity \.\w+ :=[^\n]*?⟨"([^"]+)"')
CLAIM = re.compile(r"\.effect (\w+) \.\w+ \(\.phenotype (\w+)\)")
D5_REASON = re.compile(r"\bD5\b")
# what a reason says of the sign the quote names; the meaning's own "not a broader, narrower or neighbouring sign" is
# taken out first, and "children" alone is a paper's word, not a verdict
BOILERPLATE = re.compile(r"broader, narrower or neighbouring", re.I)
NARROWER = re.compile(r"narrower|HPO child|child(ren)? of|child term|\bthe child\b|descendant|subtype of|"
                      r"more specific (term|sign)|body-part-limited", re.I)
BROADER = re.compile(r"HPO parents?\b|parent term|\bthe parent\b|broader|ancestor|more general (term|sign)|"
                     r"grouping term", re.I)
ON_CAUSE = re.compile(r"\b(agent|cause|step)\b[^.;]{0,60}(narrower|broader|child|parent)|"
                      r"(narrower|broader)[^.;]{0,30}\b(agent|cause|step)\b", re.I)
EARLIER = re.compile(r"Checker's reason:|First checker ")  # what follows is the verdict the reason replaced
ROW_COLUMNS = ("slug", "link", "side", "relation", "tier", "found_by", "sign_id", "sign", "named_id", "named", "pmid",
               "paper", "says_link", "right_direction", "quote", "reason")  # fmt: skip


def fold(text: str) -> list[str]:
    """A text as words: lower case, simple plurals made singular, "-ical" as "-ic" ("pathological fractures" names
    Pathologic fracture)."""
    return [re.sub(r"ical$", "ic", le.singular(w)) for w in re.findall(r"[a-z0-9]+", le.norm(text).lower())]


def spans(words: list[str], name: list[str]) -> list[tuple[int, int]]:
    """Where `name` occurs in `words` as a run of whole words."""
    n = len(name)
    return [(i, i + n) for i in range(len(words) - n + 1) if words[i:i + n] == name] if n else []


class Hierarchy:
    """HPO is_a, both ways, with each term's names folded."""

    def __init__(self, hp: Obo) -> None:
        self.hp = hp
        self.children: dict[str, set[str]] = defaultdict(set)
        for term, parents in hp.parents.items():
            for p in parents:
                self.children[p].add(term)

    def descendants(self, term: str) -> set[str]:
        out: set[str] = set()
        todo = [term]
        while todo:
            for c in self.children[todo.pop()] - out:
                out.add(c)
                todo.append(c)
        return out

    def names(self, term: str) -> list[list[str]]:
        """The label and kept exact synonyms, folded; a name of under 4 letters (an abbreviation) is left out."""
        if term not in self.hp.label:
            return []
        return [fold(n) for n in self.hp.names(term) if len(n) >= 4]


def named_relative(h: Hierarchy, sign: str, quote: str) -> tuple[str, str, str] | None:
    """(relation, HPO id, label) of the child or parent of `sign` the quote names in place of it, or None."""
    words = fold(quote)
    own = [s for n in h.names(sign) for s in spans(words, n)]
    for d in sorted(h.descendants(sign)):
        hits = [s for n in h.names(d) for s in spans(words, n)]
        if hits:
            inside = lambda o: any(a <= o[0] and o[1] <= b for a, b in hits)  # noqa: E731
            if all(inside(o) for o in own):  # the sign is named only inside the child's name, or not at all
                return "child", d, h.hp.label[d]
            return None
    if own:
        return None
    for a in sorted(h.hp.ancestors(sign), key=lambda t: (-len(h.hp.ancestors(t)), t)):  # the nearest parent first
        if any(spans(words, n) for n in h.names(a)):
            return "parent", a, h.hp.label[a]
    return None


def own_reason(row: dict[str, str]) -> str:
    """The reason of the verdict that stands, without the earlier checker's it quotes."""
    return EARLIER.split(row.get("reason", ""), maxsplit=1)[0]


def reason_relative(row: dict[str, str]) -> tuple[str, str] | None:
    """(side, relation) when the standing reason says the quote names a narrower or broader sign, or None."""
    text = BOILERPLATE.sub("", own_reason(row))
    relation = "child" if NARROWER.search(text) else "parent" if BROADER.search(text) else ""
    return ("cause" if ON_CAUSE.search(text) else "target", relation) if relation else None


def tier(row: dict[str, str]) -> str:
    """`firm`, `stated` or `named` (module docstring)."""
    reason = own_reason(row)
    if "rejected in review" in reason and (D5_REASON.search(reason) or reason_relative(row)):
        return "firm"
    if row.get("says_link") == "yes" and row.get("right_direction") == "yes":
        return "stated"
    return "named"


@dataclass(frozen=True)
class SymptomLink:
    id: str
    target: str  # HPO id of the symptom end
    agent: str  # HPO id of the other end, or "" when it is not an HPO term
    need: int


def entity_curies(lean_cfg: dict) -> dict[str, str]:
    """Lean entity name to CURIE, read from the files a links file's statements import and their folder."""
    out: dict[str, str] = {}
    folders = {g3.module_to_lean_path(m).parent for m in lean_cfg.get("imports", []) if m != "BioLean"}
    for folder in sorted(folders):
        for path in sorted(folder.glob("*.lean")):
            for name, curie in ENTITY.findall(path.read_text(encoding="utf-8")):
                out.setdefault(name, curie)
    return out


def symptom_links(slug: str, checklist: set[str], default_need: int) -> list[SymptomLink]:
    """The links of `slug` whose target is a checklist symptom, from every links file of the disease."""
    out = []
    for path in sorted(EVIDENCE.glob(f"{slug}_*links.json")):
        data = json.loads(path.read_text(encoding="utf-8"))
        curies = entity_curies(data.get("lean", {}))
        for link in data["links"]:
            m = CLAIM.search(link.get("lean", {}).get("claim", ""))
            agent, target = (curies.get(m[1], ""), curies.get(m[2], "")) if m else ("", "")
            if str(link.get("item_id", "")).startswith("HP:"):
                target = link["item_id"]
            if target in checklist:
                out.append(SymptomLink(link["id"], target, agent if agent.startswith("HP:") else "",
                                       int(link.get("need", default_need))))  # fmt: skip
    return out


def marks(slug: str) -> list[dict[str, str]]:
    return [r for d in MARK_DIRS if (p := EVIDENCE / slug / d / "marks.tsv").exists() for r in le.read_tsv(p)]


def item_id(item: str) -> str:
    return item.split(" ", 1)[0]


def candidates(slug: str, links: list[SymptomLink], rows: list[dict[str, str]], h: Hierarchy) -> list[dict[str, str]]:
    """One row per turned-down quote and side that names a child or parent of that side's sign."""
    by_id = {link.id: link for link in links}
    versions = paper_versions.load()
    out = []
    for r in rows:
        link = by_id.get(r["link"])
        if not link or r["sound"] == "yes" or not le.judged(r):
            continue
        hits = {side: (*hit, "quote") for side, sign in (("target", link.target), ("cause", link.agent))
                if sign and (hit := named_relative(h, sign, r["quote"]))}
        if (said := reason_relative(r)) and said[0] not in hits:
            hits[said[0]] = (said[1], "", "", "reason")
        for side, (relation, named_id, named, found_by) in hits.items():
            sign = link.target if side == "target" else link.agent
            out.append({"slug": slug, "link": link.id, "side": side, "relation": relation, "tier": tier(r),
                        "found_by": found_by, "sign_id": sign, "sign": h.hp.label.get(sign, ""),
                        "named_id": named_id, "named": named, "pmid": r["pmid"],
                        "paper": paper_versions.canonical(r["pmid"], versions), "says_link": r.get("says_link", ""),
                        "right_direction": r.get("right_direction", ""), "quote": r["quote"],
                        "reason": r.get("reason", "")})  # fmt: skip
    return out


def joins(links: list[SymptomLink], sound: dict[str, set[str]], cands: list[dict[str, str]], unjoined: set[str],
          joined_children: dict[str, set[str]], short: int) -> dict[str, str]:
    """The unjoined signs that would join if a quote naming a child sign counted on the target side, each with how:
    `a joined child sign` (a link to a joined child of it holds its bar and `short` papers more; with `short` 0 the
    child is joined, so that is enough) or `turned-down quotes` (a link to the sign reaches its bar and `short` more
    with its sound papers and its firm turned-down ones). `short` is 0 for option (b), 1 for (c)."""
    extra: dict[str, set[str]] = defaultdict(set)
    for c in cands:
        if c["side"] == "target" and c["relation"] == "child" and c["tier"] == "firm":
            extra[c["link"]].add(c["paper"])
    out = {}
    for sign in sorted(unjoined):
        children = joined_children.get(sign, set())
        if children and (not short or any(len(sound[k.id]) >= k.need + short for k in links if k.target in children)):
            out[sign] = "a joined child sign"
        elif any(extra[k.id] and len(sound[k.id] | extra[k.id]) >= k.need + short for k in links if k.target == sign):
            out[sign] = "turned-down quotes"
    return out


def disease_counts(d: g3.DiseaseCoverage, h: Hierarchy) -> tuple[dict[str, int], list[dict[str, str]], list[str]] | None:
    """(the table's figures, the candidate rows, a line per sign that would join) for a disease with a model and a
    symptom checklist."""
    s = d.checklists.get("symptoms")
    if not d.has_model or s is None or s.status != "imported":
        return None
    covered = {item_id(i) for i in s.covered_items}
    checklist = set(kept_terms(d.slug))
    unjoined = checklist - covered
    links, rows = symptom_links(d.slug, checklist, d.min_quotes), marks(d.slug)
    cands = candidates(d.slug, links, rows, h)
    sound = {k.id: le.sound_pmids(rows, k.id, "supports") for k in links}
    joined_children = {u: kids for u in unjoined if (kids := h.descendants(u) & covered)}
    parent_only = [u for u in unjoined if u not in joined_children and h.hp.ancestors(u) & covered]
    b, c = (joins(links, sound, cands, unjoined, joined_children, short) for short in (0, 1))
    n = lambda side, rel: sum(x["side"] == side and x["relation"] == rel for x in cands)  # noqa: E731
    counts = {"now": s.covered, "total": s.total,
              "target_child": n("target", "child"), "target_parent": n("target", "parent"),
              "cause_child": n("cause", "child"), "cause_parent": n("cause", "parent"),
              "child_joined": len(joined_children), "parent_only": len(parent_only),
              "b": s.covered + len(b), "c": s.covered + len(c)}  # fmt: skip
    label = h.hp.label
    signs = [f"- {d.slug}: {label.get(u, u)} ({u}), by {how}"
             + (f" ({', '.join(sorted(label[k] for k in joined_children[u]))})" if how == "a joined child sign" else "")
             + ("" if u in c else "; not under (c)") for u, how in b.items()]  # fmt: skip
    return counts, cands, signs


HEAD = ("disease", "symptoms now", "turned-down rows naming a child: target side", "cause side",
        "naming a parent: target side", "cause side", "unjoined signs with a joined child sign",
        "with only a joined parent", "(b)", "(c)")  # fmt: skip
KEYS = ("target_child", "cause_child", "target_parent", "cause_parent", "child_joined", "parent_only", "b", "c")


def table(results: list[tuple[str, dict[str, int]]]) -> str:
    lines = ["| " + " | ".join(HEAD) + " |", "|" + "---|" * len(HEAD)]
    total: dict[str, int] = defaultdict(int)
    for slug, c in results:
        lines.append(f"| {slug} | {c['now']} of {c['total']} | " + " | ".join(str(c[k]) for k in KEYS) + " |")
        for k in ("now", "total", *KEYS):
            total[k] += c[k]
    lines.append(f"| all {len(results)} | {total['now']} of {total['total']} | "
                 + " | ".join(str(total[k]) for k in KEYS) + " |")  # fmt: skip
    return "\n".join(lines)


def main(argv: list[str] | None = None) -> None:
    p = argparse.ArgumentParser(description=__doc__.split("\n", 1)[0])
    p.add_argument("--cache-dir", type=Path, default=DEFAULT_CACHE_DIR)
    p.add_argument("--rows", type=Path, help="write every candidate row to this TSV")
    a = p.parse_args(argv)
    h = Hierarchy(Obo(fetch_to_cache(HPO_OBO_URL, a.cache_dir / "hp-base.obo"), "HP"))
    report = g3.compute_g3_report()
    results, every, signs = [], [], []
    for d in report.large_diseases + report.small_diseases:
        if (got := disease_counts(d, h)) is not None:
            results.append((d.slug, got[0]))
            every += got[1]
            signs += got[2]
    print(table(results))
    print("\nSigns that would join under (b):\n" + "\n".join(signs))
    if a.rows:
        with a.rows.open("w", encoding="utf-8", newline="") as f:
            w = csv.DictWriter(f, ROW_COLUMNS, delimiter="\t", lineterminator="\n")
            w.writeheader()
            w.writerows(every)


if __name__ == "__main__":
    main()
