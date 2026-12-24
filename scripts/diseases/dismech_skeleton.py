"""Turn a DisMech disease file into an unsigned skeleton in Lean (task G3.3).

One entity per step, one unsigned link per DisMech link, DisMech's cited PMIDs as candidates.
The Lean types are in `BioLean/Lib/Diseases/Skeleton.lean`; the rules are in `docs/disease-skeletons.md`.

    uv run python scripts/diseases/dismech_skeleton.py             # the 49 pinned diseases
    uv run python scripts/diseases/dismech_skeleton.py --compile   # and compile each module
    uv run python scripts/diseases/dismech_skeleton.py --file X.yaml --slug x --out X.lean

DisMech files are fetched at the commit pinned by G3.1 into `data/lookup/diseases_cache/dismech/`.
"""

from __future__ import annotations

import argparse
import csv
import os
import re
import subprocess
import sys
from collections import Counter
from dataclasses import dataclass, field
from pathlib import Path

import yaml

sys.path.insert(0, str(Path(__file__).resolve().parent))
from build_disease_data import (  # noqa: E402
    DEFAULT_CACHE_DIR,
    DISMECH_COMMIT,
    DISMECH_RAW_BASE,
    REPO_ROOT,
    fetch_to_cache,
)

DISEASES_DIR = REPO_ROOT / "data" / "diseases"
LEAN_DIR = REPO_ROOT / "BioLean" / "Lib" / "Diseases"
STATS_PATH = DISEASES_DIR / "skeletons.tsv"
# A person's judgement of each step whose one term is unmarked, or shared with another step: is the term the step
# (keep) or a related process (local)? G3.4b, G3.15d.
STEP_TERMS_PATH = DISEASES_DIR / "step_terms.tsv"

# How many small diseases to take from each category, in the order of `small.tsv`.
SMALL_PICK = {"inborn_error_of_immunity": 4, "alevel": 3, "single_gene_dismech": 3}
# Small diseases added by name after that pick: the nearest of G3.12b's complete checklists (G3.12d),
# then the 8 single-gene diseases Dan's D3 swapped in (G3.15), then two more on the small list with a DisMech file (G3.12u), then Huntington disease (G3.41), Duchenne muscular dystrophy (G3.42), COPD (G3.43-a), chronic granulomatous disease (G3.43-b), NF1 (G3.43-c) and Smith-Magenis syndrome (G3.43-d), then the first 10 on the small list with three of four sources and no skeleton (G3.40-c).
SMALL_ADDED = ("atypical_hemolytic_uremic_syndrome", "sickle_cell_disease", "hemophilia_a",
               "gaucher_disease", "fabry_disease", "alpha_mannosidosis", "achondroplasia", "rett_syndrome",
               "adrenoleukodystrophy", "cystinosis", "friedreich_ataxia",
               "phenylketonuria", "cerebrotendinous_xanthomatosis", "huntington_disease",
               "duchenne_muscular_dystrophy", "copd", "chronic_granulomatous_disease",
               "neurofibromatosis_type_1", "smith_magenis_syndrome",
               "hyper_igm_syndrome_type_1", "combined_immunodeficiency_due_to_dock8_deficiency",
               "hepatic_veno_occlusive_disease_immunodeficiency_syndrome",
               "x_linked_lymphoproliferative_disease_due_to_xiap_deficiency",
               "x_linked_lymphoproliferative_disease_due_to_sh2d1a_deficiency", "immunodeficiency_49",
               "autosomal_agammaglobulinemia", "griscelli_syndrome_type_2", "lymphoproliferative_syndrome_1",
               "hyper_ige_recurrent_infection_syndrome_4a_autosomal_dominant")
# D3 (Dan, 2026-12-13) took cholera off the small list; its G3.3 skeleton stays, picked where it was.
SWAPPED_OUT_SKELETONS = ({"slug": "cholera", "category": "alevel", "dismech_file": "Cholera.yaml"},)

# Slots that say what happens in a step, with the kind and the id prefix the slot must carry.
WHAT_SLOTS = {
    "biological_processes": ("process", "GO"),
    "pathways": ("process", "GO"),
    "molecular_functions": ("function", "GO"),
    "chemical_entities": ("chemical", "CHEBI"),
}
# DisMech modifiers that say a term is disordered but not which way it moves. A step whose one term carries only
# these is a disorder of that term, not the term, so it gets a local id (PR 132 review).
UNDIRECTED = frozenset({"DYSREGULATED", "ABNORMAL"})
# Slots that say where: used as context when the step has exactly one of them.
CELL_SLOT, SITE_SLOT = ("cell_types", "CL"), ("locations", "UBERON")
TARGET_OF_KIND = {"process": "process", "function": "activity", "chemical": "amount", "phenotype": "phenotype"}
# The kind of a link target outside the steps and symptoms, from the prefix of the id DisMech gives.
KIND_OF_PREFIX = {"CHEBI": "chemical", "GO": "process"}
# DisMech's word for what a cited paper does, to ours. Anything else stops the run.
POLARITY = {"SUPPORT": "supports", "REFUTE": "refutes"}

STATS_COLUMNS = [
    "slug", "size", "dismech_file", "module", "steps", "grounded", "local_no_term",
    "local_several_terms", "local_undirected_term", "local_related_term", "shared_ids", "symptoms", "local_symptoms", "genes", "genes_without_id", "links",
    "links_to_step", "links_to_symptom", "links_to_other", "links_unresolved", "candidates",
    "links_without_candidate", "other_refs", "compiles",
]


def lean_str(text: object) -> str:
    """A Lean string literal on one line."""
    s = re.sub(r"\s+", " ", str(text)).strip()
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'


def words(text: str) -> list[str]:
    return re.findall(r"[A-Za-z0-9]+", text)


def camel(text: str) -> str:
    """`Dopaminergic Neuron Loss` to `dopaminergicNeuronLoss`."""
    ws = words(text) or ["x"]
    return ws[0].lower() + "".join(w[:1].upper() + w[1:] for w in ws[1:])


def snake(text: str) -> str:
    return "_".join(w.lower() for w in words(text)) or "x"


def module_name(slug: str) -> str:
    """`22q11_2_deletion` to `D22q112Deletion`: a Lean name component cannot start with a digit."""
    name = "".join(w[:1].upper() + w[1:] for w in words(slug)) or "X"
    return "D" + name if name[0].isdigit() else name


class Names:
    """Hands out Lean names (or local CURIEs), each once."""

    def __init__(self) -> None:
        self.used: set[str] = set()

    def fresh(self, base: str) -> str:
        name, n = base, 1
        while name in self.used:
            n += 1
            name = f"{base}_{n}"
        self.used.add(name)
        return name


def term_of(item: object) -> tuple[str, str] | None:
    """The (id, label) of a DisMech term descriptor, if it has one."""
    if not isinstance(item, dict) or not isinstance(item.get("term"), dict):
        return None
    term = item["term"]
    if not term.get("id"):
        return None
    return str(term["id"]).strip(), str(term.get("label") or item.get("preferred_term") or term["id"])


@dataclass
class Node:
    ident: str  # Lean name
    name: str
    kind: str  # Lean `Kind`
    curie: str
    lean: str  # Lean term of type `Entity kind`
    node_kind: str  # step, symptom, other, unresolved
    grounding: str = ""  # steps only: term, noTerm, severalTerms, undirectedTerm, relatedTerm
    annotations: list[tuple[str, str, str, str]] = field(default_factory=list)
    presence: str = ""  # other (biomarker) targets only: DisMech's `presence` (DECREASED: low cortisol)

    @property
    def target(self) -> str:
        return f".{TARGET_OF_KIND[self.kind]} {self.ident}"


@dataclass
class Link:
    ident: str
    source: Node
    target: Node
    link_type: str
    candidates: list[tuple[int, str, str]]
    other_refs: list[str]


@dataclass
class Skeleton:
    slug: str
    source_file: str
    disease: tuple[str, str]
    steps: list[Node]
    symptoms: list[Node]
    others: list[Node]
    genes: list[tuple[str, str, str]]  # Lean name, curie, label
    links: list[Link]
    genes_without_id: int = 0  # `genetic` entries with no HGNC id (haplotypes, loci): left out

    def stats(self) -> dict[str, int]:
        ground = Counter(s.grounding for s in self.steps)
        to = Counter(link.target.node_kind for link in self.links)
        curies = Counter(s.curie for s in self.steps)
        return {
            "steps": len(self.steps),
            "grounded": ground["term"],
            "local_no_term": ground["noTerm"],
            "local_several_terms": ground["severalTerms"],
            "local_undirected_term": ground["undirectedTerm"],
            "local_related_term": ground["relatedTerm"],
            "shared_ids": sum(1 for s in self.steps if curies[s.curie] > 1),
            "symptoms": len(self.symptoms),
            "local_symptoms": sum(1 for s in self.symptoms if s.curie.startswith("BIOLEAN:")),
            "genes": len(self.genes),
            "genes_without_id": self.genes_without_id,
            "links": len(self.links),
            "links_to_step": to["step"],
            "links_to_symptom": to["symptom"],
            "links_to_other": to["other"],
            "links_unresolved": to["unresolved"],
            "candidates": sum(len(link.candidates) for link in self.links),
            "links_without_candidate": sum(1 for link in self.links if not link.candidates),
            "other_refs": sum(len(link.other_refs) for link in self.links),
        }


def entity(kind: str, curie: str, label: str, typed: bool = False) -> str:
    """An `Entity` literal; `typed` adds the ascription needed where Lean cannot infer the kind."""
    lean = f"⟨{lean_str(curie)}, {lean_str(label)}⟩"
    return f"({lean} : Entity .{kind})" if typed else lean


def undirected(curie: str, annotations: list[tuple[str, str, str, str]]) -> bool:
    """DisMech marks the term only as disordered (`UNDIRECTED`), never with a direction or unmarked."""
    mods = {mod for slot, c, _, mod in annotations if c == curie and slot in WHAT_SLOTS}
    return bool(mods) and mods <= UNDIRECTED


def load_step_terms(path: Path = STEP_TERMS_PATH) -> dict[tuple[str, str], tuple[str, str]]:
    """(slug, step name) to (term, verdict) from `step_terms.tsv`; verdict is keep or local."""
    with path.open(encoding="utf-8") as fh:
        rows = list(csv.DictReader(fh, delimiter="\t"))
    bad = [row for row in rows if row["verdict"] not in ("keep", "local") or not row["reason"].strip()]
    if bad:
        raise ValueError(f"{path.name}: each row needs verdict keep or local and a reason: {bad}")
    return {(row["slug"], row["step"]): (row["term"], row["verdict"]) for row in rows}


def step_node(step: dict, slug: str, names: Names, local: Names,
              judged: dict[tuple[str, str], tuple[str, str]]) -> Node:
    annotations: list[tuple[str, str, str, str]] = []
    by_slot: dict[str, list[tuple[str, str]]] = {}
    for slot, value in step.items():
        for item in value if isinstance(value, list) else [value]:
            term = term_of(item)
            if term is None:
                continue
            annotations.append((slot, term[0], term[1], str(item.get("modifier") or "")))
            if term not in by_slot.setdefault(slot, []):
                by_slot[slot].append(term)

    what: list[tuple[str, str, str]] = []  # kind, curie, label
    for slot, (kind, prefix) in WHAT_SLOTS.items():
        for curie, label in by_slot.get(slot, []):
            if curie.startswith(prefix + ":") and all(curie != w[1] for w in what):
                what.append((kind, curie, label))

    name = str(step["name"])
    ident = names.fresh("s_" + camel(name))
    term, verdict = judged.get((slug, name), ("", ""))
    if verdict and (len(what) != 1 or what[0][1] != term):
        raise ValueError(f"{STEP_TERMS_PATH.name}: {slug} step {name!r} is judged on {term}, but DisMech gives "
                         f"{[w[1] for w in what]}: judge it again")
    if len(what) != 1 or undirected(what[0][1], annotations) or verdict == "local":
        curie = local.fresh(f"BIOLEAN:{slug}.{snake(name)}")
        grounding = ("severalTerms" if what else "noTerm") if len(what) != 1 else (
            "undirectedTerm" if undirected(what[0][1], annotations) else "relatedTerm")
        return Node(ident, name, "phenotype", curie, entity("phenotype", curie, name), "step", grounding, annotations)

    kind, curie, label = what[0]
    lean, context = entity(kind, curie, label), []
    for (slot, prefix), ctx_field, ctx_kind, rel in (
        (SITE_SLOT, "anatomy", "anatomy", "BFO:0000066" if kind != "chemical" else "RO:0001025"),
        (CELL_SLOT, "cellType", "cellType", "BFO:0000066" if kind != "chemical" else "BFO:0000050"),
    ):
        terms = [t for t in by_slot.get(slot, []) if t[0].startswith(prefix + ":")]
        if len(terms) == 1:
            context.append(f"{ctx_field} := some {entity(ctx_kind, *terms[0], typed=True)}")
            curie += f"&{rel}=({terms[0][0]})"
    if context:
        lean = f"{entity(kind, what[0][1], label, typed=True)}.inCtx {{ {', '.join(context)} }}"
    return Node(ident, name, kind, curie, lean, "step", "term", annotations)


def convert(doc: dict, slug: str, source_file: str,
            judged: dict[tuple[str, str], tuple[str, str]] | None = None) -> Skeleton:
    """`judged`: `step_terms.tsv` rows (read from the file when not given)."""
    names, local = Names(), Names()  # local: our own CURIEs, so distinct names never share one
    disease = term_of(doc.get("disease_term")) or (f"BIOLEAN:{slug}", str(doc.get("name") or slug))
    judged = load_step_terms() if judged is None else judged

    by_name: dict[str, Node] = {}
    steps = [step_node(step, slug, names, local, judged) for step in doc.get("pathophysiology") or []]
    # Two steps on one term would make a link between them a claim of the term on itself (G3.15d: Gaucher's
    # "Impaired Sphingolipid Catabolism raises Glucosylsphingosine Accumulation" read as sphingolipid catabolism
    # raising itself). A person picks the step the term names, if any; the others become local.
    on_term: dict[str, list[str]] = {}
    for node in steps:
        if node.grounding == "term":
            on_term.setdefault(node.curie.split("&", 1)[0], []).append(node.name)
    shared = {curie: names_ for curie, names_ in on_term.items() if len(names_) > 1}
    if shared:
        raise ValueError(f"{source_file}: steps share a term: {shared}. Add {STEP_TERMS_PATH.name} rows "
                         "(keep the one step the term names, if any; local for the rest)")
    for node in steps:
        by_name.setdefault(node.name, node)

    symptoms: list[Node] = []
    for phen in doc.get("phenotypes") or []:
        name = str(phen["name"])
        if any(s.name == name for s in symptoms):
            continue
        term = term_of(phen.get("phenotype_term"))
        if term:  # HP almost always; any other id DisMech gives (one MONDO) is kept too
            curie, label = term
        else:
            curie, label = local.fresh(f"BIOLEAN:{slug}.symptom.{snake(name)}"), name
        node = Node(names.fresh("p_" + camel(name)), name, "phenotype", curie,
                    entity("phenotype", curie, label), "symptom")
        symptoms.append(node)
        by_name.setdefault(name, node)

    genes: list[tuple[str, str, str]] = []
    genes_without_id = 0
    for gene in doc.get("genetic") or []:
        term = term_of(gene.get("gene_term")) if isinstance(gene, dict) else None
        if term and term[0].lower().startswith("hgnc:"):
            curie = "HGNC:" + term[0].split(":", 1)[1]
            if all(curie != g[1] for g in genes):
                genes.append((names.fresh("g_" + camel(term[1])), curie, term[1]))
        else:
            genes_without_id += 1

    # Anything else in the file with a name can be the target of a link (DisMech uses `biochemical`).
    elsewhere: dict[str, tuple[str, tuple[str, str] | None, str]] = {}  # name: section, (id, label), presence
    for section, value in doc.items():
        if section in ("pathophysiology", "phenotypes") or not isinstance(value, list):
            continue
        for item in value:
            if isinstance(item, dict) and item.get("name"):
                terms = [t for key, v in item.items() if key.endswith("_term") and (t := term_of(v))]
                elsewhere.setdefault(str(item["name"]),
                                    (section, terms[0] if len(terms) == 1 else None, str(item.get("presence") or "")))

    others: list[Node] = []
    links: list[Link] = []
    for step, source in zip(doc.get("pathophysiology") or [], steps):
        for link in step.get("downstream") or []:
            name = str(link["target"])
            target = by_name.get(name)
            if target is None:
                section, term, presence = elsewhere.get(name, (None, None, ""))
                node_kind = "other" if section else "unresolved"
                # A biomarker on a step's own term is that pool measured in a fluid (serum 7-dehydrocholesterol,
                # urinary phenylpyruvate): on the term, a link to it would be the step raising itself, or a second
                # node for another step's entity (G3.4c). It takes a local id; DisMech's term stays in its name.
                if term and term[0] in on_term:
                    term = None
                if term:
                    (curie, label), kind = term, KIND_OF_PREFIX.get(term[0].split(":")[0], "phenotype")
                else:
                    curie = local.fresh(f"BIOLEAN:{slug}.{section or 'unresolved'}.{snake(name)}")
                    label, kind = name, "phenotype"
                target = Node(names.fresh("o_" + camel(name)), name, kind, curie,
                              entity(kind, curie, label), node_kind, presence=presence)
                others.append(target)
                by_name[name] = target
            candidates, other_refs = [], []
            for ev in link.get("evidence") or []:
                ref = str(ev.get("reference") or "").strip()
                match = re.fullmatch(r"PMID:\s*(\d+)", ref)
                if match:
                    said = str(ev.get("supports"))
                    if said not in POLARITY:
                        raise ValueError(f"{source_file}: {source.name} -> {name}: PMID {match.group(1)} "
                                         f"has supports: {said}; only {', '.join(POLARITY)} are read")
                    candidates.append((int(match.group(1)), POLARITY[said], str(ev.get("snippet") or "")))
                elif ref:
                    other_refs.append(ref)
            ident = names.fresh(f"{source.ident[2:]}__{target.ident[2:]}")
            links.append(Link(ident, source, target, str(link.get("causal_link_type") or ""),
                              candidates, other_refs))
    return Skeleton(slug, source_file, disease, steps, symptoms, others, genes, links, genes_without_id)


def render(sk: Skeleton, source: str) -> str:
    stats = sk.stats()
    out = [
        "import BioLean.Lib.Diseases.Skeleton",
        "",
        f"/-! Generated from DisMech `{sk.source_file}` ({source}) by",
        "`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are",
        "DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are",
        "unsigned and carry no belief; the cited papers are candidates, not evidence. -/",
        "",
        "set_option maxRecDepth 4096",
        "",
        f"namespace BioLean.Diseases.{module_name(sk.slug)}",
        "open BioLean.Disease",
        "",
        "/-! ## Steps -/",
        "",
    ]
    for node in sk.steps:
        out.append(f"def {node.ident} : Entity .{node.kind} := {node.lean}")
    out += ["", "/-! ## Symptoms and other link targets -/", ""]
    for node in sk.symptoms + sk.others:
        out.append(f"def {node.ident} : Entity .{node.kind} := {node.lean}")
    out += ["", "/-! ## Genes -/", ""]
    for ident, curie, label in sk.genes:
        out.append(f"def {ident} : Entity .gene := ⟨{lean_str(curie)}, {lean_str(label)}⟩")

    out += ["", "/-! ## The skeleton -/", "", "def steps : List Step := ["]
    rows = []
    for node in sk.steps:
        notes = ", ".join(
            "{ " + f"slot := {lean_str(slot)}, curie := {lean_str(curie)}, label := {lean_str(label)}"
            + (f", modifier := {lean_str(mod)}" if mod else "") + " }"
            for slot, curie, label, mod in node.annotations
        )
        rows.append(
            f"  {{ name := {lean_str(node.name)}, target := {node.target}, curie := {node.ident}.curie,\n"
            f"    grounding := .{node.grounding}, annotations := [{notes}] }}"
        )
    out += [",\n".join(rows), "]", "", "def links : List UnsignedLink := ["]
    rows = []
    for link in sk.links:
        row = (f"  {{ id := {lean_str(link.ident)}, agent := {link.source.ident}, "
               f"target := {link.target.target}, targetKind := .{link.target.node_kind}")
        if link.link_type:
            row += f", linkType := {lean_str(link.link_type)}"
        if link.candidates:
            row += ",\n    candidates := [\n" + ",\n".join(
                f"      {{ pmid := {pmid}, polarity := .{polarity}, snippet := {lean_str(snippet)} }}"
                for pmid, polarity, snippet in link.candidates) + "]"
        if link.other_refs:
            row += ",\n    otherRefs := [" + ", ".join(lean_str(r) for r in link.other_refs) + "]"
        rows.append(row + " }")
    out += [",\n".join(rows), "]", ""]

    def names_list(idents: list[str]) -> str:
        return "[" + ", ".join(idents) + "]"

    out += [
        "def skeleton : Skeleton where",
        f"  disease := ⟨{lean_str(sk.disease[0])}, {lean_str(sk.disease[1])}⟩",
        f"  source := {lean_str(f'DisMech {sk.source_file}, {source}')}",
        "  steps := steps",
        f"  symptoms := {names_list([n.ident for n in sk.symptoms])}",
        f"  genes := {names_list([g[0] for g in sk.genes])}",
        "  links := links",
        "",
        "-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.",
        "#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,",
        "    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,",
        "    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==",
        f"  ({stats['steps']}, {stats['grounded']}, {stats['local_no_term']}, {stats['local_several_terms']}, "
        f"{stats['local_undirected_term']}, {stats['local_related_term']}, {stats['shared_ids']}, {stats['symptoms']}, "
        f"{stats['local_symptoms']}, {stats['genes']})",
        "#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,",
        "    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==",
        f"  ({stats['links']}, {stats['links_to_step']}, {stats['links_to_symptom']}, {stats['links_to_other']}, "
        f"{stats['links_unresolved']}, {stats['candidates']}, {stats['links_without_candidate']})",
        "-- Each step's recorded id is its entity's id.",
        "#guard skeleton.steps.all fun s => s.curie == match s.target with",
        "  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie",
        "  | .site e => e.curie | .disease e => e.curie",
        "",
        f"end BioLean.Diseases.{module_name(sk.slug)}",
        "",
    ]
    return "\n".join(out)


def pinned_diseases() -> list[tuple[str, str, str]]:
    """(slug, size, DisMech file) for the pinned diseases: every large one with a file, ten small by category
    from `small.tsv`, then the `SMALL_ADDED` ones."""
    picked: list[tuple[str, str, str]] = []
    with (DISEASES_DIR / "large.tsv").open(encoding="utf-8") as fh:
        for row in csv.DictReader(fh, delimiter="\t"):
            if row["dismech_file"]:
                picked.append((row["slug"], "large", row["dismech_file"]))
    left, seen = dict(SMALL_PICK), {p[2] for p in picked}
    with (DISEASES_DIR / "small.tsv").open(encoding="utf-8") as fh:
        small = list(csv.DictReader(fh, delimiter="\t"))
    first_alevel = next(i for i, row in enumerate(small) if row["category"] == "alevel")
    for row in (*small[:first_alevel], *SWAPPED_OUT_SKELETONS, *small[first_alevel:]):
        if row["dismech_file"] and row["dismech_file"] not in seen and left.get(row["category"], 0) > 0:
            left[row["category"]] -= 1
            seen.add(row["dismech_file"])
            picked.append((row["slug"], "small", row["dismech_file"]))
    by_slug = {row["slug"]: row for row in small}
    picked += [(slug, "small", by_slug[slug]["dismech_file"]) for slug in SMALL_ADDED]
    return picked


def compiles(path: Path) -> bool:
    env = dict(os.environ, LEAN_NUM_THREADS=os.environ.get("LEAN_NUM_THREADS", "2"))
    result = subprocess.run(["lake", "env", "lean", str(path)], cwd=REPO_ROOT, env=env,
                            capture_output=True, text=True)
    if result.returncode != 0:
        print(f"  does not compile: {path.name}\n{(result.stdout + result.stderr)[:2000]}", file=sys.stderr)
    return result.returncode == 0


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--file", type=Path, help="one DisMech YAML, in place of the pinned diseases")
    parser.add_argument("--slug", help="with --file: the disease slug (default: from the file name)")
    parser.add_argument("--out", type=Path, help="with --file: where to write the Lean module")
    parser.add_argument("--cache-dir", type=Path, default=DEFAULT_CACHE_DIR)
    parser.add_argument("--compile", action="store_true", help="compile each module and record the result")
    args = parser.parse_args()

    if args.file:
        slug = args.slug or snake(args.file.stem)
        sk = convert(yaml.safe_load(args.file.read_text(encoding="utf-8")), slug, args.file.name)
        out = (args.out or LEAN_DIR / f"{module_name(slug)}.lean").resolve()  # compiles() runs in REPO_ROOT
        out.write_text(render(sk, "local file"), encoding="utf-8")
        print(f"{out}: {sk.stats()}")
        if args.compile:
            subprocess.run(["lake", "build", "BioLean.Lib.Diseases.Skeleton"], cwd=REPO_ROOT, check=True)
            if not compiles(out):
                raise SystemExit(1)
        return

    old = {}
    if STATS_PATH.exists():
        with STATS_PATH.open(encoding="utf-8") as fh:
            old = {row["slug"]: row for row in csv.DictReader(fh, delimiter="\t")}
    if args.compile:
        subprocess.run(["lake", "build", "BioLean.Lib.Diseases.Skeleton"], cwd=REPO_ROOT, check=True)

    rows = []
    for slug, size, dismech_file in pinned_diseases():
        path = fetch_to_cache(f"{DISMECH_RAW_BASE}/{dismech_file}", args.cache_dir / "dismech" / dismech_file)
        sk = convert(yaml.safe_load(path.read_text(encoding="utf-8")), slug, dismech_file)
        out = LEAN_DIR / f"{module_name(slug)}.lean"
        text = render(sk, f"commit {DISMECH_COMMIT[:7]}")
        changed = not out.exists() or out.read_text(encoding="utf-8") != text
        out.write_text(text, encoding="utf-8")
        if args.compile:
            done = "yes" if compiles(out) else "no"
        else:
            done = "not_run" if changed else old.get(slug, {}).get("compiles", "not_run")
        rows.append({"slug": slug, "size": size, "dismech_file": dismech_file,
                     "module": f"BioLean.Lib.Diseases.{module_name(slug)}", **sk.stats(), "compiles": done})

    with STATS_PATH.open("w", encoding="utf-8", newline="") as fh:
        writer = csv.DictWriter(fh, fieldnames=STATS_COLUMNS, delimiter="\t", lineterminator="\n")
        writer.writeheader()
        writer.writerows(rows)

    total = Counter()
    for row in rows:
        total.update({k: v for k, v in row.items() if isinstance(v, int)})
    local = sum(total[k] for k in ("local_no_term", "local_several_terms", "local_undirected_term", "local_related_term"))
    print(f"{len(rows)} diseases, {total['steps']} steps, {total['links']} links")
    print(f"steps with a local id: {local} of {total['steps']} ({total['local_no_term']} no term, "
          f"{total['local_several_terms']} several terms, {total['local_undirected_term']} one undirected term, "
          f"{total['local_related_term']} one related term)")
    if args.compile:
        print(f"modules that compile: {sum(r['compiles'] == 'yes' for r in rows)} of {len(rows)}")


if __name__ == "__main__":
    main()
