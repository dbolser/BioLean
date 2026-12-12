"""Kimball claims to Lean (task G1.11b): the `now` and `with_context` claims of the G1.10b bulk run.

The bulk run (`kimball_claims.py`) gives each claim a sentence, a bin and entity mentions, but no CURIEs and no
subject, sign or target. Four steps make them Lean, as OpenStax rounds 2 and 3 did:

0. `candidates`: OLS4 search (EBI) for each entity mention, exact label or synonym matches first, in the ontologies
   BioLean has a kind for; the top few go into the prompt, as OAK's candidates did for OpenStax round 2. Saved in
   `data/textbook/kimball/lean/candidates.json`.
1. `structure`: one model call per batch of claims from a page returns the round-3 fields (`m3`, the record shape
   `emit_lean_m3.py` reads): constructor, subject, relation, object, sign, target, mediator, context, quantifier and
   a blocker, with every term as a CURIE and the label the model believes it has. Written to
   `data/textbook/kimball/lean/unit-NN.json`, one record per claim (the bulk record plus `m3`).
2. `terms`: every CURIE the model used is looked up in OLS4 (EBI). A CURIE counts only if it exists, is not
   obsolete, and its label or one of its synonyms is the label the model gave (case, punctuation and a plural `s`
   ignored). This catches made-up ids. Saved in `data/textbook/kimball/lean/terms.tsv` (with the GO namespace, which
   decides a GO term's kind).
3. `emit`: claims whose terms all passed go through `emit_lean_m3.statements()` (the same reading as OpenStax
   round 3) into `BioLean/Lib/TextbookClaimsKimball/`, one module per unit, entities shared with rounds 2 and 3.
   Ids in `data/textbook/kimball/lean/skip.tsv` (Lean rejected them, or review found the statement says more than the
   claim) are left out. Counts of every claim dropped,
   and why, are printed.
4. `check`: a second model (Opus) reads each compiled statement's English read-back (`scripts/coverage/readback.py`,
   what G1's judge sees) beside its source sentence and says whether the sentence implies it. Statements marked
   unsound (an agent, co-agent or condition dropped, a term that means something else, a wrong direction) are left
   out at the next `emit`. Saved in `data/textbook/kimball/lean/check.tsv` with a hash of what the checker read.

A `now` claim that states a signed effect must become `effect` or `mediatedBy` with a sign; the model may make it a
relation (`rel`) only when the sentence states no direction, and the counts report both.

Usage:
    uv run python scripts/textbook/kimball_lean.py candidates
    uv run python scripts/textbook/kimball_lean.py structure --model sonnet [--units 08 11] [--jobs 6]
    uv run python scripts/textbook/kimball_lean.py terms
    uv run python scripts/textbook/kimball_lean.py emit
    uv run python scripts/textbook/kimball_lean.py check --model opus && uv run python scripts/textbook/kimball_lean.py emit
"""
from __future__ import annotations

import argparse
import collections
import csv
import json
import pathlib
import re
import sys
import tempfile
import time
import urllib.parse
import urllib.request
from concurrent.futures import ThreadPoolExecutor, as_completed

ROOT = pathlib.Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "scripts/textbook"))
import kimball_claims  # noqa: E402

CLAIMS = ROOT / "data/textbook/kimball/claims"
OUT = ROOT / "data/textbook/kimball/lean"
TERMS_TSV = OUT / "terms.tsv"
CANDIDATES_JSON = OUT / "candidates.json"
SKIP_TSV = OUT / "skip.tsv"
CHECK_TSV = OUT / "check.tsv"
CHECK_COLUMNS = ["id", "input_sha256", "verdict", "reason", "model", "record_sha256"]
CHECK_VERSION = "kimball-check-v1"
CHECK_BATCH = 15
LEAN_DIR = ROOT / "BioLean/Lib/TextbookClaimsKimball"
R2_ENTITIES = ROOT / "BioLean/Lib/TextbookClaimsR2/Entities.lean"
R3_ENTITIES = ROOT / "BioLean/Lib/TextbookClaimsR3/Entities.lean"
PROMPT_VERSION = "kimball-lean-v2"
BINS = ("now", "with_context")
BATCH = 12
OLS = "https://www.ebi.ac.uk/ols4/api/ontologies/{ont}/terms?obo_id={curie}"
OLS_SEARCH = "https://www.ebi.ac.uk/ols4/api/search"
N_CANDIDATES = 6
ONTOLOGIES = ("GO", "CHEBI", "PR", "CL", "UBERON", "PATO", "HP", "MP", "MONDO", "NCBITaxon")
TARGETS = ("activity", "amount", "process", "phenotype", "site", "disease")
TERM_COLUMNS = ["curie", "status", "label", "go_namespace", "synonyms"]

SYSTEM_PROMPT = """\
You turn atomic biology claims into the fields of a formal statement in BioLean, a Lean 4 knowledge base.

Each claim comes with the textbook sentence it was taken from. State the claim, not more: no fact the \
claim does not state. For each claim return:

- ctor, the statement form:
  - "effect": subject raises or lowers target ("insulin lowers blood glucose", "ADH increases water \
reabsorption"). Needs sign ("pos" raises, increases, activates, causes, produces more of; "neg" lowers, \
decreases, inhibits, blocks, kills, destroys, prevents, removes) and target.
  - "mediatedBy": an effect that works through a named intermediate ("A raises B by raising C"). Also \
mediator and mediator_target.
  - "rel": a relation from the Relation Ontology between subject and object, when the claim states one and \
no direction of change ("mitochondria produce ATP" is produces; "the ER has part ribosomes"). Needs relation.
  - "notRel": the claim denies such a relation.
  - "none": the claim cannot be stated in these forms; give the blocker.
- sign: "pos" or "neg" for effect and mediatedBy, else null. If the claim says X affects Y with no direction \
("regulates", "controls", "affects"), it has no sign: use ctor "none" and blocker "no_sign".
- target: what the effect acts on, typed by the object's ontology:
  "amount" (abundance of a CHEBI chemical or PR protein), "activity" (activity of a PR protein or a GO \
molecular function), "process" (a GO biological process), "phenotype" (an HP, MP or PATO term), \
"site" (an UBERON place), "disease" (risk or severity of a MONDO disease).
- relation: for rel and notRel, an RO label: has part, part of, is_a, capable of, has output, has input, \
located in, occurs in, produces, happens during, connected to, participates in, derives from, interacts \
with, has participant, adjacent to, has phenotype, surrounds, enables, precedes, develops from, develops into, \
transcribed to, ribosomally translates to, causes or contributes to condition, in taxon. Else null.
- subject, object, mediator: CURIEs, each from one of GO, CHEBI, PR, CL, UBERON, PATO, HP, MP, MONDO, \
NCBITaxon. Use the most specific term that is still true to the claim (a cell type is CL, an organ \
UBERON, a molecule CHEBI, a protein PR, a process GO). Each entity comes with candidate terms from an \
ontology search, best first; they may be wrong or too narrow. Prefer a fitting candidate. You may use \
another id only if you are sure of it and of its exact label. A plural or everyday name is the same thing \
as its ontology term ("antibodies" is immunoglobulin complex, "H+" is hydron). Use blocker \
"ungrounded_entity" and ctor "none" only when no term fits a thing the statement needs.
- quant: "some" or "most" if the claim is limited that way ("most cells", "some bacteria"), else null.
- context: the species (taxon, NCBITaxon), anatomy (UBERON), cellType (CL), component (GO cellular \
component), stage (a GO process or UBERON life stage) or condition the claim holds in. A claim the bulk \
run marked "with_context" holds only in a stated species, tissue, stage or condition: fill the slot it \
names. condition is {kind, curie}: kind "organism" for a state of the organism (a disease, a genotype; \
MONDO, HP, PATO) or "environment" for its surroundings (CHEBI, PATO). Empty slots are null.
- blocker: why the statement is weaker than the claim, or why there is none: "no_sign", \
"ungrounded_entity", "quantity", "necessity", "sequence_or_ordering", "disjunction", "compound_sentence", \
"process_description", "definition_only", "context_required", "other"; null if the statement says all of \
the claim. A statement with a blocker must still be true and implied by the claim.
- terms: every CURIE you used (subject, object, mediator, context), each with the exact ontology label you \
believe it has. Ids are checked against the ontology; a wrong label drops the claim.
"""

_CURIE = {"type": ["string", "null"]}
M3_SCHEMA = {
    "type": "object",
    "properties": {"claims": {"type": "array", "items": {
        "type": "object",
        "properties": {
            "n": {"type": "integer"},
            "ctor": {"type": "string", "enum": ["effect", "mediatedBy", "rel", "notRel", "none"]},
            "quant": {"type": ["string", "null"], "enum": ["some", "most", None]},
            "subject": _CURIE, "relation": {"type": ["string", "null"]}, "object": _CURIE,
            "sign": {"type": ["string", "null"], "enum": ["pos", "neg", None]},
            "target": {"type": ["string", "null"], "enum": [*TARGETS, None]},
            "mediator": _CURIE, "mediator_target": {"type": ["string", "null"], "enum": [*TARGETS, None]},
            "context": {"type": "object", "properties": {
                "taxon": _CURIE, "anatomy": _CURIE, "cellType": _CURIE, "component": _CURIE, "stage": _CURIE,
                "condition": {"type": ["object", "null"], "properties": {
                    "kind": {"type": "string", "enum": ["organism", "environment"]}, "curie": {"type": "string"}},
                    "required": ["kind", "curie"]},
            }, "required": ["taxon", "anatomy", "cellType", "component", "stage", "condition"]},
            "blocker": {"type": ["string", "null"]},
            "terms": {"type": "array", "items": {"type": "object", "properties": {
                "curie": {"type": "string"}, "label": {"type": "string"}}, "required": ["curie", "label"]}},
        },
        "required": ["n", "ctor", "quant", "subject", "relation", "object", "sign", "target", "mediator",
                     "mediator_target", "context", "blocker", "terms"],
    }}},
    "required": ["claims"],
}  # fmt: skip


# ---------------------------------------------------------------- step 1: structure


def unit_of(path: pathlib.Path) -> str:
    return path.stem.removeprefix("unit-")


def bulk(units: list[str] | None = None) -> dict[str, list[dict]]:
    """unit -> the `now` and `with_context` claims of the bulk run, in file order."""
    out = {}
    for p in sorted(CLAIMS.glob("unit-*.json")):
        if units and unit_of(p) not in units:
            continue
        out[unit_of(p)] = [r for r in json.loads(p.read_text(encoding="utf-8")) if r["bin"] in BINS]
    return out


def batches(recs: list[dict]) -> list[list[dict]]:
    """Claims grouped by page, at most BATCH to a call."""
    by_page = collections.defaultdict(list)
    for r in recs:
        by_page[r["page"]].append(r)
    return [rs[i : i + BATCH] for rs in by_page.values() for i in range(0, len(rs), BATCH)]


def prompt(batch: list[dict], cands: dict[str, list[list[str]]]) -> str:
    lines = []
    for i, r in enumerate(batch, 1):
        lines += [f"{i}. Claim ({r['bin']}): {r['claim']}", f"   Sentence: {r['source']}", "   Entities named:"]
        for e in r["entities"]:
            cs = cands.get(e["text"]) or []
            lines.append(f"   - {e['text']}: " + ("; ".join(f"{c} {lab}" for c, lab in cs) or "no candidate found"))
        lines.append("")
    return "\n".join(lines)


# ---------------------------------------------------------------- step 0: candidates


def ols_search(text: str) -> list[list[str]]:
    """Up to N_CANDIDATES [curie, label] for a mention: exact label or synonym matches, then the rest."""
    out: list[list[str]] = []
    for exact in ("true", "false"):
        params = {"q": text, "ontology": ",".join(o.lower() for o in ONTOLOGIES), "queryFields": "label,synonym",
                  "exact": exact, "isDefiningOntology": "true", "rows": str(N_CANDIDATES), "fieldList": "obo_id,label"}  # fmt: skip
        url = f"{OLS_SEARCH}?{urllib.parse.urlencode(params)}"
        for attempt in range(4):
            try:
                with urllib.request.urlopen(urllib.request.Request(url, headers={"User-Agent": "biolean"}), timeout=60) as r:
                    docs = json.load(r)["response"]["docs"]
                break
            except OSError:
                time.sleep(3 * (attempt + 1))
        else:
            docs = []
        for d in docs:
            if d.get("obo_id") and d["obo_id"].split(":")[0] in ONTOLOGIES and [d["obo_id"], d.get("label", "")] not in out:
                out.append([d["obo_id"], d.get("label", "")])
    return out[:N_CANDIDATES]


def load_candidates() -> dict[str, list[list[str]]]:
    return json.loads(CANDIDATES_JSON.read_text(encoding="utf-8")) if CANDIDATES_JSON.exists() else {}


def cmd_candidates(args: argparse.Namespace) -> None:
    OUT.mkdir(parents=True, exist_ok=True)
    known = load_candidates()
    want = sorted({e["text"] for recs in bulk().values() for r in recs for e in r["entities"]} - set(known))
    print(f"{len(known)} mentions known, {len(want)} to search", flush=True)
    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        for text, cs in zip(want, pool.map(ols_search, want), strict=True):
            known[text] = cs
    CANDIDATES_JSON.write_text(json.dumps(dict(sorted(known.items())), indent=0, ensure_ascii=False) + "\n", encoding="utf-8")
    print(f"{sum(bool(v) for v in known.values())} of {len(known)} mentions have a candidate")


def m3_of(c: dict) -> dict:
    ctx = c["context"]
    return {
        "ctor": c["ctor"], "quant": c["quant"], "subject": c["subject"], "relation": c["relation"],
        "object": c["object"], "sign": c["sign"], "target": c["target"], "mediator": c["mediator"],
        "mediator_target": c["mediator_target"], "n": None, "lo": None, "hi": None, "unit": None, "quality": None,
        "context": {k: ctx.get(k) for k in ("taxon", "anatomy", "cellType", "component", "stage", "condition")},
        "blocker": c["blocker"], "terms": c["terms"], "curie_changes": [],
    }  # fmt: skip


def structure_batch(model: str, batch: list[dict], cands: dict) -> tuple[list[dict], float]:
    so, cost, resolved = kimball_claims.call(model, SYSTEM_PROMPT, prompt(batch, cands), M3_SCHEMA)
    ns = [c["n"] for c in so["claims"]]
    if len(set(ns)) != len(ns) or not set(ns) <= set(range(1, len(batch) + 1)):
        raise ValueError(f"answers numbered {sorted(ns)} for {len(batch)} claims")  # the batch is retried next run
    by_n = {c["n"]: c for c in so["claims"]}
    out = []
    for i, r in enumerate(batch, 1):
        c = by_n.get(i)
        out.append({**r, "m3": m3_of(c) if c else None, "m3_model": resolved, "m3_prompt_version": PROMPT_VERSION})
    if out:
        out[0]["m3_cost_usd"] = cost
    return out, cost


def needs_structure(bulk_rec: dict, done: dict | None) -> bool:
    """Whether a bulk claim needs a (new) model answer: none yet, an older prompt, or the bulk record changed."""
    d = done or {}
    return d.get("m3_prompt_version") != PROMPT_VERSION or not d.get("m3") or any(d.get(k) != v for k, v in bulk_rec.items())


def cmd_structure(args: argparse.Namespace) -> None:
    OUT.mkdir(parents=True, exist_ok=True)
    total = 0.0
    cands = load_candidates()
    for unit, recs in bulk(args.units).items():
        path = OUT / f"unit-{unit}.json"
        done = {r["id"]: r for r in json.loads(path.read_text(encoding="utf-8"))} if path.exists() else {}
        todo = [r for r in recs if needs_structure(r, done.get(r["id"]))]
        print(f"unit {unit}: {len(recs)} claims, {len(recs) - len(todo)} done, {len(todo)} to structure", flush=True)
        with ThreadPoolExecutor(max_workers=args.jobs) as pool:
            futs = [pool.submit(structure_batch, args.model, b, cands) for b in batches(todo)]
            for f in as_completed(futs):
                try:
                    out, cost = f.result()
                except Exception as e:  # noqa: BLE001 - a failed batch is retried on the next run
                    print(f"  failed: {e}", file=sys.stderr)
                    continue
                total += cost
                done.update({r["id"]: r for r in out})
        order = {r["id"]: i for i, r in enumerate(recs)}
        rows = sorted((r for r in done.values() if r["id"] in order), key=lambda r: order[r["id"]])
        path.write_text(json.dumps(rows, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
    print(f"cost ${total:.2f}")


# ---------------------------------------------------------------- step 2: terms


def norm(s: str) -> str:
    # stereo signs name different terms: (+)- and (-)-abscisic acid must not compare equal
    s = s.lower().replace("(+)", " plus ").replace("(-)", " minus ").replace("(−)", " minus ")
    s = re.sub(r"[^a-z0-9]+", " ", s).strip()
    def one(w: str) -> str:
        if len(w) > 4 and w.endswith("ies"):
            return w[:-3] + "y"
        return w[:-1] if len(w) > 3 and w.endswith("s") and not w.endswith("ss") else w

    return " ".join(one(w) for w in s.split())


def used_terms(rec: dict) -> dict[str, str]:
    """CURIE -> the label the model gave, for every CURIE the statement uses."""
    m = rec.get("m3") or {}
    given = {t["curie"]: t["label"] for t in m.get("terms") or []}
    ctx = m.get("context") or {}
    used = [m.get(k) for k in ("subject", "object", "mediator")] + [ctx.get(k) for k in ("taxon", "anatomy", "cellType", "component", "stage")]
    if ctx.get("condition"):
        used.append(ctx["condition"].get("curie"))
    return {c: given.get(c, "") for c in used if c}


def ols_lookup(curie: str) -> dict:
    prefix = curie.split(":")[0]
    if prefix not in ONTOLOGIES:
        return {"curie": curie, "status": "ontology not supported", "label": "", "go_namespace": "", "synonyms": ""}
    url = OLS.format(ont=prefix.lower(), curie=urllib.parse.quote(curie))
    for attempt in range(4):
        try:
            with urllib.request.urlopen(urllib.request.Request(url, headers={"User-Agent": "biolean"}), timeout=60) as r:
                data = json.load(r)
            break
        except urllib.error.HTTPError as e:
            if e.code == 404:
                return {"curie": curie, "status": "not found", "label": "", "go_namespace": "", "synonyms": ""}
            time.sleep(3 * (attempt + 1))
        except OSError:
            time.sleep(3 * (attempt + 1))
    else:
        return {"curie": curie, "status": "lookup failed", "label": "", "go_namespace": "", "synonyms": ""}
    terms = [t for t in (data.get("_embedded") or {}).get("terms", []) if t.get("obo_id") == curie]
    if not terms:
        return {"curie": curie, "status": "not found", "label": "", "go_namespace": "", "synonyms": ""}
    t = next((t for t in terms if t.get("is_defining_ontology")), terms[0])
    ns = ((t.get("annotation") or {}).get("has_obo_namespace") or [""])[0]
    return {"curie": curie, "status": "obsolete" if t.get("is_obsolete") else "ok", "label": t.get("label") or "",
            "go_namespace": ns if prefix == "GO" else "", "synonyms": "|".join(t.get("synonyms") or [])}  # fmt: skip


def load_terms() -> dict[str, dict]:
    if not TERMS_TSV.exists():
        return {}
    with TERMS_TSV.open(encoding="utf-8") as f:
        return {r["curie"]: r for r in csv.DictReader(f, delimiter="\t")}


def structured() -> dict[str, list[dict]]:
    return {unit_of(p): json.loads(p.read_text(encoding="utf-8")) for p in sorted(OUT.glob("unit-*.json"))}


def cmd_terms(args: argparse.Namespace) -> None:
    known = load_terms()
    want = sorted({c for recs in structured().values() for r in recs for c in used_terms(r)} - set(known))
    print(f"{len(known)} terms known, {len(want)} to look up", flush=True)
    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        for row in pool.map(ols_lookup, want):
            known[row["curie"]] = row
    with TERMS_TSV.open("w", encoding="utf-8", newline="") as f:
        w = csv.DictWriter(f, TERM_COLUMNS, delimiter="\t", lineterminator="\n")
        w.writeheader()
        for c in sorted(known):
            w.writerow(known[c])
    print(dict(collections.Counter(r["status"] for r in known.values())))


def term_problem(curie: str, given: str, terms: dict[str, dict]) -> str | None:
    """Why a CURIE may not be used with the label the model gave, or None."""
    t = terms.get(curie)
    if t is None:
        return "term not looked up"
    if t["status"] != "ok":
        return f"term {t['status']}"
    names = {norm(t["label"])} | {norm(s) for s in t["synonyms"].split("|") if s}
    return None if norm(given) in names else "label is not the term's label or synonym"


# ---------------------------------------------------------------- step 3: emit


def skip_ids() -> set[str]:
    if not SKIP_TSV.exists():
        return set()
    return {l.split("\t")[0].strip() for l in SKIP_TSV.read_text(encoding="utf-8").splitlines() if l.strip() and not l.startswith("#")}


def prior_entities() -> dict[str, str]:
    """CURIE -> kind of the entities rounds 2 and 3 already define."""
    pat = re.compile(r'^def e_\S+ : Entity \.(\w+) := ⟨"([^"]+)"', re.M)
    return {m.group(2): m.group(1) for p in (R2_ENTITIES, R3_ENTITIES) for m in pat.finditer(p.read_text(encoding="utf-8"))}


def screen(recs: list[dict], terms: dict[str, dict], unsound: dict[str, str] | None = None) -> tuple[list[dict], collections.Counter]:
    """The records whose statement may be emitted (each with entity labels from the ontology), and why the
    others are dropped. A dropped `now` claim with a signed-effect bin is counted under its own reason too."""
    keep, why = [], collections.Counter()
    for r in recs:
        m = r.get("m3")
        if not m:
            why["no structured answer"] += 1
            continue
        if m["ctor"] == "none":
            why[f"no statement: {m.get('blocker') or 'none given'}"] += 1
            continue
        if m.get("blocker") == "context_required":  # without the restriction the statement says more than the claim
            why["context the fields cannot hold"] += 1
            continue
        probs = {c: p for c, g in used_terms(r).items() if (p := term_problem(c, g, terms))}
        if probs:
            why[f"CURIE dropped: {sorted(set(probs.values()))[0]}"] += 1
            continue
        if (unsound or {}).get(r["id"]):
            why["read-back check: not implied by the sentence"] += 1
            continue
        ents = [{"text": terms[c]["label"], "curie": c} for c in used_terms(r)]
        keep.append({**r, "entities": ents})
    return keep, why


# ---------------------------------------------------------------- step 4: check

CHECK_PROMPT = """\
You check formal statements made from biology textbook sentences. Each statement is shown as a mechanical \
English read-back of a formal claim built from ontology terms (labels can be technical; "hydron" is H+). Class-level \
claims read as "every X ...", and "in some cases" or "in most cases" limits them.

For each, say "sound" if the sentence (with ordinary background knowledge of what its words mean) implies the \
statement: it may say less than the sentence, never more or something else. Say "unsound" if the statement:
- names a different agent, or one of several joint agents or reactants that act only together;
- drops a condition the effect needs (an engineered or mutant organism, an experiment, a treatment, sunlight, a disease);
- uses a term that means something else (a process that determines a quantity is not the quantity; a gene is not its \
mutation; a taxon is not its mutant variety);
- has the wrong direction, or turns "some" into "every" where the sentence does not support "every";
- is false as written.
Give a reason of one short sentence."""

CHECK_SCHEMA = {
    "type": "object",
    "properties": {"verdicts": {"type": "array", "items": {"type": "object", "properties": {
        "n": {"type": "integer"}, "verdict": {"type": "string", "enum": ["sound", "unsound"]},
        "reason": {"type": "string"}}, "required": ["n", "verdict", "reason"]}}},
    "required": ["verdicts"],
}  # fmt: skip


def check_input(sentence: str, readback: str) -> str:
    return f"Sentence: {sentence}\nStatement: {readback}"


def check_sha(text: str) -> str:
    import hashlib

    return hashlib.sha256(f"{CHECK_VERSION}\n{text}".encode()).hexdigest()


def load_check() -> dict[str, dict]:
    if not CHECK_TSV.exists():
        return {}
    with CHECK_TSV.open(encoding="utf-8") as f:
        return {r["id"]: r for r in csv.DictReader(f, delimiter="\t")}


def record_sha(rec: dict) -> str:
    """The sentence and the model's fields a verdict was made on: a rejection lapses when either changes."""
    return check_sha(json.dumps({"source": rec.get("source"), "m3": rec.get("m3")}, sort_keys=True, ensure_ascii=False))


def unsound_ids(records: dict[str, dict]) -> dict[str, str]:
    """id -> reason, for statements the check rejected and whose record has not changed since (a corrected
    record is emitted again, and `check` then reads its new read-back)."""
    return {i: r["reason"] for i, r in load_check().items()
            if r["verdict"] == "unsound" and i in records and r.get("record_sha256") == record_sha(records[i])}  # fmt: skip


def apply_verdicts(batch: list[str], verdicts: list[dict], inputs: dict[str, str], src: dict[str, dict], saved: dict,
                   model: str) -> list[str]:
    """Save one batch's verdicts (numbered from 1 in batch order); return the ids the answer left without one."""
    by_n = {v["n"]: v for v in verdicts}
    missing = []
    for n, i in enumerate(batch, 1):
        if not (v := by_n.get(n)):
            missing.append(i)
            continue
        saved[i] = {"id": i, "input_sha256": check_sha(inputs[i]), "verdict": v["verdict"],
                    "reason": " ".join(v["reason"].split()), "model": model, "record_sha256": record_sha(src[i])}  # fmt: skip
    return missing


def stale_statements(want: dict[str, str], on_disk: dict[str, str], rejected: dict[str, str] | None = None) -> list[str]:
    """Ids whose Lean claim is not the one the current records give (or that one side lacks): a verdict on such a
    read-back would be filed under a record it was not made from. A statement still in Lean that the check has just
    rejected (record unchanged) is not stale: `check` can be rerun for the others before `emit` drops it."""
    rejected = rejected or {}
    return sorted(i for i in set(want) | set(on_disk) if want.get(i) != on_disk.get(i) and not (i in rejected and i not in want))


def write_check(saved: dict[str, dict], src: dict[str, dict]) -> None:
    """Write the verdicts of claims still in the structured corpus (rejected ones included)."""
    with CHECK_TSV.open("w", encoding="utf-8", newline="") as f:
        w = csv.DictWriter(f, CHECK_COLUMNS, delimiter="\t", lineterminator="\n")
        w.writeheader()
        for i in sorted(saved):
            if i in src:
                w.writerow(saved[i])


def reuse_verdicts(saved: dict[str, dict], ids: set[str], src: dict[str, dict]) -> None:
    """A verdict on the same sentence and read-back stands for the record as it is now (e.g. its terms reordered)."""
    for i in ids:
        saved[i]["record_sha256"] = record_sha(src[i])


def cmd_check(args: argparse.Namespace) -> None:
    sys.path.insert(0, str(ROOT / "scripts/coverage"))
    import readback as rb

    data = structured()
    src = {r["id"]: r for recs in data.values() for r in recs}
    st = rb.statements()
    ids = sorted(i for i in st if i.startswith("kimball-") and st[i].compiled)
    want = {s["id"]: s["claim"] for s in stage(data, load_terms())[0]}
    if stale := stale_statements(want, {i: st[i].claim_src for i in ids}, rejected=unsound_ids(src)):
        sys.exit(f"{len(stale)} Lean statements differ from what the records give (e.g. {stale[0]}): run emit and build first")
    inputs = {i: check_input(src[i]["source"], rb.readback(i)) for i in ids}
    saved = load_check()
    todo = [i for i in ids if saved.get(i, {}).get("input_sha256") != check_sha(inputs[i])]
    reuse_verdicts(saved, set(ids) - set(todo), src)
    print(f"{len(ids)} statements; {len(ids) - len(todo)} checked; {len(todo)} to check with {args.model}", flush=True)
    cost = 0.0

    def one(batch: list[str]) -> tuple[list[str], list[dict], float, str]:
        prompt = "\n\n".join(f"{n}. {inputs[i]}" for n, i in enumerate(batch, 1))
        so, c, resolved = kimball_claims.call(args.model, CHECK_PROMPT, prompt, CHECK_SCHEMA)
        return batch, so["verdicts"], c, resolved

    missing = []
    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        for batch, verdicts, c, resolved in pool.map(one, [todo[i : i + CHECK_BATCH] for i in range(0, len(todo), CHECK_BATCH)]):
            cost += c
            missing += apply_verdicts(batch, verdicts, inputs, src, saved, resolved)
    write_check(saved, src)
    now = [saved[i] for i in ids if i in saved]
    print(f"cost ${cost:.2f}; {sum(r['verdict'] == 'unsound' for r in now)} of {len(now)} unsound; rerun emit to drop them")
    if missing:
        sys.exit(f"{len(missing)} statements got no verdict (e.g. {missing[0]}): rerun check before emit")


def stage(data: dict[str, list[dict]], terms: dict[str, dict]) -> tuple[list[dict], collections.Counter, collections.Counter]:
    """The statements the records give (round-3 reader), what the reader skipped, and why records were screened out.
    Staged in a directory of its own, so two runs cannot read each other's half-written files."""
    import emit_lean_m3 as m3

    go_ns = {c: t["go_namespace"] for c, t in terms.items() if t["go_namespace"]}
    drops = collections.Counter()
    with tempfile.TemporaryDirectory(prefix="kimball-emit-") as tmp:
        for unit, recs in data.items():
            keep, why = screen(recs, terms, unsound_ids({r["id"]: r for r in recs}))
            drops.update(why)
            pathlib.Path(tmp, f"unit-{unit}.json").write_text(json.dumps(keep, ensure_ascii=False), encoding="utf-8")
        stmts, skipped, _ = m3.statements(tmp, go_ns, skip_tsv=str(SKIP_TSV), targets=TARGETS)
    return stmts, skipped, drops


def cmd_emit(args: argparse.Namespace) -> None:
    import emit_lean_m3 as m3

    terms = load_terms()
    data = structured()
    stmts, skipped, drops = stage(data, terms)
    by_bin = collections.Counter((r["bin"], (r.get("m3") or {}).get("ctor")) for recs in data.values() for r in recs)
    prior = prior_entities()
    new = {}
    for s in stmts:
        for c, (k, label) in s["ents"].items():
            if c in prior:
                assert prior[c] == k, f"{c}: kind {k} here, {prior[c]} in round 2 or 3"
            else:
                new.setdefault(c, (k, label))
    LEAN_DIR.mkdir(parents=True, exist_ok=True)
    for old in LEAN_DIR.glob("*.lean"):
        old.unlink()
    q, ename = m3.q, m3.ename
    el = ["import BioLean.Lib.TextbookClaimsR3.Entities", "",
          "/-! Entities of the Kimball claims (task G1.11b) not already in textbook rounds 2 and 3, with their",
          "ontology labels. Generated by `scripts/textbook/kimball_lean.py emit`. -/", "",
          "namespace BioLean.Textbook.Kimball", ""]  # fmt: skip
    # full labels: the read-back falls back to them for terms outside isa.json, and a cut can change the meaning
    el += [f"def {ename(c)} : Entity .{k} := ⟨{q(c)}, {q(label)}⟩" for c, (k, label) in sorted(new.items())]
    (LEAN_DIR / "Entities.lean").write_text("\n".join(el + ["", "end BioLean.Textbook.Kimball", ""]), encoding="utf-8")
    by_unit = collections.defaultdict(list)
    for s in stmts:
        by_unit[s["chapter"]].append(s)
    doc = lambda t: t.replace("-/", "- /").replace("/-", "/ -")  # noqa: E731
    src = {r["id"]: r for recs in data.values() for r in recs}
    modules = []
    # a module for every structured unit, empty if nothing survives, so the roots in lakefile.toml always exist
    for slug in sorted(set(by_unit) | {f"unit-{u}" for u in data}):
        mod = "".join(w.capitalize() for w in re.split(r"[^a-z0-9]+", slug) if w)
        modules.append(mod)
        defs = []
        for s in by_unit[slug]:
            r = src[s["id"]]
            note = f"Kimball, Biology (LibreTexts, CC BY 3.0), {r['url']} sentence {r['sentence']}: {r['source']}"
            defs.append(f'/-- {doc(s["text"])} -/\ndef {re.sub(r"[^A-Za-z0-9_]", "_", s["id"])} : Statement where\n'
                        f'  id := {q(s["id"])}\n  text := {q(s["text"])}\n  claim := {s["claim"]}\n'
                        f'  evidence := [{{ pmid := 0, year := 2023, kind := .textbook, note := {q(note)} }}]')
        lines = ["import BioLean.Evidence", "import BioLean.Lib.TextbookClaimsKimball.Entities", "",
                 f"/-! Kimball's *Biology* (CC BY 3.0), `{slug}`: the `now` and `with_context` claims of the G1.10b",
                 "bulk run. Generated by `scripts/textbook/kimball_lean.py emit`. -/", "",
                 f"namespace BioLean.Textbook.Kimball.{mod}",
                 "open BioLean BioLean.Textbook.R2 BioLean.Textbook.R3 BioLean.Textbook.Kimball", "", "-- statements",
                 *defs, "", f"end BioLean.Textbook.Kimball.{mod}", ""]  # fmt: skip
        (LEAN_DIR / f"{mod}.lean").write_text("\n".join(lines), encoding="utf-8")
        print(f"{mod:10s} statements={len(defs)}")
    total = sum(len(v) for v in data.values())
    print(f"claims {total}; emitted {len(stmts)}; new entities {len(new)}; modules {', '.join(modules)}")
    print("by bin and form:", {f"{b}/{c}": n for (b, c), n in sorted(by_bin.items(), key=lambda kv: -kv[1])})
    print("by statement form:", dict(collections.Counter(s["ctor"] for s in stmts).most_common()))
    print("dropped before Lean:", dict(drops.most_common()))
    print("dropped by the round-3 reader:", dict(skipped.most_common()))
    emitted = {s["id"] for s in stmts}
    for b in BINS:
        n = sum(1 for recs in data.values() for r in recs if r["bin"] == b)
        print(f"{b}: {n} claims, {sum(1 for recs in data.values() for r in recs if r['bin'] == b and r['id'] in emitted)} emitted")


def main(argv: list[str] | None = None) -> None:
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = p.add_subparsers(dest="cmd", required=True)
    c = sub.add_parser("candidates", help="OLS4 search: candidate terms for each entity mention")
    c.add_argument("--jobs", type=int, default=6)
    c.set_defaults(func=cmd_candidates)
    s = sub.add_parser("structure", help="model call: round-3 fields for each claim")
    s.add_argument("--model", required=True)
    s.add_argument("--units", nargs="*")
    s.add_argument("--jobs", type=int, default=6)
    s.set_defaults(func=cmd_structure)
    t = sub.add_parser("terms", help="look up every CURIE used in OLS4")
    t.add_argument("--jobs", type=int, default=4)
    t.set_defaults(func=cmd_terms)
    e = sub.add_parser("emit", help="write the Lean modules")
    e.set_defaults(func=cmd_emit)
    k = sub.add_parser("check", help="second model: is each compiled read-back implied by its sentence")
    k.add_argument("--model", required=True)
    k.add_argument("--jobs", type=int, default=6)
    k.set_defaults(func=cmd_check)
    args = p.parse_args(argv)
    args.func(args)


if __name__ == "__main__":
    main()
