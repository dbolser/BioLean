# G2.6: can the Lean core state Reactome's immune reactions, and how should we import them?

2026-12-12. Task G2.6 of `docs/plan-2026-12-goals.md`. Reactome release 98.

## Answer

- **Every one of 100 random immune reactions can be stated on the core as it is. 27 are stated in
  full, 73 with loss, 0 not at all.** 95 of the 100 carry a paper of their own.
- The loss is almost all one thing: **which residue of a protein is modified, or which stretch of it
  is present.** Stoichiometry, compartment, complex membership, catalysis and regulation are all
  stated today, with no core change.
- **Import route for G2.8: straight from Reactome's BioPAX file, not through its GO-CAM export.**
  The GO-CAM export has no paper ids at all, drops stoichiometry, residue positions and 11 of 12
  regulations in the sample, and misses 43 of the 1,917 reactions.
- **One addition would lift "in full" from 27 to 72 of 100:** a way to name a protein form (accession,
  residue range, modified residues with positions). It is a new way to build an entity, not a new
  relation or claim. It is Dan's call (on the board); G2.8 does not wait for it.

## What was done

`scripts/immunology/probe_reactome.py` draws 100 of the 1,917 reactions in
`data/immunology/reactions.tsv` with Python's `random.Random(20261212).sample` over the sorted ids.
It reads each from Reactome's content service and follows every participant down to its leaves
(about 1,650 records, cached). One row per reaction is in `data/immunology/reactome_probe_sample.tsv`; the
counts below are in `reactome_probe_summary.json`. `--check` recomputes both offline from the cache.

Nine of the 100 are written by hand in Lean, in `BioLean/Examples/ReactomeProbe.lean` (98
statements, in the default build). They fix what the three verdicts mean:

| verdict | meaning | of 100 | 95 percent interval |
|---|---|---:|---|
| in full | every input and output resolves to UniProt, ChEBI or Ensembl ids, through complexes and defined sets, and nothing Reactome says about the reaction is dropped | 27 | 19 to 36 |
| with loss | stated, but something Reactome says is dropped | 73 | 64 to 81 |
| not at all | no input or output has an id outside Reactome | 0 | 0 to 4 |

Only 4 of the 27 use UniProt and ChEBI ids alone. The other 23 need a complex or a set that only
Reactome names; we name it by its Reactome id and state its parts.

The sample is 73 Reactions and 27 BlackBoxEvents (the list is 75 and 24 percent). A black box event
is one where Reactome itself leaves steps out; we state all it gives, so it is not our loss (6 in
full, 21 with loss, the same mix as the rest).

## How a reaction is said on today's core

| Reactome says | in the sample | in Lean today | lost? |
|---|---:|---|---|
| inputs and outputs | 100 | `has_input`, `has_output` on a process named by the Reactome id | no |
| stoichiometry (reaction or complex) | 66 | `Claim.consumes`, `Claim.produces`, `Claim.count` | no |
| compartment (65 span more than one) | 100 | participant refined by `located_in` a GO component; reaction `occurs_in` | no |
| complex membership | 91 | the complex is a `component` with a Reactome id; `has_part` each member | no |
| defined set ("any of these") | 51 | a class with a Reactome id; each member `is_a` it | no (we do not say the list is complete) |
| catalysis (all 40 name a GO function) | 40 | active unit `enables` the reaction; reaction `is_a` the GO function | no |
| regulation | 12 | signed `effect` of the regulator on the reaction | no (none of the 12 is Reactome's "required" kind, which would lose that word) |
| kind of modified residue | 58 | protein refined by `has_part` a PSI-MOD residue | no |
| **position of the modified residue** | 56 | nothing | **yes** |
| **range of a fragment** (two forms of one accession in one reaction) | 18 | each form named by its Reactome id, `is_a` the accession; the range is in the label only | **yes** |
| **candidate member of a set** (Reactome: likely, not shown) | 12 | sure members only | **yes** |
| **participant with no id outside Reactome** | 19 | a Reactome id and a label | **yes** |
| paper | 95 | one evidence item per PMID | no |

Notes on the four losses:

- **Residue position.** "STAT6 with a phosphoserine" is said; "at Ser407" is not, so two
  phosphoserine forms of one protein are one class. 33 reactions have this as their only loss. The
  count includes positions on proteins deep inside a participating complex (the NOX2 example).
- **Fragment.** Both subunits of active caspase-1 are UniProt P29466 (residues 120 to 297 and 317 to
  404). Complement and caspase cleavages all look like this.
- **Candidate set.** The core has no "may be". The importer can still record a candidate as a
  membership statement whose evidence is of kind `hypothesis` (weight 0), which needs no core change.
- **No id.** Across the 19 reactions: 27 mentions of genome-encoded entities without an accession (viral
  RNA and the like), 15 of drugs (ids in Guide to Pharmacology, which we do not import), 9 of "other" entities ("Antigen", "Bacterial
  mannose surface pattern").

## Does Reactome give a paper?

- **95 of 100 reactions cite at least one PMID of their own** (interval 89 to 98); 37 cite exactly one,
  the median is 2. The whole list has 1,798 of 1,917 (93.8 percent).
- 4 of the 5 without a paper are human reactions Reactome inferred from a mouse reaction; the mouse
  reaction has the papers. G2.8 can follow that link and enter them as cross-species evidence.
- Reactome does not say what a paper shows. The examples enter each as an author statement with a
  traceable reference (GO code TAS, ECO:0000304, kind `review`, weight 3/5): the code Reactome's own
  GO annotation file uses. Whether the paper really says it is task G2.7.
- **Stated in full with a paper: 25 of 100. Stated at all with a paper: 95 of 100.** By the plan's
  wording for the reactions share ("inputs, outputs, enabler, place, with its papers") the import
  alone should reach about 94 percent. If "stated" must mean "in full", it is about 25 percent
  today and about 67 with the protein-form addition below.

## The import route

Four ways in, checked against the same 100 reactions:

| | GO-CAM export | BioPAX level 3 | content service | graph database dump |
|---|---|---|---|---|
| file | `gocam.zip`, 16 MB, 1,727 models | `biopax.zip`, 165 MB | web requests | 512 MB, needs a Neo4j server |
| pinned to release 98 | no: only under `download/current`; the `/98/` address refuses | yes, `download.reactome.org/98/` | no: serves the current release only | yes |
| reactions of our 1,917 | 1,874 | 1,917 | 1,917 | 1,917 |
| reactions of the 100 | 96 | 100 | 100 | not run |
| paper ids | **none** (0 PMIDs in 326 MB) | yes, but the reaction's own papers are mixed with those of the curator's summary (equal for 54 of 100) | yes | yes |
| inputs, outputs | 96 of 96 | yes | yes | yes |
| stoichiometry | no | yes (44,489 coefficients) | yes | yes |
| catalysis with GO function | 40 of 40 | yes | yes | yes |
| regulation by a molecule | 1 of 12 | yes (3,271 controls, activation or inhibition) | yes | yes |
| kind of modified residue | only via GO's `reacto.owl`, built from release 97 | yes | yes | yes |
| residue position, fragment range | no | yes (67,793 positions) | yes | yes |
| candidate against defined set | no (both a union) | no (both "EntitySet") | yes | yes |
| inferred from which species | no | no | yes | yes |

**Recommendation: BioPAX, with `ReactionPMIDS.txt` for each reaction's own papers.** Both files are
pinned under `download.reactome.org/98/` (sha256 of `biopax.zip` 5ff50502d2a3…; `ReactionPMIDS.txt`
is already in `build_lists.py`). Reasons:

1. **Papers.** G2 counts a reaction only with a paper. The GO-CAM export cites Reactome itself
   (ECO:0000313, "imported information") on every edge and no PMID. The route would need a second
   source for papers anyway.
2. **It is the lossier of the two.** Everything this probe found lost on our core (position,
   fragment, candidate) is also lost in the GO-CAM export, and it further drops stoichiometry and
   regulation, which our core can state.
3. **It is behind.** The entity definitions the export points to (`reacto.owl` at GO) are built from
   release 97. The copy of the models in GO's own store is also release 97 and is cut down (the
   sampled binding reaction R-HSA-1006143 is not in it).
4. **The plan's reason for the GO-CAM route does not hold.** The plan chose it because Reactome's
   complexes and sets "have no ids we can ground". The examples show the core names them by Reactome
   id and states their parts; that is all the GO-CAM export does too.
5. The plan's hope of "one importer for GO-CAM and Reactome" saves little: the shared part is the
   mapping of five RO relations. G2.5 still imports the curated GO-CAM models.

What BioPAX drops, and the fix: three flags (candidate set, "required" regulation, inferred from
another species). The content service gives them for 20 ids per request; fetch once, cache. The
content service alone is not the route: it cannot be pinned, and it refuses fast requests (the 100
reactions took 9.5 minutes).

Risk: this probe read the content service, not BioPAX. I checked that the BioPAX file holds all
1,917 reactions and the constructs in the table, and compared paper ids for the 100; I did not parse
its participants. So the first step of G2.8 is to rebuild `reactome_probe_sample.tsv` from BioPAX
and compare.

## Core changes

**None is needed to import.** The helpers in the example file are the importer's shape: fixed
relation and kinds per helper, as in the GO and CL imports.

**One is worth having (rule 4): a protein form.** A function beside `Entity.refine` that builds a
protein from a UniProt accession, an optional residue range, and a list of (PSI-MOD residue,
optional position), with a canonical curie. It is a new entity former: no new relation, no new claim
constructor, no change to derivation rules. Effect on the sample:

*Carried out (D11, 2026-12-13): `BioLean/ProteinForm.lean`; curie `UniProtKB:P29466[120-297]`,
`UniProtKB:P42226+MOD:00046@407`. Worked example `BioLean/Examples/ReactomeForms.lean`; the import
does not use it yet (TODO.md, G2.8f). BioPAX gives most full-length proteins the range (1, length),
so the import needs UniProt's sequence lengths to drop it.*

| fixed | in full, of 100 |
|---|---:|
| nothing (today) | 27 |
| residue position | 60 |
| residue position and fragment range (the protein form) | 72 |
| and candidates entered as `hypothesis` evidence (no core change) | 81 |
| and every participant given an id | 100 |

Smaller points for G2.8, none needing a decision:

- Complexes are filed under kind `component`, as GO does (GO:0032991). A set takes the kind of its
  members; a set that mixes proteins and complexes needs a rule (suggest `component`).
- PSI-MOD residues are filed under kind `chemical`; Ensembl genes under `gene`.
- A reaction is a `process` with a Reactome id. It is not in the is_a import, so no GO law applies to
  it until it is linked (`is_a` its GO function; `part_of` its pathway, which Reactome maps to GO
  processes in `Pathways2GoTerms_human.txt`). That link is what joins reactions to the G2 processes list.
- 37 of 100 reactions rest on one paper; task C2 moves these.

## Limits

- 100 of 1,917 is a sample: each count carries about plus or minus 9 points.
- "In full" is judged against what Reactome records, not against the paper.
- The verdicts are computed by rule from Reactome's records; nine were checked by writing them out.
  The rule for a fragment (one accession, two ranges in one reaction) can miss a fragment that
  appears alone.
