"""Render the Parkinson's chain statements for Lean (program 12).

Reads the sound quotes from data/stress/12/chain/marks.tsv (our own search) and
data/stress/12/e1/marks.tsv (DisMech's quotes that passed the check), and writes
BioLean/Stress/Parkinsons/Statements.lean. Only quotes marked sound are used.

Run: python scripts/stress/parkinsons_render.py
"""
import csv
import json
from pathlib import Path

ROOT = Path(__file__).parents[2]
DATA = ROOT / "data/stress/12"
OUT = ROOT / "BioLean/Stress/Parkinsons/Statements.lean"

KIND = {"human": ".observational", "animal": ".mechanistic", "cell": ".inVitro",
        "review": ".review", "other": ".review"}

# (Lean name, text, claim, where the quotes come from). A source is a link id in
# chain/marks.tsv, a (DisMech source, target) pair in e1/marks.tsv, or a list of both.
# A paper found by both routes is entered once.
LINKS = [
    ("trafficking_autophagy", "vesicle trafficking supports autophagy",
     ".effect vesicleTransport .pos (.process autophagy)", "L3"),
    ("autophagy_aggregation", "autophagy lowers alpha-synuclein aggregation",
     ".effect autophagy .neg (.process inclusionAssembly)", "L4"),
    ("aggregation_inflammation", "alpha-synuclein aggregation raises neuroinflammation",
     ".effect inclusionAssembly .pos (.process neuroinflammation)",
     [("Alpha-Synuclein Aggregation", "Neuroinflammation"), "M1"]),
    ("inflammation_neuronLoss", "neuroinflammation raises dopaminergic neuron loss",
     ".effect neuroinflammation .pos (.phenotype nigralNeuronLoss)",
     [("Neuroinflammation", "Dopaminergic Neuron Loss"), "M2"]),
    ("neuronLoss_dopamine", "dopaminergic neuron loss lowers striatal dopamine signalling",
     ".effect nigralNeuronLoss .neg (.process striatalDopamine)",
     [("Dopaminergic Neuron Loss", "Striatal Dopamine Deficiency"), "M3"]),
    ("dopamine_circuit", "striatal dopamine signalling prevents basal ganglia circuit dysfunction",
     ".effect striatalDopamine .neg (.phenotype circuitDysfunction)",
     [("Striatal Dopamine Deficiency", "Basal Ganglia Circuit Dysfunction"), "M4"]),
    ("circuit_bradykinesia", "basal ganglia circuit dysfunction raises bradykinesia",
     ".effect circuitDysfunction .pos (.phenotype bradykinesia)", "L8a"),
    ("circuit_rigidity", "basal ganglia circuit dysfunction raises rigidity",
     ".effect circuitDysfunction .pos (.phenotype rigidity)", "L8b"),
    ("circuit_tremor", "basal ganglia circuit dysfunction raises resting tremor",
     ".effect circuitDysfunction .pos (.phenotype restingTremor)", "L8c"),
    ("circuit_instability", "basal ganglia circuit dysfunction raises postural instability",
     ".effect circuitDysfunction .pos (.phenotype posturalInstability)", "L8d"),
    ("stress_mitochondria", "oxidative stress lowers mitochondrial respiration",
     ".effect oxidativeStress .neg (.process oxPhos)", "L1"),
    ("mitochondria_vesicles", "mitochondrial respiration supports the synaptic vesicle cycle",
     ".effect oxPhos .pos (.process synapticVesicleCycle)", "L2"),
]


def lstr(text):
    return '"' + " ".join(text.split()).replace("\\", "\\\\").replace('"', "'") + '"'


def rows(path):
    return list(csv.DictReader(open(path, encoding="utf-8"), delimiter="\t"))


def main():
    chain = [r for r in rows(DATA / "chain/marks.tsv") if r["sound"] == "yes"]
    e1 = [r for r in rows(DATA / "e1/marks.tsv") if r["sound"] == "yes"]
    items = {i["id"]: i for i in json.loads((DATA / "e1/items.json").read_text(encoding="utf-8"))}
    papers = json.loads((DATA / "e1/papers.json").read_text(encoding="utf-8"))
    out = ["import BioLean", "import BioLean.Stress.Parkinsons.Entities", "",
           "/-! Rendered from `data/stress/12/chain/marks.tsv` and `data/stress/12/e1/marks.tsv` by",
           "`scripts/stress/parkinsons_render.py`. Do not edit by hand. Only quotes marked sound are",
           "used; each note is the quote, found in the cited paper. -/", "",
           "namespace BioLean.Stress.Parkinsons", ""]
    total = 0
    for name, text, claim, source in LINKS:
        evidence = []
        for src in source if isinstance(source, list) else [source]:
            if isinstance(src, str):
                evidence += [(r["pmid"], r["year"], KIND[r["study_type"]],
                              "refutes" if r["stance"] == "oppose" else "supports", r["quote"])
                             for r in chain if r["link"] == src]
                continue
            for r in e1:
                if (r["source"], r["target"]) != src:
                    continue
                paper = papers[r["pmid"]]
                kind = ".review" if "Review" in paper["types"] else ".observational"
                evidence.append((r["pmid"], paper["year"], kind,
                                 "supports" if r["supports"] == "SUPPORT" else "refutes", items[r["id"]]["quote"]))
        seen = set()
        evidence = [e for e in evidence if not (e[0] in seen or seen.add(e[0]))]
        assert evidence, name
        evidence.sort(key=lambda e: (int(e[1]), int(e[0])))
        total += len(evidence)
        lines = ",\n".join(
            f"    {{ pmid := {p}, year := {y}, kind := {k}, polarity := .{pol}, note := {lstr(q)} }}"
            for p, y, k, pol, q in evidence)
        out += [f"def {name} : Statement where", f"  id := {lstr(name)}", f"  text := {lstr(text)}",
                f"  claim := {claim}", "  evidence := [", lines, "  ]", ""]
    out += ["end BioLean.Stress.Parkinsons"]
    OUT.write_text("\n".join(out) + "\n", encoding="utf-8")
    print(f"{len(LINKS)} statements, {total} evidence items -> {OUT.relative_to(ROOT)}")


if __name__ == "__main__":
    main()
