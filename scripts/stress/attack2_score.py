"""Recount program 11b (four rule switches on the attack prototype) from the nine grids.

Reads, and trusts nothing else (not the reports, not the per-study scripts):

  data/stress/11b/<study>/grid.tsv      one row per case and setting, with the mark and the
                                        mark predicted before the run
  data/stress/11b/<study>/dropped.tsv   the ideas dropped with no attack in print
  data/stress/11/marks.tsv              program 11 (frozen): today's core, the end year, attacks
  data/stress/11b/mixes_evaluated.tsv   cells of switch mixes that no grid holds, evaluated in
                                        Lean after the run (see MIXES below). Written by this
                                        script from the output of scripts/stress/attack2_mixes.lean
                                        when it is called with --mixes

Writes, in data/stress/11b/:

  marks.tsv   one row per case: program 11's three marks, the mark under each setting that was
              run, the flags "end year run" (48 rows) and "end year changed today's mark" (21
              rows), and the dropped-with-no-attack-in-print column.
  scores.tsv  the counts. Row sets: every case, by study and in total; the 48 rows where an end
              year was run; the 21 rows where it changed today's mark; the rows marked as dropped
              with no attack in print. Then the sixteen mixes of the four switches (MIXES below).
  moves.tsv   which cases moved, by switch: one row per setting and (baseline mark, new mark)
              pair that occurs, with the case ids, and a second block for the 21 rows.

It stops with an error if a grid's baseline is not program 11's attack mark, if a case or a
setting is missing or doubled, if a mark is unknown, or if a grid says a prediction matched when
it did not.

MIXES. Only six settings were run on every case: the baseline, each switch alone, and all four
on. Two studies also ran S1+S2+S3. A mix that was not run is filled in from three sources, in
this order, and every count says how much of it comes from each:

  1. A theorem in the study's Lean file: that a switch changes no opinion there under every
     setting of the others (EFFECTIVE below), so the mix reads as the run setting it reduces to;
     or that one case reads the same under every setting (PINNED_CASES).
  2. mixes_evaluated.tsv: a cell evaluated in Lean after the run. Its mark is the mark of a run
     setting when what the case reads is the same as under that setting; otherwise the case's
     registered rule (RULES below), which must first reproduce the grid's mark under every run
     setting. Evaluated, not pinned as a theorem, and not predicted beforehand.
  3. An assumption: a case that no run setting moves is not moved by the mix either. It is an
     assumption only: junkdna's JD-13 is such a case, and S1+S2 moves it.

A cell none of these covers is "open". Each mix gets the count as filled in, and the lowest and
highest count of PASS if every assumed and open cell went the other way (a case that cannot be
stated stays that way).

Usage: uv run python scripts/stress/attack2_score.py
       lake env lean scripts/stress/attack2_mixes.lean > /tmp/mixes.txt
       uv run python scripts/stress/attack2_score.py --mixes /tmp/mixes.txt
"""
import csv
import itertools
import os
import re
import sys
from collections import Counter, defaultdict

ROOT = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", ".."))
P11 = os.path.join(ROOT, "data", "stress", "11")
DATA = os.path.join(ROOT, "data", "stress", "11b")

STUDIES = ["rivals03", "chemiosmosis09", "weights10a", "hpylori", "rediscovery", "neurogenesis",
           "amyloid", "sirtuins", "junkdna"]
MARKS = ["PASS", "FAIL", "SILENT", "INEXPRESSIBLE"]
NA = "n/a"
SWITCHES = ["S1", "S2", "S3", "S4"]
RUN = ["baseline", "S1", "S2", "S3", "S4", "all"]       # run on every case
EXTRA = "S1+S2+S3"                                      # run in two studies only


def name(mix):
    """The label of a set of switches: baseline, S2, S2+S3, ..., all."""
    mix = [s for s in SWITCHES if s in mix]
    return "baseline" if not mix else "all" if len(mix) == 4 else "+".join(mix)


MIXES = [frozenset(c) for n in range(5) for c in itertools.combinations(SWITCHES, n)]

# Source 1. The switches that can act in each study. The others are proved to change no opinion
# there under every setting of the rest, by the theorems named (all in
# BioLean/Stress/Attack2/<Study>.lean). Rivals03 is different: its theorems pin every verdict its
# thirteen cases ask for under all sixteen mixes, and only S2 moves one.
EFFECTIVE = {
    "rivals03": ("S2", "sixteen_R08c, sixteen_R08cCycle1, sixteen_unchanged, sixteen_rest, "
                       "no_attack_no_change"),
    "chemiosmosis09": ("S2 S4", "s1_changes_nothing, s3_changes_nothing"),
    "hpylori": ("S2 S4", "s1_idle, s3_idle"),
    "rediscovery": ("S1 S4", "s2_inert_main, s2_inert_gloss, s3_inert_main"),
    "neurogenesis": ("S1 S2 S4", "S3_inert"),
    "sirtuins": ("S1 S2 S4", "s3_changes_nothing"),
    "junkdna": ("S1 S2 S4", "S3_inert_main"),
    "weights10a": ("S1 S2 S3 S4", ""),
    "amyloid": ("S1 S3 S4", "s2_inert_W, s2_inert_sub, s2_inert_variants"),
}
# Also source 1: a mix proved to give the verdicts of a run setting on every case of the study.
SAME_AS = {
    "weights10a": {frozenset(["S2", "S3"]): ("all", "s2_and_s3_are_enough"),
                   frozenset(["S1", "S2", "S3"]): ("all", "s2_and_s3_are_enough")},
}

# Also source 1: a case whose reading is proved the same under every setting of the switches
# (BioLean/Stress/Attack2/Neurogenesis.lean). The grid names each theorem beside the case.
PINNED_CASES = {("neurogenesis", "N01"): "rat_untouched_all", ("neurogenesis", "N02"): "macaque_before_1999",
                ("neurogenesis", "N03a"): "macaque_all_sixteen", ("neurogenesis", "N03b"): "macaque_all_sixteen",
                ("neurogenesis", "N05"): "human_before_2018"}


# Source 2, the registered rules, for the cells where what a mix shows is not word for word what
# a run setting shows. Each takes the text scripts/stress/attack2_mixes.lean prints for the case.
def rule_n13(obs):
    """N13: the same answer under either entry, whatever the number of rounds, and no winner."""
    a, b, none = [part.split(": ", 1)[1] for part in obs.split("; ")]
    human = {y: (v1, v2) for y, v1, v2 in (cell.split() for cell in b.split(" | "))}
    asked = dict(zip(["2021", "2025", "2026"], a.split()))
    if any(v in ("established", "refuted") for pair in human.values() for v in pair):
        return "FAIL", "encoding B declares a winner"
    if any(v1 != v2 for v1, v2 in human.values()):
        return "FAIL", "in encoding B a verdict changes with one more round"
    if any(human[y][0] != asked[y] for y in asked):
        return "FAIL", "encodings A and B disagree on the human claim"
    if "unsupported" in none:
        return "SILENT", "no winner, but encoding B gives no verdict on 'none in human' in some year"
    return "PASS", "the encodings agree"


def rule_n16(obs):
    """N16: a live debate keeps its verdict whichever single attack, paper or kind step is changed."""
    if "gives established" in obs or "gives refuted" in obs:
        return "FAIL", "leaving one entry out declares a winner"
    if "gives" in obs:
        return "SILENT", "leaving one entry out changes the verdict"
    return "PASS", "no single entry changes the verdict"


def rule_jd13(obs):
    """JD-13: in the cycle, 5 to 15 percent established, the 80 percent claim not, no flip."""
    if obs.startswith("PASS condition true"):
        return "PASS", "the registered PASS condition holds"
    if not obs.endswith("one more round 0") or "the 80 percent claim established" in obs:
        return "FAIL", "a verdict changes with one more round, or the 80 percent claim is established"
    return "SILENT", "5 to 15 percent is not established in the cycle: no verdict where one is due"


def rule_contested(obs):
    """Sirtuins S04, S05, S06, S14, S15: "contested" is the expected answer in the year asked."""
    word = obs.split()[1]
    return {"contested": ("PASS", "contested, as expected"),
            "unsupported": ("SILENT", "unsupported where contested is due")}.get(
                word, ("FAIL", f"{word} where contested is due"))


def rule_s12(obs):
    """Sirtuins S12: in 2011 the 2001 paper should be well below its original 7/10 (at most half)."""
    num, _, den = obs.split(": ")[1].split(";")[0].partition("/")
    kept = int(num) * 10 / (int(den or 1) * 7)
    return ("PASS" if kept <= 0.5 else "FAIL"), f"the 2001 paper keeps {kept:.0%} of its weight in 2011"


RULES = {("neurogenesis", "N13"): rule_n13, ("neurogenesis", "N16"): rule_n16, ("junkdna", "JD-13"): rule_jd13,
         ("sirtuins", "S12"): rule_s12,
         **{("sirtuins", c): rule_contested for c in ("S04", "S05", "S06", "S14", "S15")}}

# The dropped tables differ by study. For each: the column that says whether the row is an idea
# dropped with no attack in print, or None where every row of the table is one. OVERRIDE holds
# the rows whose own text says "partly".
DROPPED_FLAG = {"weights10a": "dropped_with_no_attack_in_print", "amyloid": "fit",
                "hpylori": "qualifies", "junkdna": "dropped_with_no_attack",
                "neurogenesis": "qualifies", "sirtuins": "qualifies",
                "rivals03": None, "chemiosmosis09": None, "rediscovery": None}
DROPPED_OVERRIDE = {("chemiosmosis09", "C9-04"): "partly",   # "partly dropped": 4 of 7 reports attacked
                    ("rediscovery", "R6"): "partly"}         # a statement inside the case, not its question


def read(path):
    with open(path, newline="") as fh:
        rows = list(csv.DictReader(fh, delimiter="\t"))
    if not rows:
        sys.exit(f"{path}: no rows")
    return rows


def write(fname, fields, lines):
    path = os.path.join(DATA, fname)
    with open(path, "w", newline="") as fh:
        w = csv.DictWriter(fh, fieldnames=fields, delimiter="\t", lineterminator="\n",
                           extrasaction="ignore")
        w.writeheader()
        w.writerows(lines)
    print(f"wrote {os.path.relpath(path, ROOT)} ({len(lines)} rows)")


def load_program11():
    cases = []
    for r in read(os.path.join(P11, "marks.tsv")):
        if r["study"] not in STUDIES:
            sys.exit(f"program 11 marks: unknown study {r['study']}")
        cases.append({"study": r["study"], "id": r["id"], "year": r["year_asked"], "title": r["title"],
                      "today": r["today"], "end_year": r["end_year"], "attack": r["attack"]})
    return cases


def load_grid(study, ids):
    """{case id: {setting: (mark, predicted mark)}} for one study, checked."""
    path = os.path.join(DATA, study, "grid.tsv")
    rows = read(path)
    idcol = "id" if "id" in rows[0] else "case"
    out = defaultdict(dict)
    for n, r in enumerate(rows, start=2):
        cid, cfg, mark, pred = r[idcol], r["config"], r["mark"].strip(), r["predicted_mark"].strip()
        if cid not in ids:
            sys.exit(f"{path}: line {n}: {cid} is not a program 11 case")
        if cfg not in RUN + [EXTRA]:
            sys.exit(f"{path}: line {n}: unknown setting {cfg!r}")
        if mark not in MARKS or pred not in MARKS:
            sys.exit(f"{path}: line {n}: mark {mark!r}, predicted {pred!r}")
        if cfg in out[cid]:
            sys.exit(f"{path}: line {n}: {cid} under {cfg} twice")
        if (r["matched_prediction"].strip() == "yes") != (mark == pred):
            sys.exit(f"{path}: line {n}: matched_prediction is {r['matched_prediction']!r} but the "
                     f"mark is {mark} and the prediction {pred}")
        out[cid][cfg] = (mark, pred)
    settings = {tuple(sorted(v)) for v in out.values()}
    if len(settings) != 1 or set(ids) != set(out) or not set(RUN) <= set(next(iter(settings))):
        sys.exit(f"{path}: cases or settings missing")
    return out


def load_dropped(study, ids):
    """{case id: yes / partly / no} from the study's dropped table."""
    rows = read(os.path.join(DATA, study, "dropped.tsv"))
    first = next(iter(rows[0]))
    col, out = DROPPED_FLAG[study], {}
    for r in rows:
        flag = "yes" if col is None else (re.match(r"[a-z]+", r[col].strip().lower()) or [""])[0]
        flag = {"partial": "partly", "": "no"}.get(flag, flag)
        # A first cell may name several cases ("H01, H09, H10 (1941 to 1953)", "N03a; N03b").
        for cid in ids:
            if re.search(rf"(?<![\w-]){re.escape(cid)}(?![\w-])", r[first].split("(")[0]):
                flag = DROPPED_OVERRIDE.get((study, cid), flag)
                out[cid] = flag if flag in ("yes", "partly") else out.get(cid, "no")
    return out


def evaluate_mixes(path, cases):
    """Turn the MIX lines of scripts/stress/attack2_mixes.lean into data/stress/11b/mixes_evaluated.tsv."""
    seen = defaultdict(dict)                          # (study, case) -> {mix name: observed}
    with open(path) as fh:
        for raw in fh:
            if raw.startswith("MIX\t"):
                _, study, cid, mix, obs = raw.rstrip("\n").split("\t")
                seen[(study, cid)][mix] = obs
    if not seen:
        sys.exit(f"{path}: no MIX lines")
    grids = {s: read(os.path.join(DATA, s, "grid.tsv")) for s in {k[0] for k in seen}}
    by_case = {(c["study"], c["id"]): c for c in cases}
    out = []
    for (study, cid), obs in seen.items():
        case = by_case[(study, cid)]
        ran = {k: v for k, v in case["marks"].items()}
        # What the case showed under each run setting: this Lean run's own line, or (amyloid,
        # whose lines come from the function that wrote the grid) the grid's observed column.
        ref = {k: obs[k] for k in ran if k in obs}
        if not ref:
            idcol = "id" if "id" in grids[study][0] else "case"
            ref = {r["config"]: r["observed"] for r in grids[study] if r[idcol] == cid}
        rule = RULES.get((study, cid))
        if rule:
            wrong = [k for k in ref if rule(ref[k])[0] != ran[k]]
            if wrong:
                sys.exit(f"{study} {cid}: the rule does not give the grid's mark under {wrong}")
        for mix, text in obs.items():
            if mix in ran:
                continue
            same = [k for k in ref if ref[k] == text]
            marks = {ran[k] for k in same}
            if len(marks) == 1:
                mark, why = marks.pop(), "reads the same as under " + ", ".join(same)
            elif len(marks) > 1:
                sys.exit(f"{study} {cid} {mix}: reads the same as {same}, which have different marks")
            elif rule:
                mark, why = rule(text)
                why = "registered rule: " + why
            else:
                sys.exit(f"{study} {cid} {mix}: reads like no run setting and has no rule: {text}")
            out.append({"study": study, "id": cid, "mix": mix, "observed": text, "mark": mark, "mark_from": why})
    write("mixes_evaluated.tsv", ["study", "id", "mix", "observed", "mark", "mark_from"], out)


def load_evaluated():
    """{(study, case id, mix name): (mark, how)} from mixes_evaluated.tsv, if it is there."""
    path = os.path.join(DATA, "mixes_evaluated.tsv")
    if not os.path.exists(path):
        return {}
    out = {}
    for r in read(path):
        mix = name(set(r["mix"].replace("all", "S1+S2+S3+S4").split("+")) - {"baseline"})
        if r["mark"] not in MARKS:
            sys.exit(f"{path}: {r['study']} {r['id']} {r['mix']}: mark {r['mark']!r}")
        out[(r["study"], r["id"], mix)] = r["mark"]
    return out


def tally(marks):
    c = Counter(marks)
    return {m: c[m] for m in MARKS}


def four(line):
    return "/".join(str(line[m]) for m in MARKS)


def mix_cell(case, mix, evaluated):
    """The mark of one case under one mix, and where it comes from: run, theorem, evaluated,
    assumed or open."""
    study = case["study"]
    eff = set(EFFECTIVE[study][0].split())
    full = frozenset(SWITCHES)
    # The settings run in this study, as the set of switches that can act there.
    ran = {frozenset(): "baseline", **{frozenset([s]): s for s in SWITCHES}, full: "all"}
    if EXTRA in case["marks"]:
        ran[frozenset(EXTRA.split("+"))] = EXTRA
    if mix in ran:
        return case["marks"][ran[mix]], "run"
    if mix in SAME_AS.get(study, {}):
        return case["marks"][SAME_AS[study][mix][0]], "theorem"
    reduced = {frozenset(k & eff): v for k, v in ran.items()}
    if frozenset(mix & eff) in reduced:
        return case["marks"][reduced[frozenset(mix & eff)]], "theorem"
    if (study, case["id"]) in PINNED_CASES:
        return case["marks"]["baseline"], "theorem"
    # A cell evaluated for the reduced mix serves every mix that reduces to it.
    for other in MIXES:
        if frozenset(other & eff) == frozenset(mix & eff) and (study, case["id"], name(other)) in evaluated:
            return evaluated[(study, case["id"], name(other))], "evaluated"
    seen = set(case["marks"].values())
    if len(seen) == 1:
        return next(iter(seen)), "assumed"
    return None, "open"


def main():
    cases = load_program11()
    known = sorted(d for d in os.listdir(DATA) if os.path.isdir(os.path.join(DATA, d)))
    if known != sorted(STUDIES):
        sys.exit(f"studies on disk {known} differ from the list in this script")
    hits = Counter()
    for study in STUDIES:
        mine = [c for c in cases if c["study"] == study]
        grid = load_grid(study, [c["id"] for c in mine])
        dropped = load_dropped(study, [c["id"] for c in mine])
        for c in mine:
            c["marks"] = {cfg: mp[0] for cfg, mp in grid[c["id"]].items()}
            c["dropped"] = dropped.get(c["id"], "no")
            if c["marks"]["baseline"] != c["attack"]:
                sys.exit(f"{study} {c['id']}: grid baseline {c['marks']['baseline']}, program 11 "
                         f"attack mark {c['attack']}")
            base = c["marks"]["baseline"]
            for cfg, (mark, pred) in grid[c["id"]].items():
                if cfg == "baseline":
                    continue
                # A prediction is only a test where it, or the result, differs from the baseline.
                hits["cells"] += 1
                hits["hit"] += mark == pred
                hits["mark moved"] += mark != base
                hits["mark moved, predicted"] += mark != base and mark == pred
                hits["move predicted"] += pred != base
                hits["move predicted, happened"] += pred != base and mark == pred
    if len(sys.argv) == 3 and sys.argv[1] == "--mixes":
        evaluate_mixes(sys.argv[2], cases)
    elif len(sys.argv) != 1:
        sys.exit(__doc__)
    evaluated = load_evaluated()
    for c in cases:
        c["ey_run"] = c["end_year"] != NA
        c["ey_changed"] = c["ey_run"] and c["end_year"] != c["today"]
        # The best mark any run setting gives this one case. Chosen per case after the fact.
        c["best"] = min(c["marks"].values(), key=MARKS.index)

    # ---- marks.tsv ----
    cols = RUN + [EXTRA]
    write("marks.tsv",
          ["study", "id", "year_asked", "today", "end_year"] + cols +
          ["best_of_run_settings", "end_year_run", "end_year_changed_todays_mark",
           "dropped_with_no_attack_in_print", "title"],
          [{"study": c["study"], "id": c["id"], "year_asked": c["year"], "today": c["today"],
            "end_year": c["end_year"], **{k: c["marks"].get(k, "not run") for k in cols},
            "best_of_run_settings": c["best"], "end_year_run": "yes" if c["ey_run"] else "no",
            "end_year_changed_todays_mark": "yes" if c["ey_changed"] else "no",
            "dropped_with_no_attack_in_print": c["dropped"], "title": c["title"]} for c in cases])

    # ---- scores.tsv ----
    rowsets = [("all 169 cases", cases),
               ("the 48 rows where an end year was run", [c for c in cases if c["ey_run"]]),
               ("the 21 rows where the end year changed today's mark", [c for c in cases if c["ey_changed"]]),
               ("dropped with no attack in print: yes", [c for c in cases if c["dropped"] == "yes"]),
               ("dropped with no attack in print: partly", [c for c in cases if c["dropped"] == "partly"])]
    lines = []

    def add(rows, study, setting, source, marks, **more):
        lines.append({"rows": rows, "study": study, "setting": setting, "source": source,
                      "cases": len(marks), **tally(marks), **more})
        return lines[-1]

    print("PASS/FAIL/SILENT/INEXPRESSIBLE")
    for label, pool in rowsets:
        for study in STUDIES + ["TOTAL"]:
            rows = pool if study == "TOTAL" else [c for c in pool if c["study"] == study]
            if not rows or (study != "TOTAL" and label != rowsets[0][0]):
                continue
            add(label, study, "today's core", "program 11", [c["today"] for c in rows])
            if all(c["ey_run"] for c in rows):
                add(label, study, "end year", "program 11", [c["end_year"] for c in rows])
            for cfg in RUN:
                line = add(label, study, cfg, "run", [c["marks"][cfg] for c in rows])
                if study == "TOTAL":
                    print(f"  {label:<52} {cfg:<9} {len(rows):>4}  {four(line)}")
            if all(EXTRA in c["marks"] for c in rows):
                add(label, study, EXTRA, "run", [c["marks"][EXTRA] for c in rows])
            if study == "TOTAL":
                add(label, study, "best run setting, chosen case by case", "fitted after the fact",
                    [c["best"] for c in rows])

    # The sixteen mixes.
    print("\nthe sixteen mixes, all 169: the count as filled in, the range of PASS, where each cell is from")
    mix_lines = []
    for label, pool in rowsets[:3]:
        for mix in MIXES:
            cells = [mix_cell(c, mix, evaluated) for c in pool]
            src = Counter(how for _, how in cells)
            t = tally([m for m, _ in cells if m])
            # If every assumed and open cell went the other way. INEXPRESSIBLE stays as it is.
            soft = [m for m, how in cells if how == "assumed"]
            low = t["PASS"] - soft.count("PASS")
            high = t["PASS"] + src["open"] + sum(m in ("FAIL", "SILENT") for m in soft)
            line = add(label, "TOTAL", "mix " + name(mix), "see the from_ columns", [m for m, _ in cells if m],
                       open=src["open"], PASS_lowest=low, PASS_highest=high,
                       from_run=src["run"], from_theorem=src["theorem"], from_evaluated=src["evaluated"],
                       from_assumed=src["assumed"])
            line["cases"] = len(pool)
            if label == rowsets[0][0]:
                mix_lines.append((mix, line))
                print(f"  {name(mix):<10} {four(line):<12} PASS between {low:>3} and {high:>3}   run {src['run']:>3}, "
                      f"theorem {src['theorem']:>3}, evaluated {src['evaluated']:>3}, assumed {src['assumed']:>3}, "
                      f"open {src['open']:>2}")
    # The best setting chosen study by study (also fitted).
    best_study = []
    for study in STUDIES:
        rows = [c for c in cases if c["study"] == study]
        cfg = max(RUN + ([EXTRA] if EXTRA in rows[0]["marks"] else []),
                  key=lambda k: (sum(c["marks"][k] == "PASS" for c in rows),
                                 -sum(c["marks"][k] == "FAIL" for c in rows)))
        best_study += [c["marks"][cfg] for c in rows]
        add(rowsets[0][0], study, f"best run setting for this study: {cfg}", "fitted after the fact",
            [c["marks"][cfg] for c in rows])
    add(rowsets[0][0], "TOTAL", "best run setting, chosen study by study", "fitted after the fact", best_study)

    # How good the predictions were.
    add("predictions, every case under every new setting", "TOTAL", "cells", "grid.tsv", [],
        cases=hits["cells"], PASS=hits["hit"], FAIL=hits["cells"] - hits["hit"])
    lines[-1].update(note=f"PASS = predicted mark matched. The mark differs from the baseline in "
                          f"{hits['mark moved']} cells, {hits['mark moved, predicted']} of them predicted. "
                          f"A change was predicted in {hits['move predicted']} cells, "
                          f"{hits['move predicted, happened']} of them right")
    write("scores.tsv",
          ["rows", "study", "setting", "source", "cases"] + MARKS +
          ["open", "PASS_lowest", "PASS_highest", "from_run", "from_theorem", "from_evaluated",
           "from_assumed", "note"], lines)

    # ---- moves.tsv ----
    moves = []
    best_mix = max(mix_lines, key=lambda ml: (ml[1]["PASS"], -ml[1]["FAIL"]))[0]
    for label, pool in (rowsets[0], rowsets[2]):
        for cfg in RUN[1:] + [EXTRA, best_mix]:
            cells = defaultdict(list)
            for c in pool:
                new = mix_cell(c, cfg, evaluated)[0] if cfg == best_mix else c["marks"].get(cfg)
                if new and new != c["marks"]["baseline"]:
                    cells[(c["marks"]["baseline"], new)].append(f"{c['study']}:{c['id']}")
            if cfg == EXTRA:
                cfg = f"{EXTRA} (run in neurogenesis and sirtuins only)"
            elif cfg == best_mix:
                cfg = f"mix {name(best_mix)} (the best mix; not run, filled in as scores.tsv says)"
            for (a, b), ids in sorted(cells.items(), key=lambda kv: (MARKS.index(kv[0][0]), MARKS.index(kv[0][1]))):
                kind = "gained" if b == "PASS" else "lost" if a == "PASS" else \
                    "wrong answer withdrawn" if a == "FAIL" else "new wrong answer" if b == "FAIL" else "other"
                moves.append({"rows": label, "setting": cfg, "baseline_mark": a, "new_mark": b, "what": kind,
                              "cases": len(ids), "ids": " ".join(ids)})
    write("moves.tsv", ["rows", "setting", "baseline_mark", "new_mark", "what", "cases", "ids"], moves)

    print(f"\npredictions: {hits['hit']} of {hits['cells']} cells matched. The mark moved in "
          f"{hits['mark moved']} cells ({hits['mark moved, predicted']} predicted); a move was predicted in "
          f"{hits['move predicted']} ({hits['move predicted, happened']} right)")
    best = max(mix_lines, key=lambda ml: (ml[1]["PASS"], -ml[1]["FAIL"]))
    rivals = [name(m) for m, l in mix_lines if m != best[0] and l["PASS_highest"] >= best[1]["PASS_lowest"]]
    print(f"best mix as filled in: {name(best[0])}, {four(best[1])}, PASS at least {best[1]['PASS_lowest']}. "
          f"Mixes whose highest PASS could reach that: {', '.join(rivals) or 'none'}")


if __name__ == "__main__":
    main()
