"""G3.15c: place the checklist symptoms a DisMech skeleton lacks under one of its steps, from imports alone.

A small disease's symptoms checklist (HPO) has 46 to 147 terms; its DisMech skeleton names 10 to 54 of them. The
rest have no link, so no search can join them. This script asks which import could write those links (TODO rule 4),
before anyone writes them by hand:

  is_a      HPO's own hierarchy: the missing term has an ancestor or a descendant that a skeleton step already links
            to ("Bone pain" from bone infarction places "Limb pain" there). The new link is its own claim and needs
            its own quote naming the missing term (D5): the relative only says where to look.
  anatomy   HPO's logical definitions (the cross-species phenotype pattern uPheno also uses): the term, or its
            nearest ancestor with one, is defined on an UBERON structure that lies in (is_a or part_of) a step's
            DisMech `locations` term.
  papers    HPO's annotation file cites a PubMed id for the term in this disease (`reference` in the checklist).
  hand      where no import places a term, a person does: one term (`HAND`, G3.12m) or a whole HPO branch under a
            shared step (`HAND_BRANCH`, G3.21a-d-c). A skeleton symptom no link reaches is placed the same way.

`measure` prints one line a disease and writes `data/diseases/joins/symptom_placement.tsv`, one row per missing term.
`links` writes one disease's is_a and anatomy placements as a links file for the evidence search
(`data/evidence/<slug>_symptom_links.json`, the format of `skeleton_links.py`), one link per placing step, and their
entities (`BioLean/Lib/Diseases/<Module>/SymptomEntities.lean`). Seed papers need no search: HPO's cited papers, then
up to 6 of the papers the disease's earlier searches quoted whose title, abstract or open full text names the symptom
(its HPO label or an exact synonym), those quoted for the placing step's own links first. `link_evidence.py` reads
seeds before it searches and stops when they give the bar's sound papers; with `--max-papers 0` it reads the seeds
and never searches. A rerun keeps the file's link order (a new link goes at the end), each link's `meaning`, as `skeleton_links.py`
does, its seeds, cached papers and `seed_sentences` (`scripts/evidence/links_file.py`), so a seed `sentence_search.py
seed` spliced into the file survives (G3.28-b) and the papers later searches quote add none, and the file's `_notes`;
a link a person turned down (`DROPPED`) is not written back. So a rerun that changes nothing rewrites nothing
(G3.43-b-a-d). To give a link fresh cached seeds, delete it from the file and rerun.
`links --ids a,b` rewrites only those links and keeps every other link as the file has it; a rewritten link keeps its
seeds and gains only its new `HAND_SEEDS`, so adding a hand seed moves nothing else (G3.28). With `--new-meaning`
the named links' meanings are written again (after a change to the names a meaning lists). A meaning lists the label
and the exact synonyms that do not widen it: one missing the label's qualifier ("Pulmonary infection" on Recurrent
pneumonia) or naming a term above it is left out (`widens`, G3.12r-l).

    uv run python scripts/diseases/symptom_placement.py measure
    uv run python scripts/diseases/symptom_placement.py links gaucher_disease
    uv run python scripts/diseases/symptom_placement.py links gaucher_disease --ids boneInfarction__fever
    uv run python scripts/diseases/symptom_placement.py links cystic_fibrosis --ids a__b,c__d --new-meaning

hp-base.obo (the checklist's pinned HPO release) and the DisMech files are read from the disease cache and fetched
on first use; uberon-basic.obo from the immunology cache (`import_go.UBERON_URL`).
"""
from __future__ import annotations

import argparse
import csv
import json
import re
import sys
from collections import defaultdict
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "coverage"))
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "immunology"))
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "evidence"))
import build_lists as bl  # noqa: E402
import g3  # noqa: E402
import link_evidence as le  # noqa: E402
import links_file as lf  # noqa: E402
import skeleton_links as sl  # noqa: E402
from build_disease_data import DEFAULT_CACHE_DIR, HPO_OBO_URL, REPO_ROOT, fetch_to_cache  # noqa: E402
from biolean import synonyms  # noqa: E402
from dismech_skeleton import LEAN_DIR, Names, Node, Skeleton, camel, entity, module_name  # noqa: E402
from import_go import UBERON_URL  # noqa: E402

CHECKLISTS = REPO_ROOT / "data" / "diseases" / "checklists"
OUT = REPO_ROOT / "data" / "diseases" / "joins" / "symptom_placement.tsv"
# The small diseases whose lowest share symptoms set: the 8 single-gene diseases D3 brought in (G3.15), then 4 more.
SLUGS = ("gaucher_disease", "fabry_disease", "alpha_mannosidosis", "achondroplasia", "rett_syndrome",
         "adrenoleukodystrophy", "cystinosis", "friedreich_ataxia", "chronic_granulomatous_disease",
         "neurofibromatosis_type_1", "duchenne_muscular_dystrophy", "smith_magenis_syndrome")
SEEDS = 6  # earlier quoted papers a link reads as seeds: one extraction call (`link_evidence.py --batch`)
COLUMNS = ["slug", "hpo_id", "label", "isa_relative", "isa_steps", "anatomy", "anatomy_steps", "hpoa_pmids"]
# G3.12m: terms neither import places, placed by a person: slug -> HPO id -> [(agent, why)]. The agent is a skeleton
# step or a skeleton symptom, by its DisMech name; a symptom agent chains by `viaPhenotype`, as G3.10e's neutropenia
# links do. The `why` is the mechanism the placer had in mind; the link still needs its own quote (D5).
HAND: dict[str, dict[str, list[tuple[str, str]]]] = {
    # G3.43-b-a: chronic granulomatous disease's infection signs the is_a import misses hang off the killing defect, and
    # its inflammatory ones off the dysregulated inflammation step (granulomas in gut, liver and spleen).
    "chronic_granulomatous_disease": {
        "HP:0002205": [("Impaired microbial killing and recurrent infection", "phagocytes that cannot kill let "
                                                                              "bacteria and fungi infect the airways")],
        "HP:0002716": [("Impaired microbial killing and recurrent infection", "organisms the phagocytes fail to kill "
                                                                              "infect the lymph nodes, which swell")],
        "HP:0100658": [("Impaired microbial killing and recurrent infection", "skin bacteria the neutrophils fail to "
                                                                              "kill spread in the dermis")],
        "HP:0100280": [("Dysregulated inflammation and granuloma formation", "unchecked inflammation and granulomas in "
                                                                             "the bowel wall give a Crohn's-like "
                                                                             "disease")],
        "HP:0002240": [("Dysregulated inflammation and granuloma formation", "granulomas and inflammation in the liver "
                                                                             "enlarge it")],
        "HP:0001744": [("Dysregulated inflammation and granuloma formation", "granulomas and inflammation in the "
                                                                             "spleen enlarge it"),
                       ("Altered haematopoiesis", "boosted haematopoiesis in the spleen enlarges it")],
        # G3.43-b-a-a-a-a: Cyba-/- mice (34445407) reach splenomegaly through the inflammation's emergency
        # haematopoiesis ("granuloma formation is accompanied by the alteration of haematopoiesis homeostasis, leading
        # to splenomegaly"), so splenomegaly also hangs off a node for it (`HAND_NODE`).
        "BIOLEAN:chronic_granulomatous_disease.altered_haematopoiesis": [
            ("Dysregulated inflammation and granuloma formation", "granulomatous inflammation drives emergency "
                                                                  "haematopoiesis (G-CSF, myeloid expansion)")],
        # G3.43-b-a-b: signs no import and no branch places. Otitis media is an infection HPO files under
        # inflammation only; fever, lung nodules and effusions are what CGD's pneumonias and fungal infections give
        # (the skeleton's Pneumonia has no sound link, so it cannot be the agent). The gut signs hang off Colitis,
        # which joins, and so does growth (its sentences name IBD or colitis); the acute-phase signs off the
        # chronic inflammation.
        "HP:0000388": [("Impaired microbial killing and recurrent infection", "organisms the phagocytes fail to "
                                                                              "kill infect the middle ear")],
        "HP:0001945": [("Impaired microbial killing and recurrent infection", "infections the phagocytes fail to "
                                                                              "clear give fever")],
        "HP:0033608": [("Impaired microbial killing and recurrent infection", "lung infections the phagocytes fail "
                                                                              "to clear form nodules")],
        "HP:0002202": [("Impaired microbial killing and recurrent infection", "lung infections the phagocytes fail "
                                                                              "to clear spread to the pleura")],
        "HP:0002014": [("Colitis", "CGD colitis gives diarrhoea")],
        "HP:0002027": [("Colitis", "CGD colitis gives abdominal pain")],
        "HP:0005218": [("Colitis", "Crohn's-like CGD colitis forms perianal fistulas")],
        "HP:0004322": [("Colitis", "CGD colitis stunts growth")],
        # G3.31-a-b-a-b-a: SemMedDB's one causal pair onto an unplaced CGD sign. Enlarged hilar or mediastinal nodes
        # (CGD's lymphadenitis, as in tuberculosis) press on a bronchus and the lung beyond it collapses.
        "HP:0100750": [("Lymphadenopathy", "enlarged lymph nodes compress a bronchus and the lobe beyond collapses")],
        # G3.31-a-b-a-b-a-a: a liver or splenic abscess (CGD's commonest visceral infection) gives ascites, by
        # rupture, inflammation of the peritoneum next to it, or portal or caval thrombosis.
        "HP:0001541": [("Abscess", "a liver or splenic abscess gives ascites")],
        "HP:0011227": [("Dysregulated inflammation and granuloma formation", "the inflammation raises C-reactive "
                                                                             "protein")],
        "HP:0003565": [("Dysregulated inflammation and granuloma formation", "the inflammation raises the "
                                                                             "sedimentation rate")],
    },
    # G3.43-c-a: neurofibromatosis type 1's pigment, bone, learning and glioma signs no import places, under the step
    # whose skeleton links already join the nearest sign (cafe-au-lait macules, scoliosis, learning difficulties, optic
    # pathway glioma). Axillary freckling and ADHD are skeleton symptoms no DisMech link reaches.
    "neurofibromatosis_type_1": {
        "HP:0001480": [("Melanocyte Pigmentation Program Activation", "NF1-deficient melanocytes overproduce pigment "
                                                                      "in small patches, seen as freckles")],
        "HP:0000997": [("Melanocyte Pigmentation Program Activation", "the same melanocyte activation as cafe-au-lait"
                                                                      " macules gives freckles in the armpit")],
        "HP:0030052": [("Melanocyte Pigmentation Program Activation", "the same melanocyte activation as cafe-au-lait"
                                                                      " macules gives freckles in the groin")],
        "HP:0007429": [("Melanocyte Pigmentation Program Activation", "NF1-deficient melanocytes give cafe-au-lait "
                                                                      "spots, here few of them")],
        "HP:0007440": [("Melanocyte Pigmentation Program Activation", "melanocyte activation spread over the skin "
                                                                      "darkens it as a whole")],
        "HP:0002652": [("Osteoblast-Osteoclast Remodeling Defect", "NF1-deficient osteoblasts and overactive "
                                                                   "osteoclasts malform bone")],
        "HP:0002757": [("Osteoblast-Osteoclast Remodeling Defect", "poor bone formation and mineralisation lets bones"
                                                                   " break again and again")],
        "HP:0003100": [("Osteoblast-Osteoclast Remodeling Defect", "defective cortical bone formation leaves long "
                                                                   "bones thin and bowed")],
        "HP:0012062": [("Osteoblast-Osteoclast Remodeling Defect", "NF1-deficient bone forms cysts and non-ossifying "
                                                                   "fibromas")],
        "HP:0002857": [("Osteoblast-Osteoclast Remodeling Defect", "abnormal growth of the long bones bends the knees"
                                                                   " inward")],
        "HP:0000767": [("Osteoblast-Osteoclast Remodeling Defect", "abnormal growth of the ribs and sternum sinks the"
                                                                   " chest")],
        "HP:6001124": [("Osteoblast-Osteoclast Remodeling Defect", "defective bone formation in the skull leaves the "
                                                                   "sphenoid wing dysplastic")],
        "HP:0001249": [("Neurodevelopmental GABAergic Plasticity Defect", "raised GABA release in NF1 impairs "
                                                                          "synaptic plasticity and learning")],
        "HP:0001256": [("Neurodevelopmental GABAergic Plasticity Defect", "raised GABA release in NF1 impairs "
                                                                          "synaptic plasticity and learning")],
        "HP:0002354": [("Neurodevelopmental GABAergic Plasticity Defect", "raised GABA release impairs hippocampal "
                                                                          "long-term potentiation and so memory")],
        "HP:0001263": [("Neurodevelopmental GABAergic Plasticity Defect", "the neurodevelopmental plasticity defect "
                                                                          "delays development")],
        "HP:0012758": [("Neurodevelopmental GABAergic Plasticity Defect", "the neurodevelopmental plasticity defect "
                                                                          "delays development")],
        "HP:0001252": [("Neurodevelopmental GABAergic Plasticity Defect", "the neurodevelopmental defect lowers "
                                                                          "muscle tone")],
        "HP:0009592": [("Glial Progenitor Hyperproliferation", "NF1-null glial progenitors overgrow and form "
                                                               "astrocytomas")],
        "HP:0009733": [("Glial Progenitor Hyperproliferation", "NF1-null glial progenitors overgrow and form gliomas")],
        # G3.43-c-a-d: signs a tumour gives by where it grows, off the tumour (a skeleton sign, or a placed one that
        # joins): optic pathway glioma and orbital plexiform neurofibroma push the eye forward and harm vision; spinal
        # neurofibromas compress the cord or nerve roots.
        "HP:0000504": [("Optic Pathway Glioma", "the glioma damages the optic nerve and so vision")],
        "HP:0000520": [("Optic Pathway Glioma", "an intraorbital optic nerve glioma pushes the eye forward"),
                       ("Plexiform Neurofibromas", "an orbital plexiform neurofibroma pushes the eye forward")],
        "HP:0002385": [("Spinal neurofibroma", "spinal neurofibromas compress the cord and weaken both legs")],
        "HP:0007340": [("Spinal neurofibroma", "spinal neurofibromas compress the cord and weaken the legs")],
        "HP:0003401": [("Spinal neurofibroma", "spinal neurofibromas compress nerve roots and give paresthesia")],
        # G3.43-c-a-d-b: growth and face signs of the 17q11.2 microdeletion that survive D4/D6 (the build drops
        # rows annotated only to the microdeletion syndrome, MONDO:0013357) because NF1 records annotate them too
        # (OMIM:162200, ORPHA:636, ORPHA:363700). They come from losing NF1's neighbours (SUZ12, RNF135), so they hang
        # off a root for the deletion (`HAND_ROOT`). Large hands and joint hypermobility found only a patient whose
        # deletion spares NF1.
        "HP:0001548": [("Contiguous-Gene Deletion at 17q11.2", "haploinsufficiency of co-deleted SUZ12 or RNF135 "
                                                      "gives overgrowth")],
        "HP:0000098": [("Contiguous-Gene Deletion at 17q11.2", "haploinsufficiency of co-deleted SUZ12 or RNF135 "
                                                      "makes patients tall")],
        "HP:0001999": [("Contiguous-Gene Deletion at 17q11.2", "haploinsufficiency of co-deleted genes (SUZ12, "
                                                      "RNF135) gives the facial dysmorphism")],
        "HP:0001176": [("Contiguous-Gene Deletion at 17q11.2", "SUZ12 haploinsufficiency gives large hands")],
        "HP:0001382": [("Contiguous-Gene Deletion at 17q11.2", "SUZ12 haploinsufficiency gives joint laxity")],
        # G3.43-c-b: macrocephaly, like tall stature and overgrowth, is named as a feature of the overgrowth
        # syndrome the co-deleted RNF135 (NF1-REPa to REPb deletion) gives, so it hangs off the same deletion root.
        "HP:0000256": [("Contiguous-Gene Deletion at 17q11.2", "the NF1-REP deletion co-deleting RNF135 "
                                                      "contributes to an overgrowth syndrome including macrocephaly")],
        # G3.43-c-a-d-b-a: hearing impairment is annotated to NF1 itself (ORPHA:636) as well as to the microdeletion,
        # and no deletion paper gives it a cause; NF1 reviews name it among the deficits a plexiform neurofibroma gives
        # by where it grows (as proptosis), so it hangs off the tumour.
        "HP:0000365": [("Plexiform Neurofibromas", "a plexiform neurofibroma of the ear or temporal region "
                                                   "impairs hearing")],
        # G3.43-c-b: pheochromocytoma arises from biallelic NF1 loss in adrenal chromaffin cells, which hyperactivates
        # RAS-MAPK and drives the tumour (step 2 is the hyperactivation node the two-hit reaches).
        "HP:0002666": [("RAS-MAPK Pathway Hyperactivation", "biallelic NF1 loss in adrenal chromaffin cells "
                                                            "hyperactivates RAS-MAPK, driving the pheochromocytoma")],
        # G3.43-c-a-d-c: hypertension through the NF1 vasculopathy (`HAND_NODE`). Neurofibromin loss in vessel-wall
        # (endothelial, smooth muscle) and myeloid cells lets the intima overgrow and narrow arteries, the renal
        # artery most often; the stenosis raises renin and so blood pressure (renovascular hypertension).
        "BIOLEAN:neurofibromatosis_type_1.vasculopathy": [
            ("NF1 Tumor Suppressor Loss", "neurofibromin loss in vessel-wall and myeloid cells drives intimal "
                                          "proliferation that narrows arteries")],
        "HP:0000822": [("NF1 vasculopathy", "renal artery stenosis or aortic narrowing from the vasculopathy gives "
                                            "renovascular hypertension")],
        # G3.43-c-a-d-c-b: signs a brain glioma gives by where it grows, off the tumour (as the vision signs): an optic
        # pathway glioma blocks CSF flow and raises intracranial pressure (headache); a tectal glioma narrows the
        # aqueduct of Sylvius; a cerebellar or brainstem glioma (often a pilocytic astrocytoma) gives ataxia.
        "HP:0002315": [("Optic Pathway Glioma", "the glioma raises intracranial pressure and gives headache")],
        "HP:0002410": [("Glioma", "a tectal glioma obstructs the aqueduct of Sylvius")],
        "HP:0001251": [("Glioma", "a cerebellar or brainstem glioma disturbs coordination and gives ataxia")],
        # G3.43-c-b-a: ADHD through a dopaminergic deficit (`HAND_NODE`), moved off the GABAergic Plasticity Defect,
        # whose meaning needs raised inhibition or impaired LTP: NF1's attention evidence is dopaminergic. Neurofibromin
        # loss lowers cAMP in dopaminergic neurons and so striatal dopamine (Nf1 mice); methylphenidate or L-dopa,
        # which restore it, rescue the attention deficits.
        "BIOLEAN:neurofibromatosis_type_1.dopaminergic_deficit": [
            ("NF1 Tumor Suppressor Loss", "neurofibromin loss lowers striatal dopamine and dopaminergic signalling")],
        "HP:0007018": [("Dopaminergic deficit", "reduced striatal dopamine signalling gives the attention deficits "
                                                "of NF1")],
    },
    # G3.42-a: Duchenne muscular dystrophy's checklist signs the skeleton lacks hang off the step clinical papers blame:
    # the motor and orthopaedic signs off progressive muscle degeneration, the breathing ones off respiratory muscle
    # weakness, the cardiac ones off myocardial fibrosis, calf enlargement off fibrofatty replacement and the
    # intellectual one off the brain dystrophin isoforms. Three more are mapping-file rows (a parent of a joined sign,
    # or the step itself).
    "duchenne_muscular_dystrophy": {
        "HP:0001252": [("Progressive Muscle Degeneration", "degenerating, weak muscle gives low tone")],
        "HP:0001265": [("Progressive Muscle Degeneration", "tendon reflexes fade as muscle fibres are lost")],
        "HP:0001771": [("Progressive Muscle Degeneration", "fibrosis and weakness of the calf muscles shorten the "
                                                           "Achilles tendon unit")],
        "HP:0003089": [("Progressive Muscle Degeneration", "fibrotic, weak thigh muscles and immobility shorten the "
                                                           "hamstrings")],
        "HP:0006380": [("Progressive Muscle Degeneration", "fibrotic, weak thigh muscles and wheelchair sitting fix "
                                                           "the knees in flexion")],
        "HP:0003307": [("Progressive Muscle Degeneration", "weak hip extensors and gluteal muscles are compensated by "
                                                           "an exaggerated lumbar lordosis")],
        "HP:0003551": [("Progressive Muscle Degeneration", "proximal leg weakness makes stairs hard to climb")],
        "HP:0030051": [("Progressive Muscle Degeneration", "calf contracture and weak hip and knee extensors make the "
                                                           "child walk on the toes")],
        "HP:0002091": [("Respiratory Muscle Weakness", "weak inspiratory muscles cannot expand the chest, lowering "
                                                       "vital capacity")],
        "HP:0002791": [("Respiratory Muscle Weakness", "weak respiratory muscles move too little air, first in sleep")],
        "HP:0002870": [("Respiratory Muscle Weakness", "weak upper-airway and respiratory muscles let the airway "
                                                       "collapse in sleep")],
        "HP:0001635": [("Myocardial Fibrosis", "fibrosis replaces myocardium until the ventricle fails")],
        "HP:0003115": [("Myocardial Fibrosis", "posterobasal and lateral left ventricular fibrosis changes the ECG")],
        "HP:0011675": [("Myocardial Fibrosis", "fibrotic myocardium is the substrate for arrhythmia")],
        "HP:0008981": [("Fibrofatty Muscle Replacement", "fat and connective tissue replacing calf muscle enlarge "
                                                         "the calves")],
        "HP:0001256": [("CNS Dystrophin Isoform Deficiency", "loss of the brain dystrophin isoforms (Dp427, Dp140, "
                                                             "Dp71) lowers intellectual ability")],
        # G3.42-b: a skeleton sign DisMech links to no step; creatine kinase leaks through the torn sarcolemma.
        "HP:0003236": [("Sarcolemmal Fragility", "creatine kinase leaks from muscle fibres through the torn, fragile "
                                                 "sarcolemma into the blood")],
    },
    # G3.43-d: Smith-Magenis syndrome's signs no import places, under the step the genotype-phenotype papers blame:
    # short stature and peripheral neuropathy off the contiguous 17p11.2 deletion (the SREBF1-SHMT1 region; PMP22 in
    # larger deletions), and the behavioural, cognitive, motor and lipid signs off RAI1 haploinsufficiency.
    "smith_magenis_syndrome": {
        "HP:0004322": [("Contiguous-Gene Deletion at 17p11.2", "loss of genes between SREBF1 and SHMT1 in the "
                                                               "deletion stunts growth")],
        "HP:0009830": [("Contiguous-Gene Deletion at 17p11.2", "larger deletions remove PMP22, whose loss damages "
                                                               "peripheral nerves")],
        "HP:0100710": [("RAI1 Haploinsufficiency", "RAI1 loss drives the maladaptive behaviours, impulsivity among "
                                                   "them")],
        "HP:0100543": [("RAI1 Haploinsufficiency", "RAI1 loss destabilises synapses and impairs cognition")],
        # G3.43-d-b: the genotype-phenotype papers (Girirajan 2006, Edelman 2007 and their citers) find motor delay
        # and hypotonia commoner with the deletion than with RAI1 mutations, so both also hang off the deletion.
        "HP:0001270": [("RAI1 Haploinsufficiency", "RAI1 loss in excitatory neurons delays motor development"),
                       ("Contiguous-Gene Deletion at 17p11.2", "genes the larger deletion removes beside RAI1 add to "
                                                               "the motor delay")],
        "HP:0001252": [("Contiguous-Gene Deletion at 17p11.2", "genes the deletion removes beside RAI1 lower muscle "
                                                               "tone")],
        "HP:0002155": [("RAI1 Haploinsufficiency", "RAI1 loss alters lipid gene expression and raises triglycerides")],
        # G3.43-d-c: the one facial sign a Rai1 experiment names. Rai1 knockdown in Xenopus gives midface hypoplasia,
        # with aberrant neural crest migration and smaller facial cartilage (Tahir 2014, 24878353). No craniofacial
        # step between: no sentence says the neural crest defect gives a named facial sign (only "craniofacial
        # abnormalities", too broad, D5); Tahir says the face defects are "accompanied with" it.
        "HP:0011800": [("RAI1 Haploinsufficiency", "Rai1 loss in the developing face gives midface hypoplasia")],
        # G3.43-d-c-a: Rai1+/- and Rai1-deficient mice have an abnormal EEG (29138588, 36256819, 19949547); deletion
        # carriers have more renal defects than RAI1-mutation carriers, "reflecting the haploinsufficiency of other
        # genes" (29138588, the sentence that holds heart, hypotonia, hearing and short stature); deletion-carrier
        # cortical organoids have enlarged ventricles while the Rai1 mouse does not (40882620).
        "HP:0002353": [("RAI1 Haploinsufficiency", "Rai1 loss makes neural circuits hyperexcitable and the EEG "
                                                   "abnormal")],
        "HP:0012210": [("Contiguous-Gene Deletion at 17p11.2", "genes the deletion removes beside RAI1 disturb "
                                                               "kidney development")],
        "HP:0002119": [("Contiguous-Gene Deletion at 17p11.2", "the deletion slows cortical progenitor proliferation "
                                                               "and enlarges the ventricles")],
        # G3.31-a-b-a-ctx: two sign-to-sign pairs SemMedDB proposed. Hearing loss raises central auditory gain and can
        # give hyperacusis (31669363, which HPO cites for the term); sleep disturbance worsens behavioural problems
        # (HPO's exact synonym for atypical behaviour). The direct claim, not the child-term placement DROPPED turns
        # down for RAI1 haploinsufficiency and hyperphagia.
        "HP:0010780": [("Hearing impairment", "hearing loss raises central auditory gain and gives hyperacusis")],
        "HP:0000708": [("Sleep disturbance", "disturbed sleep worsens daytime behaviour")],
    },
    # G3.43-a: COPD's DisMech file links no step to a symptom, so its signs hang off the three steps the clinical
    # literature names as their cause: airflow limitation, alveolar destruction and mucus hypersecretion.
    "copd": {
        "HP:0002094": [("Airflow Limitation", "airflow obstruction and the hyperinflation it causes give "
                                              "breathlessness")],
        "HP:0030828": [("Airflow Limitation", "turbulent flow through narrowed airways is heard as a wheeze")],
        "HP:0012418": [("Alveolar Destruction", "loss of alveolar gas-exchange surface lowers arterial oxygen")],
        "HP:0004469": [("Mucus Hypersecretion", "chronic mucus hypersecretion is the productive cough of chronic "
                                                "bronchitis")],
        "HP:0031245": [("Mucus Hypersecretion", "excess airway mucus is coughed up as sputum")],
        "HP:0012735": [("Mucus Hypersecretion", "excess airway mucus triggers cough to clear it")],
        "HP:0030831": [("Mucus Hypersecretion", "secretions in the larger airways are heard as rhonchi")],
        "HP:0011947": [("Mucus Hypersecretion", "mucus plugging and impaired mucociliary clearance let bacteria "
                                                "colonise the airways")],
        # G3.43-a-b-a: recurrent lower respiratory tract infections placed off mucus too (DisMech's mucus step is
        # "impaired mucociliary clearance ... mucus plugging"); it was placed only off the copper and senescence steps.
        "HP:0002783": [("Mucus Hypersecretion", "retained airway secretions and impaired mucociliary clearance let "
                                                "bacteria colonise the airways and recur as lower respiratory tract "
                                                "infections")],
        # G3.43-a-b: two checklist signs no import places.
        "HP:0030830": [("Mucus Hypersecretion", "air passing through retained airway secretions is heard as coarse "
                                                "crackles")],
        "HP:0002105": [("Bronchiectasis", "dilated, inflamed bronchi grow fragile bronchial arteries that bleed")],
    },
    "sickle_cell_disease": {
        "HP:0000790": [("Vaso-Occlusion", "sickling in the hypoxic, hypertonic renal medulla infarcts the papillae "
                                          "(papillary necrosis), which bleeds")],
        "HP:0000822": [("Chronic Hemolysis", "free haemoglobin scavenges nitric oxide, raising vascular tone")],
        "HP:0001640": [("Chronic Hemolytic Anemia", "chronic anaemia raises cardiac output, which enlarges the heart")],
        "HP:0001891": [("Chronic Hemolysis", "intravascular haemolysis loses iron in the urine")],
        "HP:0001974": [("Chronic Hemolysis", "haem and haemolysis drive inflammation"),
                       ("Abnormality of the Spleen", "functional asplenia removes the spleen's clearance of leukocytes")],
        "HP:0002240": [("Vaso-Occlusion", "sickled cells occlude and pool in the hepatic sinusoids (hepatic "
                                          "sequestration, sickle hepatopathy)")],
        "HP:0008346": [("Hemoglobin Polymerization", "HbS polymer is what makes the red cell sickle")],
        "HP:0034280": [("Abnormality of the Spleen", "hyposplenism leaves target cells in the blood")],
    },
    # G3.21a-d: Alzheimer's checklist terms neither import places; the highest-yield batch (pathology the skeleton's
    # clearance and spread steps produce, and the clinical signs of neuron and synapse loss).
    "alzheimers": {
        # G3.30a (remaining diseases): the G3.30 candidate put this off dementia, which HPO defines by its interference
        # with daily function, so that link would restate the sign; off the joined cognitive impairment instead.
        "HP:0031058": [("Cognitive impairment", "failing memory, planning and judgement take away the everyday "
                                                "activities a person could do")],
        # G3.21a-d-i-k: the unjoined signs with a likely causal sentence, mostly off a joined sign (G3.30a recipe).
        "HP:0002015": [("Cortical and Entorhinal Neuronal Loss", "loss of cortical swallowing network neurons "
                                                                 "(insula, sensorimotor cortex) gives dysphagia"),
                       ("Dementia", "dementia takes away the oral phase of swallowing and the awareness of food"),
                       # G3.21a-d-i-l: cognitive impairment as the agent (42906940, 40560259 name it)
                       ("Cognitive impairment", "failing attention and awareness of food impair the voluntary, oral "
                                                "phase of swallowing")],
        "HP:0000713": [("Neurofibrillary Tangle Formation", "tangle burden in frontal, cingulate and limbic cortex "
                                                            "tracks agitation, apathy and psychosis"),
                       ("Cortical and Entorhinal Neuronal Loss", "loss of frontal and limbic cortical neurons gives "
                                                                 "the behavioural and psychiatric signs"),
                       ("Basal Forebrain Cholinergic Neuron Degeneration", "the cholinergic deficit gives "
                                                                           "neuropsychiatric signs, which "
                                                                           "cholinesterase inhibitors ease"),
                       ("Sleep-wake cycle disturbance", "disturbed sleep and circadian rhythm give evening "
                                                        "agitation (sundowning)")],
        # G3.21a-d-i-t-e-b: step 18 had one DisMech link, to synaptic dysfunction, and the checker reads synapse loss as a
        # neighbour of that; the complement-pruning sentences name cognitive decline as the outcome.
        "HP:0100543": [("Complement-Mediated Microglial Synapse Elimination", "complement-tagged synapses pruned by "
                                                                              "microglia take away the circuits "
                                                                              "cognition runs on")],
        "HP:0030784": [("Memory Loss", "loss of semantic memory takes away the names of things (anomia)")],
        "HP:0002463": [("Memory Loss", "loss of semantic memory degrades word knowledge and so language")],
        # G3.21a-d-i-l: tangles -> cerebral and temporal cortical atrophy dropped (0 quotes in 55 papers, G3.21a-d-i-k:
        # tau papers give atrophy as a correlate or later outcome). Two more signs off joined signs:
        "HP:0000738": [("Sleep-wake cycle disturbance", "lost or disrupted sleep worsens hallucinations")],
        "HP:0000718": [("Agitation", "agitation escalates to aggressive behaviour")],
        "HP:0000726": [("Cortical and Entorhinal Neuronal Loss", "neuron loss in cortex and hippocampus underlies "
                                                                 "dementia"),
                       ("Synaptic Dysfunction", "synapse loss is the best correlate of cognitive decline to dementia")],
        "HP:0100256": [("Glymphatic Clearance Failure", "failed perivascular clearance lets amyloid-beta deposit as "
                                                        "plaques"),
                       ("Autophagy-Lysosomal Dysfunction", "failed lysosomal degradation of APP/amyloid-beta seeds "
                                                           "plaques")],
        "HP:0003791": [("Glymphatic Clearance Failure", "failed perivascular clearance lets amyloid-beta deposit")],
        "HP:0011970": [("Glymphatic Clearance Failure", "failed perivascular drainage deposits amyloid-beta in vessel "
                                                        "walls")],
        "HP:0002185": [("Intercellular Tau Transmission via Extracellular Vesicles", "spread of tau seeds templates "
                                                                                     "tangles in connected neurons")],
        "HP:0001336": [("Interneuron Dysfunction and Network Hypersynchrony", "cortical hyperexcitability gives "
                                                                              "myoclonus")],
        "HP:0012662": [("Synaptic Dysfunction", "FDG uptake reports synaptic activity, so synaptic failure lowers "
                                                "parietal glucose metabolism")],
        # G3.21a-d-d: the motor signs. No skeleton step is in the basal ganglia or corticospinal tract, and HPO has no
        # one branch for them (dystonia is not under extrapyramidal function), so each term has its own entry.
        # Extrapyramidal signs: tau tangles and neuron loss in the substantia nigra and striatum.
        # G3.21a-d-f-a: the nigral papers name substantia nigra neuron loss, not the tangles, as the substrate of the
        # extrapyramidal signs (17031655, 15851730), so both signs hang off a node for it (`HAND_NODE`). Tangles ->
        # extrapyramidal signs stays, contested, so its quotes for and against stay visible.
        "HP:0034694": [("Neurofibrillary Tangle Formation", "nigral tangles kill the pigmented (dopaminergic) neurons "
                                                            "of the substantia nigra")],
        "HP:0001300": [("Substantia nigra dopaminergic neuron loss", "nigral dopaminergic neuron loss gives "
                                                                     "parkinsonism")],
        "HP:0002071": [("Neurofibrillary Tangle Formation", "nigral and striatal tangles give extrapyramidal signs"),
                       ("Substantia nigra dopaminergic neuron loss", "nigral neuron loss is the substrate of "
                                                                     "extrapyramidal signs")],
        "HP:0001332": [("Neurofibrillary Tangle Formation", "basal ganglia tau pathology gives dystonia")],
        "HP:0001276": [("Neurofibrillary Tangle Formation", "nigral tangles give rigidity")],
        # Pyramidal signs: PSEN1 variants with cotton-wool plaques give spastic paraparesis, and corticospinal tract
        # (white matter) degeneration gives spasticity and brisk reflexes.
        "HP:0001285": [("Amyloid Plaque Formation", "cotton-wool plaques in motor cortex and corticospinal tract "
                                                    "(PSEN1) give spastic paraparesis"),
                       ("Cortical Structural Connectivity Degeneration", "corticospinal tract degeneration gives "
                                                                         "spastic weakness")],
        "HP:0002395": [("Amyloid Plaque Formation", "cotton-wool plaques (PSEN1) give pyramidal signs"),
                       ("Cortical Structural Connectivity Degeneration", "corticospinal tract degeneration gives "
                                                                         "hyperreflexia")],
        "HP:0002423": [("Cortical Structural Connectivity Degeneration", "long-tract (corticospinal) degeneration")],
        # HPO files dysarthria under mental function, but it is a motor sign (G3.21a-d-c kept it out of that branch).
        "HP:0001260": [("Cortical Structural Connectivity Degeneration", "corticobulbar white matter loss gives "
                                                                         "dysarthria"),
                       ("Neurofibrillary Tangle Formation", "brainstem and motor cortex tau gives dysarthria")],
        "HP:0001288": [("Cortical Structural Connectivity Degeneration", "white matter tract damage slows and "
                                                                         "disturbs gait"),
                       ("Vascular Dysfunction", "small vessel disease and white matter hyperintensities disturb "
                                                "gait")],
        # DisMech links tangle formation to aphasia and agnosia; apraxia is the third of that cortical triad.
        "HP:0002186": [("Neurofibrillary Tangle Formation", "tangle burden in parietal association cortex gives "
                                                            "apraxia, as DisMech says for aphasia and agnosia"),
                       ("Cortical and Entorhinal Neuronal Loss", "parietal cortical neuron loss gives apraxia")],
    },
    # G3.15ad: skeleton symptoms DisMech names with no link into them, and neither import places.
    "adrenoleukodystrophy": {
        "HP:0000572": [("Inflammatory cerebral demyelination", "parieto-occipital lesions take the optic radiations "
                                                               "and visual cortex")],
        "HP:0000708": [("Inflammatory cerebral demyelination", "the first signs of childhood cerebral ALD are "
                                                               "behavioural, from white matter lesions")],
        "HP:0100543": [("Inflammatory cerebral demyelination", "cerebral white matter loss gives cognitive decline")],
        "HP:0002196": [("Adrenomyeloneuropathy spinal cord axonopathy", "AMN is a myelopathy: long-tract axon loss "
                                                                        "in the spinal cord")],
        "HP:0009830": [("Adrenomyeloneuropathy spinal cord axonopathy", "the AMN axonopathy reaches the peripheral "
                                                                        "nerves too"),
                       ("Very long-chain fatty acid accumulation", "VLCFA in nerve and Schwann cells injures axons")],
        # G3.15p-ald: the unplaced terms most likely to have a causal sentence, read against the G3.23 proposer's top 3
        # (top 1 for all but hemiparesis, which the proposer puts on the spinal cord step).
        "HP:0008163": [("Adrenocortical dysfunction", "VLCFA-laden adrenocortical cells make too little cortisol")],
        "HP:0003154": [("Adrenocortical dysfunction", "low cortisol lifts the pituitary's ACTH by lost feedback")],
        "HP:0000011": [("Adrenomyeloneuropathy spinal cord axonopathy", "long-tract loss in the cord denervates the "
                                                                        "bladder"),
                       ("Peripheral neuropathy", "autonomic and sacral nerve loss denervates the bladder")],  # G3.31-a-a
        "HP:0002607": [("Adrenomyeloneuropathy spinal cord axonopathy", "the cord lesion takes sphincter control")],
        "HP:0002385": [("Adrenomyeloneuropathy spinal cord axonopathy", "corticospinal tract loss weakens the legs"),
                       ("Peripheral neuropathy", "motor nerve loss weakens both legs")],  # G3.31-a-a
        "HP:0002064": [("Adrenomyeloneuropathy spinal cord axonopathy", "corticospinal tract loss makes the gait "
                                                                        "spastic"),
                       ("Spasticity", "spastic leg muscles make the gait stiff and spastic")],  # G3.30a
        "HP:0006827": [("Adrenomyeloneuropathy spinal cord axonopathy", "long-tract axon loss shrinks the cord")],
        "HP:0000726": [("Inflammatory cerebral demyelination", "progressive cerebral white matter loss ends in "
                                                               "dementia")],
        "HP:0001269": [("Inflammatory cerebral demyelination", "an asymmetric or corticospinal cerebral lesion "
                                                               "weakens one side")],
        # G3.30a (adrenoleukodystrophy): sign-to-sign links off joined signs, from the G3.30 candidate list.
        # Spastic gait (HP:0002064) also gains Spasticity as an agent, under G3.15p-ald's entry.
        "HP:0001288": [("Spasticity", "spastic leg muscles give a stiff, scissoring gait")],
        "HP:0008969": [("Spasticity", "spastic leg muscles feel stiff")],
        "HP:0002936": [("Peripheral neuropathy", "a length-dependent neuropathy loses sensation in the feet first")],
        "HP:0009053": [("Peripheral neuropathy", "a length-dependent neuropathy weakens the distal leg muscles")],
        "HP:0006938": [("Peripheral neuropathy", "large-fibre neuropathy loses vibration sense at the ankles")],
        "HP:0003474": [("Peripheral neuropathy", "sensory nerve loss disturbs somatic sensation")],
        "HP:0012378": [("Adrenal insufficiency", "too little cortisol gives fatigue")],
        # G3.21a-d-i-t-d-c-a: signs the Abcd1 null mouse shows (`mouse_sign_seeds.tsv`), under the step the found
        # sentences name: the ABCD1 defect itself (knockout and mutation sentences), VLCFA or oxidative stress.
        "HP:0040078": [("ABCD1-mediated peroxisomal fatty acid transport defect", "Abcd1-null mice develop axonal "
                                                                                  "degeneration"),
                       ("Very long-chain fatty acid accumulation", "VLCFA in axons and myelin degrades the axon"),
                       ("Oxidative stress", "VLCFA-driven oxidative damage underlies the axon loss")],
        "HP:0000764": [("ABCD1-mediated peroxisomal fatty acid transport defect", "Abcd1-null mice lose axons in the "
                                                                                  "sciatic nerve")],
        "HP:0002180": [("ABCD1-mediated peroxisomal fatty acid transport defect", "inactivating Abcd1 gives a "
                                                                                  "late-onset neurodegeneration")],
        "HP:0030177": [("ABCD1-mediated peroxisomal fatty acid transport defect", "Abcd1-null mice conduct slower "
                                                                                  "in the sciatic nerve")],
        # G3.31-a-b: unplaced signs SemMedDB proposed off joined signs, whose first sentence is causal.
        "HP:0100639": [("Hypogonadism", "too little testosterone gives erectile dysfunction")],
        "HP:0002311": [("Peripheral neuropathy", "sensory and proprioceptive nerve loss makes movement uncoordinated")],
        "HP:0001268": [("Neurodegeneration", "neuron loss in the brain gives cognitive decline")],
    },
    "gaucher_disease": {
        "HP:0001790": [("Visceral Reticuloendothelial Infiltration", "massive hepatosplenomegaly and liver failure "
                                                                     "in perinatal-lethal Gaucher disease"),
                       ("Glucocerebrosidase Deficiency", "near-total enzyme loss gives the perinatal-lethal form")],
        "HP:0007957": [("Glucocerebrosidase Deficiency", "corneal opacities of type 3c (D409H) Gaucher disease")],
        # G3.15p-gaucher-next-a: the 3 of a random 10 unplaced terms whose proximity search found a Gaucher mechanism.
        "HP:0001882": [("Splenic Sequestration", "hypersplenism traps leukocytes in the enlarged spleen"),
                       ("Bone Marrow Infiltration", "Gaucher cells replacing the marrow lower its output"),
                       ("Macrophage Inflammatory Mediator Release", "Gaucher-cell cytokines suppress the marrow")],
        "HP:6000213": [("Gaucher Cell Formation", "Gaucher cells synthesise angiotensin-converting enzyme, which "
                                                  "raises its plasma level")],
        "HP:0000225": [("Thrombocytopenia", "a low platelet count makes the gums bleed")],
        # G3.15p-gaucher-next-b: the likely-reachable unplaced symptoms (bleeding signs off thrombocytopenia, the low
        # blood counts, biomarkers Gaucher cells make, and the bone signs), placed by the shapes that joined in -a.
        "HP:0000421": [("Thrombocytopenia", "a low platelet count makes the nose bleed")],
        "HP:0000967": [("Thrombocytopenia", "a low platelet count gives petechiae")],
        "HP:0000979": [("Thrombocytopenia", "a low platelet count gives purpura")],
        "HP:0000978": [("Thrombocytopenia", "a low platelet count makes the patient bruise easily")],
        "HP:0001876": [("Bone Marrow Infiltration", "Gaucher cells replacing the marrow lower every lineage"),
                       ("Splenic Sequestration", "hypersplenism pools all three lineages in the enlarged spleen")],
        "HP:0032640": [("Gaucher Cell Formation", "Gaucher cells synthesise and secrete the chemokine CCL18, which "
                                                  "raises its plasma level")],
        "HP:0003281": [("Gaucher Cell Formation", "iron is stored as ferritin in Gaucher cells and the inflammation "
                                                  "they drive raises serum ferritin")],
        "HP:0000939": [("Bone Remodeling Imbalance", "marrow infiltration and osteoclast activation shift remodelling "
                                                     "to resorption, thinning the bone")],
        "HP:0002797": [("Bone Remodeling Imbalance", "osteoclast-driven resorption dissolves focal areas of bone")],
        "HP:0002757": [("Bone Remodeling Imbalance", "the weakened, remodelled bone fractures again and again"),
                       ("Osteoporosis", "thin, porous bone fractures again and again")],  # G3.30a
        # G3.15p-gaucher-next-c: the last reachable visceral, blood and lung signs, off the joined spleen and liver
        # symptoms, the infiltration step and the cytokine step.
        "HP:0001971": [("Splenomegaly", "the enlarged spleen traps and destroys blood cells (hypersplenism)")],
        "HP:0001538": [("Splenomegaly", "a massive spleen distends the abdomen"),
                       ("Hepatomegaly", "a large liver distends the abdomen")],
        "HP:0002027": [("Splenomegaly", "a massive spleen stretches its capsule and infarcts, giving abdominal pain")],
        "HP:0031956": [("Visceral Reticuloendothelial Infiltration", "Gaucher cells infiltrating the liver injure it "
                                                                     "and raise serum aminotransferases")],
        "HP:0001928": [("Visceral Reticuloendothelial Infiltration", "liver infiltration lowers clotting-factor "
                                                                     "synthesis and Gaucher cells consume factors")],
        "HP:0006530": [("Visceral Reticuloendothelial Infiltration", "Gaucher cells infiltrate the lung interstitium")],
        "HP:0010702": [("Macrophage Inflammatory Mediator Release", "Gaucher-cell cytokines (IL-6, IL-10) drive "
                                                                    "polyclonal B cells to make immunoglobulin")],
        # G3.15p-gaucher-next-d: sequelae of bone infarcts (HPO: bone infarction is an exact synonym of avascular
        # necrosis), so a sound link out of step 19 lets the avascular necrosis mapping row count.
        "HP:0002829": [("Bone Infarction", "osteonecrosis near a joint, and the collapse of the bone under it, give "
                                           "joint pain")],
        "HP:0011001": [("Bone Infarction", "healed infarcts calcify into dense sclerotic bone (osteosclerosis), "
                                           "raising bone mineral density")],
        "HP:0008064": [("Glucocerebrosidase Deficiency", "epidermal glucocerebrosidase makes the ceramides of the "
                                                         "skin's barrier; its loss gives collodion skin, ichthyosis"),
                       ("Impaired Sphingolipid Catabolism", "glucosylceramide left in the stratum corneum breaks "
                                                            "the permeability barrier")],
        # G3.15p-gaucher-next-h: Gaucher papers make fever a feature of the bone crisis, not of the infarct (42119458:
        # crises are "one of the main causes of fever in type 1 Gaucher disease"), so fever also hangs off a Bone
        # Crisis node (`HAND_NODE`) under Bone Infarction ("painful bone crises result from episodes of
        # bone infarction", 25995815).
        "BIOLEAN:gaucher_disease.bone_crisis": [("Bone Infarction", "an acute bone infarct is felt as a bone crisis")],
        "HP:0001945": [("Bone Infarction", "an acute bone infarct (a bone crisis) gives fever with the pain"),
                       ("Bone crisis", "the bone crisis, an acute inflammatory event, gives fever")],
        # G3.23-c: the symptom proposer's neuronal shortlist (G3.23-a). Trismus is a brainstem (pyramidal, bulbar) sign
        # of type 2; spastic paraparesis follows upper motor neuron loss; depression follows the loss of brainstem
        # monoaminergic neurons and, in GBA1 parkinsonism, alpha-synuclein pathology in the raphe.
        "HP:0000211": [("Neuronal Dysfunction and Loss", "brainstem neuron loss in type 2 Gaucher disease gives "
                                                         "trismus")],
        "HP:0002313": [("Neuronal Dysfunction and Loss", "loss of upper motor neurons (corticospinal tract) gives "
                                                         "spastic paraparesis")],
        "HP:0000716": [("Neuronal Dysfunction and Loss", "degeneration of serotonergic and noradrenergic brainstem "
                                                         "nuclei gives depression"),
                       ("GBA1-Associated Alpha-Synuclein Proteostasis", "alpha-synuclein pathology in the raphe "
                                                                        "nuclei gives a depressive phenotype")],
        # G3.15p-gaucher-next-i: parkinsonian signs off step 14 (parkinsonism, its own symptom, is off the checklist);
        # -g: the 2 of a random 10 brain, eye, face and fetal signs whose sentence search found a mechanism.
        "HP:0002063": [("GBA1-Associated Alpha-Synuclein Proteostasis", "alpha-synuclein aggregation and the nigral "
                                                                        "dopamine-neuron loss it drives give rigidity")],
        "HP:0002375": [("GBA1-Associated Alpha-Synuclein Proteostasis", "alpha-synuclein aggregation and the nigral "
                                                                        "dopamine-neuron loss it drives give "
                                                                        "hypokinesia")],
        "HP:0002304": [("GBA1-Associated Alpha-Synuclein Proteostasis", "alpha-synuclein aggregation and the nigral "
                                                                        "dopamine-neuron loss it drives give akinesia")],
        "HP:0007885": [("Neuronal Dysfunction and Loss", "loss of burst neurons in the paramedian pontine reticular "
                                                         "formation slows horizontal saccades")],
        "HP:0001561": [("Anemia", "fetal anaemia lowers plasma oncotic pressure and gives polyhydramnios (hydrops)")],
        # G3.15p-gaucher-next-k: -g's two likeliest next signs. Hypometric horizontal saccades, as slowed ones, off
        # neuron loss (GD3 pathology in the brainstem and vermis saccade neurons); hydrops fetalis off fetal
        # anaemia and off liver infiltration (low oncotic pressure), as polyhydramnios and nonimmune hydrops.
        "HP:0007975": [("Neuronal Dysfunction and Loss", "Gaucher pathology in the pontine burst neurons and the "
                                                         "vermis and prepositus saccade neurons makes horizontal "
                                                         "saccades fall short")],
        "HP:0001789": [("Anemia", "severe fetal anaemia gives high-output heart failure and hydrops fetalis"),
                       ("Visceral Reticuloendothelial Infiltration", "storage-cell infiltration of the fetal liver "
                                                                     "obstructs its sinusoids and lowers protein "
                                                                     "synthesis, giving hydrops fetalis")],
        # G3.30a (Gaucher): sign-to-sign links off joined signs, from the G3.30 candidate list. Dropped: purpura off
        # thrombocytopenia (searched in -b), respiratory distress off anaemia (type 2's comes from the brainstem and
        # the lung) and decreased body weight off dysphagia (adult weight loss is hypermetabolic; -c searched it).
        "HP:0001640": [("Anemia", "chronic anaemia raises cardiac output, and the heart dilates and enlarges")],
        "HP:0002094": [("Anemia", "a low haemoglobin lowers oxygen delivery and gives breathlessness")],
        "HP:0002205": [("Decreased total leukocyte count", "too few white cells (neutrophils) to clear bacteria "
                                                           "gives repeated chest infections")],
        "HP:0001288": [("Spasticity", "spastic leg muscles give a stiff, scissoring gait")],
        "HP:0001371": [("Spasticity", "long-standing spasticity shortens muscles into fixed flexion contractures")],
        "HP:0011968": [("Dysphagia", "an infant who cannot swallow safely cannot feed")],
        "HP:0002100": [("Dysphagia", "food and saliva enter the airway and give aspiration pneumonia again and "
                                     "again")],
        "HP:0001508": [("Dysphagia", "too little intake through a failing swallow stops the infant growing")],
        # Recurrent fractures (HP:0002757) also gains Osteoporosis as an agent, under -b's entry.
        # G3.23-b: the perinatal-lethal form's signs, as sign-to-sign links off two hubs and no new step. Hub 1, the
        # joined hydrops fetalis (and polyhydramnios): effusions compress the lung, a hydropic or polyhydramniotic
        # pregnancy delivers early. Hub 2, decreased fetal movement (off neuron loss or hydrops): the fetal akinesia
        # deformation sequence, DisMech's shape in its fetal hypo-akinesia files (contractures, small jaw, small lung).
        "HP:0001558": [("Neuronal Dysfunction and Loss", "neuron loss in the fetal brain and brainstem leaves the "
                                                         "fetus moving little (fetal hypokinesia, akinesia)"),
                       ("Hydrops fetalis", "a hydropic, anaemic, failing fetus moves less")],
        "HP:0002089": [("Hydrops fetalis", "pleural effusions and ascites compress the growing fetal lung"),
                       ("Decreased fetal movement", "without fetal breathing movements the lung does not grow")],
        "HP:0001622": [("Hydrops fetalis", "a hydropic pregnancy ends in preterm labour or early delivery"),
                       ("Polyhydramnios", "too much amniotic fluid overdistends the uterus and starts preterm labour")],
        "HP:0001511": [("Hydrops fetalis", "the hydropic placenta and failing fetal circulation restrict growth")],
        "HP:0002804": [("Decreased fetal movement", "joints that are not moved in utero fix in contracture")],
        "HP:0000347": [("Decreased fetal movement", "without fetal jaw movement and swallowing the mandible stays "
                                                    "small")],
        # G3.23-b-a: three more akinesia-sequence signs, candidates from a free sentence search for reduced fetal
        # movement as their cause (retrognathia's failed the check). Low-set and posteriorly rotated ears,
        # hypertelorism, short nose, depressed nasal bridge, anteverted nares and narrow mouth are only ever
        # "craniofacial anomalies" there, so they stay unplaced.
        "HP:0000278": [("Decreased fetal movement", "without fetal jaw movement the mandible stays set back")],
        "HP:0000218": [("Decreased fetal movement", "without fetal tongue movement and swallowing the palate stays "
                                                    "high")],
        "HP:0005257": [("Decreased fetal movement", "without fetal breathing movements the chest does not grow")],
        # G3.23-b, type 3c: no hand step. Papers say how the calcification arises "is poorly understood" (30410382)
        # and name one cause only, the genotype (homozygous D409H, p.Asp448His), so the calcification terms hang off
        # step 1, GBA1 Mutation, each on its own quote (D5); mitral regurgitation follows the calcified mitral valve.
        "HP:0004380": [("GBA1 Mutation", "homozygous D409H (p.Asp448His) calcifies the aortic valve (type 3c)")],
        "HP:0004382": [("GBA1 Mutation", "homozygous D409H (p.Asp448His) calcifies the mitral valve (type 3c)")],
        "HP:0004963": [("GBA1 Mutation", "homozygous D409H (p.Asp448His) calcifies the aorta (type 3c)")],
        "HP:0004934": [("GBA1 Mutation", "homozygous D409H (p.Asp448His) calcifies the aorta and the coronary and "
                                         "other arteries (type 3c)")],
        "HP:0001653": [("Mitral valve calcification", "calcified, stiff mitral leaflets and annulus do not close, "
                                                      "so the valve leaks")],
        # G3.30a-gaucher-next-a: decreased body weight off the joined feeding difficulties (an infant who feeds
        # poorly takes in too little and stays light), beside its is_a placement under storage-cell infiltration.
        # Not off dysphagia: adult Gaucher weight loss is hypermetabolic, and that link found no sentence (G3.30a).
        "HP:0004325": [("Feeding difficulties", "an infant who feeds poorly takes in too little and stays "
                                                "underweight")],
        # G3.31-a-b-a-gaucher: unplaced signs SemMedDB proposed off joined signs, whose first sentence is causal.
        "HP:0000726": [("Cerebral atrophy", "loss of cerebral tissue gives dementia")],
        "HP:0002104": [("Seizures", "a seizure that spreads to the brainstem and amygdala stops breathing (ictal "
                                    "and postictal apnoea)")],
        "HP:0012735": [("Dysphagia", "food and liquid entering the airway through a failing swallow give cough")],
        "HP:0002039": [("Dysphagia", "painful, difficult swallowing puts the patient off food")],
        # G3.31-a-b-a-gaucher-a: growth delay off feeding difficulties and anaemia, the two causal SemMedDB rows
        # G3.31-a-b-a-gaucher left (7324572, 24275591). Not off failure to thrive: that is growth failure itself.
        "HP:0001510": [("Feeding difficulties", "an infant who feeds poorly takes in too little to grow"),
                       ("Anemia", "chronic anaemia starves growing tissue of oxygen and slows growth")],
    },
    # G3.30a (Fabry): sign-to-sign links off joined signs, from the G3.30 candidate list. None dropped. Lipiduria also
    # gets Fabry's own route, the renal storage step (Gb3-laden cells shed into the urine, "Maltese crosses").
    "fabry_disease": {
        # G3.31-a-a: SemMedDB's angiokeratoma -> hyperkeratosis (25396132), a sign-to-sign link beside the anatomy
        # placement under cutaneous vascular storage.
        "HP:0000962": [("Angiokeratomas", "the ectatic papillary vessels push up an epidermis that thickens and "
                                          "keratinises over them")],
        "HP:0001903": [("Renal insufficiency", "the failing kidney makes too little erythropoietin, giving anaemia")],
        "HP:0012378": [("Renal insufficiency", "uraemia and the anaemia of kidney failure give fatigue"),
                       ("Congestive heart failure", "a low cardiac output tires the muscles")],
        "HP:0003077": [("Nephrotic syndrome", "low oncotic pressure drives hepatic lipoprotein synthesis, and lost "
                                              "lipase cofactors slow clearance")],
        "HP:0032567": [("Nephrotic syndrome", "lipoproteins cross the leaky glomerulus into the urine"),
                       ("Renal glycosphingolipid storage and podocyte injury", "Gb3-laden podocytes and tubular cells "
                                                                              "shed into the urine")],
        "HP:0003546": [("Congestive heart failure", "the failing heart cannot raise its output on exertion")],
        # G3.30a-fabry-next: checklist symptoms with no link yet, off a step or a joined sign. Mulberry cells are the
        # shed Gb3-laden podocytes; the lipid signs and the growth signs follow the joined renal signs; the heart
        # blocks follow storage in and fibrosis of the conduction tissue; the rest follow the vessel, autonomic and
        # airway storage. Coarse facies, thick lips, the hand, optic atrophy, behaviour, arthritis, muscle spasm,
        # fasciculations, tenesmus, malabsorption and anorexia have no route a paper is likely to name (not placed).
        "HP:0032568": [("Renal glycosphingolipid storage and podocyte injury", "Gb3-laden podocytes and their "
                                                                              "lysosomal inclusions shed into the "
                                                                              "urine as mulberry cells and bodies")],
        "HP:0003119": [("Nephrotic syndrome", "protein loss drives hepatic lipoprotein synthesis and slows "
                                              "clearance, so blood lipids change")],
        "HP:0001678": [("Fibrosis and extracellular matrix remodeling", "fibrosis of the conduction tissue slows or "
                                                                        "stops atrioventricular conduction"),
                       ("Cardiomyocyte glycosphingolipid storage", "Gb3 stored in conduction-system cells slows "
                                                                   "atrioventricular conduction")],
        "HP:0011710": [("Fibrosis and extracellular matrix remodeling", "fibrosis of the conduction tissue blocks a "
                                                                        "bundle branch"),
                       ("Cardiomyocyte glycosphingolipid storage", "Gb3 stored in conduction-system cells blocks a "
                                                                   "bundle branch")],
        "HP:0001658": [("Vascular endothelial glycosphingolipid storage and dysfunction", "Gb3 storage in coronary "
                                                                                          "endothelium narrows and "
                                                                                          "occludes the arteries")],
        "HP:0100543": [("Stroke", "brain infarcts damage cognition"),
                       ("Vascular endothelial glycosphingolipid storage and dysfunction", "small-vessel disease of "
                                                                                          "the brain (white matter "
                                                                                          "lesions) impairs "
                                                                                          "cognition")],
        "HP:0006536": [("Tissue-specific glycosphingolipid storage", "Gb3 stored in bronchial epithelium and smooth "
                                                                     "muscle narrows the airways")],
        "HP:0002014": [("Peripheral small-fiber and autonomic glycosphingolipid storage", "Gb3 in the enteric and "
                                                                                          "autonomic ganglia "
                                                                                          "disturbs gut motility")],
        "HP:0004322": [("Renal insufficiency", "chronic kidney failure in childhood stunts growth")],
        "HP:0000823": [("Renal insufficiency", "chronic kidney failure in childhood delays puberty")],
        # G3.30a-fabry-next-a: the ranked remainder. Glycosphingolipid metabolism fails where the enzyme is missing
        # (step 1), not only downstream of the stored Gb3; corneal dystrophy is the corneal deposit itself.
        "HP:0004343": [("Alpha-galactosidase A deficiency", "without the enzyme, Gb3 and other glycosphingolipids "
                                                            "are not broken down in the lysosome")],
        "HP:0001131": [("Ocular glycosphingolipid deposition", "Gb3 laid down in the corneal epithelium gives the "
                                                               "whorled corneal dystrophy")],
        # Anorexia follows the joined postprandial pain (Fabry reviews call the gut symptoms "a cause of anorexia");
        # malabsorption follows Gb3 stored in the villi, gut muscle and enteric nerves. Emphysema has no sentence
        # naming a cause in Fabry (not placed).
        "HP:0002039": [("Abdominal pain", "pain after meals puts the patient off food")],
        "HP:0002024": [("Tissue-specific glycosphingolipid storage", "Gb3 stored in the villi, gut smooth muscle and "
                                                                     "enteric nerves impairs absorption")],
        # Mitral regurgitation's import placements hang off the cardiomyocyte steps, but the valve is not muscle: Gb3
        # stored in valvular fibroblasts thickens the leaflets so the valve leaks.
        "HP:0001653": [("Tissue-specific glycosphingolipid storage", "Gb3 stored in valvular fibroblasts thickens and "
                                                                     "deforms the mitral leaflets, so the valve leaks")],
        # G3.30a-fabry-next-b: two dark steps (#5, #15) have a sound link in but none out to a checklist sign; renal
        # insufficiency is placed (not a skeleton symptom), so a `HAND` entry adds them beside its import placement.
        "HP:0000083": [("Renal microvascular endothelial glycosphingolipid storage", "Gb3-laden glomerular and "
                                                                                     "peritubular capillary "
                                                                                     "endothelium narrows the renal "
                                                                                     "microvessels, so filtration falls"),
                       ("Mitochondrial dysfunction and oxidative stress", "failing mitochondria and reactive oxygen "
                                                                          "species injure renal cells, so filtration "
                                                                          "falls")],
        # G3.30a-fabry-next-d: optic atrophy through a node for ischaemic optic neuropathy (`HAND_NODE`): a Fabry review
        # names it as the cause (37373893), and GL-3 deposits destabilise the optic nerve's vessels (31246960).
        "BIOLEAN:fabry_disease.ischaemic_optic_neuropathy": [
            ("Vascular endothelial glycosphingolipid storage and dysfunction", "Gb3 storage in the vessels feeding the "
                                                                              "optic nerve starves it of blood")],
        "HP:0000648": [("Ischaemic optic neuropathy", "the infarcted nerve fibres die, leaving a pale, atrophic disc")],
    },
    # G3.15ad-a: malaria's three blood-stage symptoms with no link in. Headache and myalgia are systemic symptoms of
    # the paroxysm (the TNF/cytokine burst at schizont rupture); thrombocytopenia is a blood-stage consequence
    # (platelet activation, consumption and splenic sequestration driven by the asexual parasitaemia).
    "malaria": {
        "HP:0002315": [("Erythrocytic schizont rupture and malaria paroxysm", "the inflammatory cytokine burst at "
                                                                              "schizont rupture gives headache")],
        "HP:0003326": [("Erythrocytic schizont rupture and malaria paroxysm", "the inflammatory cytokine burst at "
                                                                              "schizont rupture gives myalgia")],
        "HP:0001873": [("Erythrocytic schizont rupture and malaria paroxysm", "blood-stage infection activates and "
                                                                              "consumes platelets, lowering the count")],
        # G3.30a (remaining diseases): a sign-to-sign link off the joined anaemia, from the G3.30 candidate list
        # (G3.30 flagged it doubtful: acidosis and lung injury are other routes, which the model does not hold).
        "HP:0002098": [("Anemia", "severe anaemia starves the tissues of oxygen, giving acidosis and laboured "
                                  "breathing")],
        # G3.32-c: infected red cells stuck in the renal microvessels (and the rosettes that feed them) cut renal
        # blood flow and inflame the tubules, so acute kidney injury hangs off sequestration (steps 4 and 8).
        # G3.32-f: EPCR is also on the glomerular and peritubular kidney endothelium; EPCR-binding PfEMP1 and the loss
        # of EPCR's cytoprotective activated-protein-C function injure the renal microvasculature, so acute kidney
        # injury also hangs off EPCR-associated endothelial pathology (step 6).
        "HP:0001919": [("Infected erythrocyte sequestration and cytoadherence", "infected red cells sequestered in "
                        "renal glomerular and peritubular capillaries obstruct flow and injure the tubules"),
                       ("EPCR-associated endothelial pathology", "EPCR on the glomerular and peritubular kidney "
                        "endothelium is bound by PfEMP1 and loses its activated-protein-C cytoprotection, injuring "
                        "the renal microvasculature")],
        # G3.32-d: nausea and vomiting and raised CRP are blood-stage/paroxysm consequences (the systemic
        # inflammatory cytokine burst at schizont rupture); hyperbilirubinemia follows the haemolysis of uninfected
        # red cells in severe malarial anaemia (step 9), whose heme the liver turns to bilirubin.
        "HP:0002017": [("Erythrocytic schizont rupture and malaria paroxysm", "the systemic inflammatory cytokine "
                        "burst at schizont rupture gives nausea and vomiting")],
        "HP:0011227": [("Erythrocytic schizont rupture and malaria paroxysm", "the cytokine burst (IL-6) of the "
                        "asexual blood stage drives the liver's acute-phase C-reactive protein response")],
        "HP:0002904": [("Bystander Destruction of Uninfected Erythrocytes in Severe Malarial Anemia", "the haemolysis "
                        "of uninfected red cells releases heme the liver turns to bilirubin, raising it")],
        # G3.32-a: the cerebral branch's checklist sign. Reduced consciousness found no sound quote (G3.32); cognitive
        # impairment is the frequent long-term sequela of cerebral malaria, which a leaky blood-brain barrier gives
        # through neuroinflammation and neuronal injury (step 5).
        "HP:0100543": [("Blood-brain barrier dysfunction in cerebral malaria", "the leaky blood-brain barrier lets "
                        "plasma proteins and cytokines into the brain, injuring neurons and leaving lasting cognitive "
                        "impairment")],
        # G3.32-l: reduced consciousness off sequestration (step 4). The blood-brain barrier placement found no quote
        # naming the sign (G3.32, G3.32-a); a sentence search found sentences putting impaired consciousness down to
        # infected red cells sequestered in the cerebral microcirculation.
        "HP:0004372": [("Infected erythrocyte sequestration and cytoadherence", "infected red cells sequestered in "
                        "the cerebral microvessels obstruct flow, starving the brain of oxygen and lowering "
                        "consciousness")],
        # G3.32-l: abnormality of blood (HPO's parent of anaemia and thrombocytopenia). Its is_a placement off step 9
        # has no quote naming the parent sign; a sentence search ("haematological abnormalities" with a causal word)
        # found sentences putting it down to PfEMP1/RIFIN/STEVOR cytoadherence and sequestration, and to blood-stage
        # parasite load.
        "HP:0001871": [("Infected erythrocyte sequestration and cytoadherence", "PfEMP1-, RIFIN- and STEVOR-mediated "
                        "cytoadherence and rosetting remove and destroy red cells, white cells and platelets"),
                       ("Erythrocytic schizont rupture and malaria paroxysm", "the asexual blood-stage cycle destroys "
                        "red cells and its inflammatory burst consumes platelets and shifts the white cells")],
        # G3.32-n: the last two checklist signs, both cerebral-malaria brain damage. A morphological CNS abnormality
        # (HPO: a structural abnormality of the CNS) hangs off the leaky barrier (step 5) and off sequestration in the
        # cerebral microvessels (step 4); gait imbalance off the leaky barrier's lasting brain injury (step 5).
        "HP:0002011": [("Blood-brain barrier dysfunction in cerebral malaria", "the leaky blood-brain barrier lets "
                        "plasma proteins, cytokines and blood into the brain, which swells and is injured"),
                       ("Infected erythrocyte sequestration and cytoadherence", "infected red cells sequestered in "
                        "the cerebral microvessels obstruct flow and inflame the endothelium, injuring the brain")],
        "HP:0002141": [("Blood-brain barrier dysfunction in cerebral malaria", "the leaky blood-brain barrier injures "
                        "the brain, including the cerebellum and motor pathways, leaving survivors with poor "
                        "balance when walking")],
    },
    # G3.30a (remaining diseases): coronary artery disease's two signs off the joined myocardial infarction, from the
    # G3.30 candidate list.
    "coronary_artery_disease": {
        "HP:0100749": [("Myocardial Infarction", "ischaemic, dying heart muscle hurts")],
        "HP:0001645": [("Myocardial Infarction", "the infarct's ischaemic or scarred myocardium sets off ventricular "
                                                 "fibrillation")],
    },
    # G3.30a (remaining diseases): hemophilia A's joint signs off the joined joint bleed, from the G3.30 candidate list.
    "hemophilia_a": {
        "HP:0002829": [("Hemarthrosis", "blood in the joint distends the capsule and inflames the synovium, which "
                                        "hurts")],
        "HP:0001386": [("Hemarthrosis", "blood filling the joint space swells the joint")],
        "HP:0002758": [("Hemarthrosis", "iron from repeated joint bleeds inflames the synovium and destroys the "
                                        "cartilage, a secondary degenerative arthritis")],
    },
    # G3.21a-d-i-t-d-b-b: type 1 diabetes's polyphagia, on the checklist but in no DisMech link: hunger from too little
    # insulin, directly (the hypothalamus reads low insulin as starvation) or through cells that cannot take up glucose.
    "type_1_diabetes": {
        "HP:0002591": [("Insulin Deficiency", "too little insulin drives hunger: the brain reads low insulin (and low "
                                              "leptin) as starvation"),
                       ("Impaired Glucose Utilization", "cells that cannot take up glucose starve, and the energy "
                                                        "deficit drives eating")],
        # G3.21a-d-i-t-d-b-b-b-a: decreased serum 1,5-anhydroglucitol. Glucose filtered above the renal threshold
        # competes with 1,5-AG for tubular reabsorption, so 1,5-AG is lost in the urine and its serum level falls. The
        # skeleton has no glucosuria step, so the link hangs off hyperglycemia (#8).
        "HP:0410050": [("Hyperglycemia", "glucose filtered above the renal threshold blocks the tubular "
                                         "reabsorption of 1,5-anhydroglucitol, which is lost in the urine")],
    },
    # G3.15k-a: alpha-mannosidosis's decreased circulating immunoglobulin, which a targeted query found two
    # alpha-mannosidosis sentences for (enzyme deficiency lowers serum IgG; oligosaccharide storage causes the
    # hypogammaglobulinaemia).
    "alpha_mannosidosis": {
        "HP:0004313": [("MAN2B1 lysosomal alpha-mannosidase deficiency", "low alpha-mannosidase activity impairs the "
                                                                         "immune response and lowers serum IgG"),
                       ("Mannose-rich oligosaccharide lysosomal storage", "stored mannose-rich oligosaccharides "
                                                                          "impair lymphocytes, giving "
                                                                          "hypogammaglobulinaemia")],
        # G3.30a (alpha-mannosidosis): a sign-to-sign link off the joined immunodeficiency, from the G3.30 candidate
        # list (the other five candidates are skeleton symptoms, hand links in alpha_mannosidosis_links.json, or
        # dropped).
        "HP:0002718": [("Infantile form immunodeficiency", "too weak an antibody and phagocyte defence lets bacterial "
                                                           "infections come back again and again")],
        # G3.30a-alpha-mannosidosis-next: the two signs that share ataxia's cerebellar cause hang off cerebellar atrophy
        # (itself placed by anatomy), not off ataxia (G3.30: a shared cause needs a step, not a sign-to-sign link).
        "HP:0000639": [("Cerebellar atrophy", "a shrunken vestibulocerebellum cannot hold gaze steady, so the eyes "
                                              "drift and beat back")],
        "HP:0001260": [("Cerebellar atrophy", "loss of cerebellar control of the speech muscles gives slurred, "
                                              "ataxic speech")],
    },
    # G3.15ad-a: cystinosis's raised circulating alkaline phosphatase. The renal Fanconi syndrome wastes phosphate,
    # which gives hypophosphataemic rickets; raised bone ALP is the marker of that bone turnover.
    "cystinosis": {
        "HP:0003155": [("Electrolyte wasting, rickets, and growth failure", "phosphate wasting gives hypophosphataemic "
                                                                            "rickets, which raises bone alkaline "
                                                                            "phosphatase")],
        # G3.15p-cystinosis: from the G3.23 proposer's top 3 (corneal erosions and hypomagnesemia rank 1, ocular pain
        # rank 2), each read on G3.28 sentence-search seeds.
        "HP:0000495": [("Corneal cystine crystal deposition", "corneal crystals damage the epithelium, which erodes "
                                                              "again and again")],
        "HP:0200026": [("Corneal cystine crystal deposition", "corneal crystals and the nerve damage they cause give "
                                                              "eye pain"),
                       # G3.30a-cystinosis-next-e: a second route, off the joined erosions sign (sign to sign).
                       ("Recurrent corneal erosions", "each epithelial erosion bares the corneal nerves, which hurts")],
        "HP:0002917": [("Electrolyte wasting, rickets, and growth failure", "renal magnesium wasting lowers serum "
                                                                            "magnesium")],
        # G3.30a-cystinosis-next-f: the import placed it off the wasting step, whose name already says the losses;
        # papers give the renal Fanconi syndrome as the cause of the electrolyte imbalance, so a second route.
        "HP:0003111": [("Proximal tubule cell dysfunction and renal Fanconi syndrome", "the leaky proximal tubule "
                                                                                      "loses ions to the urine, so "
                                                                                      "their blood levels fall")],
        # G3.15p-cystinosis-next: the classic signs of rickets, off the skeleton's Rickets symptom (reached by step 4),
        # each read on G3.28 sentence-search seeds that name rickets as the cause.
        "HP:0002857": [("Rickets", "soft, poorly mineralised growth plates bend the knees inwards")],
        "HP:0000897": [("Rickets", "unmineralised cartilage swells the costochondral junctions")],
        "HP:0002007": [("Rickets", "soft skull bone and osteoid build-up give frontal bossing")],
        "HP:0003016": [("Rickets", "unmineralised osteoid accumulates at the growth plate and widens the metaphyses")],
        # Off Myopathy, not off storage: 36291130 finds cystinotic muscle wasting is not the direct result of storage.
        "HP:0003202": [("Myopathy", "the distal vacuolar myopathy wastes the muscles it involves")],
        "HP:0002059": [("Extrarenal tissue cystine accumulation", "cystine stored in the brain gives cerebral atrophy")],
        # G3.15p-cystinosis-next-a: the proximal tubule is where 25(OH)D is taken up (megalin) and 1-alpha hydroxylated,
        # so a damaged tubule alters circulating vitamin D; seeded on "vitamin D metabolism" sentences, HPO's exact
        # synonym ("low 1,25(OH)2 vitamin D" names the decreased child, D5).
        "HP:0100511": [("Proximal tubule cell dysfunction and renal Fanconi syndrome", "damaged proximal tubule cells "
                                                                                      "take up and 1-alpha hydroxylate "
                                                                                      "less 25(OH)D"),
                       # G3.30a (cystinosis): failing kidneys make less 1,25(OH)2D, a second route.
                       ("Renal insufficiency", "failing kidneys make less 1,25-dihydroxyvitamin D")],
        "HP:0000966": [("Extrarenal tissue cystine accumulation", "cystine stored in the skin impairs the sweat "
                                                                  "glands")],
        # G3.15p-cystinosis-next-b: from the G3.23 proposer's 11 unplaced terms, each read on G3.28 sentence-search
        # seeds. The eye and testis terms off storage (rank 1); the pigment terms off CTNS itself (rank 3), since
        # cystinosin sits in melanosomes and regulates melanin synthesis; the liver and marrow storage off CTNS, as
        # the storage step is their broader class, not their cause.
        "HP:0000580": [("Extrarenal tissue cystine accumulation", "cystine crystals in the retina damage the "
                                                                  "pigment epithelium and photoreceptors")],
        "HP:0007814": [("Extrarenal tissue cystine accumulation", "cystine crystals in the retina damage the "
                                                                  "pigment epithelium, which mottles")],
        "HP:0003251": [("Extrarenal tissue cystine accumulation", "cystine overload in Sertoli and Leydig cells and "
                                                                  "the epididymis gives azoospermia")],
        "HP:0001010": [("CTNS lysosomal cystine transporter deficiency", "melanosomal cystinosin loss lowers "
                                                                         "eumelanin synthesis")],
        "HP:0005599": [("CTNS lysosomal cystine transporter deficiency", "melanosomal cystinosin loss lowers "
                                                                         "eumelanin synthesis")],
        "HP:6001032": [("CTNS lysosomal cystine transporter deficiency", "without cystinosin, cystine builds up in "
                                                                         "liver cells")],
        "HP:6001033": [("CTNS lysosomal cystine transporter deficiency", "without cystinosin, cystine builds up in "
                                                                         "bone marrow cells")],
        # G3.30a (cystinosis): sign-to-sign links off joined signs, from the G3.30 candidate list (the skeleton
        # symptoms' ones are hand links in `cystinosis_links.json`). Dropped: acidosis off renal insufficiency (kidney
        # failure gives metabolic acidosis, the child already joined, D5; the tubule's own acidosis link drew 5 quotes
        # and none sound), EMG myopathic abnormalities off myopathy (an HPO child of myopathy, so the link would restate
        # it), failure to thrive off dysphagia (searched in G3.30a (Gaucher) on the same any-origin meaning, 0 sound;
        # and cystinosis dysphagia is an adult sign).
        "HP:0001824": [("Dysphagia", "trouble swallowing cuts what is eaten, so weight falls"),
                       ("Vomiting", "repeated vomiting loses food and fluid, so weight falls")],
        "HP:0007663": [("Corneal opacity", "a clouded cornea scatters light and blurs vision")],
        "HP:0000618": [("Corneal opacity", "dense corneal opacity blocks light from the retina")],
        # G3.30a-cystinosis-next-a: cystinosis sentences that name infants give generalized proximal tubular damage
        # (renal Fanconi syndrome), step 3, as the cause of failure to thrive, not the wasting of step 4.
        "HP:0001531": [("Proximal tubule cell dysfunction and renal Fanconi syndrome", "the Fanconi tubule wastes "
                                                                                       "water, salts and nutrients "
                                                                                       "from the first months of "
                                                                                       "life, so infants fail to "
                                                                                       "thrive")],
        # G3.30a-cystinosis-next-c: off storage, not the tubule step, whose own words name the term (the tubule link's
        # one quote named the first end's words); cystinosis sentences give cystine accumulation as its cause.
        "HP:0000114": [("Intralysosomal cystine accumulation and lysosomal dysfunction", "cystine stored in proximal "
                                                                                         "tubule cells injures them, "
                                                                                         "so the tubule fails")],
        # The tubule's and kidney failure's hematuria links found only feature lists; cystinosis stones bleed.
        "HP:0000790": [("Nephrolithiasis", "kidney stones abrade the urinary tract lining, which bleeds")],
        # G3.30a-cystinosis-next-d: off storage, as for HP:0000124: the corneal deposition step's own words name it.
        "HP:0000531": [("Intralysosomal cystine accumulation and lysosomal dysfunction", "cystine stored in corneal "
                                                                                         "cells comes out of solution "
                                                                                         "as crystals")],
        # G3.30a-cystinosis-next-g: off CTNS, as the skin pigment term: the one causal sentence a search of 200 papers
        # finds is the ctns-/- zebrafish's (34502306, loss of cystinosin "leading to ... delayed development").
        "HP:0001263": [("CTNS lysosomal cystine transporter deficiency", "without cystinosin, stored cystine slows "
                                                                         "development"),
                       # G3.15z-c: a second route. Two cystinosis papers give the infant Fanconi syndrome (its
                       # urinary losses) as the cause: "These losses also result in failure to thrive, developmental
                       # delay and rickets" (33822926), "Fanconi syndrome causes ... developmental delays" (28950840).
                       ("Proximal tubule cell dysfunction and renal Fanconi syndrome", "the infant Fanconi tubule "
                                                                                       "wastes water, salts and "
                                                                                       "nutrients, which slows "
                                                                                       "development")],
        # G3.15z-c: sign to sign, off the joined proteinuria: filtered protein reabsorbed by the tubule injures it and
        # the interstitium ("urinary protein is renotoxic ... by causing tubulointerstitial abnormalities", 21525165).
        "HP:0001969": [("Proteinuria", "protein reabsorbed from the tubular fluid overloads and injures the tubule "
                                       "cells and the interstitium around them")],
        # G3.15z-c: neurologic deterioration (an HPO exact synonym) off storage, as cerebral atrophy: "muscular and
        # neurological deterioration, appear due to the accumulation of cystine in different organs" (11121245).
        "HP:0002344": [("Extrarenal tissue cystine accumulation", "cystine stored in the brain wears down nerve "
                                                                  "function over the years")],
        # G3.15z-c: growth abnormality off the skeleton's Rickets symptom, as the rickets signs above; the general
        # rickets literature names it ("hypophosphatemic rickets leading to growth abnormalities", 38117452). The
        # import's route off step 4 must name the wasting, not rickets.
        "HP:0001507": [("Rickets", "unmineralised growth plates grow poorly and bend, so the bones grow abnormally")],
    },
    # G3.15y-b: two achondroplasia checklist terms that quotes already read name, which neither import places.
    "achondroplasia": {
        "HP:0002781": [("Craniofacial and upper-airway restriction", "midface hypoplasia and a small airway "
                                                                     "predispose to upper airway obstruction")],
        "HP:0003026": [("Impaired endochondral ossification and chondrodysplasia", "impaired ossification at the "
                                                                                   "growth plate shortens the long "
                                                                                   "bones")],
        # G3.15p-achondroplasia: from the G3.23 proposer's top 3 (recurrent otitis media, rank 1) and a sentence search
        # (brain stem compression, under the small foramen magnum, a skeleton symptom, as G3.15y's floppy infant).
        "HP:0000403": [("Craniofacial and upper-airway restriction", "midface hypoplasia and a short, horizontal "
                                                                     "Eustachian tube predispose to recurrent otitis "
                                                                     "media")],
        "HP:0002512": [("Foramen magnum stenosis", "a small foramen magnum compresses the brainstem at the "
                                                   "craniocervical junction")],
        # G3.15p-achondroplasia-next: from two sentence searches (G3.28). The craniocervical junction narrows on the
        # short skull base (41354855); motor delay beside its is_a placement, off the two causes papers name for it,
        # infant hypotonia and the small foramen magnum (both skeleton symptoms, as G3.15y's floppy infant).
        "HP:6000920": [("Cranial-base and vertebral synchondrosis dysplasia", "a short, dysplastic skull base narrows "
                                                                              "the craniocervical junction")],
        "HP:0001270": [("Floppy infant", "infant hypotonia delays the motor milestones"),
                       ("Foramen magnum stenosis", "a small foramen magnum compresses the cervicomedullary junction "
                                                   "and delays motor development")],
        # G3.15p-achondroplasia-next-c: short ribs under the FGFR3 and ossification steps, so
        # thoracic hypoplasia can hang off it (a hand link in the skeleton links file: "a small chest due to rib
        # shortening", 35238031); the joint hypermobility terms off FGFR3 itself ("Due to ... mutation in FGFR3 ...
        # hypermobile joints (hips, knees, shoulders)", 35525989).
        "HP:0000773": [("Prolonged FGFR3 signaling in growth-plate chondrocytes", "FGFR3 over-signalling at the "
                                                                                  "growth plate shortens the ribs"),
                       ("Impaired endochondral ossification and chondrodysplasia", "the ribs grow by endochondral "
                                                                                   "ossification, so they are short")],
        "HP:0045086": [("FGFR3 p.Gly380Arg gain-of-function with impaired receptor down-regulation",
                        "the FGFR3 mutation gives lax, hypermobile knees")],
        "HP:0045087": [("FGFR3 p.Gly380Arg gain-of-function with impaired receptor down-regulation",
                        "the FGFR3 mutation gives lax, hypermobile hips")],
        "HP:0002761": [("FGFR3 p.Gly380Arg gain-of-function with impaired receptor down-regulation",
                        "the FGFR3 mutation gives generalized ligamentous laxity")],
        # G3.15p-achondroplasia-next-d: a G3.30 candidate off the joined thoracic hypoplasia (a skeleton symptom):
        # "a narrowed chest may lead to pulmonary hypoplasia" (42596956) and five like it (sentence search, G3.28).
        "HP:0002089": [("Thoracic hypoplasia", "a small thorax restricts lung growth in utero")],
        # G3.15p-achondroplasia-next-e: two of the 16 unplaced terms, from sentence searches (G3.28). Kyphosis off
        # infant hypotonia ("kyphosis is related to hypotonia, macrocephaly and ligamentous laxity, causing a C-sitting
        # posture", 35986266) and off the vertebral bodies ("kyphosis ... due to anomalies of the vertebral bodies",
        # 37345656); polyhydramnios off the small chest ("reduced fetal swallowing caused by skeletal abnormalities
        # involving the chest cavity", 38003005).
        "HP:0002808": [("Floppy infant", "a hypotonic infant cannot hold the trunk upright, so it sits in a kyphosis"),
                       ("Impaired endochondral ossification and chondrodysplasia", "dysplastic, wedged vertebral "
                                                                                   "bodies curve the spine forward")],
        # G3.15z-d: polyhydramnios also off the joined floppy infant ("Intrauterine hypotonia causes polyhydramnios",
        # 29553044, general), and premature rupture of membranes off polyhydramnios ("Causes of PROM include infection,
        # polyhydramnios, ...", 39926690), both from sentence searches (G3.28), as G3.15z-c's sign-to-sign links.
        "HP:0001561": [("Thoracic hypoplasia", "a small chest impairs fetal swallowing, so amniotic fluid builds up"),
                       ("Floppy infant", "a hypotonic fetus swallows too little amniotic fluid, so it builds up")],
        "HP:0001788": [("Polyhydramnios", "excess amniotic fluid overdistends the uterus and the membranes rupture "
                                          "early")],
        # G3.15z-d: parietal bossing off the joined hydrocephalus ("macrocrania with frontal and parietal bossing—
        # suggestive of long-standing hydrocephalus", 42475747, a sentence search).
        "HP:0000242": [("Hydrocephalus", "a long-standing hydrocephalus enlarges the vault and bulges the parietal "
                                         "bones")],
        # G3.15p-achondroplasia-next-f: severe platyspondyly off the ossification step, from a sentence search (G3.28):
        # "severe platyspondyly and dumbbell-shaped deformity of tubular bones suggest dysregulated endochondral
        # ossification" (31463371, metatropic dysplasia).
        "HP:0004565": [("Impaired endochondral ossification and chondrodysplasia", "the vertebral bodies grow by "
                                                                                   "endochondral ossification, so "
                                                                                   "they stay flat")],
        # G3.15p-achondroplasia-next-g: short femoral neck off the ossification step, from a sentence search (G3.28):
        # "the femoral necks were shorter due to abnormal endochondral ossification" (42888238, a Schmid mouse).
        "HP:0100864": [("Impaired endochondral ossification and chondrodysplasia", "the femoral neck grows by "
                                                                                   "endochondral ossification, so it "
                                                                                   "is short")],
        # G3.15p-achondroplasia-next-h, -i: from sentence searches (G3.28), the Fgfr3 mouse-model ones by TITLE: and
        # CITES: (the Rett G3.15ah-f lesson: the papers name the knock-in mouse, not the disease). Choanal stenosis off
        # the small midface and the depressed nasal bridge ("depressed nasal bridge causing narrow nasal passages or
        # choanal stenosis", 39484187); limited hip extension off the lumbar lordosis (38610900); short femur, flared
        # metaphysis and femoral bowing off the mutation itself ("the femurs were short, curved, and thick with ...
        # flared metaphyses in FGFR3ACH mice", 28230213, a human G380R knock-in), femoral bowing keeping its is_a
        # placement.
        # G3.21a-d-i-t-d-c-d-a-a-a: malar flattening off the small midface, from a sentence search (G3.28): "flat
        # cheekbones attributed to mild mid-facial hypoplasia" (36457643, a case report).
        "HP:0000272": [("Craniofacial and upper-airway restriction", "a hypoplastic midface leaves the cheekbones "
                                                                     "flat")],
        "HP:0000452": [("Craniofacial and upper-airway restriction", "a hypoplastic midface narrows the nasal passages "
                                                                     "and choanae"),
                       ("Depressed nasal bridge", "a depressed nasal bridge narrows the nasal passages and choanae")],
        "HP:0003093": [("Lumbar hyperlordosis", "an uncorrected lumbosacral lordosis tilts the pelvis forward and "
                                                "flexes the hips, limiting their extension")],
        "HP:0003097": [("FGFR3 p.Gly380Arg gain-of-function with impaired receptor down-regulation",
                        "mice carrying the activating Fgfr3 mutation have short femurs")],
        "HP:0003015": [("FGFR3 p.Gly380Arg gain-of-function with impaired receptor down-regulation",
                        "mice carrying the activating Fgfr3 mutation have flared metaphyses")],
        "HP:0002980": [("Impaired endochondral ossification and chondrodysplasia", "impaired ossification bows the "
                                                                                   "femur, as it bows the legs"),
                       ("FGFR3 p.Gly380Arg gain-of-function with impaired receptor down-regulation",
                        "mice carrying the activating Fgfr3 mutation have curved, bowed femurs")],
        # G3.21a-d-i-t-d-c-d-a-a: a sign activating Fgfr3 knock-in mice show (short nasal bone, MP:0004471, paired with
        # short nasal bridge through a shared uPheno class; `mouse_sign_seeds.tsv`), under the mutation the sentences name.
        "HP:0003194": [("FGFR3 p.Gly380Arg gain-of-function with impaired receptor down-regulation",
                        "mice carrying an activating Fgfr3 mutation have short nasal bones")],
        # G3.15p-achondroplasia-next-k: neonatal short-limb short stature one step upstream, beside its is_a placement:
        # "premature hypertrophy of chondrocytes, leading to fatal short-limb dwarfism in newborn mice" (42098082,
        # PTHrP loss; next-j's Opus read named the cause as upstream of reduced longitudinal growth).
        "HP:0008921": [("Growth-plate chondrocyte dysregulation", "premature chondrocyte hypertrophy in the growth "
                                                                  "plate leaves the limbs short from birth")],
        # G3.30a (remaining diseases): two sign-to-sign links off joined signs, from the G3.30 candidate list.
        "HP:0011968": [("Floppy infant", "a hypotonic infant sucks and swallows weakly, so feeding is hard")],
        "HP:0002098": [("Upper airway obstruction", "a narrowed upper airway makes breathing laboured")],
    },
    # G3.15ah: Rett syndrome terms that a Europe PMC proximity search over a random 10 of the 24 unplaced found named
    # with a Rett mechanism (cortical thinning, muscle atrophy, motor deterioration), and the two regression signs whose
    # quotes name the regression itself as the cause (beside their is_a placements).
    "rett_syndrome": {
        "HP:0002120": [("Loss of MeCP2 Epigenetic Regulation", "Mecp2 deficiency thins the motor and somatosensory "
                                                                "cortex"),
                       ("Reduced Neuronal Soma Size", "smaller, densely packed neurons give a thinner cortex")],
        "HP:0003202": [("Loss of MeCP2 Epigenetic Regulation", "Mecp2 deficiency induces skeletal muscle atrophy")],
        "HP:0002333": [("Dysregulated Neuronal Gene Expression", "MECP2's transcriptional dysregulation contributes to "
                                                                 "progressive motor deterioration"),
                       ("Reduced Synapse and Dendritic Spine Density", "impaired synaptic plasticity contributes to "
                                                                       "progressive motor deterioration")],
        "HP:6001482": [("Developmental Regression", "the early regression is when purposeful hand use is lost")],
        "HP:6001483": [("Developmental Regression", "the early regression is when spoken language is lost")],
        # G3.15ah-a: the 2 of the 12 other unplaced terms (all but the autonomic QTc and coldness) whose proximity search
        # found a Rett mechanism: MeCP2 loss in excitatory or inhibitory neurons gives abnormal EEGs; Mecp2-null rats and
        # zebrafish are growth retarded.
        "HP:0002353": [("Loss of MeCP2 Epigenetic Regulation", "deleting MeCP2 from glutamatergic or GABAergic neurons "
                                                                "gives an abnormal, hyperexcitable EEG"),
                       ("Cortical Excitation/Inhibition Imbalance", "too little or too much inhibitory transmission "
                                                                    "gives epileptiform EEG activity")],
        "HP:0001510": [("Loss of MeCP2 Epigenetic Regulation", "loss of Mecp2 results in growth retardation")],
        # G3.15ah-d: the late motor signs, through a dopaminergic deficit (`HAND_NODE`). Mecp2 loss lowers tyrosine
        # hydroxylase, the rate-limiting enzyme of dopamine synthesis, in the substantia nigra and striatum.
        "BIOLEAN:rett_syndrome.dopaminergic_deficit": [
            ("Dysregulated Neuronal Gene Expression", "Mecp2 loss lowers tyrosine hydroxylase expression in "
                                                      "dopaminergic neurons, so less dopamine is made"),
            ("Loss of MeCP2 Epigenetic Regulation", "Mecp2-null mice and Rett patients have less brain dopamine")],
        "HP:0001332": [("Dopaminergic deficit", "the progressive dystonia of Rett is attributed to dysfunction of the "
                                                "dopaminergic system")],
        "HP:0002067": [("Dopaminergic deficit", "the dopamine deficit gives bradykinesia, as in parkinsonism")],
        # G3.15ah-f: four unjoined signs that a Mecp2 knockout shows, from PMC full-text sentence searches (G3.28):
        # nervous-system Mecp2 deletion prolongs the QTc (McCauley 2011 and its citers); MeCP2 loss in the enteric
        # nervous system slows gastro-oesophageal motility, worsened by scoliosis (41964096); Mecp2 loss in GABAergic or
        # forebrain neurons gives stereotyped movements; Mecp2-null mice are small and kyphotic.
        "HP:0005184": [("Loss of MeCP2 Epigenetic Regulation", "Mecp2 deletion in the nervous system prolongs the QTc "
                                                                "interval, through a larger late sodium current")],
        "HP:0002020": [("Loss of MeCP2 Epigenetic Regulation", "MeCP2 loss in the enteric nervous system slows "
                                                                "gastro-oesophageal motility, so acid refluxes"),
                       ("Scoliosis", "severe scoliosis raises intragastric pressure and delays gastric emptying")],
        "HP:0000733": [("Loss of MeCP2 Epigenetic Regulation", "Mecp2 loss in GABAergic or forebrain neurons gives "
                                                                "stereotyped movements")],
        "HP:0002808": [("Loss of MeCP2 Epigenetic Regulation", "Mecp2-deficient mice are small and kyphotic")],
        "HP:0004322": [("Loss of MeCP2 Epigenetic Regulation", "Mecp2 knockout mice have shorter bones and a smaller "
                                                                "skeleton")],
    },
    # G3.15p-friedreich: Friedreich ataxia terms placed from the G3.23 proposer's top 3 (sensory action potentials,
    # intention tremor, heart failure), and cervical cord atrophy, which anatomy put only under the dentate step, under
    # the ganglion loss that MRI and pathology papers name as its cause.
    "friedreich_ataxia": {
        "HP:0007078": [("Dorsal Root Ganglion Sensory Neuronopathy", "losing the sensory neurons' cell bodies in the "
                                                                     "ganglia leaves small or absent SNAPs")],
        "HP:0002080": [("Dentate Nucleus and Spinocerebellar Tract Degeneration", "dentate nucleus (cerebellar "
                                                                                  "outflow) damage gives intention "
                                                                                  "tremor")],
        "HP:0001635": [("Cardiomyocyte Mitochondrial Injury", "mitochondrial failure in cardiomyocytes ends in heart "
                                                              "failure")],
        "HP:0010873": [("Dorsal Root Ganglion Sensory Neuronopathy", "ganglion loss and its dorsal column axons thin "
                                                                     "the cervical cord")],
        # G3.30a (Friedreich ataxia): sign-to-sign links off joined signs, from the G3.30 candidate list. Dropped:
        # diminished deep tendon reflex (its own wording task, G3.15p-friedreich-next-e), muscle weakness and hand
        # muscle atrophy (motor signs a sensory neuropathy does not give; Friedreich weakness is pyramidal), pes cavus
        # and hammertoe (foot deformity from muscle imbalance, the skeleton's step 9 route), incoordination (ataxia is
        # itself impaired coordination, HPO's definition, so the link would restate it).
        "HP:0003448": [("Sensory neuropathy", "damaged sensory nerve fibres conduct more slowly")],
        "HP:0002527": [("Progressive Gait and Limb Ataxia", "an ataxic, unsteady gait ends in falls")],
        "HP:0002141": [("Progressive Gait and Limb Ataxia", "ataxia throws walking off balance")],
        "HP:0002312": [("Progressive Gait and Limb Ataxia", "uncoordinated limbs drop things and bump into objects")],
        "HP:0007010": [("Progressive Gait and Limb Ataxia", "limb ataxia spoils precise hand movements such as "
                                                            "writing")],
        "HP:0001123": [("Optic Atrophy", "lost optic nerve fibres leave gaps in the visual field")],
        # G3.30a-friedreich-next: hammertoe under step 9 beside its pes cavus link (the same foot deformity from
        # muscle imbalance), searched with it. G3.30a-friedreich-next-a: neither it nor pes cavus is re-placed; the cause
        # sentences name a motor neuropathy (CMT), not this sensory one, and spasticity has one hedged TCS sentence.
        "HP:0001765": [("Progressive Skeletal Deformity", "the progressive foot deformity of a growing skeleton "
                                                          "bends the toes into hammertoes")],
        "HP:0003115": [("Hypertrophic Cardiomyopathy", "the thickened, remodelled myocardium gives an abnormal ECG"),
                       # G3.21a-d-i-t-d-c-d-b: the conditional Fxn mice's sign (`mouse_sign_seeds.tsv`; MGI's prolonged
                       # PR interval), under the frataxin loss the mouse sentences name: Fxn knockdown mice have an
                       # abnormal ECG that restoring frataxin makes normal (29257745).
                       ("Frataxin Deficiency and Iron-Sulfur Cluster Assembly Defect",
                        "mice with too little frataxin have an abnormal ECG")],
        # G3.21a-d-i-t-d-c-d-b: the neuron (Eno2-cre) Fxn deletion's sign, abnormal nerve conduction (11175786), under
        # the frataxin loss; frataxin-deficient YG8R mice have abnormal sensory nerve potentials (28009062).
        "HP:0003134": [("Frataxin Deficiency and Iron-Sulfur Cluster Assembly Defect",
                        "nerves of mice with too little frataxin conduct abnormally")],
    },
    # G3.12r-d: cystic fibrosis checklist terms no import places, or places only by anatomy, under the step the
    # diagnostic and physiology literature names (the sweat test, nasal potential difference, spirometry).
    "cystic_fibrosis": {
        "HP:0012236": [("Sweat Gland Dysfunction", "the sweat duct cannot reabsorb chloride without CFTR, so sweat "
                                                   "chloride is high")],
        "HP:6000725": [("Sweat Gland Dysfunction", "the salt the sweat duct fails to reabsorb is left on the skin")],
        "HP:6000100": [("ENaC Hyperactivity and Sodium Hyperabsorption", "raised sodium absorption by the nasal "
                                                                         "epithelium makes the potential difference "
                                                                         "more negative")],
        "HP:0032359": [("Small-Airway Obstruction", "mucus in the small airways lowers mid-expiratory flow")],
        "HP:0032342": [("Small-Airway Obstruction", "obstructed airways lower FEV1"),
                       ("Neutrophilic Airway Inflammation", "airway neutrophils and their elastase track FEV1 "
                                                            "decline"),
                       # G3.12r-j: the step had no route to a kept symptom (only a reverse link to exocrine
                       # insufficiency); a sound quote here also lights Impaired Pancreatic Organogenesis (#15).
                       ("CF-Related Diabetes", "insulin deficiency is catabolic and raised airway glucose favours "
                                               "infection, so FEV1 falls faster")],
        "HP:0002014": [("Fat Malabsorption", "unabsorbed fat gives bulky, frequent, loose stools")],
        "HP:0006528": [("Neutrophilic Airway Inflammation", "chronic neutrophilic inflammation drives progressive "
                                                            "lung disease")],
        # G3.30a (remaining diseases): clubbing beside its anatomy placement, off bronchiectasis (the chronic
        # suppurative lung disease papers name as its cause), from the G3.30 candidate list.
        "HP:0100759": [("Bronchiectasis", "chronic suppurative lung disease gives digital clubbing")],
        # G3.12r-q: CF's one unplaced checklist symptom, off CF bone disease (#29), which had no route to a kept
        # symptom (G3.12r-o). CF papers rarely say why urine calcium is high (31935940 lists CF beside renal causes).
        "HP:0002150": [("CF Bone Disease", "net bone resorption releases calcium, which the kidney excretes")],
    },
    # G3.12w-b: phenylketonuria's metabolite and pigment signs, and three neurological ones, under the step the PKU
    # biochemistry and clinical literature names. The metabolites hang off hyperphenylalaninaemia (the excess Phe is
    # transaminated, conjugated or excreted), not off phenylketone accumulation, which would name one thing twice.
    "phenylketonuria": {
        "HP:0004920": [("Hyperphenylalaninemia", "excess phenylalanine is transaminated to phenylpyruvic acid, which "
                                                 "rises in blood"),
                       # G3.12w-d-a: the papers that name the blood put the rise on the enzyme loss itself
                       # (36397260, 32354070), not on raised Phe (G3.12w-d); the hyperphenylalaninaemia link stays.
                       ("Hepatic PAH Enzyme Deficiency", "without hepatic PAH, phenylalanine cannot become tyrosine "
                                                         "and is transaminated to phenylpyruvic acid, which "
                                                         "accumulates in blood")],
        "HP:0034458": [("Hyperphenylalaninemia", "excess phenylalanine is transaminated to phenylpyruvic acid, which "
                                                 "spills into the urine")],
        "HP:0410066": [("Hyperphenylalaninemia", "excess phenylalanine goes down minor pathways whose benzoate end "
                                                 "is conjugated with glycine to hippuric acid")],
        "HP:6000281": [("Hyperphenylalaninemia", "excess phenylalanine is conjugated by gamma-glutamyl transferase "
                                                 "and excreted as gamma-glutamylphenylalanine")],
        "HP:0005982": [("Biallelic PAH Pathogenic Variant Burden", "misfolding PAH variants are degraded, so little "
                                                                   "enzyme protein is left")],
        "HP:0002286": [("Impaired Melanin Biosynthesis", "too little melanin lightens the hair")],
        "HP:0000635": [("Impaired Melanin Biosynthesis", "too little melanin in the iris stroma leaves the eyes blue")],
        "HP:0010864": [("Brain Phenylalanine Toxicity", "untreated, high brain phenylalanine in infancy gives severe "
                                                        "intellectual disability")],
        # G3.12w-c: hyperactivity and ADHD also off brain phenylalanine toxicity, as 42353313 and 41228482 say
        # raised (blood and brain) Phe gives them; the is_a placement under neurocognitive dysfunction stays.
        "HP:0000752": [("Brain Phenylalanine Toxicity", "raised brain phenylalanine gives attention deficits and "
                                                        "hyperactivity")],
        "HP:0007018": [("Reduced Dopamine Biosynthesis", "too little prefrontal dopamine gives attention deficits and "
                                                         "hyperactivity"),
                       ("Brain Phenylalanine Toxicity", "raised brain phenylalanine gives attention deficits and "
                                                        "hyperactivity")],
        "HP:0001347": [("White Matter and Subcortical Structural Injury", "injury to the corticospinal white matter "
                                                                          "gives brisk reflexes"),
                       # G3.12w-e: the PKU papers put brisk reflexes on raised Phe (reversible on the diet,
                       # 37081197), not on the white matter; the white-matter link stays.
                       ("Hyperphenylalaninemia", "raised phenylalanine gives brisk tendon reflexes, which ease when "
                                                 "metabolic control returns")],
        # G3.12w-e: three behaviour signs and a skin sign that the sentence searches put on raised (blood)
        # phenylalanine itself (40129777, 39484072, 41228482; 37600771 for the skin, which improves on Phe
        # restriction), so they hang off the step, as the metabolites do. No hand link for cataract, dry skin,
        # compulsive behaviour or self-mutilation: the papers only list them, name the disease as the cause, or
        # (cataract) call it not PKU's own.
        "HP:0000709": [("Hyperphenylalaninemia", "persistently high phenylalanine gives psychotic symptoms")],
        "HP:0000737": [("Hyperphenylalaninemia", "raised blood phenylalanine gives irritability and mood swings")],
        "HP:0000718": [("Hyperphenylalaninemia", "raised blood phenylalanine gives aggression")],
        "HP:0100324": [("Hyperphenylalaninemia", "raised phenylalanine gives sclerodermatous skin, which improves on "
                                                 "phenylalanine restriction")],
        # G3.12w-h: compulsive behaviour and self-mutilation off low brain serotonin synthesis (step 11), a route
        # never searched: general sentences put compulsivity on lost central serotonin synthesis (Tph2 knockouts,
        # 42151641; a tryptophan-free diet, 28280881) and self-mutilation on dietary tryptophan deficiency's
        # serotonin depletion (37365666), the PKU mechanism (Phe blocks brain tryptophan uptake). The is_a links stay.
        "HP:0000722": [("Reduced Serotonin Biosynthesis", "too little brain serotonin synthesis gives compulsive, "
                                                          "repetitive behaviour")],
        "HP:0000742": [("Reduced Serotonin Biosynthesis", "too little brain serotonin, as from tryptophan deficiency, "
                                                          "gives self-mutilation")],
    },
    # G3.31-a-b-a-ctx-a: CTX's chemistry and skin signs under the step its biochemistry names. The bile alcohols hang
    # off the disinhibited precursor synthesis (7-alpha-hydroxylated precursors the blocked 27-hydroxylase cannot
    # take on are 25-hydroxylated in the microsomes and excreted as bile alcohol glucuronides), not off their own
    # accumulation, which would name one thing twice; CSF cholestanol off the plasma and tissue excess, which crosses
    # a leaky blood-brain barrier. The skin xanthomas off the same excess, as no skin deposition step exists; and
    # diarrhoea also off the bile acid deficiency (it goes on chenodiol), beside its is_a placement. G3.31-a-b-a-ctx-a-a:
    # xanthomatosis off the same excess too, since the papers put xanthomas (unqualified) on cholestanol deposited in
    # tissues in general, while every sentence on tendons names tendon xanthomas, the child (D5).
    "cerebrotendinous_xanthomatosis": {
        "HP:0000991": [("Cholestanol and bile alcohol accumulation", "cholestanol and cholesterol deposited in "
                                                                     "tissues form xanthomas")],
        "HP:6000821": [("Chenodeoxycholic acid deficiency and disinhibited bile acid precursor synthesis",
                        "upregulated CYP7A1 floods the pathway; the stalled precursors are 25-hydroxylated into bile "
                        "alcohols that rise in plasma")],
        "HP:6001007": [("Chenodeoxycholic acid deficiency and disinhibited bile acid precursor synthesis",
                        "the stalled precursors are made into bile alcohol glucuronides excreted in the urine")],
        "HP:6000203": [("Cholestanol and bile alcohol accumulation", "excess plasma cholestanol crosses the "
                                                                     "blood-brain barrier into the CSF")],
        "HP:0001114": [("Cholestanol and bile alcohol accumulation", "cholestanol and cholesterol deposit in the "
                                                                     "eyelid skin as xanthelasma")],
        "HP:0031290": [("Cholestanol and bile alcohol accumulation", "cholestanol and cholesterol deposit in the "
                                                                     "skin as tuberous xanthomas")],
        "HP:0002014": [("Chenodeoxycholic acid deficiency and disinhibited bile acid precursor synthesis",
                        "too little chenodeoxycholic acid (or the bile alcohols in the gut) gives chronic diarrhoea, "
                        "which chenodiol corrects")],
    },
    # G3.41-b: Huntington disease's signs no import places, under the step free Europe PMC sentence searches name
    # (rigidity: late loss of direct-pathway D1 MSNs, 39500579, 35095429; personality change and dementia: mutant
    # huntingtin aggregating in striatum and cortex, 40537007; broad-based gait: "a classical presentation of chorea",
    # 29670796; white matter: the CAG expansion, 40748199, and mHTT's hold on oligodendrocyte transcription (MYRF),
    # 40772422). Oral motor hypotonia stays unplaced: the HD papers only list it (ataxia: G3.41-b-a, below). The two
    # neuronal loss signs are step 9 itself (the mapping file), so no link.
    "huntington_disease": {
        "HP:0002063": [("Medium Spiny Neuron Degeneration", "late loss of direct-pathway (D1) MSNs as well as indirect "
                                                            "ones gives rigidity and a hypokinetic state")],
        "HP:0000751": [("Medium Spiny Neuron Degeneration", "loss of striatal neurons in the fronto-striatal circuits "
                                                            "gives personality change"),
                       ("Mutant Huntingtin Protein Aggregation", "mutant huntingtin aggregating in striatum and cortex "
                                                                 "gives personality change")],
        "HP:0000726": [("Mutant Huntingtin Protein Aggregation", "mutant huntingtin aggregating in striatum and cortex "
                                                                 "gives dementia")],
        "HP:0002136": [("Chorea", "choreic movements of trunk and legs widen the base of the gait"),
                       ("Cerebellar atrophy", "cerebellar degeneration gives a broad-based gait and stance")],
        # G3.41-b-a: HD also loses cerebellar Purkinje and deep nuclear neurons (22925167, 30635944), and the papers
        # that give ataxia a cause name that loss, not the striatum (22925167, 32317916, 33343504), so the three
        # ataxic signs hang off a node for it (`HAND_NODE`), reached from the expansion (Purkinje cell loss in
        # HdhQ200 knock-in mice, 23195593). Not the juvenile-range step: the neuropathology series are adult-onset.
        "HP:0001272": [("HTT CAG Repeat Expansion", "the expanded CAG repeat leads to loss of cerebellar Purkinje and "
                                                    "deep nuclear neurons and cerebellar atrophy")],
        "HP:0001251": [("Cerebellar atrophy", "cerebellar degeneration gives ataxia")],
        "HP:0002066": [("Cerebellar atrophy", "cerebellar degeneration gives gait ataxia")],
        "HP:0002500": [("HTT CAG Repeat Expansion", "the expanded CAG repeat leads to white matter degeneration and "
                                                    "demyelination"),
                       ("Transcriptional Dysregulation", "mutant huntingtin binds MYRF and lowers myelin gene "
                                                         "transcription in oligodendrocytes, so myelin and white "
                                                         "matter are lost")],
    },
}
# G3.21a-d-f-a: intermediates a person adds where no DisMech step stands for what the papers name: slug -> id off the
# checklist -> its names. An HPO id takes HPO's label and synonyms (no names given); where HPO has no term, a local
# `BIOLEAN:` id takes the names given, label first (G3.15ah-d). Each gets an entity and is placed by its own `HAND`
# entry; other `HAND` entries may name it (by its label) as their agent, chaining by `viaPhenotype`. Off the checklist,
# it counts as neither symptom nor step.
HAND_NODE: dict[str, dict[str, tuple[str, ...]]] = {
    "alzheimers": {"HP:0034694": ()},  # Substantia nigra dopaminergic neuron loss
    # G3.43-b-a-a-a-a: HPO's nearest terms are each half of it: Extramedullary hematopoiesis (HP:0001978) is outside the
    # marrow only, Granulocytic hyperplasia (HP:0012138) the marrow only, Myeloproliferative disorder is under Leukemia.
    "chronic_granulomatous_disease": {"BIOLEAN:chronic_granulomatous_disease.altered_haematopoiesis": (
        "Altered haematopoiesis", "alteration of haematopoiesis homeostasis", "emergency haematopoiesis",
        "emergency hematopoiesis", "emergency granulopoiesis", "enhanced myelopoiesis", "myeloid hyperplasia",
        "extramedullary haematopoiesis", "extramedullary hematopoiesis")},
    # G3.30a-fabry-next-d: HPO has only the two subtypes (arteritic, nonarteritic anterior), not their parent.
    "fabry_disease": {"BIOLEAN:fabry_disease.ischaemic_optic_neuropathy": (
        "Ischaemic optic neuropathy", "ischemic optic neuropathy", "anterior ischemic optic neuropathy")},
    # G3.15ah-d: Rett papers name a dopaminergic deficit as the cause of dystonia and bradykinesia (40448273, 34673817,
    # 38250256). HPO has only CSF dopamine (HP:0012656) and nigral neuron loss (HP:0034694, which Rett lacks); GO's
    # dopamine biosynthesis or secretion would make the node a process whose loss is the cause, flipping every sign.
    # G3.15p-gaucher-next-h: HPO has no bone-crisis term; the Gaucher registry's clinical event (acute bone pain
    # needing immobilisation and narcotics, with fever, raised white count or periosteal elevation).
    "gaucher_disease": {"BIOLEAN:gaucher_disease.bone_crisis": (
        "Bone crisis", "bone crises", "acute bone crisis", "painful bone crisis", "Gaucher crisis")},
    "huntington_disease": {"HP:0001272": ()},  # Cerebellar atrophy (G3.41-b-a; on the checklist only as occasional)
    # G3.43-c-a-d-c: HPO's Arterial stenosis (HP:0100545) and Renal artery stenosis (HP:0001920) are each one form of
    # it, and the papers name the lesion as "NF1 vasculopathy" as often as by the narrowed artery.
    "neurofibromatosis_type_1": {"BIOLEAN:neurofibromatosis_type_1.vasculopathy": (
        "NF1 vasculopathy", "vasculopathy", "NF1-related vasculopathy", "NF1-associated vasculopathy",
        "renal vasculopathy", "arterial stenosis", "renal artery stenosis", "neointima formation",
        "vascular stenosis"),
        # G3.43-c-b-a: as Rett's below; NF1 papers name it as reduced (striatal) dopamine as often as by a word for
        # the deficit.
        "BIOLEAN:neurofibromatosis_type_1.dopaminergic_deficit": (
            "Dopaminergic deficit", "dopamine deficiency", "dopamine deficit", "dopaminergic dysfunction",
            "dopamine dysfunction", "reduced dopamine", "reduced striatal dopamine", "reduced dopamine signaling")},
    "rett_syndrome": {"BIOLEAN:rett_syndrome.dopaminergic_deficit": (
        "Dopaminergic deficit", "dopamine deficiency", "dopamine deficit", "dopaminergic dysfunction",
        "dopamine dysfunction")},
}
# G3.43-c-a-d-b: causes a person adds beside the skeleton's own root, where checklist signs come from a wider lesion
# than the skeleton's: slug -> local `BIOLEAN:` id -> label. Each is a variant entity (a lesion, not a sign), so g3.py
# reads a chain from it as one from a cause (`drop_unreached_sign_branches` would drop one from an unreached
# phenotype). Nothing places it; `HAND` entries name it (by its label) as their agent, and it gets an entity only when
# a written link starts at it. Neurofibromatosis type 1: the 17q11.2 microdeletion (ORPHA:97685, OMIM:613675) removes
# NF1 with its neighbours (SUZ12, RNF135), as Smith-Magenis's DisMech step "Contiguous-Gene Deletion at 17p11.2"
# removes RAI1 with its neighbours.
HAND_ROOT: dict[str, dict[str, str]] = {
    "neurofibromatosis_type_1": {
        "BIOLEAN:neurofibromatosis_type_1.contiguous_gene_deletion_17q11_2": "Contiguous-Gene Deletion at 17q11.2"},
}
# G3.21a-d-c: one placement for a whole HPO branch: slug -> [(HPO root, agent, why)]. Every checklist term at or under
# the root that no import and no `HAND` entry places goes under the agent, so a few shared steps stand in for one hand
# entry a term (an empty `HAND` entry keeps a term out). Each link is still its own claim with its own quote (D5).
HAND_BRANCH: dict[str, list[tuple[str, str, str]]] = {
    # G3.43-b-a-b: chronic granulomatous disease's infection signs that HPO files under an infection root no step's
    # link reaches (Unusual infection: sinusitis, recurrent sinusitis and tonsillitis, recurrent aphthous stomatitis;
    # Recurrent infections itself is step 7, so it is not placed), abscesses and enlarged nodes by site. Each hangs off
    # the killing defect, as the branch's other signs (Abscess, Lymphadenopathy) already do.
    "chronic_granulomatous_disease": [
        ("HP:0032101", "Impaired microbial killing and recurrent infection", "organisms the phagocytes fail to kill "
                                                                              "cause the infection"),
        ("HP:0025615", "Impaired microbial killing and recurrent infection", "organisms the phagocytes fail to kill "
                                                                              "form the abscess"),
        ("HP:0002716", "Impaired microbial killing and recurrent infection", "organisms the phagocytes fail to kill "
                                                                              "infect the nodes, which swell"),
    ],
    # Alzheimer's behavioural and psychiatric signs. HPO defines them on the whole nervous system and no DisMech step
    # has a limbic or frontal location, so anatomy cannot place them; three steps carry them in the literature.
    "alzheimers": [
        ("HP:0011446", "Neurofibrillary Tangle Formation", "tangle burden in frontal, cingulate and limbic cortex "
                                                           "tracks agitation, apathy and psychosis"),
        ("HP:0011446", "Cortical and Entorhinal Neuronal Loss", "loss of frontal and limbic cortical neurons gives "
                                                                "the behavioural and psychiatric signs"),
        ("HP:0011446", "Basal Forebrain Cholinergic Neuron Degeneration", "the cholinergic deficit gives "
                                                                          "neuropsychiatric signs, which "
                                                                          "cholinesterase inhibitors ease"),
    ],
}
# G3.12r-j: a hand agent name that is both a skeleton step and a skeleton symptom means the symptom (cystic fibrosis:
# Bronchiectasis, so clubbing hangs off the sign), unless listed here: then the step is the agent, so the link
# continues the chains that reach the step.
HAND_STEP_AGENT: set[tuple[str, str]] = {("cystic_fibrosis", "CF-Related Diabetes"),
                                         ("phenylketonuria", "Hyperphenylalaninemia"),
                                         ("type_1_diabetes", "Hyperglycemia")}
# G3.43-b-a-d: placements a person turned down, by link id, so a plain `links` rerun does not write them back; all are
# a broad grouping term placed only because a step links to its child. A term none of whose links is left gets no
# entity.
DROPPED: dict[str, set[str]] = {
    # G3.42-a: the mapping file already counts muscle weakness and cardiomyopathy through the skeleton signs below them.
    "duchenne_muscular_dystrophy": {"progressiveMuscleDegeneration__muscleWeakness", "myocardialFibrosis__cardiomyopathy_2"},
    # G3.43-c-a: "9 too-broad is_a links dropped".
    "neurofibromatosis_type_1": {
        "melanocytePigmentationProgramActivation__abnormalityOfTheEye", "melanocytePigmentationProgramActivation__macule",
        "schwannCellNeurofibromaInitiation__abnormalityOfTheNervousSystem",
        "mastCellRichNeurofibromaMicroenvironment__abnormalityOfTheNervousSystem",
        "neurodevelopmentalGABAergicPlasticityDefect__abnormalityOfTheNervousSystem",
        "opticGliomaMTORDependentMaintenance__abnormalityOfTheNervousSystem",
        "osteoblastOsteoclastRemodelingDefect__abnormalityOfTheSkeletalSystem",
        "schwannCellNeurofibromaInitiation__neoplasmOfTheSkin", "mastCellRichNeurofibromaMicroenvironment__neoplasmOfTheSkin"},
    # G3.43-d: left out of the first file.
    "smith_magenis_syndrome": {
        "rai1Haploinsufficiency__atypicalBehavior", "hypothalamicSatietyDysregulationAndHyperphagia__atypicalBehavior",
        "rai1Haploinsufficiency__abnormalityOfTheThyroidGland", "contiguousGeneDeletionAt17p112__abnormalityOfTheImmuneSystem",
        "contiguousGeneDeletionAt17p112__abnormalMiddleEarMorphology",
        "contiguousGeneDeletionAt17p112__abnormalCardiovascularSystemMorphology"},
    # G3.31-a-b-a-ctx-a: anatomy placements with the wrong mechanism. Xanthelasma is eyelid skin, not the lens's
    # cholestanol (it hangs off the plasma excess by hand); and the dysfunction steps cannot shrink the brain or
    # injure its white matter, which CNS sterol deposition does (those links stay).
    "cerebrotendinous_xanthomatosis": {
        "ocularCholestanolDepositionAndCataractogenesis__xanthelasma",
        "cerebellarCorticospinalAndBulbarPathwayDysfunction__cerebellarAtrophy",
        "extrapyramidalAndNeuropsychiatricInvolvement__cerebellarAtrophy",
        "extrapyramidalAndNeuropsychiatricInvolvement__cerebralAtrophy",
        "extrapyramidalAndNeuropsychiatricInvolvement__abnormalPeriventricularWhiteMatterMorphology"},
}
# Seeds a person chose: for a placed link that no earlier quoted paper names by the symptom's label, the papers quoted
# for the skeleton link whose mechanism it shares (G3.12m), which also stand in for `imported_pmids`; or papers found
# by hand (G3.12n). Every link's hand seeds go after its other seeds.
HAND_SEEDS: dict[str, dict[str, list[str]]] = {
    # G3.32-d: papers a person picked from Europe PMC sentence searches (cytokine release / sequestration ischaemia
    # gives nausea and vomiting; parasite density and the blood-stage cytokine burst raise CRP; haemolysis of
    # parasitised and non-parasitised red cells raises bilirubin).
    "malaria": {
        "erythrocyticSchizontRuptureAndMalariaParoxysm__nauseaAndVomiting": ["42261285", "37728713"],
        "erythrocyticSchizontRuptureAndMalariaParoxysm__elevatedCirculatingCReactiveProteinConcentration":
            ["41799261", "40277833", "41591224"],
        "bystanderDestructionOfUninfectedErythrocytesInSevereMalarialAnemia__hyperbilirubinemia":
            ["39974222", "42654766"],
        # G3.32-a: a sentence search (blood-brain barrier and cognitive terms with a causal word), cut by hand.
        "bloodBrainBarrierDysfunctionInCerebralMalaria__cognitiveImpairment":
            ["35800259", "36300890", "41913579", "37496995", "38671843"],
        # G3.32-l: a sentence search (a consciousness term, a barrier or sequestration term and a causal word).
        "infectedErythrocyteSequestrationAndCytoadherence__reducedConsciousness": ["23906771", "39246754"],
        "infectedErythrocyteSequestrationAndCytoadherence__abnormalityOfBloodAndBloodFormingTissues": ["37638257"],
        "erythrocyticSchizontRuptureAndMalariaParoxysm__abnormalityOfBloodAndBloodFormingTissues":
            ["21144084", "42220499", "32095139"],
        # G3.32-n: a sentence search (a barrier or sequestration term, a brain-injury or neuropathology term and a
        # causal word); gait imbalance's two searches found no sentence reaching a step, so it has no hand seed.
        "bloodBrainBarrierDysfunctionInCerebralMalaria__morphologicalCentralNervousSystemAbnormality":
            ["37593329", "37200952", "43066088", "40564791"],
        "infectedErythrocyteSequestrationAndCytoadherence__morphologicalCentralNervousSystemAbnormality":
            ["43065649", "43066088", "40457525"],
    },
    # G3.15p-ald: papers whose sentences the G3.28 sentence search kept, after the seeds-only read found none sound
    # (primary adrenal insufficiency raises ACTH by lost feedback; descending spinal pathway loss gives neurogenic
    # bladder).
    "adrenoleukodystrophy": {
        "adrenocorticalDysfunction__increasedCirculatingACTHLevel": ["42898843", "34489864", "42082491"],
        "adrenomyeloneuropathySpinalCordAxonopathy__neurogenicBladder": ["41732267", "42907954", "39186315",
                                                                         "34372895"],
        # G3.15p-ald-next: one G3.28 search a link (corticospinal or myelopathy causes of spasticity and spastic gait;
        # demyelination leading to dementia or hemiparesis; axonal loss shrinking the cord; ACTH pigmenting the skin).
        "adrenomyeloneuropathySpinalCordAxonopathy__spasticity": ["32752260", "35983253", "38409777", "41560358",
                                                                   "34308255"],
        "adrenomyeloneuropathySpinalCordAxonopathy__spasticGait": ["38213348", "32425740", "37593693", "34308255"],
        "adrenomyeloneuropathySpinalCordAxonopathy__atrophyOfTheSpinalCord": ["39611182", "29956263", "38114733",
                                                                              "42120375"],
        "adrenomyeloneuropathySpinalCordAxonopathy__impairedContinence": ["32752260"],
        "inflammatoryCerebralDemyelination__dementia": ["37626591", "38390857", "41079802"],
        "inflammatoryCerebralDemyelination__hemiparesis": ["36193269"],
        "adrenocorticalDysfunction__abnormalSkinPigmentation": ["28658350", "32952553", "30766828"],
    },
    "sickle_cell_disease": {  # quoted for hemoglobinPolymerization__redBloodCellSickling, chronicOrganDamage__recurrentInfections
        "hemoglobinPolymerization__increasedRedCellSicklingTendency": ["43087923", "42652065", "40324066", "42621990",
                                                                       "40934727", "38004527"],
        "chronicOrganDamage__recurrentBacterialInfections": ["42411720", "42621990", "41952925", "42756920", "42666996",
                                                             "33353987"],
        # G3.12n: papers a person found by Europe PMC sentence search, read before any searcher's papers
        "vasoOcclusion__abdominalPain": ["20215064", "30843001", "31949419", "27039317", "15833695", "18390028"],
        "abnormalityOfTheSpleen__targetCells": ["31696780", "7281006", "28476929", "31010830"],
    },
    # G3.15ad: the epidermal-barrier papers (Holleran 1993, 1994 and later) and the review whose quote names enzyme
    # deficiency, found by Europe PMC search after the first read turned that quote down for the catabolism link.
    "gaucher_disease": {
        link: ["41399042", "8163674", "8473508", "18245815", "8825398", "21982627"]
        for link in ("glucocerebrosidaseDeficiency__ichthyosis", "impairedSphingolipidCatabolism__ichthyosis")
    } | {
        # G3.15p-gaucher-next-a: the papers whose sentences the proximity search kept (Gaucher cells make ACE; cytokines
        # or hypersplenism lower leukocytes; low platelets make the gums bleed).
        "gaucherCellFormation__elevatedCirculatingAngiotensinConvertingEnzymeConcentration": ["6251722", "29478818",
                                                                                             "188566"],
        "macrophageInflammatoryMediatorRelease__decreasedTotalLeukocyteCount": ["26345314"],
        "splenicSequestration__decreasedTotalLeukocyteCount": ["26588331", "18466035"],
        "thrombocytopenia__gingivalBleeding": ["27182231", "41226098"],
        # G3.15p-gaucher-next-b: the papers whose sentences the proximity searches kept, Gaucher-specific first.
        "thrombocytopenia__epistaxis": ["38274703", "29696051", "17655728", "42195297", "39391364"],
        "thrombocytopenia__petechiae": ["30058864", "37628828", "42857171"],
        "thrombocytopenia__purpura": ["24991422"],
        "thrombocytopenia__bruisingSusceptibility": ["30201003", "37626429", "25345088", "38929247"],
        "boneMarrowInfiltration__pancytopenia": ["39525705", "29396296", "27515686", "39358794"],
        "splenicSequestration__pancytopenia": ["39525705", "29396296", "37206942", "41998580"],
        "gaucherCellFormation__elevatedCirculatingCCL18Concentration": ["28218669", "28933418", "30586924",
                                                                        "21445610", "28427477"],
        "gaucherCellFormation__increasedCirculatingFerritinConcentration": ["28218669", "29305416", "35741435",
                                                                            "22429443", "23554863"],
        "boneRemodelingImbalance__osteoporosis": ["22046515", "40671914", "32604108", "23355939", "34065531"],
        "boneRemodelingImbalance__osteolysis": ["39912015", "21935720", "38792468", "24816856"],
        "boneRemodelingImbalance__recurrentFractures": ["40919116", "38090017", "36537898"],
        "boneRemodelingImbalance__increasedSusceptibilityToFractures": ["39841233", "36537898", "21935720",
                                                                        "40265560", "31289964"],
        # G3.15p-gaucher-next-c: the top Europe PMC hits of a proximity query each (not read by a person).
        "splenomegaly__hypersplenism": ["41988545", "42926315", "42794692", "42290801"],
        "splenomegaly__protuberantAbdomen": ["38864107", "42333345", "41282474", "39183396"],
        "hepatomegaly__protuberantAbdomen": ["38864107", "42333345", "41282474", "39183396"],
        "splenomegaly__abdominalPain": ["41721348", "41282474", "41702545", "33977013"],
        "visceralReticuloendothelialInfiltration__elevatedCirculatingAspartateAminotransferaseConcentration":
            ["43105825", "40980139", "41226098", "41500845"],
        "visceralReticuloendothelialInfiltration__abnormalityOfCoagulation": ["42159762", "42824561", "41987110",
                                                                              "41152894"],
        "visceralReticuloendothelialInfiltration__abnormalPulmonaryInterstitialMorphology":
            ["42159762", "40567527", "41146229", "41152894"],
        "macrophageInflammatoryMediatorRelease__increasedCirculatingImmunoglobulinConcentration":
            ["42159762", "39902270", "39463025", "34908889"],
        "boneInfarction__fever": ["43195554", "38090017", "36219694", "39006867",
                                  # G3.15p-gaucher-next-f: PMC full-text sentence search, any disease (read by the
                                  # agent): an infarct or osteonecrosis term and fever in one sentence.
                                  "39113817", "26623213", "42119458", "21490766", "41002771"],
        # G3.15p-gaucher-next-h: sentences a PMC full-text search kept ("bone crisis" with an infarct or fever term;
        # read by the agent), and the task's three Gaucher fever sentences (42119458, 31233632, 39841233).
        "boneInfarction__boneCrisis": ["25995815", "34527914", "39525705", "41146229", "20696071", "34649574",
                                       "42159762", "36219694"],
        "boneCrisis__fever": ["42119458", "38090017", "39841233", "31233632", "22046515", "33927007", "42721115",
                              "21897802"],
        # G3.23-c: general sentences that upper motor neuron loss gives spastic paraparesis (24999486, 40847535,
        # 41517394); Gaucher type 2 sentences naming trismus as a brainstem or pyramidal sign; sentences that
        # degeneration of monoaminergic nuclei, or alpha-synuclein in the raphe, gives depression.
        "neuronalDysfunctionAndLoss__spasticParaparesis": ["24999486", "40847535", "41517394"],
        "neuronalDysfunctionAndLoss__trismus": ["41060453", "38779248", "32785133", "27896091", "37833892"],
        "neuronalDysfunctionAndLoss__depression": ["42227981", "41511326", "42193936", "41958677", "40283547"],
        "gba1AssociatedAlphaSynucleinProteostasis__depression": ["41823255", "42175618", "40801564"],
        # G3.15p-gaucher-next-d: sentences a PMC full-text search kept (Gaucher or osteonecrosis, read by the agent).
        "boneInfarction__arthralgia": ["22919470", "31233632", "39911682", "36199716"],
        "boneInfarction__increasedBoneMineralDensity": ["31233632", "39841233", "41146229", "40137425"],
        # G3.15p-gaucher-next-i, -g: sentences a PMC full-text search kept (read by the agent).
        "gba1AssociatedAlphaSynucleinProteostasis__rigidity": ["42552063", "42877500", "42126660", "41294873",
                                                               "41957923", "40799390", "39973488"],
        "gba1AssociatedAlphaSynucleinProteostasis__hypokinesia": ["41820376", "38962221", "42964833"],
        "gba1AssociatedAlphaSynucleinProteostasis__akinesia": ["30155513", "39779738",
                                                               "36499173"],  # G3.15p-gaucher-next-k
        "neuronalDysfunctionAndLoss__slowedHorizontalSaccades": ["40443281", "30353137", "26788350"],
        "anemia__polyhydramnios": ["36437917"],
        # G3.15p-gaucher-next-k: sentences a PMC full-text search kept (read by the agent).
        "neuronalDysfunctionAndLoss__hypometricHorizontalSaccades": ["28690585", "30353137"],
        "anemia__hydropsFetalis": ["37989003", "42233396", "37230770"],
        "visceralReticuloendothelialInfiltration__hydropsFetalis": ["32256629", "35822090", "36340750"],
    },
    # G3.15k-a: the two alpha-mannosidosis sentences a targeted Europe PMC query found (36873087, 29725868).
    "alpha_mannosidosis": {
        link: ["36873087", "29725868"]
        for link in ("man2b1LysosomalAlphaMannosidaseDeficiency__decreasedCirculatingImmunoglobulinConcentration",
                     "mannoseRichOligosaccharideLysosomalStorage__decreasedCirculatingImmunoglobulinConcentration")
    },
    # G3.15p-cystinosis: papers whose sentences `sentence_search.py` (G3.28) kept.
    "cystinosis": {
        "cornealCystineCrystalDeposition__recurrentCornealErosions": ["41102237", "39357989", "34943781", "35137071",
                                                                      "21897743"],
        "cornealCystineCrystalDeposition__ocularPain": ["34943781", "40886257"],
        # G3.30a-cystinosis-next-e: "eye pain from recurrent corneal erosions" (37239394, corneal dystrophies); "Corneal
        # erosions ... cause ocular discomfort and pain" (19236704).
        "recurrentCornealErosions__ocularPain": ["37239394", "19236704"],
        "electrolyteWastingRicketsAndGrowthFailure__hypomagnesemia": ["40868117", "39447551", "42894630"],
        # G3.15p-cystinosis-next: general rickets sentences (31177550 "rickets causes bone deformities, including genu
        # valgum"; 30357886 "rickets causes ... metaphyseal widening"; 30922365 rickets "manifests as" frontal bossing
        # and rachitic rosary).
        "rickets__genuValgum": ["31177550", "42318059", "34910242", "22567455", "35663328", "40369127"],
        "rickets__rachiticRosary": ["34910242", "34199067", "38706696", "30922365", "35663328", "21274312"],
        "rickets__frontalBossing": ["30922365", "35663328", "42964745", "38706696", "33304688", "41963716"],
        "rickets__metaphysealWidening": ["30357886", "26590809", "30288020", "40369127", "36786859", "34910242"],
        # G3.15p-cystinosis-next-a: myopathy "leading to ... muscle atrophy" (41798907, sepsis); GNE myopathy
        # "manifested by ... distal muscular atrophy" (41239392); cystinosis's "progressive distal muscle wasting"
        # (40886257).
        "myopathy__skeletalMuscleAtrophy": ["26208493", "30477112", "30717078", "41798907", "41239392", "40886257"],
        "extrarenalTissueCystineAccumulation__cerebralAtrophy": ["35681534", "37386678", "36829386", "18644104"],
        # G3.15p-cystinosis-next-a: "tubular damage in DKD impairs ... the renal conservation of vitamin D metabolites"
        # (41827616); "loss of renal function ... affects vitamin D metabolism" (40305356, AKI); megalin decline
        # "affects vitamin D metabolism in the kidney" (39414885); 41800319 "altered vitamin D metabolism" (CKD-MBD).
        "proximalTubuleCellDysfunctionAndRenalFanconiSyndrome__abnormalCirculatingVitaminDConcentration": [
            "41827616", "40305356", "39414885", "42138629", "41800319", "42074253"],
        # Cystinosis reviews naming impaired sweating (27102039 "impaired sweating ... due to subcutaneous cystine
        # infiltration"); no other paper in the search names hypohidrosis in cystinosis.
        "extrarenalTissueCystineAccumulation__hypohidrosis": ["27102039", "22903658", "20734088"],
        # G3.15p-cystinosis-next-b: crystals "accumulate ... in the retinal layers, leading to pigmentary retinopathy"
        # (31481649); "lysosomal cystine overload in Sertoli and Leydig cells" impairs semen (33822926); "Mutations in
        # Ctns cause ... pigmentation abnormalities such as blond hair and fair skin" (40286213); "Imperfective
        # cystinosin function make the accumulation of intralysosomal cystine crystals in ... liver ... bone marrow"
        # (38525388). The chosen sentences are also each link's `seed_sentences`.
        "extrarenalTissueCystineAccumulation__pigmentaryRetinopathy": ["31481649"],
        "extrarenalTissueCystineAccumulation__retinalPigmentEpithelialMottling": ["31481649", "25336909", "32593979"],
        "extrarenalTissueCystineAccumulation__maleInfertility": ["33822926", "22903658", "34494673", "37386678",
                                                                 "40369127"],
        "ctnsLysosomalCystineTransporterDeficiency__hypopigmentationOfTheSkin": ["40286213", "34502306", "33661986",
                                                                                 "33171856", "40342936"],
        "ctnsLysosomalCystineTransporterDeficiency__hypopigmentationOfHair": ["40286213", "27070583", "33171856"],
        "ctnsLysosomalCystineTransporterDeficiency__hepaticCystineAccumulation": ["38525388", "32727395", "35137071",
                                                                                  "40483662"],
        "ctnsLysosomalCystineTransporterDeficiency__boneMarrowCystineAccumulation": ["38525388", "32727395",
                                                                                     "31878022"],
    },
    # G3.15y-b: the papers whose quotes, read on other links, name these terms (42651392's "predispose to ... upper
    # airway obstruction", 28224446's smaller upper airways; 42306228's "shortened long bones").
    "achondroplasia": {
        "craniofacialAndUpperAirwayRestriction__upperAirwayObstruction": ["42651392", "28224446"],
        "impairedEndochondralOssificationAndChondrodysplasia__shortLongBone": ["42306228"],
        # G3.15p-achondroplasia: papers whose sentences `sentence_search.py` (G3.28) kept.
        "craniofacialAndUpperAirwayRestriction__recurrentOtitisMedia": ["40821249", "40520800", "24653923"],
        "foramenMagnumStenosis__brainStemCompression": ["37501185", "40178985", "39590755", "33827611", "33761804",
                                                        "38623108"],
        # G3.15p-achondroplasia-next-c: sentence searches (G3.28) on short ribs and on joint hypermobility or laxity.
        "prolongedFGFR3SignalingInGrowthPlateChondrocytes__shortRibs": ["28895939"],
        "fgfr3PGly380ArgGainOfFunctionWithImpairedReceptorDownRegulation__kneeJointHypermobility": ["35525989"],
        "fgfr3PGly380ArgGainOfFunctionWithImpairedReceptorDownRegulation__hipJointHypermobility": ["35525989"],
        "fgfr3PGly380ArgGainOfFunctionWithImpairedReceptorDownRegulation__generalizedJointHypermobility": ["35525989"],
    },
    # G3.15p-friedreich: papers a person found by `sentence_search.py` (G3.28), Europe PMC full text naming both ends.
    "friedreich_ataxia": {
        "dorsalRootGanglionSensoryNeuronopathy__decreasedAmplitudeOfSensoryActionPotentials": [
            "43190195", "34300182", "39076534", "33011895", "31447934"],
        "dentateNucleusAndSpinocerebellarTractDegeneration__intentionTremor": ["40526235", "23439953", "34646570",
                                                                               "28616358"],
        "cardiomyocyteMitochondrialInjury__congestiveHeartFailure": ["37721634", "35328774", "21910880", "31286988",
                                                                     "20808827"],
        "dorsalRootGanglionSensoryNeuronopathy__cervicalSpinalCordAtrophy": ["41596528", "39596864", "22312482"],
        # G3.15p-friedreich-next: Friedreich ataxia sentences naming gait and limb ataxia with DRG and dentate
        # degeneration as their cause (26338206, a Norwegian cohort; 42878077, an HSPC rescue paper's introduction).
        **{f"{step}__{sign}": ["26338206", "42878077"]
           for step in ("dorsalRootGanglionSensoryNeuronopathy", "dentateNucleusAndSpinocerebellarTractDegeneration")
           for sign in ("gaitAtaxia", "limbAtaxia")},
        # G3.15p-friedreich-next-d: dysmetria. 35401081 (a mouse model's introduction) lists DRG, tract and dentate
        # loss, then "This pattern of neurodegeneration leads to progressive ataxia, dysmetria, and dysarthria"; two
        # hereditary-ataxia reviews say only "associated with degeneration of ... spinocerebellar connections".
        "dentateNucleusAndSpinocerebellarTractDegeneration__dysmetria": ["34445196", "40208338", "35401081"],
        "dorsalRootGanglionSensoryNeuronopathy__dysmetria": ["35401081"],
    },
    # G3.15q-next: the only sentences a person found, reading ~40 open-access full texts a symptom by Europe PMC, that
    # name the symptom with a cause near the step (lipid deposition in lipidoses; painful peripheral polyneuropathy).
    "fabry_disease": {
        "renalGlycosphingolipidStorageAndPodocyteInjury__hematuria": ["27960019"],
        "peripheralSmallFiberAndAutonomicGlycosphingolipidStorage__chronicPain": ["42908601"],
    },
    # G3.21a-d-e: clinicopathological and imaging papers a person found by Europe PMC title search for the links one
    # paper short after G3.21a-d-c (regional atrophy and apathy, tau PET and apraxia or aphasia, tau in the
    # wake-promoting nuclei).
    "alzheimers": {
        "corticalAndEntorhinalNeuronalLoss__apathy": ["23890751", "20872914", "23793818", "21709610", "41505203"],
        "neurofibrillaryTangleFormation__apraxia": ["39626130", "37039061", "30305323"],
        "neurofibrillaryTangleFormation__languageImpairment": ["18412267", "28241163", "29451323", "24574501",
                                                               "26833938",
                                                               # G3.21a-d-g: Europe PMC proximity search, below
                                                               "38710339", "40423231", "42719511", "41816928"],
        "neurofibrillaryTangleFormation__sleepWakeCycleDisturbance": ["31416793", "34500400", "42712109", "42565246"],
        # G3.21a-d-g: papers a person found by Europe PMC full-text proximity search ("tangles confusion"~10 and the
        # like), each holding a sentence that names both ends and a causal verb, for the links one paper short.
        "neurofibrillaryTangleFormation__confusion": ["39474414", "20721342"],
        "synapticDysfunction__dementia": ["20533377", "31362787", "39688618", "26365177", "38542104", "42351821"],
        "interneuronDysfunctionAndNetworkHypersynchrony__generalizedOnsetSeizure": ["42690681", "35234610"],
        "autophagyLysosomalDysfunction__senilePlaques": ["36618946", "36681681", "39030577", "37132525", "40164781"],
        # G3.21a-d-f: the motor signs. Clinicopathological, stroke and tract papers a person found by Europe PMC title,
        # abstract and full-text proximity search, each naming the step's lesion and the sign together.
        "corticalStructuralConnectivityDegeneration__dysarthria": ["8909418", "24053325", "40606583", "33107776",
                                                                   "23390172"],
        "neurofibrillaryTangleFormation__abnormalityOfExtrapyramidalMotorFunction": ["15851730", "17031655"],
        # G3.21a-d-f-a: the nigral papers, found by Europe PMC title and abstract search (for and against alike).
        "neurofibrillaryTangleFormation__substantiaNigraDopaminergicNeuronLoss": ["17031655", "1373022", "40042515",
                                                                                 "8766873", "9066358", "7662324",
                                                                                 # then tau models and nigral tau in
                                                                                 # parkinsonism, by title search
                                                                                 "16137567", "31689387", "16554120",
                                                                                 "42043652", "38006313", "42929880"],
        "substantiaNigraDopaminergicNeuronLoss__parkinsonism": ["40042515", "22367997", "39367741", "24217279"],
        "substantiaNigraDopaminergicNeuronLoss__abnormalityOfExtrapyramidalMotorFunction":
            ["17031655", "15851730", "2602422", "7662324", "9066358"],
        "corticalAndEntorhinalNeuronalLoss__dysphagia": ["23204841", "39012305", "26924307"],
        # G3.21a-d-i-d: PMC full-text sentence search (G3.15ag route). Tau carried between cells on exosomes /
        # extracellular vesicles, naming neurofibrillary tangle formation or tau aggregation; and cortical / entorhinal
        # neuron loss as the substrate of cortical atrophy.
        "intercellularTauTransmissionViaExtracellularVesicles__neurofibrillaryTangles": ["41974642", "42943300",
                                                                                         "28086931", "32029601"],
        "corticalAndEntorhinalNeuronalLoss__cerebralCorticalAtrophy": ["20083042", "42453713", "42363714"],
        "corticalStructuralConnectivityDegeneration__cerebralCorticalAtrophy": ["20083042", "42453713"],
    },
    # G3.15ah: the papers whose sentences the Rett proximity search kept.
    "rett_syndrome": {
        # G3.15ah-d: Samaco 2009 (aminergic Mecp2 loss lowers dopamine and TH), Panayotis 2011 (Mecp2-null nigra), two
        # monoamine reviews (34366796, 39768168), and the sentences G3.15ah-a found for the two signs.
        "dysregulatedNeuronalGeneExpression__dopaminergicDeficit": ["20007372", "20951208", "39768168", "34366796"],
        "lossOfMeCP2EpigeneticRegulation__dopaminergicDeficit": ["20007372", "20951208", "39768168", "34366796"],
        "dopaminergicDeficit__dystonia": ["40448273", "34673817", "39768168"],
        # G3.15ah-e: general sentences that a striatal dopamine loss causes bradykinesia, found by a Europe PMC title
        # search (TITLE:(dopamine) AND TITLE:(bradykinesia)) and read in PMC full text: 40966690 (2026 review,
        # "Reduced dopaminergic transmission in the dorsal striatum leads to ... bradykinesia"), 37847966 (dopaminergic
        # tone underlies bradykinesia in essential tremor), 27196975 (loss of D2 signalling drives bradykinesia).
        "dopaminergicDeficit__bradykinesia": ["38250256", "40448273", "39768168", "40966690", "37847966", "27196975"],
        "lossOfMeCP2EpigeneticRegulation__cerebralCorticalAtrophy": ["35242007"],
        # G3.15ah-b: from a PMC full-text sentence search; astrocyte calcium loss alters striatal microcircuits and
        # causes repetitive behaviour (in general, mouse).
        "alteredNeuronalCalciumSignalingAndElectrophysiology__motorStereotypy": ["42457413"],
        "lossOfMeCP2EpigeneticRegulation__skeletalMuscleAtrophy": ["34308425"],
        "dysregulatedNeuronalGeneExpression__motorDeterioration": ["41179085"],
        "reducedSynapseAndDendriticSpineDensity__motorDeterioration": ["41179085"],
        "developmentalRegression__lossOfAcquiredPurposefulHandSkills": ["36430969"],
        "developmentalRegression__lossOfAcquiredSpokenLanguage": ["36430969"],
        # read for the apnea link: "brainstem dysfunction, which results in ... episodes of hyperventilation"
        "brainstemRespiratoryCircuitDysregulation__intermittentHyperventilation": ["24910619"],
        # G3.15ah-a: the papers whose sentences the proximity search kept
        "lossOfMeCP2EpigeneticRegulation__eegAbnormality": ["27328325", "42802491", "42594875", "36556193"],
        "corticalExcitationInhibitionImbalance__eegAbnormality": ["34069993", "42802491", "31362710"],
        "lossOfMeCP2EpigeneticRegulation__growthDelay": ["34755500", "27313794", "39408797", "28993314"],
    },
    # G3.12r-d: papers a Europe PMC abstract-sentence search found (most-cited first): Quinton 1983's perfused sweat
    # ducts; Knowles 1981 and 1983 and a CF-mouse study on the raised, amiloride-sensitive nasal PD; Sagel 2012's
    # sputum elastase predicting lung-function decline.
    "cystic_fibrosis": {
        "sweatGlandDysfunction__elevatedSweatChloride": ["6823316"],
        "enacHyperactivityAndSodiumHyperabsorption__hyperpolarizedTransepithelialNasalPotentialDifference": [
            "7515571", "6853720", "7300874"],
        "neutrophilicAirwayInflammation__reducedForcedExpiratoryVolumeInOneSecond": ["22904182"],
        # G3.12r-e: PMC full-text sentence search (`sentence_search.py`) for small-airway obstruction named as the
        # cause of the spirometry signs: bronchopulmonary dysplasia (26180315), bronchiolitis obliterans syndrome
        # (41977039) and post-infectious bronchiolitis obliterans (41884050); COPD plugging and FEV1 (40248591).
        "smallAirwayObstruction__reducedForcedExpiratoryVolumeInOneSecond": ["26180315", "41977039", "40248591"],
        "smallAirwayObstruction__decreasedForcedExpiratoryFlow2575": ["26180315", "41884050"],
        # G3.12r-i: PMC full-text sentence search for disrupted pancreas development named as the cause of exocrine
        # insufficiency: an Eif5a deletion in the developing mouse pancreas (41935829), pancreatic agenesis
        # (41393705, 35935370), and CF pancreatic insults beginning in utero (36245741).
        "impairedPancreaticOrganogenesis__exocrinePancreaticInsufficiency": ["41935829", "41393705", "35935370",
                                                                             "36245741"],
        # G3.12r-i: the same search for an acidic airway surface named as the cause of (recurring) lung infections: CF
        # reviews (34299226, 33258401, 33805545), ATP12A-dependent acidification in CF mice (34867864) and
        # ventilation-induced airspace acidification in Pseudomonas pneumonia (43041722).
        "airwaySurfaceLiquidAcidification__recurrentPneumonia": ["34299226", "33258401", "33805545", "34867864",
                                                                 "43041722"],
    },
}


# G3.12r-l: a synonym missing the label's qualifier names a broader sign, and a quote naming it is not D5's
# (`biolean.synonyms`, shared with the Cell Ontology meanings since C22).
_folded = synonyms.folded


def widens(label: str, synonym: str, broader: set[str]) -> bool:
    """Whether an exact synonym names a broader sign than `label` (`synonyms.widens` with HPO's qualifiers)."""
    return synonyms.widens(label, synonym, broader, synonyms.HPO_QUALIFIERS)


class Obo:
    """The is_a parents of an OBO file's terms, with labels, exact synonyms and, per term, the UBERON ids on its
    `intersection_of` lines and its `relationship: part_of` parents."""

    def __init__(self, path: Path, prefix: str) -> None:
        self.label: dict[str, str] = {}
        self.synonyms: dict[str, list[str]] = defaultdict(list)  # exact ones, a clinician's (not layperson)
        self.abbreviations: dict[str, set[str]] = defaultdict(set)  # exact synonyms HPO marks as abbreviations
        self.parents: dict[str, set[str]] = defaultdict(set)
        self.part_of: dict[str, set[str]] = defaultdict(set)
        self.defined_on: dict[str, set[str]] = defaultdict(set)
        self._anc: dict[str, frozenset[str]] = {}
        cur, obsolete = "", set()
        for line in path.read_text(encoding="utf-8").splitlines():
            if line.startswith("["):
                cur = ""
            elif line.startswith(f"id: {prefix}:"):
                cur = line[4:].strip()
            elif not cur:
                continue
            elif line.startswith("name: "):
                self.label[cur] = line[6:].strip()
            elif line.startswith("synonym: ") and '" EXACT' in line and "layperson" not in line:
                self.synonyms[cur].append(line.split('"')[1])
                if '" EXACT abbreviation' in line:
                    self.abbreviations[cur].add(line.split('"')[1])
            elif line.startswith("is_obsolete: true"):
                obsolete.add(cur)
            elif line.startswith("is_a: "):
                self.parents[cur].add(line[6:].split(" ", 1)[0])
            elif line.startswith("relationship: part_of "):
                self.part_of[cur].add(line.split(" ")[2])
            elif line.startswith("intersection_of: "):
                self.defined_on[cur].update(re.findall(r"\bUBERON:\d+", line.split("!", 1)[0]))
        for term in obsolete:
            self.label.pop(term, None)

    def ancestors(self, term: str, part_of: bool = False) -> frozenset[str]:
        """Every term above `term` by is_a (and part_of when asked); not `term` itself."""
        key = f"{term}|{part_of}"
        if key not in self._anc:
            up = self.parents[term] | (self.part_of[term] if part_of else set())
            self._anc[key] = frozenset(up).union(*(self.ancestors(p, part_of) for p in up))
        return self._anc[key]

    def names(self, term: str) -> list[str]:
        """The label, then the exact synonyms that do not widen it (`widens`; an abbreviation is kept, "CKD" for
        Chronic kidney disease)."""
        up = {_folded(n) for a in self.ancestors(term) if a in self.label
              for n in [self.label[a], *self.synonyms[a]]}
        kept = [s for s in self.synonyms[term] if not widens(self.label[term], s, up)
                or (s in self.abbreviations[term] and _folded(s) not in up)]
        return list(dict.fromkeys([self.label[term], *kept]))

    def structures(self, term: str) -> set[str]:
        """The UBERON structures `term` is defined on, or those of its nearest ancestors that have a definition."""
        if self.defined_on[term]:
            return set(self.defined_on[term])
        return set().union(*(self.structures(p) for p in self.parents[term]))


def kept_terms(slug: str) -> dict[str, tuple[str, list[str]]]:
    """HPO id to (label, PubMed ids HPO cites) for the symptoms G3 counts: frequent or more, or no frequency given
    (`g3.evaluate_disease`'s rule)."""
    by: dict[str, list[dict[str, str]]] = defaultdict(list)
    for r in g3.read_tsv(CHECKLISTS / slug / "symptoms.tsv"):
        by[r["hpo_id"].strip()].append(r)
    out = {}
    for hid, rows in by.items():
        freqs = [r["frequency"].strip() for r in rows if r["frequency"].strip()]
        if freqs and not any(g3.is_frequent_hpo_value(f) for f in freqs):
            continue
        pmids = dict.fromkeys(ref.strip().removeprefix("PMID:") for r in rows for ref in r["reference"].split(";")
                              if ref.strip().startswith("PMID:"))
        out[hid] = (rows[0]["hpo_label"].strip(), list(pmids))
    return out


def base(curie: str) -> str:
    return curie.split("&", 1)[0]


def hand_placed(slug: str, hid: str, hp: Obo) -> list[tuple[str, str]]:
    """Where a person placed `hid`: its own `HAND` entry, else the `HAND_BRANCH` entries whose root it is or is under,
    as (agent, how it was placed and why)."""
    if hid in HAND.get(slug, {}):
        return [(agent, f"hand (G3.12m): {why}") for agent, why in HAND[slug][hid]]
    return [(agent, f"hand, HPO branch {root} {hp.label.get(root, '')} (G3.21a-d-c): {why}")
            for root, agent, why in HAND_BRANCH.get(slug, []) if root == hid or root in hp.ancestors(hid)]


def hand_symptom_links(written: list[dict], symptoms: dict[str, str]) -> list[tuple[str, str]]:
    """(symptom curie, link id) of the hand links (G3.15m, n) in a skeleton links file that end at a skeleton symptom.
    DisMech lacks these links, so the symptom is found by the Lean target of the claim (`... .pos (.phenotype p_x)`)."""
    out = []
    for x in written:
        m = re.search(r"\(\.phenotype (\w+)\)$", x["lean"]["claim"]) if x.get("hand") else None
        if m and m[1] in symptoms:
            out.append((symptoms[m[1]], x["id"]))
    return out


def hand_entities(slug: str) -> dict[str, str]:
    """Lean name to HPO id of the checklist signs a person wrote into `<Module>/HandEntities.lean` for the skeleton
    links file's hand links (G3.21a-d-i-t-d-c-c: Huntington's hyperactivity and gliosis)."""
    path = LEAN_DIR / module_name(slug) / "HandEntities.lean"
    text = path.read_text(encoding="utf-8") if path.exists() else ""
    return dict(re.findall(r'def (\w+) : Entity \.phenotype :=\s*⟨"(HP:\d+)"', text))


def hand_reached(sk: Skeleton, slug: str) -> set[str]:
    """HPO ids of the skeleton symptoms a hand link in `<slug>_links.json` reaches (G3.15ad: achondroplasia's 7), and
    of the hand-written signs it reaches (`hand_entities`, G3.41-b), so they are not placed a second time."""
    path = sl.EVIDENCE_DIR / f"{slug}_links.json"
    written = json.loads(path.read_text(encoding="utf-8"))["links"] if path.exists() else []
    symptoms = {s.ident: s.curie for s in sk.symptoms} | hand_entities(slug)
    return {base(curie) for curie, _ in hand_symptom_links(written, symptoms)}


def mapped_steps(sk: Skeleton, slug: str) -> dict[str, set[str]]:
    """HPO id to the names of the skeleton steps the disease's mapping file says the symptom *is* (a row whose
    `lean_entity` or `lean_curie` is the step's, as `g3._resolve_item_entities` matches them). G3 counts such a
    symptom when the step is reached, so a link from that step to it would be a step causing itself (G3.43-b-a-c:
    chronic granulomatous disease's step 7 -> recurrent infections)."""
    path = g3.MODELS_PATH
    cfg = json.loads(path.read_text(encoding="utf-8"))["models"].get(slug, {}) if path.is_file() else {}
    rows = g3.load_term_mappings(REPO_ROOT / cfg["mapping_file"]) if cfg.get("mapping_file") else {}
    out: dict[str, set[str]] = defaultdict(set)
    for (checklist, hid), entries in rows.items():
        for e in entries if checklist == "symptoms" else ():
            out[hid].update(s.name for s in sk.steps
                            if s.ident == e.lean_entity or (e.lean_curie and base(s.curie) == base(e.lean_curie)))
    return out


def placements(sk: Skeleton, slug: str, hp: Obo, uberon: Obo) -> list[dict]:
    """One row per checklist term the skeleton has no entity for, or names as a symptom no link reaches (G3.21a-d-c:
    DisMech lists some phenotypes without saying what causes them; a hand link in the skeleton links file counts as
    one, G3.15ad), with the steps each route places it under. A step the mapping file says the term is
    (`mapped_steps`) does not place it."""
    linked: dict[str, list[str]] = defaultdict(list)  # HPO id of a symptom a step links to -> the steps, in order
    for link in sk.links:
        if link.source.node_kind == "step" and link.target.node_kind == "symptom" \
                and link.source.name not in linked[base(link.target.curie)]:
            linked[base(link.target.curie)].append(link.source.name)
    located = {step.name: {c for slot, c, _, _ in step.annotations if slot == "locations" and c.startswith("UBERON:")}
               for step in sk.steps}
    in_model = {base(s.curie) for s in sk.symptoms} & {base(link.target.curie) for link in sk.links} \
        | hand_reached(sk, slug)
    itself = mapped_steps(sk, slug)
    rows = []
    for hid, (label, pmids) in sorted(kept_terms(slug).items()):
        if hid in in_model:
            continue
        up = [r for r in linked if r in hp.ancestors(hid)]
        down = [r for r in linked if hid in hp.ancestors(r)]
        relatives = sorted(up, key=lambda r: -len(hp.ancestors(r))) + sorted(down)  # nearest ancestor first
        on = hp.structures(hid)
        within = {u: uberon.ancestors(u, part_of=True) | {u} for u in on}
        rows.append({
            "slug": slug, "hpo_id": hid, "label": label,
            "isa_relative": "; ".join(f"{r} {hp.label.get(r, '')} ({'parent' if r in up else 'child'})" for r in relatives),
            "isa_steps": "; ".join(dict.fromkeys(s for r in relatives for s in linked[r] if s not in itself[hid])),
            "anatomy": "; ".join(f"{u} {uberon.label.get(u, '')}" for u in sorted(on)),
            "anatomy_steps": "; ".join(name for name, locs in located.items()
                                       if name not in itself[hid] and any(locs & seen for seen in within.values())),
            "hpoa_pmids": "; ".join(pmids),
        })
    return rows


def ontologies(cache_dir: Path) -> tuple[Obo, Obo]:
    bl.URL["uberon"] = UBERON_URL
    return (Obo(fetch_to_cache(HPO_OBO_URL, cache_dir / "hp-base.obo"), "HP"), Obo(bl.fetch("uberon"), "UBERON"))


def cmd_measure(a: argparse.Namespace) -> None:
    hp, uberon = ontologies(a.cache_dir)
    rows = []
    print("disease\tchecklist\tin the model\tmissing\tis_a\tanatomy\tis_a or anatomy\tneither\twith an HPO paper (distinct papers)")
    for slug in a.slugs or SLUGS:
        sk, kept = sl.load(slug, a.cache_dir), kept_terms(slug)
        mine = placements(sk, slug, hp, uberon)
        rows += mine
        isa, anat = sum(bool(r["isa_steps"]) for r in mine), sum(bool(r["anatomy_steps"]) for r in mine)
        either = sum(bool(r["isa_steps"] or r["anatomy_steps"]) for r in mine)
        papers = {p for r in mine for p in r["hpoa_pmids"].split("; ") if p}
        print(f"{slug}\t{len(kept)}\t{len(kept) - len(mine)}\t{len(mine)}\t{isa}\t{anat}\t{either}\t{len(mine) - either}"
              f"\t{sum(bool(r['hpoa_pmids']) for r in mine)} ({len(papers)})")
    if not a.slugs:
        with OUT.open("w", encoding="utf-8", newline="") as f:
            w = csv.DictWriter(f, COLUMNS, delimiter="\t", lineterminator="\n")
            w.writeheader()
            w.writerows(rows)
        print(f"{OUT.relative_to(REPO_ROOT)}: {len(rows)} missing terms")


def quoted_papers(slug: str) -> tuple[list[str], dict[str, set[str]]]:
    """The papers the disease's earlier searches quoted (any mark; skeleton links, then gene and treatment joins), in
    first-seen order, and for each skeleton step the ones quoted for a link out of it."""
    evidence = REPO_ROOT / "data" / "evidence"
    agent = {}
    if (links := evidence / f"{slug}_links.json").exists():
        agent = {x["id"]: x["agent"] for x in json.loads(links.read_text(encoding="utf-8"))["links"]}
    pmids: dict[str, None] = {}
    for_step: dict[str, set[str]] = defaultdict(set)
    for sub in ("links", "joins"):
        if (marks := evidence / slug / sub / "marks.tsv").exists():
            for r in g3.read_tsv(marks):
                if r["pmid"].isdigit():
                    pmids[r["pmid"]] = None
                    if r["link"] in agent:
                        for_step[agent[r["link"]]].add(r["pmid"])
    return list(pmids), for_step


def paper_texts(pmids: list[str], epmc: le.EuropePMC) -> dict[str, str]:
    """Title, abstract and (in PMC) full-text paragraphs of each paper Europe PMC has, lower case."""
    out = {}
    for pmid in pmids:
        if (hit := epmc.paper(pmid)) is None:
            continue
        paper = le.Paper.from_epmc(hit)
        xml = epmc.full_text(paper.pmcid) if paper.pmcid else None
        out[pmid] = "\n".join([paper.title, paper.abstract, *(le.full_text_paragraphs(xml) if xml else [])]).lower()
    return out


def naming(names: list[str], texts: dict[str, str]) -> list[str]:
    """The papers whose text holds one of `names` as whole words."""
    found = [re.compile(r"\b" + re.escape(n.lower()) + r"\b") for n in names]
    return [pmid for pmid, text in texts.items() if any(f.search(text) for f in found)]


def step_wording(slug: str, disease: str) -> dict[str, tuple[str, str]]:
    """Step name to how the skeleton links' meanings (hand-written before each disease's search) word that step as an
    agent, and their note on a step named for two parts ("a quote names it if it names either part"), so a placed
    link asks for the step in the words the earlier search was checked against."""
    path = sl.EVIDENCE_DIR / f"{slug}_links.json"
    out: dict[str, tuple[str, str]] = {}
    for link in json.loads(path.read_text(encoding="utf-8"))["links"] if path.exists() else []:
        # The agent's wording ends inside the meaning's first sentence; a link whose first sentence has no "leads to"
        # ("... forms granulomas, so patients have ...") gives none, or the match would run on into that link's own
        # demand on its target ("The quote must name granulomatous inflammation ... itself"; G3.43-b-a-b-a).
        said = re.match(rf"In {re.escape(disease)}, ((?:(?!\. ).)+?) leads to ", link["meaning"])
        # The note stops before the other end's wording ("Second end: ...") and a sentence on that link's own target
        # ("Here the first end must ..."), neither of which is the placed symptom's.
        # The note's quoted name may differ from the step's in case (Gaucher: "Neuronal dysfunction and loss").
        note = re.search(rf'"{re.escape(link["agent"])}" is one DisMech step.*?\.(?= (?:The quote|Second end|Here |"))',
                         link["meaning"], re.IGNORECASE)
        if said and link["agent"] not in out:
            out[link["agent"]] = (said[1], note[0] + " " if note else "")
    return out


def lowered(name: str) -> str:
    """`name` in lower case but for its symbols and acronyms ("vitamin D", "C-reactive", "B12", "EMG"): each run of
    letters and digits with a capital after its first character, a digit after a capital, or a lone capital."""
    return re.sub(r"[A-Za-z0-9]+", lambda m: m[0] if re.fullmatch(r"[A-Z]|.+[A-Z].*|[A-Z].*\d.*", m[0])
                  else m[0].lower(), name)


def symptom_meaning(disease: str, step: str, names: list[str], lowers: bool, wording: tuple[str, str] | None) -> str:
    """What a quote must say, with D5's line: the symptom itself, by its own name or an exact HPO synonym. `lowers`:
    the link's `effect`, which is "lowers" only for a step named for its function with no hand wording."""
    said, note = wording or (step.lower(), "")
    symptom = lowered(names[0]) + (f" (or: {', '.join(names[1:])})" if names[1:] else "")
    return (f"In {disease}, {'loss of ' * lowers}{said} leads to {symptom}. {note}The quote must name both ends and "
            f"say that the first causes or raises the second (in this disease or in general). The quote must name "
            f"{lowered(names[0])} itself (or an exact synonym), not a broader, narrower or neighbouring sign.")


def placed_links(sk: Skeleton, slug: str, rows: list[dict], hp: Obo, texts: dict[str, str],
                 for_step: dict[str, set[str]], old: dict[str, dict]) -> tuple[dict, str]:
    """The links file and the entities module for the placements (`rows` of `placements`): one link per step that
    either route gives a term (is_a's steps first). `old` (the file's links, by id) gives only each link's `meaning`;
    `only` keeps the rest of what a person added."""
    by_name = {s.name: s for s in sk.steps}
    names = Names()
    names.used.update(n.ident for n in sk.steps + sk.symptoms + sk.others)
    names.used.update(g[0] for g in sk.genes)
    # A placed term can share an entity name with a skeleton step (cystic fibrosis: exocrine pancreatic
    # insufficiency), so its link id would repeat a skeleton link's and its statement would pass for that one (G3.12r-d).
    names.used.update(k.ident for k in sk.links)
    disease = sk.disease[1]
    wording = step_wording(slug, disease)
    links, entities = [], []
    hand = slug in HAND or slug in HAND_BRANCH
    agents = {a for placed in HAND.get(slug, {}).values() for a, _ in placed} | {a for _, a, _ in HAND_BRANCH.get(slug, [])}
    by_name |= {s.name: s for s in sk.symptoms if s.name in agents and (slug, s.name) not in HAND_STEP_AGENT}
    own = {base(s.curie): s.ident for s in sk.symptoms}  # a skeleton symptom no link reaches keeps its entity
    itself = mapped_steps(sk, slug)
    node_names = {h: list(given) or hp.names(h) for h, given in HAND_NODE.get(slug, {}).items()}
    nodes = [{"slug": slug, "hpo_id": h, "label": n[0], "isa_relative": "", "isa_steps": "", "anatomy": "",
              "anatomy_steps": "", "hpoa_pmids": ""} for h, n in node_names.items()]
    node_ident = {}
    for r in nodes:  # named before any link names one as its agent
        node_ident[r["hpo_id"]] = ident = names.fresh("p_" + camel(r["label"]))
        by_name[r["label"]] = Node(ident, r["label"], "phenotype", r["hpo_id"],
                                   entity("phenotype", r["hpo_id"], r["label"]), "symptom")
    roots = []
    for h, label in HAND_ROOT.get(slug, {}).items():
        ident = names.fresh("v_" + camel(label))
        by_name[label] = Node(ident, label, "variant", h, entity("variant", h, label), "other")
        roots.append((ident, f"def {ident} : Entity .variant := {entity('variant', h, label)}"))
    # G3.30a: a placed checklist term may be a `HAND` agent too (by its label), as a node is, so a sign-to-sign link
    # can start from a sign no DisMech step names (Gaucher: a low leukocyte count raises respiratory infections).
    for r in rows:
        if r["label"] in agents and r["label"] not in by_name and r["hpo_id"] not in own:
            node_ident[r["hpo_id"]] = ident = names.fresh("p_" + camel(r["label"]))
            by_name[r["label"]] = Node(ident, r["label"], "phenotype", r["hpo_id"],
                                       entity("phenotype", r["hpo_id"], r["label"]), "symptom")
    for r in nodes + rows:
        steps = {name: "is_a" for name in r["isa_steps"].split("; ") if name}
        for name in r["anatomy_steps"].split("; "):
            if name:
                steps[name] = "is_a and anatomy" if name in steps else "anatomy"
        why = {}
        # A hand branch places only what no import places; a term's own `HAND` entry adds to the import's steps
        # (G3.15p-gaucher-next-c: hypersplenism under splenomegaly beside its anatomy placement).
        # A step the mapping file says the term is places it by hand no more than by import (G3.43-b-a-b: a branch
        # rooted above CGD's recurrent infections reaches that sign too).
        for name, reason in hand_placed(slug, r["hpo_id"], hp) if not steps or r["hpo_id"] in HAND.get(slug, {}) else []:
            if name not in steps and name not in itself[r["hpo_id"]]:
                steps[name], why[name] = "hand", reason
        if not steps:
            continue
        ident = own.get(r["hpo_id"]) or node_ident.get(r["hpo_id"]) or names.fresh("p_" + camel(r["label"]))
        before = len(links)
        term_names = node_names.get(r["hpo_id"]) or hp.names(r["hpo_id"])
        named_in = naming(term_names, texts)
        for step_name, route in steps.items():
            step = by_name[step_name]
            neg = sl.flipped(step)
            # The link reads in the meaning's words: "loss of <step>" for a step named for its function, so
            # "lowers"; but a step's hand wording already names the disease state ("disturbed alpha-synuclein
            # proteostasis ... causes or raises the second"), so "raises" (G3.15p-gaucher-next-j).
            named = "lowers" if sl.named_for_function(step) and step.name not in wording else "raises"
            link_id = names.fresh(f"{step.ident[2:]}__{ident[2:]}")
            if link_id in DROPPED.get(slug, ()):  # after `fresh`, so the other links keep their ids
                continue
            cached = sorted(named_in, key=lambda pmid: pmid not in for_step.get(step_name, ()))[:SEEDS]  # the step's own first
            cached = cached or HAND_SEEDS.get(slug, {}).get(link_id, [])
            links.append({
                "id": link_id,
                "agent": step.name,
                "effect": named,  # not kept from `old`: only `meaning` is edited by hand
                "target": r["label"],
                "checklist": "symptoms",
                "item_id": r["hpo_id"],
                "placed_by": "; ".join(x for x in (
                    f"is_a: {r['isa_relative']}" if "is_a" in route else "",
                    f"anatomy: {r['anatomy']}" if "anatomy" in route else "",
                    why[step_name] if route == "hand" else "") if x),
                "meaning": old.get(link_id, {}).get("meaning")
                or symptom_meaning(disease, step.name, term_names, named == "lowers",
                                   wording.get(step.name)),
                "imported_pmids": {"earlier quoted papers that name the symptom": cached},
                "seed_pmids": list(dict.fromkeys([p for p in r["hpoa_pmids"].split("; ") if p] + cached
                                                 + HAND_SEEDS.get(slug, {}).get(link_id, []))),
                "lean": {
                    "name": "st_" + link_id.replace("__", "_"),
                    "text": f"{sl.text_of(step)} {'lowers' if neg else 'raises'} {r['label'].lower()}",
                    "claim": f".effect {step.ident} .{'neg' if neg else 'pos'} (.phenotype {ident})",
                },
                "need": sl.need(slug),
            })
        if len(links) > before and r["hpo_id"] not in own:
            entities.append(f"def {ident} : Entity .phenotype := {entity('phenotype', r['hpo_id'], r['label'])}")
    # a root every link of which was dropped gets no entity, as a term with no link left gets none
    entities[:0] = [d for ident, d in roots if any(x["lean"]["claim"].startswith(f".effect {ident} ") for x in links)]
    module, ns = f"BioLean.Lib.Diseases.{module_name(slug)}", f"BioLean.Diseases.{module_name(slug)}"
    data = {
        "_about": f"{len(links)} links from a step of {disease}'s DisMech skeleton to a checklist symptom DisMech "
                  "does not name, placed by an import (`placed_by`): HPO's is_a hierarchy (the step already links to "
                  "the term's parent or child) or anatomy (HPO defines the term on a structure inside the step's "
                  "DisMech location)" + (", or by a person where neither does (`hand`, G3.12m)" if hand else "")
                  + ". The import only says where to look: each link is its own claim and needs its "
                  "own quote naming the symptom itself (D5). Written by scripts/diseases/symptom_placement.py; "
                  "`meaning` may be edited by hand. Seeds are HPO's cited papers, then earlier quoted papers that "
                  f"name the symptom. {sl.need(slug)} sound paper(s) a link (G3's bar).",
        "context": disease,
        "lean": {"imports": ["BioLean", f"{module}.SymptomEntities"], "namespace": ns},
        "links": links,
    }
    lean = "\n".join([
        f"import {module}", "",
        "/-! Checklist symptoms the DisMech skeleton does not name, placed under a step by HPO's is_a hierarchy or by",
        "anatomy" + (" (or by a person, `symptom_placement.HAND`)" if hand else "")
        + ". Rendered by `scripts/diseases/symptom_placement.py links`. Do not edit by hand. -/", "",
        f"namespace {ns}", "", *entities, "", f"end {ns}", "",
    ])
    return data, lean


def only(old: list[dict], new: list[dict], ids: list[str] | None, hand: dict[str, list[str]]) -> list[dict]:
    """What `links` writes: `old` (the file's links, in its order) with the links named in `ids` taken from `new`,
    and a named link `old` lacks at the end, in `new`'s order. With `ids` None (a plain rerun) every link of `new` is
    named and a link `new` no longer places is dropped. A named link `old` has keeps its seeds and cached papers and
    gains only its new `hand` seeds (`HAND_SEEDS[slug]`), so a drift in the cached "earlier quoted papers" (the
    disease's marks grow with every search) neither drops a seed already read nor adds one nobody chose, and a rerun
    that changes nothing rewrites the file byte for byte (G3.43-b-a-d)."""
    fresh = {x["id"]: x for x in new}
    if missing := [i for i in ids or () if i not in fresh]:
        raise SystemExit(f"no placement gives link(s) {', '.join(missing)}")
    named = set(fresh) if ids is None else set(ids)
    known = {x["id"]: x for x in old}

    def kept(link: dict) -> dict:
        if (was := known.get(link["id"])) is None:
            return link
        return lf.keep_seeds(dict(link, imported_pmids=was["imported_pmids"], seed_pmids=hand.get(link["id"], [])), was)

    return [kept(fresh[x["id"]]) if x["id"] in named else x for x in old if ids is not None or x["id"] in fresh] + [
        x for x in new if x["id"] in named and x["id"] not in known]


def links_path(slug: str) -> Path:
    return sl.EVIDENCE_DIR / f"{slug}_symptom_links.json"


def entities_path(slug: str) -> Path:
    return LEAN_DIR / module_name(slug) / "SymptomEntities.lean"


def rerun(sk: Skeleton, slug: str, hp: Obo, uberon: Obo, texts: dict[str, str], for_step: dict[str, set[str]],
          ids: list[str] | None = None, new_meaning: bool = False) -> tuple[dict, str]:
    """The links file and entities module `links` writes for `slug`, from the links file it has now (`only`)."""
    out = links_path(slug)
    old = lf.read(out)
    top = json.loads(out.read_text(encoding="utf-8")) if out.exists() else {}
    # --new-meaning: the named links forget their meaning, so `symptom_meaning` writes it again (G3.12r-l).
    was = {k: {f: v for f, v in x.items() if f != "meaning"} if new_meaning and k in (ids or ()) else x
           for k, x in old.items()}
    data, lean = placed_links(sk, slug, placements(sk, slug, hp, uberon), hp, texts, for_step, was)
    data["links"] = only(list(old.values()), data["links"], ids, HAND_SEEDS.get(slug, {}))
    # The count `placed_links` wrote is of every placement, not of the links kept (G3.30a: hemophilia A's first file
    # kept 3 of 10).
    data["_about"] = re.sub(r"^\d+ links", f"{len(data['links'])} links", data["_about"])
    if top.get("_notes"):  # what later tasks did to the file, kept as `skeleton_links.py` keeps it (G3.28-d)
        data = {"_about": data.pop("_about"), "_notes": top["_notes"], **data}
    return data, lean


def cmd_links(a: argparse.Namespace) -> None:
    hp, uberon = ontologies(a.cache_dir)
    sk = sl.load(a.slug, a.cache_dir)
    pmids, for_step = quoted_papers(a.slug)
    texts = paper_texts(pmids, le.EuropePMC(le.Cache(Path(a.cache))))
    ids = [x for x in a.ids.split(",") if x]
    if a.new_meaning and not ids:
        raise SystemExit("--new-meaning needs --ids")
    data, lean = rerun(sk, a.slug, hp, uberon, texts, for_step, ids or None, a.new_meaning)
    out, lean_path = links_path(a.slug), entities_path(a.slug)
    lf.write(out, data)
    lean_path.parent.mkdir(parents=True, exist_ok=True)
    lean_path.write_text(lean, encoding="utf-8")
    seeded = {x["item_id"] for x in data["links"] if x["seed_pmids"]}
    print(f"{out.relative_to(REPO_ROOT)}: {len(data['links'])} links for {len({x['item_id'] for x in data['links']})} "
          f"symptoms; {len(seeded)} symptoms have a seed paper ({len(texts)} of {len(pmids)} earlier quoted papers "
          f"read); {lean_path.relative_to(REPO_ROOT)}")


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--cache-dir", type=Path, default=DEFAULT_CACHE_DIR)
    sub = parser.add_subparsers(dest="cmd", required=True)
    m = sub.add_parser("measure", help="count what each import places, for the SLUGS diseases (or those named)")
    m.add_argument("slugs", nargs="*")
    m.set_defaults(fn=cmd_measure)
    k = sub.add_parser("links", help="write one disease's placements as a links file and entities")
    k.add_argument("slug")
    k.add_argument("--cache", default=str(le.DEFAULT_CACHE), help="the evidence search's cache (Europe PMC answers)")
    k.add_argument("--ids", default="", help="comma-separated link ids: rewrite only these, keep the rest as they are")
    k.add_argument("--new-meaning", action="store_true",
                   help="with --ids: write those links' meanings again instead of keeping them")
    k.set_defaults(fn=cmd_links)
    a = parser.parse_args()
    a.fn(a)


if __name__ == "__main__":
    main()
