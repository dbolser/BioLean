"""G3.31: SemMedDB's text-mined causal sentences between two HPO signs, as seed sentences for a sign-to-sign link.

SemMedDB (NLM) holds subject-predicate-object triples SemRep read out of PubMed titles and abstracts, each with its
PMID and sentence, on UMLS concepts. A sign-to-sign link (`cause sign raises effect sign`, G3.30a) is searched by
hand today; this asks SemMedDB first: the sentences where the cause's concept CAUSES, PREDISPOSES or PRECEDES the
effect's, or the effect is a MANIFESTATION_OF the cause. The sentences are proposals: text mining misreads direction
and negation, so each still goes through `link_evidence.py`'s checker like any seed sentence.

Access. NLM's own download needs a UMLS licence login. The Translator project's BioThings mirror
(`https://biothings.transltr.io/semmeddb`, build 2025-05-12, 26.1 million triples) answers without a key and is what
this reads; answers are cached with the evidence cache. The data stays under the UMLS Metathesaurus License, so no
dump is kept in the repo, only the PMIDs and abstract sentences a link uses.

HPO to UMLS. HPO dropped its UMLS cross-references after release v2026-06-23 (12,816 of them; none in v2026-09-01 or
the pinned v2026-12-09), so that release is read for the ids. SemRep often files a sign under a different concept
than HPO's (failure to thrive: HPO C0231246, SemMedDB C0015544), so concepts whose SemMedDB name is the HPO label or
an exact synonym are added (`name_cuis`).

  pairs    count the predications for a TSV of pairs (`cause_hpo`, `effect_hpo`; other columns kept): the G3.31 test.
  propose  from `scripts/coverage/g3.py --json`: for each disease, the unjoined checklist symptoms (placed on a model
           entity or not, `effect_placed`; the placed ones only before G3.31-a-b) some joined symptom causes
           according to SemMedDB. New pairs for G3.30a's list, not read against the papers.

`sentence_search.py semmed` writes one pair's sentences as a TSV that `sentence_search.py seed --from` takes.

Usage:
    uv run python scripts/evidence/semmed.py pairs --pairs data/diseases/joins/semmed_pairs.tsv --out /tmp/x/pairs.tsv
    uv run python scripts/coverage/g3.py --json > /tmp/x/g3.json
    uv run python scripts/evidence/semmed.py propose --g3 /tmp/x/g3.json --out /tmp/x/proposed.tsv
"""

from __future__ import annotations

import argparse
import csv
import json
import re
import sys
import urllib.parse
from concurrent.futures import ThreadPoolExecutor
from collections.abc import Iterable
from dataclasses import dataclass
from pathlib import Path
from typing import Any

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "scripts/evidence"))
sys.path.insert(0, str(ROOT / "scripts/diseases"))
import link_evidence as le  # noqa: E402
from build_disease_data import DEFAULT_CACHE_DIR, fetch_to_cache  # noqa: E402

API = "https://biothings.transltr.io/semmeddb/query"
HPO_UMLS_VERSION = "v2026-06-23"  # the last HPO release with UMLS cross-references
HPO_UMLS_URL = f"https://github.com/obophenotype/human-phenotype-ontology/releases/download/{HPO_UMLS_VERSION}/hp.obo"
FORWARD = ("CAUSES", "PREDISPOSES", "PRECEDES")  # cause is the subject
BACKWARD = ("MANIFESTATION_OF",)  # effect is the subject
PAGE = 1000  # BioThings' largest page
NAME_CUIS = 10  # concepts looked at per name search, most triples first
# A structured abstract's heading ("CONCLUSIONS: ..."), which SemMedDB keeps on the sentence and Europe PMC's abstract
# text does not: cut, or the checker cannot find the sentence word for word.
_HEADING = re.compile(r"^[A-Z][A-Z ,/&-]{2,40}: (?=\S)")
COLUMNS = ["pmid", "pmcid", "year", "where", "title", "sentence", "predicate", "subject", "object"]


@dataclass(frozen=True)
class Term:
    name: str
    synonyms: tuple[str, ...]  # exact synonyms
    cuis: tuple[str, ...]

    @property
    def names(self) -> list[str]:
        return list(dict.fromkeys(n.lower() for n in (self.name, *self.synonyms)))


def hpo_terms(obo: str) -> dict[str, Term]:
    """HPO id to its label, exact synonyms and UMLS concept ids, from the text of an hp.obo that still has them."""
    out: dict[str, Term] = {}
    for stanza in obo.split("\n[Term]\n")[1:]:
        stanza = stanza.split("\n[Typedef]")[0]
        i, name = re.search(r"^id: (HP:\d+)", stanza, re.M), re.search(r"^name: (.*)", stanza, re.M)
        if i and name and "\nis_obsolete: true" not in stanza:
            out[i.group(1)] = Term(name.group(1), tuple(re.findall(r'^synonym: "([^"]+)" EXACT', stanza, re.M)),
                                   tuple(re.findall(r"^xref: UMLS:(C\d+)", stanza, re.M)))
    return out


def load_hpo(cache_dir: Path = DEFAULT_CACHE_DIR) -> dict[str, Term]:
    path = fetch_to_cache(HPO_UMLS_URL, cache_dir / f"hp-{HPO_UMLS_VERSION}.obo")
    return hpo_terms(path.read_text(encoding="utf-8"))


class SemMedDB:
    """The mirror's query endpoint, cached."""

    def __init__(self, cache: le.Cache, fetch: le.Fetch = le.urllib_fetch):
        self.cache, self.fetch = cache, fetch
        self._names: dict[tuple[str, tuple[str, ...]], list[str]] = {}

    def query(self, q: str, **params: Any) -> dict[str, Any]:
        url = API + "?" + urllib.parse.urlencode({"q": q, **params})
        key = le._key({"v": le.CACHE_VERSION, "url": url})
        if (hit := self.cache.get("semmeddb", key)) is None:
            body = self.fetch(url)
            if body is None:
                raise RuntimeError(f"SemMedDB mirror refused the query: {q[:200]}")
            hit = json.loads(body)
            self.cache.put("semmeddb", key, hit)
        return hit

    def name_cuis(self, side: str, names: list[str]) -> list[str]:
        """The concepts SemMedDB files on `side` ("subject" or "object") under exactly one of `names` (lower case)."""
        if (side, tuple(names)) not in self._names:
            phrases = " OR ".join(f'"{n}"' for n in names)
            hits = self.query(f"{side}.name:({phrases})", size=0, facets=f"{side}.umls", facet_size=NAME_CUIS)
            out: list[str] = []
            for bucket in hits.get("facets", {}).get(f"{side}.umls", {}).get("terms", []):
                cui = str(bucket["term"]).upper()
                one = self.query(f"{side}.umls:{cui}", size=1, fields=f"{side}.name")["hits"]
                got = one[0][side]["name"] if one else []
                if {g.lower() for g in ([got] if isinstance(got, str) else got)} & set(names):
                    out.append(cui)
            self._names[side, tuple(names)] = out
        return self._names[side, tuple(names)]

    def cuis(self, side: str, term: Term) -> list[str]:
        """HPO's concepts for the term, then SemMedDB's own under the term's names."""
        return list(dict.fromkeys([*term.cuis, *self.name_cuis(side, term.names)]))

    def triples(self, subjects: Iterable[str], objects: Iterable[str], predicates: Iterable[str]) -> list[dict]:
        subjects, objects = list(subjects), list(objects)
        if not subjects or not objects:
            return []
        q = (f"subject.umls:({' OR '.join(subjects)}) AND object.umls:({' OR '.join(objects)}) "
             f"AND predicate:({' OR '.join(predicates)})")
        return self.query(q, size=PAGE)["hits"]

    def causes_of(self, objects: Iterable[str]) -> int | str:
        """How many CAUSES triples end in these concepts; "" (unresolved, not zero) when there are none."""
        objects = list(objects)
        if not objects:
            return ""
        return self.query(f"object.umls:({' OR '.join(objects)}) AND predicate:CAUSES", size=0)["total"]


def pmids(ps: list[dict], most: int = 5) -> str:
    """Up to `most` PMIDs of a triple, the first predication's (whose sentence is shown) always first."""
    if not ps:
        return ""
    first = str(ps[0]["pmid"])
    return ",".join([first, *sorted({str(p["pmid"]) for p in ps} - {first})][:most])


def rows(hits: list[dict], note: str = "") -> list[dict[str, str]]:
    """One row a sentence, in `sentence_search.py`'s columns plus the triple; each (PMID, sentence) once."""
    out: dict[tuple[str, str], dict[str, str]] = {}
    for h in hits:
        for p in h.get("predication", []):
            sentence = _HEADING.sub("", " ".join(str(p.get("sentence", "")).split()))
            if sentence:
                out.setdefault((str(p["pmid"]), sentence), {
                    "pmid": str(p["pmid"]), "pmcid": "", "year": "", "where": "semmeddb", "title": "",
                    "sentence": sentence, "predicate": h["predicate"] + note,
                    "subject": str(p.get("subject_text", "")), "object": str(p.get("object_text", ""))})
    return list(out.values())


def pair_rows(db: SemMedDB, cause: Term, effect: Term) -> list[dict[str, str]]:
    """The sentences SemMedDB reads as `cause` causing `effect`, forward predicates first."""
    fwd = db.triples(db.cuis("subject", cause), db.cuis("object", effect), FORWARD)
    back = db.triples(db.cuis("subject", effect), db.cuis("object", cause), BACKWARD)
    seen: dict[tuple[str, str], dict[str, str]] = {}
    for r in rows(fwd) + rows(back, " (effect is the subject)"):
        seen.setdefault((r["pmid"], r["sentence"]), r)
    return list(seen.values())


def write_tsv(path: Path, columns: list[str], table: list[dict[str, Any]]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", encoding="utf-8", newline="") as f:
        w = csv.DictWriter(f, columns, delimiter="\t", lineterminator="\n", extrasaction="ignore")
        w.writeheader()
        w.writerows(table)


def term(hpo: dict[str, Term], hpo_id: str) -> Term:
    if hpo_id not in hpo:
        raise SystemExit(f"{hpo_id}: not a term of HPO {HPO_UMLS_VERSION}")
    return hpo[hpo_id]


def cmd_pairs(a: argparse.Namespace) -> None:
    hpo, db = load_hpo(), SemMedDB(le.Cache(Path(a.cache)))
    with a.pairs.open(encoding="utf-8", newline="") as f:
        pairs = list(csv.DictReader(f, delimiter="\t"))
    sentences: list[dict[str, str]] = []
    for p in pairs:
        cause, effect = term(hpo, p["cause_hpo"]), term(hpo, p["effect_hpo"])
        found = pair_rows(db, cause, effect)
        p["effect_any_cause"] = db.causes_of(db.cuis("object", effect))
        p["sentences"], p["papers"] = len(found), len({r["pmid"] for r in found})
        sentences += [{"cause_hpo": p["cause_hpo"], "effect_hpo": p["effect_hpo"]} | r for r in found]
        print(f"{cause.name} -> {effect.name}: {p['sentences']} sentences in {p['papers']} papers "
              f"({p['effect_any_cause'] if p['effect_any_cause'] != '' else 'unresolved'} causes of the effect in all)")
    write_tsv(a.out, list(pairs[0]), pairs)
    write_tsv(a.out.with_name(a.out.stem + "_sentences.tsv"), ["cause_hpo", "effect_hpo", *COLUMNS], sentences)
    with_any = sum(1 for p in pairs if p["sentences"])
    print(f"{a.out}: {with_any} of {len(pairs)} pairs have a SemMedDB sentence")


def hpo_id(item: str) -> str:
    return item.split()[0]  # g3.py prints "HP:0000012 (Urinary urgency)"


def cmd_propose(a: argparse.Namespace) -> None:
    hpo, db = load_hpo(), SemMedDB(le.Cache(Path(a.cache)))
    g3 = json.loads(a.g3.read_text(encoding="utf-8"))
    out: list[dict[str, Any]] = []
    todo: list[tuple[dict[str, Any], list[str], list[str]]] = []
    for d in g3["large_diseases"] + g3["small_diseases"]:
        s = d["checklists"].get("symptoms") or {}
        joined = [i for i in map(hpo_id, s.get("covered_items") or []) if i in hpo]
        # placed (a model entity, no sound link yet) and unplaced (no entity yet, G3.31-a-b) unjoined symptoms
        placed = {i for i in map(hpo_id, s.get("mapped_uncovered_items") or []) if i in hpo}
        unplaced = {i for i in map(hpo_id, s.get("unplaced_items") or []) if i in hpo} - placed
        unjoined = sorted(placed) + sorted(unplaced)
        d = {**d, "unplaced": unplaced}
        if d.get("has_model") and joined and unjoined and (not a.disease or d["slug"] in a.disease):
            todo.append((d, joined, unjoined))
    # the name lookups are most of the queries: ask them a few at a time, then read the cache below
    sides = {("subject", i) for _, js, _ in todo for i in js} | {("object", i) for _, _, us in todo for i in us}
    with ThreadPoolExecutor(a.workers) as pool:
        list(pool.map(lambda x: db.cuis(x[0], hpo[x[1]]), sorted(sides)))
    for d, joined, unjoined in todo:
        by_cui = {c: i for i in joined for c in db.cuis("subject", hpo[i])}
        for e in unjoined:
            for h in db.triples(by_cui, db.cuis("object", hpo[e]), FORWARD[:2]):
                cause = by_cui[h["subject"]["umls"]]
                if cause != e:
                    ps = h.get("predication", [])
                    out.append({"disease": d["slug"], "cause_hpo": cause, "cause_label": hpo[cause].name,
                                "effect_hpo": e, "effect_label": hpo[e].name,
                                "effect_placed": "no" if e in d["unplaced"] else "yes", "predicate": h["predicate"],
                                "papers": len({p["pmid"] for p in ps}), "pmids": pmids(ps),
                                "sentence": " ".join(str(ps[0].get("sentence", "")).split()) if ps else ""})
        print(f"{d['slug']}: {len(joined)} joined, {len(unjoined)} unjoined ({len(d['unplaced'])} unplaced)",
              file=sys.stderr)
    write_tsv(a.out, ["disease", "cause_hpo", "cause_label", "effect_hpo", "effect_label", "effect_placed",
                      "predicate", "papers",
                      "pmids", "sentence"], out)
    reached = {(r["disease"], r["effect_hpo"]) for r in out}
    print(f"{a.out}: {len(out)} proposed pairs reach {len(reached)} unjoined symptoms in "
          f"{len({d for d, _ in reached})} diseases")


def main(argv: list[str] | None = None) -> None:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    sub = parser.add_subparsers(dest="cmd", required=True)
    p = sub.add_parser("pairs", help="count SemMedDB's causal sentences for each pair of a TSV")
    p.add_argument("--pairs", type=Path, required=True, help="TSV with cause_hpo and effect_hpo columns")
    p.add_argument("--out", type=Path, required=True, help="the pairs with counts; sentences go beside it")
    p.set_defaults(fn=cmd_pairs)
    r = sub.add_parser("propose", help="unjoined checklist symptoms a joined symptom causes, per disease")
    r.add_argument("--g3", type=Path, required=True, help="the output of scripts/coverage/g3.py --json")
    r.add_argument("--disease", action="append", help="a disease slug (repeat; default: all with a model)")
    r.add_argument("--out", type=Path, required=True)
    r.add_argument("--workers", type=int, default=4, help="name lookups in parallel")
    r.set_defaults(fn=cmd_propose)
    for s in (p, r):
        s.add_argument("--cache", default=str(le.DEFAULT_CACHE))
    a = parser.parse_args(argv)
    a.fn(a)


if __name__ == "__main__":
    main()
