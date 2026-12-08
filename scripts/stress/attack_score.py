"""Recount the marks of program 11 (attacks, not an end year) from the nine case tables.

Reads every data/stress/11/<study>/cases.tsv and trusts nothing else: not the reports, not the
Lean files, not the per-study scripts. Each case row carries three marks:

  mark_today      today's core
  mark_end_year   the end year (programs 03, 09, 10a), or "n/a" where no emulation exists
  mark_attack     the attack prototype, BioLean/Proto/Attack.lean

Writes, in data/stress/11/:

  scores.tsv  the counts. One row per study and per row set, then the totals. Row sets:
              "all" (every case) and "end year applies" (the cases where mark_end_year is a mark,
              which is the only fair place to compare the end year with attacks).
  marks.tsv   one row per case: study, id, year asked, the three marks, title.
  moves.tsv   how marks move between two columns: today to attack on all cases, and end year to
              attack and today to end year on the cases where the end year applies. One row per
              (from mark, to mark) pair that occurs, with the case ids.

scores.tsv has one more row, "program03, its 41 cases": program 03's own table
(data/stress/03/cases.tsv) with today = its A2 marks (each item entered once), end year = its A2H
marks (A2 plus a withdrawal year), and attack = A2 with the nine cases that study rivals03 ports
replaced by their attack marks. It stops if rivals03 and program 03 disagree on those nine.

Stops with an error on an unknown mark, a duplicate id, a missing column or an empty study.

Usage: uv run python scripts/stress/attack_score.py
"""
import csv
import os
import sys
from collections import Counter, defaultdict

ROOT = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", ".."))
DATA = os.path.join(ROOT, "data", "stress", "11")

# The order the program doc lists the studies in: three ports, then six new records.
STUDIES = ["rivals03", "chemiosmosis09", "weights10a", "hpylori", "rediscovery", "neurogenesis",
           "amyloid", "sirtuins", "junkdna"]
MARKS = ["PASS", "FAIL", "SILENT", "INEXPRESSIBLE"]
NA = "n/a"
COLS = {"today": "mark_today", "end_year": "mark_end_year", "attack": "mark_attack"}
ALL, APPLIES = "all", "end year applies"


def load(study):
    path = os.path.join(DATA, study, "cases.tsv")
    with open(path, newline="") as fh:
        rows = list(csv.DictReader(fh, delimiter="\t"))
    if not rows:
        sys.exit(f"{path}: no cases")
    out, seen = [], set()
    for n, r in enumerate(rows, start=2):
        for col in ["id", "title", *COLS.values()]:
            if col not in r or r[col] is None:
                sys.exit(f"{path}: line {n}: no column {col}")
        year = r.get("year_asked", r.get("year asked"))  # sirtuins spells it with a space
        if year is None:
            sys.exit(f"{path}: no year column")
        if r["id"] in seen:
            sys.exit(f"{path}: line {n}: id {r['id']} twice")
        seen.add(r["id"])
        marks = {k: r[c].strip() for k, c in COLS.items()}
        for k, m in marks.items():
            ok = MARKS + [NA] if k == "end_year" else MARKS
            if m not in ok:
                sys.exit(f"{path}: line {n}: {COLS[k]} is {m!r}")
        out.append({"study": study, "id": r["id"], "year": year.strip(), "title": r["title"].strip(),
                    **marks})
    return out


def tally(rows, rowset):
    """One scores.tsv row: counts of each mark in each column over `rows`."""
    line = {"rows": rowset, "cases": len(rows)}
    for k in COLS:
        c = Counter(r[k] for r in rows)
        for m in MARKS:
            line[f"{k}_{m}"] = c[m]
        if k == "end_year":
            line["end_year_na"] = c[NA]
    return line


def program03(cases):
    """Program 03's 41 cases, with the ported nine re-marked by study rivals03."""
    path = os.path.join(ROOT, "data", "stress", "03", "cases.tsv")
    with open(path, newline="") as fh:
        p03 = list(csv.DictReader(fh, delimiter="\t"))
    ours = {r["id"]: r for r in cases if r["study"] == "rivals03"}
    rows = []
    for r in p03:
        o = ours.get(r["id"])
        if o and (o["today"], o["end_year"]) != (r["mark_A2"], r["mark_A2H"]):
            sys.exit(f"{r['id']}: rivals03 has {o['today']}/{o['end_year']}, program 03 has "
                     f"{r['mark_A2']}/{r['mark_A2H']}")
        rows.append({"today": r["mark_A2"], "end_year": r["mark_A2H"],
                     "attack": o["attack"] if o else r["mark_A2"]})
    ported = sum(1 for r in p03 if r["id"] in ours)
    return {"study": "program03", **tally(rows, f"its {len(rows)} cases, {ported} re-marked with attacks")}


def moves(rows, a, b, rowset):
    cells = defaultdict(list)
    for r in rows:
        cells[(r[a], r[b])].append(f"{r['study']}:{r['id']}")
    return [{"from": a, "to": b, "rows": rowset, "from_mark": x, "to_mark": y,
             "cases": len(cells[(x, y)]), "ids": " ".join(cells[(x, y)])}
            for x in MARKS for y in MARKS if cells[(x, y)]]


def write(name, fields, lines):
    path = os.path.join(DATA, name)
    with open(path, "w", newline="") as fh:
        w = csv.DictWriter(fh, fieldnames=fields, delimiter="\t", lineterminator="\n")
        w.writeheader()
        w.writerows(lines)
    print(f"wrote {os.path.relpath(path, ROOT)} ({len(lines)} rows)")


def show(label, line):
    def four(k):
        return "/".join(str(line[f"{k}_{m}"]) for m in MARKS)
    print(f"  {label:<34} {line['cases']:>4}   today {four('today'):<13} end year {four('end_year'):<10}"
          f" (n/a {line['end_year_na']:>3})   attack {four('attack')}")


def main():
    cases = [r for s in STUDIES for r in load(s)]
    known = sorted(d for d in os.listdir(DATA) if os.path.isdir(os.path.join(DATA, d)))
    if known != sorted(STUDIES):
        sys.exit(f"studies on disk {known} differ from the list in this script")
    applies = [r for r in cases if r["end_year"] != NA]

    score_lines = []
    print("PASS/FAIL/SILENT/INEXPRESSIBLE")
    for study in STUDIES + ["TOTAL"]:
        for rowset, pool in ((ALL, cases), (APPLIES, applies)):
            rows = pool if study == "TOTAL" else [r for r in pool if r["study"] == study]
            if rowset == APPLIES and not rows:
                continue
            line = {"study": study, **tally(rows, rowset)}
            score_lines.append(line)
            show(f"{study}, {rowset}", line)
    line = program03(cases)
    score_lines.append(line)
    show(f"program03, {line['rows']}"[:34], line)
    fields = ["study", "rows", "cases"] + [f"today_{m}" for m in MARKS] + \
        [f"end_year_{m}" for m in MARKS] + ["end_year_na"] + [f"attack_{m}" for m in MARKS]
    write("scores.tsv", fields, score_lines)

    write("marks.tsv", ["study", "id", "year_asked", "today", "end_year", "attack", "title"],
          [{"study": r["study"], "id": r["id"], "year_asked": r["year"], "today": r["today"],
            "end_year": r["end_year"], "attack": r["attack"], "title": r["title"]} for r in cases])

    move_lines = moves(cases, "today", "attack", ALL) + moves(applies, "end_year", "attack", APPLIES) \
        + moves(applies, "today", "end_year", APPLIES)
    write("moves.tsv", ["from", "to", "rows", "from_mark", "to_mark", "cases", "ids"], move_lines)

    for a, b, rowset in (("today", "attack", ALL), ("end_year", "attack", APPLIES)):
        same = sum(m["cases"] for m in move_lines
                   if (m["from"], m["to"], m["rows"]) == (a, b, rowset) and m["from_mark"] == m["to_mark"])
        total = len(cases) if rowset == ALL else len(applies)
        print(f"{a} to {b}, {rowset}: {same} of {total} marks the same, {total - same} differ")


if __name__ == "__main__":
    main()
