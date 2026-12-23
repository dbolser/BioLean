"""G3.16a, b: the DisMech step links that would cover Parkinson's uncovered steps, as a links file.

Parkinson's model is program 12's hand-built chain (`BioLean/Stress/Parkinsons`), not the DisMech skeleton, so the
skeleton's links cannot be searched as they stand (as `skeleton_links.py` does for type 2 diabetes): an end that is
already a model step must be the model's entity, or the new statements never chain onto the stated ones. This script
takes the links `stepout_imports.py` found on each uncovered step's shortest path (`fills_steps` set in
`data/evidence/parkinsons/stepout_imports.tsv`), G3.16b's 5 upstream links on the REM sleep and baroreflex chains, and
2 hand-written symptom links that end those chains at a checklist symptom, and writes:

* `data/evidence/parkinsons_step_links.json`, the links file for `link_evidence.py` (`"need": 2`, DisMech's
  supporting PMIDs as seeds, `checklist` "symptoms" on a link that ends at a checklist symptom);
* `BioLean/Stress/Parkinsons/StepEntities.lean`, one entity per new step, with the skeleton's grounding;
* a mapping row per new step in `data/diseases/mappings/parkinsons.tsv`, so `g3.py` finds it.

Signs: an end is "normal sense" when its entity is the function the step loses (the model's oxidative phosphorylation
for mitochondrial dysfunction; a GO-grounded step named for a failure, as tight junction organization for tight junction
protein loss). A claim reads "lowers" when exactly one end is normal sense. `skeleton_links.flipped` is not used: it
flips local steps named for a dysregulation ("LRRK2 GTPase Domain Dysregulation"), whose local label says the disorder.

    uv run python scripts/diseases/parkinsons_step_links.py
"""
from __future__ import annotations

import csv
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from skeleton_links import label_of, lf, load, meaning  # noqa: E402

ROOT = Path(__file__).resolve().parents[2]
STEPOUT = ROOT / "data" / "evidence" / "parkinsons" / "stepout_imports.tsv"
OUT = ROOT / "data" / "evidence" / "parkinsons_step_links.json"
ENTITIES = ROOT / "BioLean" / "Stress" / "Parkinsons" / "StepEntities.lean"
MAPPING = ROOT / "data" / "diseases" / "mappings" / "parkinsons.tsv"
STEPS = ROOT / "data" / "diseases" / "checklists" / "parkinsons" / "steps.tsv"

# G3.16b: upstream links on the REM sleep and baroreflex chains, which `fills_steps` leaves out.
UPSTREAM = [
    "pontineTegmentalAlphaSynucleinPathology__lossOfDescendingDriveToInhibitoryPremotorNeurons",
    "lossOfDescendingDriveToInhibitoryPremotorNeurons__remSleepMuscleAtoniaLoss",
    "cardiacAndVascularSympatheticNoradrenergicDenervation__deficientNorepinephrineReleaseOnStanding",
    "intermediolateralNucleusPreganglionicNeuronLoss__deficientNorepinephrineReleaseOnStanding",
    "deficientNorepinephrineReleaseOnStanding__failureOfBaroreflexMediatedVasoconstriction",
]

# G3.21a-d-i-t-d-a-a-c-a-a-a-c: DisMech's link into each covered step that has a parent step but no sound link
# in (`g3.py --unlinked-steps`). Pontine pathology to loss of descending drive is in UPSTREAM. Alpha-synuclein
# aggregation to pharyngeal nerve alpha-synuclein pathology (#34) is left out: the step is the agent in a place, so
# papers report where the aggregates are, not one causing the other.
LINKS_IN = [
    "neuroinflammation__complementC3C3aRActivationInDepression",
    "striatalDopamineDeficiency__gutMicrobiomeDysbiosis",
    "striatalDopamineDeficiency__intestinalTightJunctionProteinLoss",
    "entericAlphaSynucleinSeeding__vagalBrainstemAlphaSynucleinPropagation",
    "vagalBrainstemAlphaSynucleinPropagation__pontineTegmentalAlphaSynucleinPathology",
    "alphaSynucleinAggregation__nigralCellularSenescence",
    "reactiveAstrogliosis__bloodBrainBarrierDysfunction",
    "alphaSynucleinAggregation__cardiacAndVascularSympatheticNoradrenergicDenervation",
]
# Their meanings, written by hand before the search (used when the links file holds none).
MEANINGS = {
    "neuroinflammation__complementC3C3aRActivationInDepression":
        "In Parkinson's disease and its animal models, neuroinflammation (activated or reactive microglia or "
        "astrocytes, pro-inflammatory cytokines, inflammasome or NF-kB signalling in the brain) raises complement C3 "
        "or signalling of its fragment C3a through the C3a receptor (C3aR). The quote must name an inflammatory "
        "agent of that kind and C3, C3a or C3aR, and say that the first induces, raises, activates, releases or "
        "drives the second: reactive astrocytes or activated microglia producing or up-regulating C3 counts, in "
        "Parkinson's disease, an animal or cell model of it, or in general. Complement named only beside "
        "inflammation with no direction is not the link; nor is C3 or C3aR causing inflammation, synapse loss or "
        "neuron loss (the reverse or the next step), nor C1q or the membrane attack complex alone.",
    "striatalDopamineDeficiency__gutMicrobiomeDysbiosis":
        "In Parkinson's disease and its animal models, loss of nigrostriatal dopamine (a 6-hydroxydopamine or other "
        "lesion of the nigrostriatal dopaminergic pathway made in the brain, dopaminergic neuron loss, striatal "
        "dopamine depletion) changes the gut microbiome (dysbiosis: altered composition, diversity or abundance of "
        "gut bacteria). The quote must name the central dopaminergic lesion or dopamine loss and the altered gut "
        "microbiota, and say that the first causes, induces, leads to or is followed by the second. A toxin given "
        "by mouth or systemically (rotenone, MPTP, paraquat) is not the agent unless the quote says the dopaminergic "
        "lesion itself changes the microbiota; nor is dysbiosis causing dopamine loss (the reverse), nor a "
        "difference between patients and controls with no cause named.",
    "striatalDopamineDeficiency__intestinalTightJunctionProteinLoss":
        "In Parkinson's disease and its animal models, loss of nigrostriatal dopamine (a 6-hydroxydopamine or other "
        "lesion of the nigrostriatal dopaminergic pathway made in the brain, dopaminergic neuron loss, striatal "
        "dopamine depletion) lowers the tight junction proteins of the intestinal epithelium (ZO-1, occludin, "
        "claudins) or opens the intestinal barrier (raised gut permeability). The quote must name the central "
        "dopaminergic lesion or dopamine loss and the tight junction proteins, the intestinal barrier or gut "
        "permeability, and say that the first causes, induces, leads to or is followed by the loss. A toxin given by "
        "mouth or systemically is not the agent unless the quote says the dopaminergic lesion itself does it; nor "
        "is a leaky gut causing dopamine loss (the reverse).",
    "entericAlphaSynucleinSeeding__vagalBrainstemAlphaSynucleinPropagation":
        "In Parkinson's disease and its animal models, alpha-synuclein pathology in the gut (aggregates or Lewy "
        "pathology in the enteric nervous system, or alpha-synuclein fibrils injected into the gut wall) spreads "
        "along the vagus nerve to the brainstem (the dorsal motor nucleus of the vagus). The quote must name the "
        "gut or enteric alpha-synuclein pathology and its spread through the vagus nerve or to the dorsal motor "
        "nucleus or brainstem, and say that the first spreads, propagates, is transported or leads to the second "
        "(vagotomy preventing the spread counts). Brain pathology with no gut origin named is not the link; nor is "
        "spread from the brain to the gut, nor a statement that vagotomy lowers the risk of Parkinson's disease "
        "with no alpha-synuclein named.",
    "vagalBrainstemAlphaSynucleinPropagation__pontineTegmentalAlphaSynucleinPathology":
        "In Parkinson's disease and its animal models, alpha-synuclein pathology that has reached the lower "
        "brainstem through the vagus nerve (the dorsal motor nucleus of the vagus in the medulla) spreads upward to "
        "the pontine tegmentum (the locus coeruleus, subcoeruleus or coeruleus/subcoeruleus complex, the "
        "sublaterodorsal or pedunculopontine tegmental nuclei). The quote must name the vagal or medullary "
        "alpha-synuclein (or Lewy) pathology and a pontine tegmental site, and say that pathology spreads, "
        "ascends, propagates or progresses from the first to the second (an order in time, first the dorsal motor "
        "nucleus then the locus coeruleus, counts). Pathology found in both sites with no order or direction is not "
        "the link; nor is spread to the substantia nigra or midbrain alone.",
    "alphaSynucleinAggregation__nigralCellularSenescence":
        "In Parkinson's disease and its animal and cell models, aggregated alpha-synuclein (preformed fibrils, "
        "oligomers, aggregates, Lewy pathology, or alpha-synuclein overexpression that produces them) induces "
        "cellular senescence in brain cells (dopaminergic neurons, astrocytes or microglia): senescence markers "
        "such as p21, p16, loss of lamin B1, senescence-associated beta-galactosidase or the senescence-associated "
        "secretory phenotype. The quote must name alpha-synuclein (its aggregates, fibrils, overexpression or "
        "pathology) and cellular senescence or a named senescence marker, and say that the first induces, causes, "
        "triggers or raises the second. Senescence caused by a toxin (paraquat, MPP+, rotenone) with no "
        "alpha-synuclein named is not the link; nor is senescent cells raising alpha-synuclein aggregation (the "
        "reverse), nor ageing as a risk factor.",
    "reactiveAstrogliosis__bloodBrainBarrierDysfunction":
        "In Parkinson's disease and its animal models, reactive astrocytes (reactive astrogliosis, activated or "
        "A1 astrocytes, and what they release, such as VEGF-A or cytokines) damage the blood-brain barrier: loss of "
        "endothelial tight junction proteins, raised permeability or leakage. The quote must name reactive or "
        "activated astrocytes (or astrogliosis) and the blood-brain barrier, and say that the first causes, "
        "induces, drives, mediates or contributes to its disruption, in Parkinson's disease, an animal or cell "
        "model of it, or in general. Astrocytes keeping the barrier intact in health is not the link; nor is "
        "barrier leakage causing astrogliosis (the reverse), nor microglia or pericytes alone.",
    "alphaSynucleinAggregation__cardiacAndVascularSympatheticNoradrenergicDenervation":
        "In Parkinson's disease and its animal models, alpha-synuclein aggregation in sympathetic noradrenergic "
        "neurons (aggregates, Lewy pathology or alpha-synuclein deposition in cardiac sympathetic axons, the "
        "sympathetic ganglia or vascular sympathetic nerves) causes loss of the sympathetic noradrenergic nerves of "
        "the heart or blood vessels (cardiac sympathetic denervation, loss of tyrosine hydroxylase-positive nerve "
        "fibres, myocardial norepinephrine deficiency, reduced MIBG or fluorodopamine uptake). The quote must name "
        "alpha-synuclein aggregates, deposition or Lewy pathology and the sympathetic denervation or noradrenergic "
        "deficiency, and say that the first causes, precedes, heralds, leads to or underlies the second. "
        "Denervation with no alpha-synuclein named is not the link; nor is an association with no direction (both "
        "found in the same patients), nor central neuron loss.",
}

# The labels of the model's normal-sense entities, for the claim's text.
MODEL_LABELS = {"striatalDopamine": "striatal dopaminergic transmission", "oxPhos": "oxidative phosphorylation",
                "autophagy": "autophagy", "synapticVesicleCycle": "synaptic vesicle cycle"}
# Steps already in the model: skeleton ident to (model entity, normal sense).
MODEL_STEPS = {
    "s_dopaminergicNeuronLoss": ("nigralNeuronLoss", False),
    "s_striatalDopamineDeficiency": ("striatalDopamine", True),
    "s_basalGangliaCircuitDysfunction": ("circuitDysfunction", False),
    "s_alphaSynucleinAggregation": ("inclusionAssembly", False),
    "s_mitochondrialDysfunction": ("oxPhos", True),
    "s_neuroinflammation": ("neuroinflammation", False),
    "s_autophagyLysosomePathwayDysfunction": ("autophagy", True),
    "s_oxidativeStress": ("oxidativeStress", False),
    "s_synapticDysfunction": ("synapticVesicleCycle", True),
}
# New steps whose GO grounding is the function the step names the loss of.
NORMAL_SENSE = {
    "s_intestinalTightJunctionProteinLoss",  # tight junction organization
    "s_pp2aPhosphataseActivationFailure",  # protein serine/threonine phosphatase activity
    "s_deficientNorepinephrineReleaseOnStanding",  # norepinephrine secretion
    "s_failureOfBaroreflexMediatedVasoconstriction",  # vasoconstriction in the baroreceptor response
}
# Checklist symptoms the links end at (HPO id to the model's entity). DisMech's dysphagia is oropharyngeal
# (HP:0200136); the checklist's is dysphagia (HP:0002015), its parent.
SYMPTOMS = {
    "p_depression": ("depression", "HP:0000716"), "p_anxiety": ("anxiety", "HP:0000739"),
    "p_hallucinations": ("hallucinations", "HP:0000738"), "p_constipation": ("constipation", "HP:0002019"),
    "p_dysphagia": ("dysphagia", "HP:0002015"),
}
TARGET_OF_KIND = {"process": "process", "phenotype": "phenotype", "function": "activity"}

# G3.16b: the two hand links that end the REM sleep and baroreflex chains at a checklist symptom; G3.16e: one hand link
# that steps over DisMech's intermediate REM step (papers state a sublaterodorsal lesion's outcome, REM sleep without
# atonia, not the lost projection); G3.13e: raphe neuron loss to the model's serotonergic transmission. A hand link ends
# at a checklist symptom (`symptom`), a skeleton step (`target`) or a model entity in its normal sense (`entity`).
HAND = [
    {
        "id": "pontineTegmentalAlphaSynucleinPathology__remSleepMuscleAtoniaLoss",
        "source": "s_pontineTegmentalAlphaSynucleinPathology", "target": "s_remSleepMuscleAtoniaLoss",
        "meaning": "In Parkinson's disease and the synucleinopathies, alpha-synuclein pathology in the dorsal "
                   "pontine tegmentum, above all the sublaterodorsal nucleus (SLD, sublaterodorsal tegmental "
                   "nucleus; in humans the subcoeruleus or coeruleus/subcoeruleus complex, peri-locus coeruleus "
                   "alpha), causes loss of the muscle atonia of REM sleep (REM sleep without atonia, the sign of REM "
                   "sleep behaviour disorder). The quote must name alpha-synuclein pathology (alpha-synucleinopathy, "
                   "alpha-synuclein aggregates or inclusions, Lewy pathology, or alpha-synuclein fibrils or "
                   "preformed fibrils injected there) in the SLD, subcoeruleus or pontine tegmentum, and say that it "
                   "causes, produces or underlies REM sleep without atonia, loss of REM atonia or REM sleep "
                   "behaviour disorder (or RBD-like behaviour in animals). Animal studies count when the pathology "
                   "is alpha-synuclein (fibril injection). A lesion, ablation, silencing, neuron loss or "
                   "degeneration of the SLD with no alpha-synuclein named is not the link; nor is an imaging or "
                   "post-mortem association with no causal word, or damage to the locus coeruleus alone.",
    },
    {
        # G3.13e: as program 12's nigral neuron loss lowers striatal dopamine; the model's anxiety and fatigue links
        # start at serotonergic transmission, so this joins DisMech step 11 to them.
        "id": "serotonergicRapheNeuronLoss__serotonergicTransmission",
        "source": "s_serotonergicRapheNeuronLoss",
        "entity": ("serotonergicTransmission", "process", "Serotonergic synaptic transmission"),
        "meaning": "In Parkinson's disease, loss or degeneration of the serotonergic neurons of the raphe nuclei "
                   "(dorsal and median raphe; their Lewy pathology) lowers serotonergic transmission: less serotonin "
                   "or 5-HIAA, fewer serotonin transporter (SERT) sites or less serotonergic innervation in the "
                   "striatum, cortex, limbic regions or cerebrospinal fluid. The quote must name the raphe neurons "
                   "(their loss, degeneration or pathology) or the loss of serotonergic neurons, and say that it "
                   "causes, produces or underlies reduced serotonin, serotonergic transmission, SERT binding or "
                   "serotonergic innervation (in Parkinson's disease, an animal model, or in general). Reduced SERT "
                   "binding or serotonin with no word about the neurons' loss is not the link; nor is a drug's effect "
                   "on serotonin.",
    },
    {
        "id": "remSleepMuscleAtoniaLoss__sleepDisturbance",
        "source": "s_remSleepMuscleAtoniaLoss", "symptom": ("sleepDisturbance", "Sleep disturbance"),
        "meaning": "In Parkinson's disease, loss of the normal muscle atonia of REM sleep (REM sleep without atonia) "
                   "causes disturbed sleep: dream enactment, REM sleep behaviour disorder, sleep fragmentation or "
                   "injury during sleep. The quote must name the loss of REM atonia (or REM sleep without atonia) and "
                   "a sleep disturbance (REM sleep behaviour disorder counts), and say that the first causes, "
                   "produces or underlies the second. A list of Parkinson's sleep problems alone is not the link.",
    },
    {
        # G3.13i: the checklist's chronic constipation (HP:0012450, under constipation), from the same step as
        # constipation; the quote must say chronic.
        "id": "entericAlphaSynucleinSeeding__chronicConstipation",
        "source": "s_entericAlphaSynucleinSeeding", "symptom": ("chronicConstipation", "Chronic constipation"),
        "meaning": "Alpha-synuclein pathology in the enteric nervous system (alpha-synuclein aggregates or "
                   "inclusions, alpha-synuclein phosphorylated at serine 129, Lewy pathology in enteric neurons, or "
                   "alpha-synuclein fibrils seeded into the gut wall) disturbs gut motility and causes chronic "
                   "constipation in Parkinson's disease. The quote must name enteric, intestinal, colonic or gut "
                   "alpha-synuclein pathology of that kind and chronic constipation (constipation called chronic, "
                   "long-standing or persistent), and say that the first causes, induces, produces or underlies the "
                   "second. Constipation not called chronic or long-lasting is another checklist term, and "
                   "constipation that precedes the motor signs is early onset, not chronic. More alpha-synuclein alone (its "
                   "expression, levels or overexpression) is not the agent. Animal studies count. A list of "
                   "Parkinson's gut symptoms is not the link.",
    },
    {
        "id": "failureOfBaroreflexMediatedVasoconstriction__autonomicDysfunction",
        "source": "s_failureOfBaroreflexMediatedVasoconstriction",
        "symptom": ("autonomicDysfunction", "Abnormal autonomic nervous system physiology"),
        "meaning": "In Parkinson's disease, failure of baroreflex-mediated vasoconstriction (the sympathetic "
                   "vasoconstrictor response to standing or a fall in blood pressure) causes autonomic failure, "
                   "such as neurogenic orthostatic hypotension. The quote must name the baroreflex (or its "
                   "sympathetic vasoconstrictor arm) and an autonomic disorder or orthostatic hypotension, and say "
                   "that the first causes or underlies the second. A list of autonomic features alone is not the link.",
    },
]


# G3.16e: seed papers chosen by hand (on top of DisMech's), for links one paper short after G3.16c.
SEEDS = {
    "pontineTegmentalAlphaSynucleinPathology__remSleepMuscleAtoniaLoss": [
        "33170925", "41548850", "28394031", "28007991", "16688184", "36362177",
        # G3.16f: independent of the Soochow/Shen group. 31816026 (Taguchi 2020, Kyoto): A53T SNCA BAC
        # transgenic mice show REM sleep without atonia and phosphorylated alpha-synuclein in the
        # sublaterodorsal tegmental nucleus. 39095359 (2024): alpha-synuclein PFF into the SLD of GBA
        # L444P mice (same group as Shen, so a second model, not an independent group).
        "31816026", "39095359"],
    # Goldstein's group: cardiac 18F-dopamine or MIBG denervation and plasma norepinephrine in PD with OH.
    "cardiacAndVascularSympatheticNoradrenergicDenervation__deficientNorepinephrineReleaseOnStanding": [
        "11971094", "10979878", "18661549", "16216982", "21762927", "9041100", "25638582"],
    "deficientNorepinephrineReleaseOnStanding__failureOfBaroreflexMediatedVasoconstriction": [
        "33710459", "36507976", "43007525", "16216982", "21762927", "11971094"],
    "failureOfBaroreflexMediatedVasoconstriction__autonomicDysfunction": [
        "33710459", "21762927", "43007525", "36507976", "16216982"],
    # G3.16f: step 36 is the wrong level for PD. The PD cardiovascular autonomic lesion is postganglionic
    # (cardiac sympathetic denervation, MIBG/fluorodopamine); the intermediolateral column (preganglionic) is
    # spared in PD and is the MSA lesion. The baroreflex chain reaches the symptom by the postganglionic route
    # (step 35), so this link is left unsupported (0 sound in 47 papers), not given a hand link.
    "intermediolateralNucleusPreganglionicNeuronLoss__deficientNorepinephrineReleaseOnStanding": ["27061071"],
    # Colitis and gut inflammation raise enteric alpha-synuclein; gut-seeded fibrils cause gut dysfunction.
    "intestinalInflammationAndBarrierDysfunction__entericAlphaSynucleinSeeding": [
        "37284635", "28651250", "31079293", "31123415", "41654526"],
    # G3.13e: DisMech's raphe table (step 11's only citation).
    "serotonergicRapheNeuronLoss__serotonergicTransmission": ["42646502"],
    # G3.13i: constipation's seeds, then the two constipation papers that name it as long-lasting or early.
    "entericAlphaSynucleinSeeding__chronicConstipation": ["32066981", "30774946", "40835100", "41808195", "31255487",
                                                          "20856865", "43030098", "41207395"],
    "entericAlphaSynucleinSeeding__constipation": ["32066981", "30774946", "40835100", "41808195", "31255487",
                                                   "20856865"],
}


def read_tsv(path: Path) -> list[dict[str, str]]:
    with open(path, newline="", encoding="utf-8") as f:
        return list(csv.DictReader(f, delimiter="\t"))


def lean_name(ident: str) -> str:
    return ident.removeprefix("s_")


def end(node) -> tuple[str, str, bool, str]:
    """(Lean entity, target kind, normal sense, text) of a link end."""
    if node.ident in MODEL_STEPS:
        ent, normal = MODEL_STEPS[node.ident]
        kind = "phenotype" if ent in {"nigralNeuronLoss", "circuitDysfunction", "oxidativeStress"} else "process"
        return ent, kind, normal, MODEL_LABELS[ent] if normal else node.name.lower()
    if node.ident in SYMPTOMS:
        return SYMPTOMS[node.ident][0], "phenotype", False, node.name.lower()
    normal = node.ident in NORMAL_SENSE
    return lean_name(node.ident), TARGET_OF_KIND[node.kind], normal, label_of(node) if normal else node.name.lower()


def main() -> None:
    sk = load("parkinsons")
    by_id = {link.ident: link for link in sk.links}
    nodes = {n.ident: n for link in sk.links for n in (link.source, link.target)}
    wanted = [r["link"] for r in read_tsv(STEPOUT) if r["fills_steps"]] + UPSTREAM + LINKS_IN
    old = lf.read(OUT)
    links, new_steps = [], {}
    for ident in wanted:
        link = by_id[ident]
        (a, _, an, at), (t, tk, tn, tt) = end(link.source), end(link.target)
        for node in (link.source, link.target):
            if node.node_kind == "step" and node.ident not in MODEL_STEPS:
                new_steps[node.ident] = node
        neg = an != tn
        links.append(lf.keep_seeds({
            "id": ident,
            **({"checklist": "symptoms"} if link.target.ident in SYMPTOMS else {}),
            "agent": link.source.name, "effect": "raises", "target": link.target.name,
            "meaning": old.get(ident, {}).get("meaning") or MEANINGS.get(ident) or meaning(
                "Parkinson's disease", link.source.name, link.target.name),
            "seed_pmids": list(dict.fromkeys([str(p) for p, pol, _ in link.candidates if pol == "supports"]
                                             + SEEDS.get(ident, []))),
            "lean": {"name": "st_" + ident.replace("__", "_"), "text": f"{at} {'lowers' if neg else 'raises'} {tt}",
                     "claim": f".effect {a} .{'neg' if neg else 'pos'} (.{tk} {t})"},
            "need": 2,
        }, old.get(ident)))
    for h in HAND:
        node = nodes[h["source"]]
        a, _, an, at = end(node)
        if "target" in h:
            tnode = nodes[h["target"]]
            ent, tk, tn, tt = end(tnode)
            label, checklist = tnode.name, {}
        elif "entity" in h:  # a model entity in its normal sense (G3.13e)
            ent, tk, label = h["entity"]
            tn, tt, checklist = True, label.lower(), {}
        else:
            (ent, label), tk, tn, checklist = h["symptom"], "phenotype", False, {"checklist": "symptoms"}
            tt = label.lower()
        neg = an != tn
        links.append(lf.keep_seeds({
            # the names say the disorder, so "raises", except toward a model entity in its normal sense
            "id": h["id"], **checklist, "agent": node.name,
            "effect": "lowers" if "entity" in h and neg else "raises", "target": label,
            "meaning": old.get(h["id"], {}).get("meaning") or h["meaning"], "seed_pmids": SEEDS.get(h["id"], []),
            "lean": {"name": "st_" + h["id"].replace("__", "_"),
                     "text": f"{at} {'lowers' if neg else 'raises'} {tt}",
                     "claim": f".effect {a} .{'neg' if neg else 'pos'} (.{tk} {ent})"},
            "need": 2,
        }, old.get(h["id"])))
    lf.write(OUT, {
        "_about": "G3.16a, b: Parkinson's DisMech step links on each uncovered step's shortest path to a covered step "
                  "or checklist symptom (stepout_imports.tsv, fills_steps), the 5 upstream links on the REM sleep and "
                  "baroreflex chains, 2 hand links ending those chains at a checklist symptom, and G3.16e's hand link "
                  "from pontine pathology to REM atonia loss, and G3.13e's from raphe neuron loss to serotonergic "
                  "transmission. Written by "
                  "scripts/diseases/parkinsons_step_links.py; `meaning` may be edited by hand. Ends that are model "
                  "steps are the model's entities (BioLean/Stress/Parkinsons/Entities.lean); new steps are in "
                  "StepEntities.lean. Seeds are DisMech's cited PMIDs plus G3.16e's hand-picked ones (SEEDS). 2 sound "
                  "papers a link (G3's bar).",
        "context": "Parkinson's disease",
        "lean": {"imports": ["BioLean", "BioLean.Stress.Parkinsons.StepEntities"],
                 "namespace": "BioLean.Stress.Parkinsons"},
        "links": links,
    })

    defs = []
    for ident, node in new_steps.items():
        defs.append(f"def {lean_name(ident)} : Entity .{node.kind} := {node.lean}")
    ENTITIES.write_text("\n".join([
        "import BioLean", "import BioLean.Stress.Parkinsons.SymptomEntities", "",
        "/-! Rendered by `scripts/diseases/parkinsons_step_links.py` from DisMech's Parkinson's skeleton "
        "(`BioLean/Lib/Diseases/Parkinsons.lean`). Do not edit by hand.",
        "The DisMech steps G3.16a, b search links for that program 12's model does not hold, with the skeleton's "
        "grounding. -/", "",
        "namespace BioLean.Stress.Parkinsons", "", *defs, "", "end BioLean.Stress.Parkinsons", "",
    ]), encoding="utf-8")

    index = {r["name"]: r["step_index"] for r in read_tsv(STEPS)}
    rows = read_tsv(MAPPING)
    have = {(r["checklist"], r["item_id"]) for r in rows}
    with open(MAPPING, "a", newline="", encoding="utf-8") as f:
        w = csv.writer(f, delimiter="\t", lineterminator="\n")
        for ident, node in new_steps.items():
            idx = index[node.name]
            if ("steps", idx) not in have:
                # by entity name only: a curie would also match a model entity of the same term (three steps are
                # inclusion body assembly in a context, as alpha-synuclein aggregation is without one)
                w.writerow(["steps", idx, node.name, lean_name(ident), "",
                            f"DisMech step {idx}; G3.16a, b (StepEntities.lean, skeleton grounding {node.curie})"])
    print(f"{OUT.relative_to(ROOT)}: {len(links)} links "
          f"({sum('.neg' in x['lean']['claim'] for x in links)} lowers); {len(new_steps)} new steps")


if __name__ == "__main__":
    main()
