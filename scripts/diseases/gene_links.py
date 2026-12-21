"""G3.17l: write a disease's gene join links from its curated GO placement (`gene_steps.tsv`).

`gene_steps.py` places each checklist gene on the steps its protein works in, by GO. This turns that placement
into join links (`data/evidence/<slug>_join_links.json`) ready for `link_evidence.py run`, one link per gene, and
adds the gene entities the links need to the disease's `JoinEntities.lean`. It is G3.17a's hand-run writer
(`docs/g3-joins.md`, "G3.17a") made one command:

    uv run python scripts/diseases/gene_steps.py links <slug> [--dry-run]

A disease with no links file yet is registered from its DisMech skeleton (`new_links_file`, G3.17m): the first
real run writes the links file and its `JoinEntities.lean`.

Rules (code, below), then decisions (data):

1. Candidates. A gene with a row in `gene_steps.tsv` for the disease and no gene link yet (by HGNC id). Only
   curated rows (an evidence code other than IEA) count.
2. Exclusion rules: a row says nothing about the step, and is dropped, when its GO evidence is an expression
   pattern only (IEP, HEP: the gene's expression responds to the process), or when every GO term that places it
   is the protein's own homo-oligomerisation (GO:0051260 or below). A gene with no row left is not linked.
3. Step. Of the gene's rows left: a checklist step before a hand step (`hand_steps.tsv`, G3.26-b: off the
   checklist, so a gene on it needs a second link to count); then a step whose Lean entity is a process, function or activity before a phenotype
   step (the convention reads the gene's normal product on a normal process); then a step with experimental
   PMIDs (seeds); then the most specific step GO (fewest annotated proteins); then the first step. Seeds are the
   experimental PMIDs of the chosen step's rows.
4. Sign: the gene's normal product on the step's normal process (G3.8's convention). From the GO terms that place
   the gene on the chosen step: a "negative regulation of" term lowers; a "positive regulation of" term or a term
   the gene takes part in raises; a bare "regulation of" says nothing. That sign is on the step's GO term
   (`step_go` in gene_steps.tsv), so it carries to the step's Lean entity only when that term is the entity's own
   GO term, or when `gene_link_steps.tsv` says how the term reads on the step: `normal` (raising the term raises
   the step), `dysfunction` (the step is the term's failure: raising the term lowers the step, so the sign
   flips) or `disorder` (the step's Lean entity is a local phenotype for the term's disorder, as a step DisMech
   grounds by one term marked only DYSREGULATED or ABNORMAL: the search text reads on the term, as `normal`, and
   only the Lean claim flips onto the step). Otherwise, or when the terms give both directions or none, the gene needs a decision row.
   The GO rule is a proposal, not a finding: in G3.17a it gave the wrong sign for 4 of 35 genes (GCKR, GRB10,
   GRB14: a part of a process that inhibits it; VPS13C: a negative regulator of a repair process). Read every
   `basis` the command prints before the search.

Decisions (`data/diseases/joins/gene_link_decisions.tsv`, one row per disease and gene, each with a reason):
a step or a sign that overrides the rules, or `exclude` with one of EXCLUDE_KINDS: the GO placement says nothing
about the step for a reason the rules cannot see (signalling in another tissue; an IMP that rests on genetic
association alone). Steps (`data/diseases/joins/gene_link_steps.tsv`, per disease, step and optional step GO
term, blank for all its terms): how the term reads on the step (`reads`, above), the phrase for the Lean text,
and the step's Lean entity (`lean`, as `.process name`) when no link in the file and no skeleton names it.

Each link carries `need`, the disease's bar (2 sound papers for a large disease, 1 for a small one; G3.15e).

The command writes nothing while any gene or step lacks what it needs; it lists the rows to add.
"""
from __future__ import annotations

import argparse
import gzip
import json
import re
import sys
from collections import Counter
from dataclasses import dataclass, field
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import target_steps as ts  # noqa: E402

obo = ts.obo
DECISIONS = ts.JOINS / "gene_link_decisions.tsv"
STEP_READS = ts.JOINS / "gene_link_steps.tsv"
FLIP = {"pos": "neg", "neg": "pos"}
SELF_ASSEMBLY = "GO:0051260"  # protein homooligomerization
EXPRESSION_ONLY = {"IEP", "HEP"}
EXCLUDE_KINDS = ("off-tissue", "association only", "self-oligomerisation", "IEP only", "other")
CLAIM_TARGET = re.compile(r"\((\.\w+ \S+)\)$")
SKELETON_STEP = re.compile(r'\{ name := "((?:[^"\\]|\\.)*)", target := (\.\w+ \S+?),')
GENE_DEF = re.compile(r'^def (\S+) : Entity \.gene := ⟨"([^"]+)"', re.M)
SIGN_CONVENTION = (
    "Sign convention: the Lean statement is about the gene's normal product. Evidence from loss of function "
    "(knockout, knockdown, loss-of-function variant, deficiency) counts when the loss changes the step the other "
    "way; evidence from gain of function counts when the gain changes it the same way. The quote itself must name "
    "the gene or its protein and the step, and say that changing the gene changes the step. Genetic association "
    "with {context} alone is not the link."
)


@dataclass
class Go:
    """GO term names and is_a / part_of parents (go-basic)."""

    names: dict[str, str]
    parents: dict[str, set[str]]
    _memo: dict[str, frozenset[str]] = field(default_factory=dict)

    @classmethod
    def load(cls) -> Go:
        names: dict[str, str] = {}
        parents: dict[str, set[str]] = {}
        for t in obo.terms(ts.bl.fetch("go")):
            if not t["obsolete"]:
                names[t["id"]] = t["name"]
                parents[t["id"]] = set(t["is_a"]) | set(t["part_of"])
        return cls(names, parents)

    def below(self, term: str, root: str) -> bool:
        return root in ts.closure(term, self.parents, self._memo)


@dataclass
class Step:
    index: str
    name: str
    claim_target: str  # `.process s_betaCellDysfunction`
    target: str  # the link's `target` text
    phrase: str  # the step in the Lean text
    go: str  # the CURIE of the step's Lean entity
    reads: dict[str, str]  # step GO term ("" for any) -> normal | dysfunction | disorder, from gene_link_steps.tsv

    def reading(self, step_go: str) -> str:
        """How a gene_steps row's step GO term reads on this step's Lean entity; "" when nobody has said."""
        return self.reads.get(step_go) or self.reads.get("") or ("normal" if step_go == self.go else "")

    @property
    def disorder(self) -> bool:
        """The Lean entity is the disorder of the step's term: the claim's sign is the search's, flipped."""
        return "disorder" in self.reads.values()


def direction(name: str) -> str | None:
    """+1 / -1 / None for one GO term that places a gene on a step (rule 4)."""
    if name.startswith("negative regulation of"):
        return "neg"
    if name.startswith("positive regulation of"):
        return "pos"
    if name.startswith("regulation of"):
        return None
    return "pos"


def go_sign(rows: list[dict[str, str]], go: Go) -> tuple[str | None, str]:
    """The sign the GO terms give (None when they disagree or say nothing), and the terms as text."""
    via = sorted({v for r in rows for v in r["via"].split("; ") if v})
    signs = {direction(go.names.get(v, "")) for v in via} - {None}
    text = "; ".join(f"{go.names.get(v, v)} ({v})" for v in via)
    return (signs.pop() if len(signs) == 1 else None), text


def row_cut(row: dict[str, str], go: Go) -> str | None:
    """Why a gene_steps row says nothing about its step (rules 1 and 2), or None."""
    codes = set(row["evidence"].split("; ")) - {"IEA", ""}
    if not codes:
        return "IEA only"
    if codes <= EXPRESSION_ONLY:
        return "IEP only"
    via = [v for v in row["via"].split("; ") if v]
    if via and all(go.below(v, SELF_ASSEMBLY) for v in via):
        return "self-oligomerisation"
    return None


def pick_step(rows: list[dict[str, str]], kinds: dict[str, str]) -> str:
    """Rule 3: the step of one gene's rows."""
    best = min(rows, key=lambda r: (not r["step_index"].isdigit(), kinds.get(r["step_index"]) == ".phenotype", not r["pmids"],
                                    int(r["step_go_proteins"] or 0), ts.step_order(r["step_index"])))  # fmt: skip
    return best["step_index"]


def sound_papers_needed(slug: str) -> int:
    """Sound papers a link needs: 2 for a large disease (`large.tsv`), 1 for a small one (G3's bar, as
    `skeleton_links.need`). Written into every link, as `link_evidence.py` reads a missing `need` as 2."""
    large = ts.ROOT / "data" / "diseases" / "large.tsv"
    return 2 if slug in {line.split("\t", 1)[0] for line in large.read_text(encoding="utf-8").splitlines()[1:]} else 1


def lean_ident(symbol: str) -> str:
    return re.sub(r"[^A-Za-z0-9]", "", symbol)


def skeleton_steps(src: str) -> list[tuple[str, str]]:
    """(name, `.kind entity`) of each step of a skeleton's `def steps : List Step`, in order."""
    block = src.split("def steps : List Step", 1)[1].split("\ndef ", 1)[0]
    return SKELETON_STEP.findall(block)


def entity_def(src: str, entity: str) -> tuple[str, str]:
    """(CURIE, label) of a Lean entity defined in `src`, or empty strings."""
    m = re.search(rf'^def {re.escape(entity)} : Entity \.\w+ := \(?⟨"([^"]*)", "([^"]*)"⟩', src, re.M)
    return (m.group(1), m.group(2)) if m else ("", "")


def steps_for(
    slug: str,
    names: dict[str, str],
    links: list[dict],
    skeleton_src: str | None,
    reads_rows: list[dict[str, str]],
    entity_src: str = "",
) -> dict[str, Step]:
    """Each step's Lean target (gene_link_steps.tsv's `lean`, else the file's other links on that step, else the
    skeleton), reading and wording (gene_link_steps.tsv). `entity_src` holds the Lean entities' definitions.

    The link's `target` text is always the phrase, never another link's target: search and check prompts read
    agent + effect + target, and other links on the step are often worded for loss of the gene ("Loss of PINK1 raises
    Mitochondrial Dysfunction"), so their target is the step's failure while a gene link's effect is on its normal
    process (PR 136: RAB29 and HIP1R asked about mitochondrial dysfunction while claiming mitochondrial function)."""
    on_step: dict[str, Counter] = {}
    for k in links:
        idx = k.get("dismech_step") or k.get("go_step")
        m = CLAIM_TARGET.search(k.get("lean", {}).get("claim", ""))
        if idx and m:
            on_step.setdefault(idx, Counter())[m.group(1)] += 1
    skel = {str(i): t for i, (_, t) in enumerate(skeleton_steps(skeleton_src), 1)} if skeleton_src else {}
    rows = [r for r in reads_rows if r["slug"] == slug]
    out = {}
    for idx, name in names.items():
        mine = sorted((r for r in rows if r["step_index"] == idx), key=lambda r: bool(r.get("step_go")))
        claim_target = on_step[idx].most_common(1)[0][0] if idx in on_step else skel.get(idx, "")
        claim_target = next((r["lean"] for r in mine if r.get("lean")), claim_target)
        curie, label = entity_def(entity_src or skeleton_src or "", claim_target.split()[-1]) if claim_target else ("", "")
        kind = claim_target.split()[0] if claim_target else ""
        phrase = next((r["phrase"] for r in mine if r.get("phrase")), "") or (
            label if label and kind != ".phenotype" else name[:1].lower() + name[1:])
        reads = {r.get("step_go", ""): r["reads"] for r in mine if r.get("reads")}
        out[idx] = Step(idx, name, claim_target, f"{phrase[:1].upper() + phrase[1:]} (the step {name})",
                        phrase, curie, reads)  # fmt: skip
    return out


@dataclass
class Plan:
    links: list[dict] = field(default_factory=list)
    entities: list[tuple[str, str, str]] = field(default_factory=list)  # (lean name, HGNC id, symbol)
    excluded: list[tuple[str, str]] = field(default_factory=list)  # (gene, why)
    missing: list[str] = field(default_factory=list)


def plan(
    slug: str,
    context: str,
    rows: list[dict[str, str]],
    links: list[dict],
    steps: dict[str, Step],
    decisions: list[dict[str, str]],
    gene_defs: dict[str, str],
    go: Go,
    protein_names: dict[str, str] | None = None,
) -> Plan:
    """The gene links to add for one disease, or what data is missing (module docstring, rules 1 to 4)."""
    protein_names = protein_names or {}
    p = Plan()
    linked = {k["item_id"] for k in links if k["checklist"] == "genes"}
    ids = {k["id"] for k in links}
    dec = {r["gene"]: r for r in decisions if r["slug"] == slug}
    kinds = {i: s.claim_target.split()[0] for i, s in steps.items() if s.claim_target}
    by_gene: dict[str, list[dict[str, str]]] = {}
    for r in rows:
        if r["slug"] == slug and r["curated"] == "yes" and r["hgnc_id"] not in linked:
            by_gene.setdefault(r["gene"], []).append(r)
    for gene, g_rows in sorted(by_gene.items()):
        d = dec.get(gene, {})
        if d.get("exclude"):
            p.excluded.append((gene, f"{d['exclude']}: {d['reason']}"))
            continue
        cuts = {id(r): row_cut(r, go) for r in g_rows}
        kept = [r for r in g_rows if not cuts[id(r)]]
        if not kept:
            p.excluded.append((gene, "; ".join(sorted({c for c in cuts.values() if c}))))
            continue
        idx = d.get("step_index") or pick_step(kept, kinds)
        on = [r for r in kept if r["step_index"] == idx]
        step = steps.get(idx)
        if not on or step is None:
            p.missing.append(f"{gene}: decision step {idx} is not one of its curated GO steps")
            continue
        if not step.claim_target:
            p.missing.append(f"{gene}: step {idx} ({step.name}) has no Lean entity; name it in gene_link_steps.tsv (`lean`)")
            continue
        unread = sorted({r["step_go"] for r in on if not step.reading(r["step_go"])})
        if unread and not d.get("effect"):
            p.missing.extend(f"{gene}: step {idx} ({step.name}, Lean {step.claim_target}): add a gene_link_steps.tsv row "
                             f"saying how {g} reads on it (normal, dysfunction or disorder)" for g in unread)  # fmt: skip
            continue
        _, via_text = go_sign(on, go)
        if d.get("effect"):
            sign, sign_basis = ("pos" if d["effect"] == "raises" else "neg"), f"sign from decision: {d['reason']}"
        else:
            # A row with no direction (bare "regulation of") says nothing and is skipped; opposite directions, in one
            # row or across rows, leave no sign.
            signs, conflict = set(), False
            for r in on:
                ds = {direction(go.names.get(v, "")) for v in r["via"].split("; ") if v} - {None}
                conflict |= len(ds) > 1
                signs |= {FLIP[x] if step.reading(r["step_go"]) == "dysfunction" else x for x in ds}
            sign = signs.pop() if len(signs) == 1 and not conflict else None
            flipped = any(step.reading(r["step_go"]) == "dysfunction" for r in on)
            sign_basis = "sign from GO" + (", flipped (the step reads as a dysfunction)" if flipped else "")
        if sign is None:
            p.missing.append(f"{gene}: GO gives no single sign on step {idx} ({via_text}); add a decision row")
            continue
        hgnc = on[0]["hgnc_id"]
        g_name = next((n for n, h in gene_defs.items() if h == hgnc), None)
        if g_name is None:
            g_name = f"g_{lean_ident(gene).lower()}"
            assert g_name not in gene_defs, g_name
            gene_defs[g_name] = hgnc
            p.entities.append((g_name, hgnc, gene))
        effect = "raises" if sign == "pos" else "lowers"
        claim_sign = FLIP[sign] if step.disorder else sign
        pmids = list(dict.fromkeys(pm for r in on for pm in r["pmids"].split("; ") if pm))
        lid = f"G-{gene}"
        assert lid not in ids, lid
        agent = f"{gene} ({protein_names[on[0]['accession']]})" if on[0]["accession"] in protein_names else gene
        evidence = "; ".join(sorted({e for r in on for e in r["evidence"].split("; ")}))
        link = {
            "id": lid, "checklist": "genes", "item_id": hgnc, "item_label": gene, "dismech_step": idx,
            "agent": agent, "effect": effect, "target": step.target,
            "meaning": f"{agent}: its normal product {effect} {step.phrase} (the step {step.name}). "
                       + SIGN_CONVENTION.format(context=context),
            "basis": f"GO places it on step {idx} by {via_text} ({evidence}); {sign_basis}",
            "lean": {"name": f"gene_{lean_ident(gene)}_{camel(step.name)}",
                     "text": (f"{gene} {'raises' if claim_sign == 'pos' else 'lowers'} {step.name.lower()}" if step.disorder
                              else f"{gene} {effect} {step.phrase}"),
                     "claim": f".effect {g_name} .{claim_sign} ({step.claim_target})"},
        }  # fmt: skip
        if pmids:
            link["seed_pmids"] = pmids
        link["need"] = sound_papers_needed(slug)
        p.links.append(link)
    return p


def camel(text: str) -> str:
    ws = re.findall(r"[A-Za-z0-9]+", text) or ["x"]
    return ws[0].lower() + "".join(w[:1].upper() + w[1:] for w in ws[1:])


def protein_names_for(accessions: set[str]) -> dict[str, str]:
    """UniProt accession -> protein name (GAF column 10)."""
    out: dict[str, str] = {}
    with gzip.open(ts.bl.fetch("gaf"), "rt", encoding="utf-8") as f:
        for line in f:
            if not line.startswith("!"):
                c = line.split("\t", 10)
                if c[1] in accessions and c[1] not in out:
                    out[c[1]] = c[9]
    return out


def module_path(module: str) -> Path:
    return ts.ROOT / (module.replace(".", "/") + ".lean")


def add_entities(src: str, namespace: str, entities: list[tuple[str, str, str]]) -> str:
    """`src` (a JoinEntities.lean) with one gene entity per row added before `end <namespace>`."""
    if not entities:
        return src
    lines = "".join(f'def {n} : Entity .gene := ⟨"{h}", "{s}"⟩\n' for n, h, s in entities)
    block = f"\n-- Checklist genes placed on a step by curated GO (scripts/diseases/gene_steps.py links).\n{lines}"
    head, sep, tail = src.rpartition(f"\nend {namespace}")
    assert sep, f"no `end {namespace}`"
    return head.rstrip("\n") + "\n" + block + sep + tail


def new_links_file(slug: str) -> tuple[dict, str]:
    """A disease's empty join links file and its `JoinEntities.lean`, from its DisMech skeleton (G3.17m).

    What G3.8c and G3.15e registered by hand: the links file names the skeleton's namespace and a `JoinEntities`
    module that imports the skeleton. Only for a skeleton at `BioLean/Lib/Diseases/<Slug>.lean`; the Lean side
    (`Joins` in `lakefile.toml` and `data/diseases/lean_models.json`) waits until `render_joins.py` writes `Joins`.
    """
    module = "BioLean.Lib.Diseases." + "".join(w[:1].upper() + w[1:] for w in slug.split("_"))
    path = module_path(module)
    if not path.exists():
        raise SystemExit(f"{path} not found: no DisMech skeleton to register {slug}'s join links on")
    m = re.search(r"^namespace (\S+)", path.read_text(encoding="utf-8"), re.M)
    if m is None:
        raise SystemExit(f"{path} has no namespace")
    namespace = m[1]
    name = json.loads((ts.DATA / "manifest.json").read_text(encoding="utf-8"))["checklists"][slug]["name"]
    first = name.split(" ", 1)[0]
    context = name if "'" in first or first.isupper() else name[:1].lower() + name[1:]
    data = {
        "_about": f"G3.17m: {context}'s join links, registered by `gene_steps.py links` from the DisMech skeleton "
        f"({module}). One link per checklist gene, treatment or symptom joined to a step.",
        "context": context,
        "lean": {"imports": ["BioLean", f"{module}.JoinEntities"], "namespace": namespace},
        "links": [],
    }
    ent_src = (
        f"import BioLean\nimport {module}\n\n/-!\n# Entities for joining {context}'s checklist items to its model "
        f"(task G3.17m)\n\nOne entity per linked checklist gene or drug the DisMech skeleton lacks, for\n"
        f"`data/evidence/{slug}_join_links.json`. Steps, symptoms and the skeleton's genes come from\n"
        f"`{path.relative_to(ts.ROOT)}`.\n-/\n\nnamespace {namespace}\n\nend {namespace}\n"
    )
    return data, ent_src


def plan_from_repo(
    slug: str, data: dict, go: Go, protein_names: dict[str, str] | None = None, ent_src: str | None = None
) -> tuple[Plan, Path]:
    """`plan` with the repository's data for one disease's links file `data`; also the JoinEntities path.

    `ent_src` stands in for the JoinEntities file when it is not written yet (a new registration)."""
    ent_module = next((m for m in data["lean"]["imports"] if m.endswith(".JoinEntities")), None)
    if ent_module is None:
        raise SystemExit("the links file names no JoinEntities module in lean.imports")
    ent_path = module_path(ent_module)
    if ent_src is None:
        ent_src = ent_path.read_text(encoding="utf-8")
    sources = [ent_src] + [module_path(m).read_text(encoding="utf-8") for m in re.findall(r"^import (\S+)", ent_src, re.M)
                           if m != "BioLean" and module_path(m).exists()]  # fmt: skip
    skeleton = next((s for s in sources if "def steps : List Step" in s), None)
    gene_defs = {n: h for s in sources for n, h in GENE_DEF.findall(s)}
    names = {r["step_index"]: r["name"] for r in ts.gene_steps_of(slug)}
    if skeleton:
        sk = [n for n, _ in skeleton_steps(skeleton)]
        assert sk == [names[str(i)] for i in range(1, len(sk) + 1)], "skeleton steps differ from steps.tsv"
    rows = [r for r in ts.read_tsv(ts.JOINS / "gene_steps.tsv") if r["slug"] == slug]
    steps = steps_for(slug, names, data["links"], skeleton, ts.read_tsv(STEP_READS), "\n".join(sources))
    decisions = ts.read_tsv(DECISIONS)
    bad = [r for r in decisions if (r["exclude"] and r["exclude"] not in EXCLUDE_KINDS) or not r["reason"]
           or r["effect"] not in ("", "raises", "lowers")]  # fmt: skip
    if bad:
        raise SystemExit(f"{DECISIONS}: bad rows (exclude one of {EXCLUDE_KINDS}, effect raises or lowers, "
                         f"a reason on each): {bad}")  # fmt: skip
    return plan(slug, data["context"], rows, data["links"], steps, decisions, gene_defs, go, protein_names), ent_path


def main(argv: list[str]) -> int:
    ap = argparse.ArgumentParser(prog="gene_steps.py links", description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)  # fmt: skip
    ap.add_argument("slug")
    ap.add_argument("--dry-run", action="store_true", help="Print the plan; write nothing.")
    ap.add_argument("--links", type=Path, help="Links file (default data/evidence/<slug>_join_links.json).")
    args = ap.parse_args(argv)
    links_path = args.links or ts.ROOT / f"data/evidence/{args.slug}_join_links.json"
    new_ent_src = None
    if links_path.exists():
        data = json.loads(links_path.read_text(encoding="utf-8"))
    else:
        data, new_ent_src = new_links_file(args.slug)
        print(f"{links_path} not found: registering it from the DisMech skeleton (G3.17m)")
    accessions = {r["accession"] for r in ts.read_tsv(ts.JOINS / "gene_steps.tsv") if r["slug"] == args.slug}
    p, ent_path = plan_from_repo(args.slug, data, Go.load(), protein_names_for(accessions), new_ent_src)
    for k in p.links:
        print(f"{k['id']}\tstep {k['dismech_step']}\t{k['effect']}\t{len(k.get('seed_pmids', []))} seeds\t{k['basis']}")
    for gene, why in p.excluded:
        print(f"not linked\t{gene}\t{why}")
    if p.missing:
        print("\nmissing data, nothing written:", *sorted(set(p.missing)), sep="\n  ", file=sys.stderr)
        return 1
    print(f"\n{len(p.links)} links, {sum('seed_pmids' in k for k in p.links)} with seeds, {len(p.excluded)} not linked, "
          f"{len(p.entities)} new entities")  # fmt: skip
    if args.dry_run or not p.links:
        return 0
    data["links"].extend(p.links)
    links_path.write_text(json.dumps(data, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    if new_ent_src is not None and not ent_path.exists():
        ent_path.parent.mkdir(parents=True, exist_ok=True)
        ent_path.write_text(new_ent_src, encoding="utf-8")
    if p.entities:
        src = ent_path.read_text(encoding="utf-8")
        ent_path.write_text(add_entities(src, data["lean"]["namespace"], p.entities), encoding="utf-8")
    print(f"wrote {links_path}" + (f" and {ent_path}" if p.entities else ""))
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
