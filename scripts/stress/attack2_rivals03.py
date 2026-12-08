# /// script
# requires-python = ">=3.10"
# dependencies = []
# ///
"""Program 11b, case study "rivals03": program 11's rivals03 rerun under four rule switches.

Frozen inputs (never written here): data/stress/11/rivals03/, BioLean/Stress/Attack/Rivals03.lean.
Outputs: data/stress/11b/rivals03/{attack_kinds,predicted,grid,end_year_rows,dropped}.tsv.
The Lean file BioLean/Stress/Attack2/Rivals03.lean is written by hand; `record` checks that every
theorem a grid row names exists in it.

Two stages, in this order:

  uv run scripts/stress/attack2_rivals03.py classify [--cache DIR]
      Step 1, the pre-registration. Fetches each attacking paper from Europe PMC (core record),
      checks that each quoted sentence is in its abstract or title, and writes attack_kinds.tsv
      and predicted.tsv. It REFUSES to change predicted.tsv or attack_kinds.tsv once they exist:
      they were written before anything was evaluated under a new rule.

  uv run scripts/stress/attack2_rivals03.py record
      Steps 3 to 5. Reads the frozen cases.tsv (the `correct` column is copied, never edited), the
      pre-registration on disk, and the observed results typed below from the pinned theorems, and
      writes grid.tsv, end_year_rows.tsv and dropped.tsv.

The requests carry a generic User-Agent and nothing else. Downloads are untrusted data: they are
only ever parsed as JSON.
"""
import argparse, csv, html, json, os, re, sys, time, urllib.request

ROOT = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", ".."))
IN11 = os.path.join(ROOT, "data", "stress", "11", "rivals03")
OUT = os.path.join(ROOT, "data", "stress", "11b", "rivals03")
LEAN = os.path.join(ROOT, "BioLean", "Stress", "Attack2", "Rivals03.lean")
UA = {"User-Agent": "python-urllib"}
CONFIGS = ["baseline", "S1", "S2", "S3", "S4", "all"]


def epmc(pmid, cache):
    path = os.path.join(cache, f"{pmid}.json") if cache else None
    if path and os.path.exists(path):
        return json.load(open(path))
    url = ("https://www.ebi.ac.uk/europepmc/webservices/rest/search?query=EXT_ID:"
           f"{pmid}%20AND%20SRC:MED&format=json&resultType=core")
    last = None
    for attempt in range(4):
        try:
            with urllib.request.urlopen(urllib.request.Request(url, headers=UA), timeout=60) as r:
                data = json.loads(r.read().decode())
            break
        except Exception as e:
            last = e
            time.sleep(2 * (attempt + 1))
    else:
        raise SystemExit(f"could not fetch PMID {pmid}: {last}")
    if path:
        json.dump(data, open(path, "w"))
    time.sleep(0.15)
    return data


def norm(s):
    return re.sub(r"\s+", " ", re.sub(r"<[^>]+>", "", html.unescape(s or ""))).strip().lower()


# ---------------------------------------------------------------------------------------------
# Step 1a. One row per attack per world. `pmid` is the paper the sentence is checked against
# (0: no Europe PMC record to check; the row then says where the sentence comes from).
# kind: method | reidentify | nonreplication | retraction | contradiction | reply.
# ---------------------------------------------------------------------------------------------
MITCHELL = "The association of readily-soluble bound phosphohistidine from mitochondria with succinate thiokinase"
SPALL = ("started repeating the experiments of John Turberville Needham",
         "Spallanzani found significant errors in the experiments conducted by Needham and, after trying several variations on them, disproved the theory of spontaneous generation")
K = []


def kind(attack, world, scored, kind_, alt, pmid, sentence, source, conf, note):
    K.append(dict(attack_id=attack, world=world, scored=scored, kind=kind_, other_kind_considered=alt,
                  checked_against_pmid=pmid, sentence=sentence, sentence_source=source,
                  confidence=conf, note=note))


TH = ("Title of the attacking paper, Mitchell, Butler and Boyer 1964 (PMID 5871845). Europe PMC has no "
      "abstract, so the title is the only text of the paper read")
TH_NOTE = ("The title says what the 1962 signal is: the phosphoenzyme of another enzyme. That is 'the result "
           "was really something else'. Program 11's review read three later texts that say so (PMID 28129587, "
           "PMID 34624072, Boyer's Nobel autobiography); they were not re-read here. Medium, not high, because "
           "the paper has no abstract")
kind("thiokinase>boyer62", "wR08c", "yes (R08c)", "reidentify", "", 5871845, MITCHELL, TH, "medium", TH_NOTE)
kind("thiokinase>boyer62", "wR08d", "yes (R08d)", "reidentify", "", 5871845, MITCHELL, TH, "medium", "as wR08c")
kind("thiokinase>boyer62", "wR08cCycle1", "yes (R08c-cycle)", "reidentify", "", 5871845, MITCHELL, TH, "medium",
     "as wR08c; the rivalry is two more attacks in this world")
kind("chemiosmotic>chemical intermediate", "wR08cCycle1, wR08cCycle", "yes (R08c-cycle)", "contradiction", "", 0,
     "(none)", "Not a paper: the stored rivalry rewritten by Attack.rivals", "high",
     "The kind is fixed by the aim (a whole statement)")
kind("chemical intermediate>chemiosmotic", "wR08cCycle1, wR08cCycle", "yes (R08c-cycle)", "contradiction", "", 0,
     "(none)", "Not a paper: the stored rivalry rewritten by Attack.rivals", "high",
     "The kind is fixed by the aim (a whole statement)")
kind("thiokinase>boyer62", "wR08cCycle (companion paper counted)", "probe", "reidentify", "method", 5332854,
     "Detection of bound phosphohistidine in E. coli succinate thiokinase",
     "Title of Kreil and Boyer 1964 (PMID 5332854), the second paper behind the same attack id; no abstract",
     "low",
     "One attack id, so one kind. The companion paper is about the E. coli enzyme and says nothing about the "
     "mitochondrial material: by itself it re-identifies nothing. The kind is carried by Mitchell 1964")
kind("thiokinase>boyer62", "wR08cWith es (companion, kind-step and later-review probes)", "probe", "reidentify", "",
     5871845, MITCHELL, TH, "medium", "Same attack id as wR08c with other papers behind it")
kind("thiokinase>boyer62", "wR08cPeter es", "probe", "reidentify", "", 5871845, MITCHELL, TH, "medium", "as wR08c")
kind("thiokinase>peter63", "wR08cPeter es", "probe", "reidentify", "", 5871845, MITCHELL, TH, "low",
     "The same 1964 paper aimed at Peter et al. 1963 (PMID 13942705), a second report of the same bound "
     "phosphohistidine. That it covers the 1963 report is read from two titles only")
kind("spallanzani>needham48", "wR09", "yes (R09, R09-2013)", "nonreplication", "method", 17940406,
     SPALL[0] + " ... " + SPALL[1],
     "Abstract of Mancini et al. 2007 (PMID 17940406), a history. Spallanzani 1765 has no PMID or DOI and was "
     "not read", "medium",
     "HARD TO CALL. 'Started repeating the experiments' and the growth did not recur: a failed replication. "
     "'Found significant errors in the experiments': a method attack. I take the first because he repeated "
     "the experiment and reports the opposite result; a pure method attack reports no result of its own. "
     "Secondary source only. Both readings are pinned in Lean")
kind("spallanzani>needham48", "wR09Kind k", "probe", "nonreplication", "method", 17940406,
     SPALL[0] + " ... " + SPALL[1], "as wR09", "medium", "as wR09")
kind("spallanzani>sg", "wR09Contra", "probe", "contradiction", "", 17940406,
     "disproved the theory of spontaneous generation", "Abstract of Mancini et al. 2007 (PMID 17940406)", "medium",
     "The kind is fixed by the aim. The same paper as spallanzani>needham48, entered the other way; never both "
     "in one world")
kind("needham69>spallanzani", "wR09.add (aReply k)", "probe", "reply", "", 0,
     "avaient une fonction purement polémique",
     "Castellani 1991 (doi:10.3406/dhs.1991.1797, p. 91), as quoted by program 11's review; not re-read here. "
     "Needham's 1769 notes have no PMID or DOI and were not read", "low",
     "The kind is fixed by the aim (an attack). What the reply argues is not known. UNVERIFIED here")
kind("retraction>lesne06", "wR11", "yes (R11a, R11b)", "retraction", "", 38914864,
     "Retraction Note: A specific amyloid-β protein assembly in the brain impairs memory",
     "Title of PMID 38914864; Europe PMC type 'Retraction Notice', linked 'Retraction of' PMID 16541076; no "
     "abstract", "high",
     "A retraction notice by record type and by link. The notice is the statement's only item; it is named "
     "all the same (.retraction 38914864) so one table serves every R11 world")
kind("retraction>lesne06", "wR11Kind k", "probe", "retraction", "", 38914864,
     "Retraction Note: A specific amyloid-β protein assembly in the brain impairs memory", "as wR11", "high",
     "S3 re-weighs the notice whatever kind the probe gave it")
kind("retraction>lesne06", "wR11News, wR11NewsFirstPub", "yes (R11-news)", "retraction", "method", 35862524,
     "A neuroscience image sleuth finds signs of fabrication in scores of Alzheimer's articles",
     "Abstract of Piller 2022 (PMID 35862524, type News), the first paper behind the same attack id; the notice "
     "(PMID 38914864) is the second", "medium",
     "HARD TO CALL. One attack id holds a 2022 news report and the 2024 notice. The news report is not a "
     "notice and not a formal finding; alone it would be 'method' (the data cannot be trusted). The kind is "
     "retraction because the notice is in the statement, and the notice is NAMED so S3 re-weighs it only. "
     "Method and retraction act alike under S2 (undercut only), so the choice changes no number before 2024. "
     "That the news report is about Lesne 2006 is not in its abstract (program 11: UNVERIFIED)")
kind("retraction>lesne06", "wR11Blind", "probe", "retraction", "", 16541054,
     "RETRACTED ARTICLE: A needle from the haystack",
     "Title of PMID 16541054 (Europe PMC types 'News; Retraction Notice', linked 'Retraction of' 16541076): a "
     "2006 News and Views, itself retracted in 2024. Not a notice", "high",
     "The notice named is PMID 38914864, so S3 leaves the 2006 item as entered. A blind import that named "
     "16541054 as a notice would weigh it 999/1000 from 2006")
kind("palay56>reticular", "wR03a [aPalay], wR03a [aPalay, aCajal]", "yes (R03a)", "contradiction", "", 13357542,
     "Close apposition of the limiting membranes of presynaptic and postsynaptic cells without any protoplasmic continuity across the synapse",
     "Abstract of Palay 1956 (PMID 13357542)", "high",
     "The kind is fixed by the aim, and the abstract fits it: it reports the opposite of the reticular claim "
     "and says nothing about Golgi's preparation")
kind("cajal88>golgi73", "wR03a [aCajal], wR03a [aPalay, aCajal]", "probe", "reidentify", "nonreplication", 17027775,
     "He thus demonstrated once and for all that the relationship between nerve cells was not one of continuity, but rather of contiguity",
     "Abstract of Lopez-Munoz et al. 2006 (PMID 17027775), a history. Cajal 1888 has no PMID or DOI and was "
     "not read", "low",
     "HARD TO CALL. With Golgi's own stain the fibres end freely: what Golgi read as a network was contiguity "
     "(reidentify). It could be read as a failed replication in another tissue. That Cajal's result is aimed "
     "at Golgi's 1873 observation at all is program 11's reading, not in the abstract. The attacker is the "
     "rival statement itself, so under S2 it counts against its rival twice (kindNotes says so)")
kind("doubt>marshall84", "wR05With [aDoubt k, aKoch], wR05With [aDoubt .review]", "yes (R05-doubt)", "method",
     "none fits", 2813224, "Is the organism commensal or is it a pathogen?",
     "Abstract of McKinlay et al. 1989 (PMID 2813224)", "low",
     "HARD TO CALL. A question with no data. It says the 1984 association cannot tell a pathogen from a "
     "commensal, which is nearest to 'the method could not see it'. It re-identifies nothing, replicates "
     "nothing and retracts nothing. The abstract names no paper: the aim is program 11's reading")
kind("koch>doubt", "wR05With [aDoubt k, aKoch]", "yes (R05-doubt)", "reply", "", 3982345,
     "Histologically proven gastritis was present on the tenth day after the ingestion of bacteria",
     "Abstract of Marshall et al. 1985 (PMID 3982345)", "medium",
     "The kind is fixed by the aim. In fact it was published four years before the doubt, so it is an answer "
     "on record, not a reply to it")
kind("x", "wS06With a", "probe", "reidentify", "method", 0, "SYNTHETIC: the 1960 result for A was an artefact",
     "Text of the invented attacking statement (program 11); no paper", "low",
     "HARD TO CALL. Synthetic: 'an artefact' can mean the result was something else (reidentify) or that the "
     "method was weak (method). Both are pinned. In the last probe the attacker is rival B itself")

# ---------------------------------------------------------------------------------------------
# Step 1b. Predictions, written before anything was run under a new rule. One row per case.
# Marking rule (stated here because it had to be decided before running): a mark follows the
# verdicts in the years asked, read against the unchanged `correct` column, as in program 11.
# ---------------------------------------------------------------------------------------------
P = []


def pred(cid, marks, why):
    assert len(marks) == 6
    P.append(dict(id=cid, **{f"pred_{c}": m for c, m in zip(CONFIGS, marks)}, reasoning=why))


S, PA = "SILENT", "PASS"
pred("R08a", [S] * 6, "No attack in the world, so no switch can change anything: 1974 stays (5/7, 1/7), (1/7, 5/7), no verdict.")
pred("R08c", [S, S, PA, S, S, PA],
     "Only S2 bites: the attack is a re-identification, so Mitchell 1964 also counts once against the intermediate "
     "at strength 1/2. By hand: intermediate alone (1/7, 3/7); with the rivalry, 1974 chemiosmotic 30/37 = 0.811 "
     "established, intermediate disbelief 9/11 = 0.818 refuted; 1964 both unsupported ((0, 1/7), (1/7, 3/7)). No "
     "reply, no notice, nothing against the attacker: S1, S3, S4 as baseline. MARKING: on the verdicts. The "
     "correct column also says the 1964 paper 'should add no disbelief of its own'; S2 breaks that clause by "
     "design (decision 2). Read as binding, S2 and all-on would be FAIL, not PASS. I flag it and do not re-mark.")
pred("R08c-cycle", [S, S, PA, S, S, PA],
     "Scored attack (one paper), default depth 4. S2 by hand: chemiosmotic about 0.826, intermediate disbelief "
     "about 0.809 to 0.812 from round 3 on: established and refuted, by a margin of 0.01. S4: the intermediate's "
     "strength floors at 0 (it is more disbelieved than believed), chemiosmotic 5/6, intermediate disbelief 15/19 "
     "= 0.789: half the answer, as baseline. All on: 5/6 and 9/11, pass. MARKING: PASS needs established and "
     "refuted at the default depth, no flip one round deeper (flipsAt empty), and the same at rounds 3 to 8.")
pred("R08d", [S] * 6, "Conformational coupling has three in-vitro papers, 3/4, and no switch adds to it. S2 moves the pair only.")
pred("R09", [S] * 6,
     "S2 bites if Spallanzani is a failed replication: spontaneous generation alone (1/7, 3/7); with the rivalry in "
     "1877 biogenesis 12/19 = 0.632, spontaneous generation disbelief 9/13 = 0.692. Closer than baseline (3/5), "
     "still no verdict. S1, S3, S4: nothing to act on.")
pred("R09-2013", [PA] * 6,
     "Baseline passes at 9/11. S2 by hand: biogenesis 36/43 = 0.837, spontaneous generation disbelief 21/25 = 0.84. "
     "A wider pass. Others as baseline.")
pred("R11a", [PA] * 6, "The notice is dated 2024; in 2023 the attack has strength 0 under every rule (timing is proved for every setting).")
pred("R11b", [PA] * 6,
     "S3 bites: the notice at 999/1000 leaves Lesne 2006 at 7/10000 instead of 7/50; 2025 reads (153240/316459, "
     "143233/316459), belief 0.4842, the number program 11 pinned for a definitional notice. Still contested, and "
     "nearer to 'no longer counts'. S2: a retraction only undercuts. S1, S4: nothing to act on.")
pred("R11-news", [S] * 6,
     "The wrong year is 2022 (unsupported, 43/190). In 2022 only the news report is published; S3 re-weighs the "
     "notice alone, which is dated 2024. No reply is entered, so S1 has nothing to act on. No switch can restore "
     "'contested' in 2022.")
pred("S06", [S] * 6, "No attack in the world (no real paper can attack a synthetic item): as today under every switch.")
pred("R03a", [S] * 6,
     "The one sourced attack (Palay 1956) is a contradiction dated after both years asked. 1906 contested, 1955 "
     "(2/3, 1/6): no switch changes either.")
pred("R05", [PA] * 6, "No attack in the world: as today.")
pred("R05-doubt", [PA] * 6,
     "The doubt weighs 0 (hypothesis). S1 fuses the answer into it as disbelief: belief stays 0. S4: 0 minus "
     "anything floors at 0. S2: a method attack adds nothing against. So nothing moves.")


def write(name, rows, cols):
    os.makedirs(OUT, exist_ok=True)
    path = os.path.join(OUT, name)
    with open(path, "w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=cols, delimiter="\t", lineterminator="\n")
        w.writeheader()
        for r in rows:
            assert all("\t" not in str(v) and "\n" not in str(v) for v in r.values()), r
            w.writerow(r)
    return path


def render(rows, cols):
    import io
    b = io.StringIO()
    w = csv.DictWriter(b, fieldnames=cols, delimiter="\t", lineterminator="\n")
    w.writeheader()
    for r in rows:
        w.writerow(r)
    return b.getvalue()


K_COLS = ["attack_id", "world", "scored", "kind", "other_kind_considered", "checked_against_pmid", "sentence",
          "sentence_source", "sentence_found", "confidence", "note"]
P_COLS = ["id"] + [f"pred_{c}" for c in CONFIGS] + ["reasoning"]


def classify(cache):
    problems = []
    for r in K:
        p = r["checked_against_pmid"]
        if p == 0:
            r["sentence_found"] = "not checked: no Europe PMC record for this text"
            continue
        rs = epmc(p, cache).get("resultList", {}).get("result", [])
        if not rs:
            problems.append(f"PMID {p}: no Europe PMC record")
            r["sentence_found"] = "NO RECORD"
            continue
        text = norm(rs[0].get("title", "")) + " || " + norm(rs[0].get("abstractText", ""))
        parts = [norm(x) for x in r["sentence"].split(" ... ")]
        missing = [x for x in parts if x.rstrip(".") not in text]
        if missing:
            problems.append(f"{r['attack_id']} / PMID {p}: sentence not found: {missing}")
            r["sentence_found"] = "NO"
        else:
            where = "abstract" if all(x.rstrip(".") in norm(rs[0].get("abstractText", "")) for x in parts) else "title"
            r["sentence_found"] = f"yes, in the Europe PMC {where} of PMID {p}"
    if problems:
        raise SystemExit("PROBLEMS:\n  " + "\n  ".join(problems))
    for name, rows, cols in (("attack_kinds.tsv", K, K_COLS), ("predicted.tsv", P, P_COLS)):
        path = os.path.join(OUT, name)
        new = render(rows, cols)
        if os.path.exists(path):
            if open(path).read() != new:
                raise SystemExit(f"{name} exists and differs from the spec: the pre-registration is not rewritten")
            print(f"{name}: unchanged")
        else:
            write(name, rows, cols)
            print(f"{name}: written, {len(rows)} rows")
    ids = {}
    for r in K:
        ids.setdefault(r["attack_id"], r["kind"])
    tally = {}
    for k in ids.values():
        tally[k] = tally.get(k, 0) + 1
    print("distinct attack ids:", len(ids), tally)
    print("hard to call:", sorted({r["attack_id"] for r in K if r["note"].startswith("HARD TO CALL")}))
    for c in CONFIGS:
        col = [r[f"pred_{c}"] for r in P]
        print(f"predicted {c}:", {m: col.count(m) for m in ("PASS", "FAIL", "SILENT", "INEXPRESSIBLE")})


# ---------------------------------------------------------------------------------------------
# Steps 3 to 5. Observed results, typed from the theorems of BioLean/Stress/Attack2/Rivals03.lean
# AFTER the pre-registration above was on disk. `obs[case][config] = (observed, mark, note)`;
# a config left out reads as the baseline row of that case.
# ---------------------------------------------------------------------------------------------
CLAUSE = ("The verdicts match the correct column in both years. Its 'Direction' clause says the 1964 paper should "
          "'add no disbelief of its own'; S2 adds 3/7 by design (decision 2). Marked on the verdicts; read "
          "strictly on that clause this row would be FAIL. The correct column is not edited")
# Added at review (second reader). Double count and reason, for the two cases S2 changes.
REVIEW = (". REVIEW: not a double count on the record scored (PMID 5871845 is on the attacker only, not a "
          "refuting item of the intermediate). It is the weight of a refuting item the record once had: program "
          "03's first, two-sided record held this paper against the intermediate and passes 1974 under today's "
          "core with no attack (30/37; refuted at 5/6). Right verdict, not for the reason the case was written "
          "for (program 03 wrote R08c to probe 'late evidence that removes a support (undercut), not adds a "
          "refutation'), and only on the thinner record: with the 1963 report entered it is lost")
OBS = {
    "R08a": dict(
        test="R08a_six; no_attack_no_change; sixteen_unchanged",
        baseline=("no attack in the world. 1965: contested (1/3, 1/3) both. 1974: unsupported (5/7, 1/7), "
                  "unsupported (1/7, 5/7)", S, "No switch has anything to act on (proved for every setting)")),
    "R08c": dict(
        test="R08c_six; R08c_changed; R08c_S2_one_paper_twice; sixteen_R08c; R08c_S2_as_method; R08c_S2_kind_step; "
             "R08c_S2_with_peter63; S2_is_one_paper_entered_twice; R08c_before_1964; R08c_never_above; sixteen_rest; "
             "S2_gives_back_program_03_two_sided_record",
        baseline=("1964: unsupported (0, 1/4), unsupported (1/4, 0). 1974 and 1978: unsupported (15/19, 1/19), "
                  "unsupported (1/19, 15/19), that is 0.789", S, "No reply, no notice, nothing against the attacker"),
        S2=("1964: unsupported (0, 1/7), unsupported (1/7, 3/7). 1974 and 1978: established (30/37, 1/37), refuted "
            "(1/22, 9/11), that is 0.811 and 0.818. Mitchell 1964 halves Boyer 1962 and counts once against the "
            "intermediate at 1/2", PA, CLAUSE + ". Thin: read as a method attack it is the baseline; Mitchell 1964 "
            "one weight step down gives 0.784; with Peter et al. 1963 entered, 15/19" + REVIEW),
        all=("as S2. 1964: unsupported (0, 1/7), unsupported (1/7, 3/7). 1974 and 1978: established (30/37, 1/37), "
             "refuted (1/22, 9/11)", PA, CLAUSE + REVIEW)),
    "R08c-cycle": dict(
        test="R08cCycle1_six; R08cCycle1_rounds; R08cCycle1_settled; R08cCycle1_all_every_depth; R08cCycle1_changed; "
             "sixteen_R08cCycle1; R08cCycle_companion_six; R08cCycle1_S2_rounds_3_to_24; R08cCycle1_S2_margin; "
             "R08cCycle1_S2_as_method",
        baseline=("scored attack, default depth (4 rounds): chemiosmotic established (1635/1981 = 0.825), chemical "
                  "intermediate unsupported (23/407, 315/407 = 0.774). No flip one round deeper; the same two "
                  "verdicts at rounds 2 to 8", S, "Half the answer, as program 11"),
        S2=("default depth: established (2235/2704 = 0.827), refuted (29/608, 123/152 = 0.809). No flip one round "
            "deeper; refuted at round 1 and at rounds 3 to 24, unsupported at round 2", PA,
            "The rounds have not settled at the default depth; the verdict is pinned to round 24 (extended from 8 "
            "at review) and not proved beyond. Margin 0.009 at the default depth, the lowest late round; the "
            "disbelief closes on 0.812. Read as a method attack the intermediate is not refuted. REVIEW: same "
            "paper and same reason as R08c; no double count (the attacking paper is in neither rival)"),
        S4=("default depth: established (5/6, 0), unsupported (1/19, 15/19 = 0.789). The evaluation has settled "
            "exactly: the loser's strength is 0", S,
            "S4 closes this cycle; it does not make it alternate. The loser is still not refuted"),
        all=("default depth: established (5/6, 0), refuted (1/22, 9/11 = 0.818). Settled: the same at every depth "
             "from 4 (proved)", PA, "The one setting where 'the same at every depth' is a theorem. REVIEW: same "
             "paper and same reason as R08c; no double count")),
    "R08d": dict(
        test="R08d_six; R08d_conformational_untouched; R08d_conformational_1997; sixteen_rest",
        baseline=("1997: established (57/65, 2/65), refuted (2/65, 57/65), conformational coupling unsupported "
                  "(3/4, 0)", S, "Conformational coupling is aimed at by no attack: 3/4 under every setting (proved)"),
        S2=("1997: established (57/64, 1/64), refuted (2/71, 63/71), conformational coupling unsupported (3/4, 0)",
            S, "The pair moves; the third statement cannot"),
        all=("1997: established (57/64, 1/64), refuted (2/71, 63/71), conformational coupling unsupported (3/4, 0)",
             S, "as S2")),
    "R09": dict(
        test="R09_six; R09_1877_cannot_pass; R09_S2_as_method; R09_S2_kind_step; sixteen_unchanged",
        baseline=("1877: unsupported (3/5, 1/10), unsupported (1/10, 3/5)", S, "As program 11"),
        S2=("1877: unsupported (12/19, 1/19), unsupported (1/13, 9/13), that is 0.632 and 0.692", S,
            "Closer, no verdict. No setting can pass it: biogenesis has two in-vitro papers by 1877, 2/3 at most "
            "(proved for every setting and kind table)"),
        all=("1877: unsupported (12/19, 1/19), unsupported (1/13, 9/13)", S, "as S2")),
    "R09-2013": dict(
        test="R09_six; R09_S2_kind_step; R09Reply_six; sixteen_unchanged",
        baseline=("established (9/11, 1/22), refuted (1/22, 9/11)", PA, "As program 11"),
        S2=("established (36/43, 1/43), refuted (1/25, 21/25), that is 0.837 and 0.84", PA,
            "A wider pass: it now survives Spallanzani one weight step down (780/959 = 0.813)"),
        all=("established (36/43, 1/43), refuted (1/25, 21/25)", PA,
             "as S2. Probe: if Needham's 1769 reply is weighed as an experiment, all-on cancels the attack outright "
             "and this pass is lost (3/4); under S1 alone it survives at exactly 4/5")),
    "R11a": dict(
        test="R11_six; R11_before_2024; sixteen_unchanged",
        baseline=("2023: contested (60/109, 43/109)", PA,
                  "The notice is dated 2024: before then the statement reads as its own evidence under every "
                  "setting (proved)")),
    "R11b": dict(
        test="R11_six; R11_lesne_weight_2025; sixteen_unchanged; R11_S2_inert",
        baseline=("2025: contested (2020/4127, 1849/4127), belief 0.489. Lesne 2006 goes from 7/10 to 7/50", PA,
                  "As program 11"),
        S3=("2025: contested (153240/316459, 143233/316459), belief 0.4842. Lesne 2006 goes from 7/10 to 7/10000",
            PA, "Nearer to 'no longer counts': a thousandth is left, not a fifth. Equal to the end-year number to "
                "four places"),
        all=("2025: contested (153240/316459, 143233/316459), belief 0.4842. Lesne 2006 at 7/10000", PA, "as S3")),
    "R11-news": dict(
        test="R11News_six; R11News_S3_lesne_by_year; R11News_first_publication_S3; sixteen_unchanged",
        baseline=("2022: unsupported (43/190, 129/190). 2023: contested (145/292, 129/292). 2025: contested "
                  "(1355/2776, 1247/2776)", S, "The wrong year is 2022; no switch reaches it"),
        S3=("2022: unsupported (43/190, 129/190). 2023: contested (145/292, 129/292). 2025: contested "
            "(76735/158467, 71724/158467). Lesne 2006: 7/25 in 2022 and 2023, 7/10015 from 2024", S,
            "S3 re-weighs the named notice only, so it does not start in 2022"),
        all=("2022: unsupported (43/190, 129/190). 2023: contested (145/292, 129/292). 2025: contested "
             "(76735/158467, 71724/158467)", S, "as S3")),
    "S06": dict(
        test="S06_six; no_attack_no_change; S06_synthetic_S2",
        baseline=("no attack in the world. 1965: unsupported (1/2, 0), unsupported (0, 1/2). 1970: unsupported "
                  "(3/20, 7/10), unsupported (7/10, 3/20)", S,
                  "Probe: an invented in-vitro paper read as a re-identification passes under S2 exactly on the "
                  "line (B 4/5); in the baseline it took an RCT")),
    "R03a": dict(
        test="R03a_six; R03a_probe_S2; sixteen_unchanged",
        baseline=("1906: contested (1/3, 1/3) both. 1955: unsupported (2/3, 1/6), unsupported (1/6, 2/3)", S,
                  "The one sourced attack is dated 1956. Probe (Cajal as a re-identification) under S2: reticular "
                  "refuted in 1955 (36/41), neuron doctrine 90/113 = 0.796, still short")),
    "R05": dict(
        test="R05_six; no_attack_no_change",
        baseline=("no attack in the world. 1994: established (49/55, 0), refuted (0, 49/55). 2002: established "
                  "(103/109, 0), refuted (0, 103/109), NSAID established (9/10, 0)", PA, "As today")),
    "R05-doubt": dict(
        test="R05Doubt_six; R05Doubt_if_it_had_weight_six; sixteen_unchanged",
        baseline=("doubt strength 0. 1989: unsupported (1/2, 0). 1994: established (49/55, 0). 2002: established "
                  "(103/109, 0)", PA,
                  "A question weighs 0 under every setting. Probe with weight (review, 3/5) and the answer: doubt "
                  "strength 3/10 baseline, 3/7 under S1, 1/7 all-on")),
}

# Step 4. The rows of this study with an end-year mark (10). `changed` = the end year changed today's mark.
END = [
    ("R08a", "1974", "illustrative 1965 report withdrawn in 1967: established (5/6, 0), refuted (0, 5/6)",
     "S2, S3, S4, S1, all: no attack to act on", "no setting passes"),
    ("R08c", "1974", "Boyer 1962 withdrawn in 1964: established (5/6, 0), refuted (0, 5/6)",
     "S2 or all on: established (30/37, 1/37), refuted (1/22, 9/11)", "S2; all"),
    ("R08d", "1997", "established (19/21, 0), refuted (0, 19/21), conformational coupling unsupported (3/4, 0)",
     "every setting: conformational coupling unsupported (3/4, 0)", "no setting passes"),
    ("R09", "1877", "Needham withdrawn in 1877: unsupported (2/3, 0), unsupported (0, 2/3)",
     "S2 or all on: unsupported (12/19, 1/19), unsupported (1/13, 9/13)", "no setting passes"),
    ("R09-2013", "2013", "established (6/7, 0), refuted (0, 6/7)",
     "every setting passes; S2 widest: established (36/43, 1/43), refuted (1/25, 21/25)", "all six"),
    ("R11a", "2023", "contested (60/109, 43/109)", "every setting: contested (60/109, 43/109)", "all six"),
    ("R11b", "2025", "Lesne withdrawn in 2024: contested (46/95, 43/95), belief 0.4842",
     "every setting passes; S3 nearest: contested (153240/316459, 143233/316459), belief 0.4842", "all six"),
    ("S06", "1970", "synthetic item withdrawn in 1970: refuted (0, 14/17), established (14/17, 0)",
     "no attack to act on", "no setting passes"),
    ("R03a", "1955", "program 03 withdrew nothing and scored SILENT (unscored review: Golgi withdrawn in 1955 gives "
     "exactly 4/5)", "every setting: unsupported (2/3, 1/6), unsupported (1/6, 2/3)", "no setting passes"),
    ("R05", "1994; 2002", "no withdrawal: as today", "every setting: as today", "all six"),
]

# Step 5. History says the idea fell and no attacking paper exists.
DROPPED = [
    dict(id="R08a", idea="Slater's chemical intermediate, as the worked example enters it",
         why_no_attack="Its one supporting report is ILLUSTRATIVE: it stands for a class of 1960s reports, not for "
                       "a paper, so no real paper can be cited against it",
         verdict="1974, every setting: chemical intermediate unsupported (1/7, 5/7); chemiosmotic unsupported "
                 "(5/7, 1/7)",
         unsupported_reads_honest="for the dropped idea yes; for the winner no",
         note="'Unsupported' is a fair word for an intermediate nobody refuted in print. The cost is on the other "
              "side: the un-attacked report still counts against chemiosmosis through the rivalry and holds it "
              "at 5/7, so the accepted theory also reads 'unsupported' in 1974. The sourced version of the story "
              "is R08c, which S2 passes"),
    dict(id="R03a", idea="Golgi's reticular theory (the years asked are 1906 and 1955)",
         why_no_attack="No verified paper undercuts Golgi's 1873 observation as an observation. The one sourced "
                       "attack, Palay 1956, contradicts the claim and is dated a year after the year asked. Cajal "
                       "1888 can be read as an attack but is already the rival's first item and was not read",
         verdict="1955, every setting: reticular unsupported (1/6, 2/3); neuron doctrine unsupported (2/3, 1/6)",
         unsupported_reads_honest="for the dropped idea yes; for the winner no",
         note="The reticular theory at 2/3 against, not refuted, is defensible for 1955. The neuron doctrine at "
              "2/3, 'unsupported', is not: its own evidence is exactly 4/5 and one old un-attacked observation "
              "keeps it under the line. Probe: with Cajal read as a re-identification S2 refutes the reticular "
              "theory (36/41) and still leaves the neuron doctrine at 0.796"),
    dict(id="S06", idea="Synthetic claim A (an early artefact). Not history: listed because it has the same shape",
         why_no_attack="Every paper is synthetic, so no real paper can exist",
         verdict="1970, every setting: A unsupported (3/20, 7/10); B unsupported (7/10, 3/20)",
         unsupported_reads_honest="not applicable (synthetic); by construction the answer is refuted and established",
         note="With nothing in print against A the system cannot say more than 'unsupported', and B is held at "
              "7/10. Under S2 an invented in-vitro paper read as a re-identification passes it exactly on the "
              "line, so the answer would again go in by hand, through the kind"),
]

# The (case, setting) pairs where a verdict in a year asked differs from the baseline's (theorems
# R08c_changed, R08cCycle1_changed; sixteen_unchanged for the rest).
CHANGED = {("R08c", "S2"), ("R08c", "all"), ("R08c-cycle", "S2"), ("R08c-cycle", "all")}

G_COLS = ["id", "config", "year_asked", "correct", "observed", "mark", "predicted_mark", "matched_prediction",
          "mark_program11_attack", "verdict_changed_from_baseline", "note", "test"]
E_COLS = ["id", "year", "mark_today", "mark_end_year", "end_year_changed_todays_mark", "mark_attack_baseline",
          "best_new_mark", "best_new_config", "observed_end_year", "observed_attack_baseline", "observed_best_new",
          "end_year_rerun_on_this_record", "note"]
D_COLS = ["id", "idea", "why_no_attack", "verdict", "unsupported_reads_honest", "note"]


def record():
    cases = list(csv.DictReader(open(os.path.join(IN11, "cases.tsv")), delimiter="\t"))
    by_id = {c["id"]: c for c in cases}
    assert list(by_id) == list(OBS), (list(by_id), list(OBS))
    for name, rows, cols in (("attack_kinds.tsv", None, None), ("predicted.tsv", P, P_COLS)):
        path = os.path.join(OUT, name)
        if not os.path.exists(path):
            raise SystemExit(f"{name} is missing: run `classify` first")
        if rows is not None and open(path).read() != render(rows, cols):
            raise SystemExit(f"{name} on disk differs from the spec: the pre-registration was changed")
    pred = {r["id"]: r for r in csv.DictReader(open(os.path.join(OUT, "predicted.tsv")), delimiter="\t")}
    lean = open(LEAN).read()
    theorems = set(re.findall(r"^theorem (\S+)", lean, re.M))
    for bad in ("sorry", "native_decide", "axiom "):
        if re.search(r"\b" + bad.strip() + r"\b", lean):
            raise SystemExit(f"the Lean file contains '{bad.strip()}'")
    grid, problems = [], []
    for cid, spec in OBS.items():
        for t in [x.strip() for x in spec["test"].split(";")]:
            if t not in theorems:
                problems.append(f"{cid}: theorem {t} is not in the Lean file")
        base = spec["baseline"]
        if base[1] != by_id[cid]["mark_attack"]:
            problems.append(f"{cid}: baseline mark {base[1]} is not program 11's {by_id[cid]['mark_attack']}")
        for c in CONFIGS:
            o, m, note = spec.get(c, base)
            changed = "yes" if (cid, c) in CHANGED else "no"
            if c != "baseline" and c not in spec:
                o, note = "as baseline: " + o, "This switch has nothing to act on here"
            grid.append(dict(id=cid, config=c, year_asked=by_id[cid]["year_asked"], correct=by_id[cid]["correct"],
                             observed=o, mark=m, predicted_mark=pred[cid][f"pred_{c}"],
                             matched_prediction="yes" if m == pred[cid][f"pred_{c}"] else "no",
                             mark_program11_attack=by_id[cid]["mark_attack"],
                             verdict_changed_from_baseline=changed, note=note,
                             test="Stress.Attack2.Rivals03: " + spec["test"]))
    if problems:
        raise SystemExit("PROBLEMS:\n  " + "\n  ".join(problems))
    write("grid.tsv", grid, G_COLS)
    marks = {(g["id"], g["config"]): g["mark"] for g in grid}
    end = []
    for cid, year, o_end, o_best, best_cfg in END:
        c = by_id[cid]
        assert c["mark_end_year"] != "n/a"
        best = max((marks[(cid, k)] for k in CONFIGS if k != "baseline"),
                   key=lambda m: ["INEXPRESSIBLE", "FAIL", "SILENT", "PASS"].index(m))
        changed = c["mark_end_year"] != c["mark_today"]
        end.append(dict(id=cid, year=year, mark_today=c["mark_today"], mark_end_year=c["mark_end_year"],
                        end_year_changed_todays_mark="yes" if changed else "no",
                        mark_attack_baseline=marks[(cid, "baseline")], best_new_mark=best, best_new_config=best_cfg,
                        observed_end_year=o_end, observed_attack_baseline=OBS[cid]["baseline"][0],
                        observed_best_new=o_best,
                        end_year_rerun_on_this_record=(
                            "yes: program 03's withdrawAt on the same statements, pinned again in theorem "
                            "end_year_side_by_side" if changed else
                            "yes in program 11 (same statements, its *_three_ways theorems); not pinned again here"),
                        note=("R03a's end-year mark is program 03's SILENT with nothing withdrawn; its review's "
                              "'Golgi withdrawn in 1955' (exactly 4/5) was never scored" if cid == "R03a" else "")))
    assert "end_year_side_by_side" in theorems
    write("end_year_rows.tsv", end, E_COLS)
    assert all(d["id"] in by_id for d in DROPPED)
    write("dropped.tsv", DROPPED, D_COLS)
    print(f"grid.tsv: {len(grid)} rows; end_year_rows.tsv: {len(end)} rows; dropped.tsv: {len(DROPPED)} rows")
    for c in CONFIGS:
        col = [g["mark"] for g in grid if g["config"] == c]
        print(f"  {c:9}", {m: col.count(m) for m in ("PASS", "FAIL", "SILENT", "INEXPRESSIBLE")})
    print("  matched prediction:", sum(g["matched_prediction"] == "yes" for g in grid), "of", len(grid))
    lost = [(g["id"], g["config"]) for g in grid if marks[(g["id"], "baseline")] == "PASS" and g["mark"] != "PASS"]
    fixed = [(g["id"], g["config"]) for g in grid if marks[(g["id"], "baseline")] != "PASS" and g["mark"] == "PASS"]
    print("  baseline PASS lost:", lost)
    print("  fixed:", fixed)
    ch = [e for e in end if e["end_year_changed_todays_mark"] == "yes"]
    print("  end year changed today's mark on", len(ch), "rows:",
          [(e["id"], e["mark_end_year"], e["mark_attack_baseline"], e["best_new_mark"]) for e in ch])
    print(f"  theorems in the Lean file: {len(theorems)}")


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("stage", choices=["classify", "record"])
    ap.add_argument("--cache", default=None)
    a = ap.parse_args()
    if a.stage == "classify":
        classify(a.cache)
    else:
        record()
