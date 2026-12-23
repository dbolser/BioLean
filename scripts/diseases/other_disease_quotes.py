"""G3.15s: do the small diseases' joined symptoms rest on quotes about a different disease?

A symptom is joined when a compiled chain from a cause ends at it and every link on the chain holds
a sound quote (`scripts/coverage/g3.py`). The link into the symptom (the chain's last statement)
carries the quotes that name the symptom. This script lists those quotes for every joined symptom
of every small disease with a model and sorts each into:

  this     the quote or its paper's title names this disease (text alone decides)
  general  a sentence about the symptom in general, or about a class of diseases (read)
  other    a sentence about one or more other named diseases, not this one (read)

Text alone cannot tell "general" from "other", so quotes that do not name the disease take their
verdict from a read file (`data/diseases/joins/other_disease_reads.tsv`: one row per slug,
statement and PMID, written by an Opus read, with the sentence it read in `quote`). A quote with no
read row, or whose sentence has changed since, is reported as unread.

It then takes every "other" quote off its link, reruns the coverage, and reports per disease the
joins that rest only on such quotes and the symptoms share before and after.

Usage:
    uv run python scripts/diseases/other_disease_quotes.py              # summary table
    uv run python scripts/diseases/other_disease_quotes.py --write      # also write the quotes TSV
    uv run python scripts/diseases/other_disease_quotes.py --unread     # quotes still needing a read
"""

from __future__ import annotations

import argparse
import csv
import json
import re
import sys
from dataclasses import dataclass, replace
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPO_ROOT / "scripts" / "coverage"))

import g3  # noqa: E402

READS_PATH = REPO_ROOT / "data" / "diseases" / "joins" / "other_disease_reads.tsv"
QUOTES_PATH = REPO_ROOT / "data" / "diseases" / "joins" / "other_disease_quotes.tsv"
ABOUT = ("this", "general", "other")

# "factor VIII deficiency", "FVIII-deficient", "deficiency (or lack) of FVIII".
_FVIII = r"(factor\s*VIII|\bF\.?VIII|\bF8)"
_FVIII_DEFICIENCY = rf"({_FVIII}[-\s]+deficien|deficien\w*\s+(or\s+\w+\s+)?of\s+{_FVIII}\b)"

# Names a quote or title may use for the disease, beyond its list name. Hand-written: MONDO's
# synonyms add nothing these miss for the diseases with joins, and its short forms ("FA", "HA")
# match unrelated words.
ALIASES: dict[str, list[str]] = {
    "atypical_hemolytic_uremic_syndrome": [r"\baHUS\b", r"atypical\s+HUS", r"atypical\s+ha?emolytic"],
    "sickle_cell_disease": [r"sickle", r"\bSCD\b"],
    "hemophilia_a": [
        r"ha?emophilia",  # plain "hemophilia" is mostly A, and the class includes it
        _FVIII_DEFICIENCY,
    ],
    "gaucher_disease": [r"gaucher"],
    "fabry_disease": [r"fabry"],
    "alpha_mannosidosis": [r"(alpha|α)[-\s]?mannosidosis"],
    "achondroplasia": [r"achondroplas"],
    "adrenoleukodystrophy": [r"adrenoleukodystroph", r"\bX-?ALD\b", r"adrenomyeloneuropath"],
    "friedreich_ataxia": [r"friedreich", r"\bFRDA\b"],
    "phenylketonuria": [r"\bPKU\b", r"hyperphenylalanin(a)?emia"],
    "chronic_granulomatous_disease": [r"\bCGD\b"],
}

# Phrases blanked out before the names are matched: a different disease that contains this one's name.
NOT_THIS: dict[str, list[str]] = {
    # Hemophilia B or C alone; acquired hemophilia (autoantibodies to FVIII, not the inherited disease).
    "hemophilia_a": [
        r"ha?emophilia\s*[BC]\b",
        rf"acquired[-\s]+(ha?emophilia(\s*A\b)?|{_FVIII_DEFICIENCY})",
    ],
}


@dataclass(frozen=True)
class Quote:
    slug: str
    hpo: str  # "HP:... (label)", as g3 lists a covered symptom
    statement: str
    pmid: int
    title: str
    quote: str
    text_pass: str  # "this" or "" (the text does not name the disease)
    read: str  # the read file's verdict, "" if none
    other_disease: str
    reason: str

    @property
    def about(self) -> str:
        return self.text_pass or self.read


def names_disease(text: str, slug: str, name: str) -> bool:
    text = re.sub(r"[\u2010-\u2015\u2212]", "-", text)  # full-text quotes keep Unicode dashes
    for p in NOT_THIS.get(slug, []):
        text = re.sub(p, " ", text, flags=re.IGNORECASE)
    pats = ALIASES.get(slug, []) + [re.escape(name)]
    return any(re.search(p, text, re.IGNORECASE) for p in pats)


def load_titles(slug: str, repo_root: Path = REPO_ROOT) -> dict[int, str]:
    """PMID to paper title, from every marks.tsv the disease's evidence searches wrote."""
    titles: dict[int, str] = {}
    for marks in sorted((repo_root / "data" / "evidence" / slug).rglob("marks.tsv")):
        for row in g3.read_tsv(marks):
            pmid = (row.get("pmid") or "").strip()
            if pmid.isdigit() and row.get("title", "").strip():
                titles.setdefault(int(pmid), row["title"].strip())
    return titles


def load_reads(path: Path = READS_PATH) -> dict[tuple[str, str, int], dict[str, str]]:
    if not path.is_file():
        return {}
    out: dict[tuple[str, str, int], dict[str, str]] = {}
    for row in g3.read_tsv(path):
        about = row["about"].strip()
        if about not in ABOUT:
            raise ValueError(f"{path}: about must be one of {ABOUT}, got {about!r}")
        out[(row["slug"].strip(), row["statement"].strip(), int(row["pmid"]))] = row
    return out


@dataclass
class Disease:
    slug: str
    name: str
    mondo_id: str
    checklist_meta: dict
    model_cfg: dict
    model: g3.LeanDiseaseModel

    def evaluate(self, model: g3.LeanDiseaseModel | None = None) -> g3.DiseaseCoverage:
        return g3.evaluate_disease(
            slug=self.slug,
            name=self.name,
            mondo_id=self.mondo_id,
            size="small",
            checklist_meta=self.checklist_meta,
            model_cfg=self.model_cfg,
            model=model or self.model,
        )


def small_diseases(repo_root: Path = REPO_ROOT) -> list[Disease]:
    ddir = repo_root / "data" / "diseases"
    manifest = json.loads((ddir / "manifest.json").read_text(encoding="utf-8"))
    models = json.loads((ddir / "lean_models.json").read_text(encoding="utf-8"))["models"]
    out = []
    for row in g3.read_tsv(repo_root / manifest["lists"]["small"]["path"]):
        cfg, meta = models.get(row["slug"]), manifest["checklists"].get(row["slug"])
        if cfg is None or meta is None:
            continue
        model = g3.load_lean_disease_model(cfg["lean_modules"], repo_root=repo_root)
        out.append(Disease(row["slug"], row["name"], row["mondo_id"], meta, cfg, model))
    return out


def symptom_entities(d: Disease, hpo: str) -> set[str]:
    return {n for n, e in d.model.entities.items() if e.base_curie == hpo}


def final_statements(d: Disease, ents: set[str]) -> list[str]:
    """Last statements of the qualifying chains that end at the symptom (the links naming it)."""
    names: list[str] = []
    for deriv in d.model.derivations.values():
        for br in deriv.branches:
            if (
                br.end_entity in ents
                and br.end_target_kind in g3.EFFECT_TARGET_KINDS
                and g3._branch_passes(br, d.model.statements, g3.SMALL_MIN_QUOTES)
                and br.axioms[-1] not in names
            ):
                names.append(br.axioms[-1])
    return names


def joined_quotes(d: Disease, reads: dict, titles: dict[int, str]) -> list[Quote]:
    cov = d.evaluate().checklists["symptoms"]
    out: list[Quote] = []
    for item in cov.covered_items:
        hpo = item.split(" ", 1)[0]
        for sname in final_statements(d, symptom_entities(d, hpo)):
            seen: set[int] = set()
            for ev in d.model.statements[sname].evidence:
                if ev.polarity != "supports" or not ev.is_sound_quote or ev.pmid in seen:
                    continue
                seen.add(ev.pmid)
                title = titles.get(ev.pmid, "")
                text_pass = "this" if names_disease(f"{title} {ev.note}", d.slug, d.name) else ""
                r = reads.get((d.slug, sname, ev.pmid), {})
                if r.get("quote", "").strip() != ev.note.strip():
                    r = {}  # a verdict holds only for the sentence that was read
                out.append(
                    Quote(d.slug, item, sname, ev.pmid, title, ev.note, text_pass,
                          r.get("about", "").strip(), r.get("other_disease", "").strip(),
                          r.get("reason", "").strip())
                )
    return out


def without_quotes(model: g3.LeanDiseaseModel, drop: set[tuple[str, int]]) -> g3.LeanDiseaseModel:
    """A copy of the model with the (statement, PMID) quotes in `drop` taken off their links."""
    stmts = {
        name: replace(st, evidence=[ev for ev in st.evidence if (name, ev.pmid) not in drop])
        for name, st in model.statements.items()
    }
    return replace(model, statements=stmts)


@dataclass
class Result:
    slug: str
    joined: int
    total: int
    quotes: int
    about: dict[str, int]
    unread: int
    lost: list[str]  # symptoms whose join rests only on "other" quotes

    @property
    def after(self) -> int:
        return self.joined - len(self.lost)


def audit(d: Disease, quotes: list[Quote]) -> Result:
    cov = d.evaluate().checklists["symptoms"]
    drop = {(q.statement, q.pmid) for q in quotes if q.about == "other"}
    after = d.evaluate(without_quotes(d.model, drop)).checklists["symptoms"]
    lost = [i for i in cov.covered_items if i not in after.covered_items]
    return Result(
        slug=d.slug,
        joined=cov.covered,
        total=cov.total,
        quotes=len(quotes),
        about={a: sum(q.about == a for q in quotes) for a in ABOUT},
        unread=sum(not q.about for q in quotes),
        lost=lost,
    )


def pct(n: int, total: int) -> str:
    return f"{100 * n / total:.1f}" if total else "-"


def format_results(results: list[Result]) -> str:
    lines = [
        "disease                              joined  quotes  this  general  other  unread  "
        "lost  symptoms share before -> after (percent)"
    ]
    for r in results:
        lines.append(
            f"{r.slug:<36} {r.joined:>6}  {r.quotes:>6}  {r.about['this']:>4}  {r.about['general']:>7}  "
            f"{r.about['other']:>5}  {r.unread:>6}  {len(r.lost):>4}  "
            f"{r.joined}/{r.total} ({pct(r.joined, r.total)}) -> {r.after}/{r.total} ({pct(r.after, r.total)})"
        )
    for r in results:
        for item in r.lost:
            lines.append(f"  lost: {r.slug}: {item}")
    return "\n".join(lines)


def write_quotes(quotes: list[Quote], path: Path = QUOTES_PATH) -> None:
    cols = ["slug", "symptom", "statement", "pmid", "about", "by", "other_disease", "title", "quote", "reason"]
    with path.open("w", encoding="utf-8", newline="") as fh:
        w = csv.writer(fh, delimiter="\t", lineterminator="\n")
        w.writerow(cols)
        for q in quotes:
            by = "text" if q.text_pass else ("read" if q.read else "")
            w.writerow([q.slug, q.hpo, q.statement, q.pmid, q.about, by, q.other_disease,
                        q.title, q.quote, q.reason])


def audit_all(only: str | None = None) -> tuple[list[Result], list[Quote]]:
    """Every small disease's joined quotes (all of them, or the one slug `only`) and each disease's audit."""
    reads = load_reads()
    results: list[Result] = []
    every: list[Quote] = []
    for d in small_diseases():
        if only and d.slug != only:
            continue
        quotes = joined_quotes(d, reads, load_titles(d.slug))
        if not quotes:
            continue
        every += quotes
        results.append(audit(d, quotes))
    return results, every


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--write", action="store_true", help=f"write {QUOTES_PATH.relative_to(REPO_ROOT)}")
    ap.add_argument("--unread", action="store_true", help="print quotes with no verdict as JSON lines")
    ap.add_argument("--disease", help="one slug only")
    args = ap.parse_args(argv)
    if args.write and args.disease:
        ap.error("--write regenerates the whole quotes TSV; drop --disease")

    results, every = audit_all(args.disease)

    if args.unread:
        for q in every:
            if not q.about:
                print(json.dumps({"slug": q.slug, "symptom": q.hpo, "statement": q.statement,
                                  "pmid": q.pmid, "title": q.title, "quote": q.quote}, ensure_ascii=False))
        return 0
    if args.write:
        write_quotes(every)
    print(format_results(results))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
