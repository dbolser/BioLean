"""G3.12f: a skeleton disease's DisMech links as a links file for the evidence search.

Builds `data/evidence/<slug>_links.json` (the format `scripts/evidence/link_evidence.py` reads, as
G3.12d's aHUS file) from the disease's DisMech file at the pinned commit, through the same
`convert` as `dismech_skeleton.py`, so the names match the Lean skeleton.

Each DisMech link reads "agent raises target". The Lean claim is on the skeleton's entities, and a
step named for a loss often carries the normal term (DisMech's `modifier: DECREASED` on the step's
own term: "Impaired Thrombin Generation" is GO's blood coagulation). Such an end is flipped, so the
claim's sign is "raises" with an even number of flipped ends and "lowers" with one.

`meaning` (what the quote must say) is written from the step names; read it and rewrite any that
read badly. A rerun keeps each link's `target`, `meaning` and `effect` (what the quotes were checked against) from the
existing file (a target narrowed by hand to its HPO term, as MS's hypoesthesia, G3.17g-a-next-2-ms-genes-c-next-b), so hand edits survive and a regrounded step changes only the Lean claim. A link marked `"hand": true`
(one DisMech lacks, such as G3.15m's impaired ossification straight to short stature) is kept unchanged.
DisMech's cited PMIDs (supporting) are the link's `seed_pmids`, then its `HAND_SEEDS`; a rerun also keeps the seeds
and `seed_sentences` the file already has (`scripts/evidence/links_file.py`), such as those `sentence_search.py seed`
spliced in (G3.28-b), and the file's indent. `need` is G3's bar (2 for a large disease, 1 for a small one).
The generated `_about` says what the file is; what later tasks did to it goes in `_notes`, which a rerun keeps, as it
keeps any Lean import added by hand (a symptom-entities module, G3.21a-e) (G3.28-d). The script rewrites only a file whose `_about` names it as the writer (`OWN`): Parkinson's program 12 file
and atypical HUS's G3.12d file were written by hand before it existed, and a rerun would lose their links.

    uv run python scripts/diseases/skeleton_links.py hemophilia_a
"""
from __future__ import annotations

import argparse
import json
import re
import sys
from pathlib import Path

import yaml

sys.path.insert(0, str(Path(__file__).resolve().parent))
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "evidence"))
import links_file as lf  # noqa: E402
from build_disease_data import DEFAULT_CACHE_DIR, DISMECH_RAW_BASE, REPO_ROOT, fetch_to_cache  # noqa: E402
from dismech_skeleton import Node, Skeleton, convert, module_name, pinned_diseases  # noqa: E402

EVIDENCE_DIR = REPO_ROOT / "data" / "evidence"
LARGE = REPO_ROOT / "data" / "diseases" / "large.tsv"


def need(slug: str) -> int:
    """Sound papers a link needs: 2 for a large disease, 1 for a small one (G3's bar)."""
    return 2 if slug in {line.split("\t", 1)[0] for line in LARGE.read_text(encoding="utf-8").splitlines()[1:]} else 1


LOSS = re.compile(r"\b(dysfunction|resistance|impaired|deficien\w*|defective|loss|failure)\b", re.I)
LOW = re.compile(r"\b(reduced|low|lower|decreased|absent)\b|" + LOSS.pattern, re.I)
# Local steps whose name is the normal function their disease lowers (DisMech marks its process DECREASED), checked by
# hand across every pinned DisMech file (PR 122): every other local step is named for the disease state.
NAMED_FOR_FUNCTION = frozenset({
    "Insulin-Stimulated Adipocyte Fatty Acid Uptake via FATP1",  # type 2 diabetes
    "SIRT1-Mediated NAD+ Signaling and Protective Deacetylation",  # asthma: "exerts protective effects" (G3.8n)
    # Gaucher: alpha-synuclein turnover, which GCase loss lowers (its term, sphingolipid catabolism, is DECREASED);
    # local since G3.4b, when a person judged that term another step's (data/diseases/step_terms.tsv)
    "GBA1-Associated Alpha-Synuclein Proteostasis",
    # colorectal: the hand step H1 (data/diseases/joins/hand_steps.tsv, G3.26-b), a GO process the cancer loses; it is
    # never a skeleton node, but it roots chains, so tests/test_skeleton_links.py reads its sign from here
    "Mismatch Repair",
})


def flipped(node: Node) -> bool:
    """A step whose entity is the normal function while the step is its loss (or disorder).

    For an ontology term, two ways to tell (G3.12f, G3.8i): DisMech marks the step's own term DECREASED
    ("Impaired Thrombin Generation" is GO's blood coagulation); or the step's name says a loss its term's label does
    not ("Beta Cell Dysfunction" is insulin secretion). A term DisMech marks only DYSREGULATED or ABNORMAL gives no
    direction, so its step is local (`dismech_skeleton.UNDIRECTED`): "Chronic Hyperglycemia" is no longer glucose
    homeostasis lowered, nor "Blood-brain barrier dysfunction" extracellular matrix organization (PR 132 review). Nor is a
    term a person judged a related process, not the step (`data/diseases/step_terms.tsv`, G3.4b): "Dopaminergic Neuron
    Loss" is not dopamine biosynthesis lowered. A local (BIOLEAN) step's entity is its own name, which DisMech writes as the disease
    state ("Cardiomyocyte Mitochondrial Injury", "FXN GAA Repeat Expansion and Epigenetic Silencing"), so it is
    flipped only when that name is the normal function the disease loses (`NAMED_FOR_FUNCTION`). Guessing this
    from a DECREASED process and no loss word misread 14 of 15 such steps (PR 122 review); a new one shows up
    as a chain whose sign reads wrong (tests/test_skeleton_links.py)."""
    if node.node_kind == "other":  # a biomarker DisMech says is low in the disease ("Cortisol", presence DECREASED),
        # unless its name already says so ("Reduced acid alpha-mannosidase activity")
        return node.presence.upper() == "DECREASED" and not LOW.search(node.name)
    if node.node_kind != "step":
        return False
    base = node.curie.split("&", 1)[0]
    mods = {(curie, modifier) for _, curie, _, modifier in node.annotations}
    if base.startswith("BIOLEAN:"):
        return node.name in NAMED_FOR_FUNCTION
    if (base, "DECREASED") in mods:
        return True
    if (base, "INCREASED") in mods:  # DisMech says the term itself rises ("Neuronal Loss" is cell death, INCREASED)
        return False
    return bool(LOSS.search(node.name)) and not LOSS.search(label_of(node))


def named_for_function(node: Node) -> bool:
    """A flipped end whose name says the function or quantity, not its loss (a local step, a low biomarker): the
    claim's sign already reads in name terms."""
    return flipped(node) and (node.curie.startswith("BIOLEAN:") or node.node_kind == "other")


def label_of(node: Node) -> str:
    m = re.search(r'⟨"[^"]*", "((?:[^"\\]|\\.)*)"⟩', node.lean)
    return m[1] if m else node.name


def text_of(node: Node) -> str:
    """How an end reads in the claim's text: the step's name, or the term's label where the entity is the
    term itself (a flipped step, whose name says the loss; a symptom)."""
    label = label_of(node)
    if flipped(node):
        return label
    return (node.name if node.node_kind == "step" else label).lower()


# Papers a person found by Europe PMC sentence search, read after DisMech's (G3.12n). New hand seeds need no entry:
# `sentence_search.py seed` writes them (and their sentences) into the links file, and a rerun keeps them (G3.28-b).
HAND_SEEDS: dict[str, dict[str, list[str]]] = {
    "sickle_cell_disease": {"vasoOcclusion__chestPain": ["1869989", "1672922", "7637747"]},
    # PubMed abstract sentence search (Europe PMC down), G3.15ac
    "rett_syndrome": {
        "reducedSynapseAndDendriticSpineDensity__autisticBehavior": ["41742408", "34781058", "32332993", "33550075", "23483716"],
        "alteredNeuronalCalciumSignalingAndElectrophysiology__bruxism": ["38829611", "11874505", "25889171", "26022906", "23794697"],
        "dysregulatedNeuronalGeneExpression__reducedNeuronalSomaSize": ["16446138", "27781091"],
        "reducedNeuronalSomaSize__secondaryMicrocephaly": ["25792865", "42360756",
                                                         # PMC full-text sentence search, G3.15ag
                                                         "23659895", "36253345", "31284522", "36430969", "25595448", "33840455"],
    },
    # G3.15p-gaucher-next-c: the top Europe PMC hits of a proximity query (not read by a person)
    "gaucher_disease": {"boneInfarction__bonePain": ["42304509", "36327675", "37240780", "41546876",
                                                     # PMC full-text sentence search, any disease (read), G3.15p-gaucher-next-e
                                                     "34527914", "38929247", "40590912", "40951170", "34805213",
                                                     "37223189"]},
    # G3.12r-g: PMC full-text sentence search (`sentence_search.py`), read: neutrophil-protease tissue destruction
    # named as the cause of airway remodeling (COPD reviews 42397467, 41124071, 41890745; CF 31756380; 40174958)
    "cystic_fibrosis": {"neutrophilElastaseMediatedTissueInjury__airwayRemodeling": [
        "42397467", "41124071", "41890745", "31756380", "40174958"]},
    # G3.15p-friedreich-next: Friedreich ataxia sentences naming ataxia itself (30286776: "ataxia is mostly due to loss
    # of ... dorsal root ganglia", "cerebellar ataxia, due to atrophy of the dentate nucleus"; 32826895) and dysarthria
    # (26338206), found by reading the seeds the Ready task named.
    "friedreich_ataxia": {
        "dorsalRootGanglionSensoryNeuronopathy__progressiveGaitAndLimbAtaxia": ["30286776", "32826895"],
        "dentateNucleusAndSpinocerebellarTractDegeneration__progressiveGaitAndLimbAtaxia": ["30286776", "32826895"],
        "dentateNucleusAndSpinocerebellarTractDegeneration__dysarthria": ["26338206", "42878077"],
        # G3.15p-friedreich-next-b: 38642239 (a Friedreich ataxia cognition study's introduction), "Weakness, absent
        # lower limb reflexes, impaired vibration sense and proprioception reflect associated degeneration of dorsal
        # root ganglion, ...", found by a PMC full-text sentence search; both are exact HPO wordings (D5).
        "dorsalRootGanglionSensoryNeuronopathy__areflexiaOfLowerLimbs": ["38642239"],
        "dorsalRootGanglionSensoryNeuronopathy__impairedVibratorySensation": ["38642239"],
    },
}


COMPOUND = re.compile(r"\b(and|with)\b", re.I)


def compound_clause(agent: str, target: str, local: tuple[bool, bool] = (False, False)) -> str:
    """For a local step whose name joins several things ("Coronary Endothelial Injury and Subendothelial LDL
    Retention"), the default meaning says that a quote naming one of them names the step: no sentence says such a
    name whole, and the checkers turned down sound quotes for missing half of it (G3.21a-d-i-t-d-a-a-a,
    G3.21a-d-i-t-d-a-a-c). `local` says which ends are local (BIOLEAN) steps, whose entity is the name itself; a
    symptom, a biomarker or a step grounded to one ontology term is that term, so naming part of its label does not
    name it ("Bladder and Bowel Dysfunction" is neurogenic bladder). Empty when no such end is compound."""
    ends = [(name, role) for name, role, ok in ((agent, "first", local[0]), (target, "second", local[1]))
            if ok and COMPOUND.search(name)]
    if not ends:
        return ""
    names = " and ".join(f'"{name}"' for name, _ in ends)
    which = "the first" if len(ends) == 1 and ends[0][1] == "first" else "the second" if len(ends) == 1 else "each end"
    return (f" {names} {'joins' if len(ends) == 1 else 'each join'} several things with \"and\" or \"with\": for "
            f"{which}, a quote that names any one of them names it, and the others need not appear.")


def local_step(node: Node) -> bool:
    """A step whose entity is its own DisMech name (BIOLEAN), not a grounded term (`compound_clause`)."""
    return node.node_kind == "step" and node.curie.startswith("BIOLEAN:")


def meaning(disease: str, agent: str, target: str, effect: str = "raises",
            local: tuple[bool, bool] = (False, False)) -> str:
    if effect == "lowers":
        return (f"In {disease}, {agent.lower()} lowers {target.lower()}. The quote must name both and say that the "
                f"first lowers, suppresses or protects against the second (in this disease or in general)."
                + compound_clause(agent, target, local))
    return (f"In {disease}, {agent.lower()} leads to {target.lower()}. The quote must name both and say that the "
            f"first causes or raises the second (in this disease or in general)." + compound_clause(agent, target, local))


OWN = "Written by scripts/diseases/skeleton_links.py"


def links_file(sk: Skeleton, old: dict[str, dict] | None = None, top: dict | None = None) -> dict:
    """The links file for `sk`, keeping hand edits from `old` (the file's links, by id) and from `top` (the file's
    own fields): its `_notes` and its extra Lean imports."""
    old, top = old or {}, top or {}
    disease = sk.disease[1]
    links = []
    for link in sk.links:
        neg = flipped(link.source) != flipped(link.target)
        effect = "lowers" if neg else "raises"
        name = "st_" + link.ident.replace("__", "_")
        # in step-name terms: DisMech's links say "causes", so "raises", unless an end is named for the
        # normal function its step loses (FATP1 uptake; PR 111 review) or protects with (SIRT1, G3.8n)
        named = "lowers" if named_for_function(link.source) != named_for_function(link.target) else "raises"
        links.append(lf.keep_seeds({
            "id": link.ident,
            "agent": link.source.name,
            "effect": old.get(link.ident, {}).get("effect") or named,
            "target": old.get(link.ident, {}).get("target") or link.target.name,
            "meaning": old.get(link.ident, {}).get("meaning")
            or meaning(disease, link.source.name, link.target.name, named,
                       (local_step(link.source), local_step(link.target))),
            "seed_pmids": list(dict.fromkeys([str(p) for p, polarity, _ in link.candidates if polarity == "supports"]
                                             + HAND_SEEDS.get(sk.slug, {}).get(link.ident, []))),
            "lean": {
                "name": name,
                "text": f"{text_of(link.source)} {effect} {text_of(link.target)}",
                "claim": f".effect {link.source.ident} .{'neg' if neg else 'pos'} ({link.target.target})",
            },
            "need": need(sk.slug),
        }, old.get(link.ident)))
    # hand links (`"hand": true`, G3.15m): a link DisMech lacks, written into the file by hand; kept as they are
    hand = [x for x in old.values() if x.get("hand") and x["id"] not in {y["id"] for y in links}]
    module = f"BioLean.Lib.Diseases.{module_name(sk.slug)}"
    about = (f"The {len(links)} DisMech links of {disease} ({module.replace('.', '/')}.lean), each as DisMech "
             "states it (agent raises target, by step name) for the search, and as a signed claim on the "
             "skeleton's entities for Lean (a step DisMech marks DECREASED on its own term flips the sign). "
             f"{OWN}; `meaning` may be edited by hand. Seeds are "
             f"DisMech's own cited PMIDs (rule 4). {need(sk.slug)} sound paper(s) a link (G3's bar)."
             + (f" Then {len(hand)} hand links (`hand`), which DisMech lacks." if hand else ""))
    return {
        "_about": about,
        **({"_notes": top["_notes"]} if top.get("_notes") else {}),
        "context": disease,
        "lean": {"imports": list(dict.fromkeys(["BioLean", module, *top.get("lean", {}).get("imports", [])])),
                 "namespace": f"BioLean.Diseases.{module_name(sk.slug)}"},
        "links": links + hand,
    }


def load(slug: str, cache_dir: Path = DEFAULT_CACHE_DIR) -> Skeleton:
    files = {s: f for s, _, f in pinned_diseases()}
    if slug not in files:
        raise SystemExit(f"{slug}: not a pinned disease (dismech_skeleton.pinned_diseases)")
    path = fetch_to_cache(f"{DISMECH_RAW_BASE}/{files[slug]}", cache_dir / "dismech" / files[slug])
    return convert(yaml.safe_load(path.read_text(encoding="utf-8")), slug, files[slug])


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("slug")
    parser.add_argument("--out", type=Path, help="default: data/evidence/<slug>_links.json")
    parser.add_argument("--cache-dir", type=Path, default=DEFAULT_CACHE_DIR)
    args = parser.parse_args()
    out = args.out or EVIDENCE_DIR / f"{args.slug}_links.json"
    old = json.loads(out.read_text(encoding="utf-8")) if out.exists() else {}
    if old and OWN not in old.get("_about", ""):
        raise SystemExit(f"{out}: its _about does not name this script as its writer; not rewriting it "
                         "(give --out for a fresh copy)")
    data = links_file(load(args.slug, args.cache_dir), lf.read(out), old)
    lf.write(out, data)
    print(f"{out}: {len(data['links'])} links, {sum(1 for x in data['links'] if x['seed_pmids'])} with seeds, "
          f"{sum(1 for x in data['links'] if '.neg' in x['lean']['claim'])} lowers")


if __name__ == "__main__":
    main()
