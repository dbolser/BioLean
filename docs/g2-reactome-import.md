# G2.8: Reactome's immune reactions in Lean

2026-12-12. Task G2.8. Reactome release 98. Follows the route G2.6 chose (`docs/g2-reactome-probe.md`)
and the module size C1 measured (`docs/c1-scale-test.md`).

## G2.8h (2026-12-17): classes chosen by hand for the last bare entities

G2.8c left 15 bare entities unclassed: 14 that Reactome links only to "molecular entity" (CHEBI:23367) and "MV dsRNA
intermediate form", which it links to DNA. Each now has a class chosen by hand, with the reason, in
`data/immunology/reactome_bare_classes.tsv` (18 Reactome ids; some names sit in more than one compartment). The
hand-chosen class replaces Reactome's link for that entity.

| entity | class | why |
|---|---|---|
| MV dsRNA intermediate form | double-stranded RNA (CHEBI:67208) | measles virus has no DNA stage; Reactome's DNA link is a slip |
| Cell surface; Microbial, Activated T Cell, Resting T Cell, Immune Cell surface | cell surface (GO:0009986) | a part of a cell, not a molecule; which cell is in the name only |
| Ligand recognized by TLR10 | molecular entity (CHEBI:23367) | TLR10 has no known ligand, so "a molecule" is all that is known |
| Bacterial mannose surface pattern | glycan (CHEBI:167559) | mannan would claim a homopolysaccharide; LPS O-antigens are not |
| antigenic substrate, K48polyUb-antigenic substrate | protein (CHEBI:36080) | Reactome's other name is "misfolded or infective protein" |
| Exogenous Particulate antigen (Ag) | antigen (CHEBI:59132) | a particle (microbe, bead), not one molecule; ChEBI's antigen is any substance that stimulates an immune response |
| partially digested Ag, K48polyUb-partially digested Ag | polypeptide (CHEBI:15841) | the product of partial proteolysis, then the proteasome's substrate |
| unfolded antigen | unfolded protein (CHEBI:194424) | a protein antigen unfolded in the lysosome |
| phosphoantigens (pAgs) | phosphoantigen (CHEBI:59544) | ChEBI has the class |

- **Stated in full with a paper: 1,677 to 1,779 of 1,917 (87.5 to 92.8 percent).** 110 reactions lose "entity with
  no id" (29 from the measles dsRNA, 81 from the other 14); 102 of them are now in full with a paper (28 and 74). The
  other 8 keep another loss (a viral RNA, a range end) or have no paper. 246 of the 1,779 rest on a class (144 before).
  The share (1,894) is unchanged; no reaction outside these changed.
- **Kind.** A cell surface is now a component, not a chemical (`inX`, `partX`), and `is_a` GO's cell surface through
  a new helper `isClassX`. Nothing was accepted as lost: every one of the 15 had a true class.
- **Broad classes, as in G2.8c.** "K48polyUb", "activated T cell" and "particulate" stay in the Reactome name only;
  the class is true but says less. Statements 66,408 to 66,527.

Lost now: entity with no id outside Reactome 37 (only loss in 34), range end unknown 77 (75), "required" regulation
4 (4).

**Report to Reactome (draft, for Dan to send):** In release 98, the OtherEntity "MV dsRNA intermediate form"
(R-MVI-9013943, cytosol) has a ChEBI cross-reference to deoxyribonucleic acid (CHEBI:16991). Measles virus is a
negative-strand RNA virus with no DNA stage, and the entity is the double-stranded RNA replication intermediate that
MDA5 and RIG-I sense, so the reference should be double-stranded RNA (CHEBI:67208). The entity takes part in 29
reactions of the RIG-I/MDA5 pathway. Separately, 14 OtherEntities in the immune pathways (such as "Cell surface",
R-ALL-983438, and "Microbial cell surface", R-ALL-8879165) are linked only to molecular entity (CHEBI:23367); for the
cell surfaces GO's cell surface (GO:0009986) would be more accurate, since they are parts of cells, not molecules.

**Proposal for the rest (group b, not done).** The 37 reactions left hold three kinds of entity:
- Viral and other RNAs with a sequence record (NCBI Nucleotide or EMBL), such as SARS-CoV-2's cap-0 and cap-1
  subgenomic mRNAs, which all share NC_004718.3, and the hRSV genome and antigenome, which share KT992094. A record
  names a sequence, not a molecule. A nucleic-acid form, as D11 did for proteins, would be the record plus strand
  (genomic or antigenomic), 5' end (triphosphate, cap-0, cap-1) and, for subgenomic mRNAs, the segment; the curie
  would be canonical (`NCBINucleotide:NC_004718.3+cap1[mRNA2]`). nc886 (NR_030583) and 18S rRNA (X03205) have
  RNAcentral ids and need no form.
- The three Ig loci have NCBI Gene ids (IGH 3492, IGK 50802, IGL 3535) and could be grounded at once, but each of
  their 2 reactions has another loss, so nothing would move.
- Seven with no usable id: circRNA, ss-dsRNA, unprocessed misfolded tRNA, 2'-deoxycytidine and 2'-deoxyuridine in
  single-stranded DNA (Rhea only), the C:G to T:A transition, and peginterferon alfa-2a (PubChem Substance only).

## G2.8b (2026-12-13): polymer units

BioPAX writes Reactome's polymers (K63 polyubiquitin, "BCL10 oligomer", F-actin, 2'-5' oligoadenylate) as bare
entities with no parts. The content service gives each polymer's `repeatedUnit`; the import now states the polymer
`has_part` each unit, and the unit's own structure (complex parts, set members, protein forms) as for any entity.

- **Stated in full with a paper: 1,573 to 1,677 of 1,917 (82.1 to 87.5 percent).** 104 of the 105 reactions whose
  only loss was the polymer unit are now in full; the 105th has no paper. 144 of the 1,677 rest on a ChEBI class
  (136 before). The share (1,894) and the probe's sample (BioPAX alone, so no units) are unchanged.
- **33 polymers, 34 units** (peptidoglycan "(GlcNAc+MurNAc)n" has two), all pinned in
  `data/immunology/reactome_polymers.json` (query/enhanced, 2026-12-13). 26 units are in BioPAX already. 8 are not
  (SFTPA and SFTPD trimers, the endosomal K63-ubiquitin set, BCAP31, p-FCERI, two peptidoglycan pieces, the GBP
  complex), so their records and those of their parts BioPAX lacks (26 entities, with PSI-MOD residues and positions
  from each `ModifiedResidue`) are pinned too and grafted into the BioPAX graph in BioPAX's own shape.
- **Kind.** A polymer of proteins or complexes is a component, like a complex (`partP`, `partX`); a polymer of
  chemicals stays a chemical (`partCC`, new helper).
- **Not stated: the unit count.** Reactome gives a least count for 21 of the 34 units (K63polyUb at least 3, BCL10
  oligomer at least 2) and no most. The core's `.count` is exact, so it would overstate; "at least n" would need a
  bound on `count` (a core change). Kept in the pin.
- Statements 64,368 to 66,408; 112 more proteins (26 accessions, lengths pinned).

Lost now: entity with no id outside Reactome 147 (only loss in 138), range end unknown 77 (75), "required"
regulation 4 (4). "Polymer unit" is gone: every polymer has a unit.

## G2.8c (2026-12-13): ids for entities without one

The largest loss after G2.8f was "entity with no id outside Reactome" (387 reactions, the only loss in 299). Those
entities, by what Reactome links them to:

| entities | reactions | what they are | now |
|---|---:|---|---|
| 102 bare entities (Reactome's OtherEntity) with a ChEBI class | 319 | "Antigen", "FLUAV dsRNA Stranded", "Unmethylated CpG DNA", "MHC class II epitopes", "Cell surface" | 87 stated `is_a` their ChEBI class; 15 not (below) |
| 71 drugs with a Guide to Pharmacology ligand id | 47 | kinase inhibitors, antibodies (rituximab, tocilizumab), HCQ | grounded: `IUPHAR.LIGAND:5677` |
| 61 nucleic acids with a sequence record (NCBI Nucleotide, EMBL, NCBI Gene) | 32 | viral genomes and antigenomes, capped mRNAs, Ig loci | still lost |
| 7 with nothing usable | 7 | "ss-dsRNA", "circRNA", peginterferon alfa-2a (PubChem only) | still lost |

- **Stated in full with a paper: 1,399 to 1,573 of 1,917 (73.0 to 82.1 percent).** 136 of the 1,573 rest on a
  bare entity stated only by its ChEBI class (`in_full_with_a_chebi_class` in the summary); without them, 1,437. The
  share (1,894) and the probe's sample are unchanged: the sample keeps the probe's ids.
- **Drugs.** A drug is its Guide to Pharmacology ligand id, the id Reactome itself names it by, taken only when none
  of the probe's ids (UniProt, ChEBI, Ensembl, miRBase) is there. Antibodies are proteins with no UniProt accession,
  so they are not protein forms.
- **Bare entities.** They have no id anywhere: Reactome's entity is the class ("an antigen"). Reactome links each to
  a ChEBI class (a BioPAX relationship cross-reference), which the import states as `isClass x c` (`is_a`), with
  the reaction's papers. The bare entity keeps its Reactome id. ChEBI labels are pinned in
  `data/immunology/chebi_labels.tsv` (OLS4, 2026-12-13). Two classes are not taken: "molecular entity"
  (CHEBI:23367, 14 entities such as "Cell surface", 84 reactions) says nothing and is wrong for a surface; and a
  class whose nucleic acid clashes with the entity's name ("MV dsRNA intermediate form" is linked to DNA,
  CHEBI:16991; 29 reactions). Some taken classes are broad ("Unmethylated CpG DNA" is a "nucleobase-containing
  molecular entity"; "Unsaturated lipid" a "fatty acid anion"); they are Reactome's, stated as Reactome gives them.
- **Not done: sequence records.** A record does not name one molecule: "hRSV A antigenomic (+)ssRNA" and
  "Replicated hRSV A genomic (-)ssRNA" share KT992094, and a capped and an uncapped RNA share one record. Grounding
  both to the record would merge different molecules. They need a nucleic-acid form (record, strand, cap), as D11
  did for proteins, or RNAcentral ids where they exist.

Lost now: entity with no id outside Reactome 147 (only loss in 125), polymer unit 136 (105), range end unknown 77
(59), "required" regulation 4 (4). Statements 63,786 to 64,368 (14 reaction modules).

## G2.8f (2026-12-13): proteins as protein forms

Decision D11 (core form in PR 104). Every protein with a UniProt accession is now a protein form
(`BioLean/ProteinForm.lean`): accession, residue range, PSI-MOD residues with their positions, one
canonical curie (`UniProtKB:P42226+MOD:00046@407`, `UniProtKB:P29466[120-297]`). The old `modified`
helper (residue kind, no position) and the Reactome-id names of fragments are gone; a form with a
range still `is_a` its accession (`fragmentOf`).

- **Stated in full with a paper: 505 to 1,399 of 1,917 (26.3 to 73.0 percent).** The share itself
  is unchanged (1,894). The probe's 100: 75 in full (the probe predicted 27 to 72; its "candidate set"
  and "requirement" are not counted as lost here).
- **UniProt lengths** for the 2,511 accessions (41 isoforms) are pinned in
  `data/immunology/uniprot_lengths.tsv` (rest.uniprot.org, `fields=accession,length`, 2026-12-13).
  BioPAX gives 4,447 of the 4,634 imported proteins a range; 2,115 are the whole chain (1, length)
  and are dropped, 2,266 are kept. 3,088 distinct forms.
- **New loss, range end unknown (77 reactions, the only loss in 19):** Reactome writes -1 for an end
  it does not know (`PKP1(?-?)`, `CASP4` from -1 to 377); a form cannot say that, so these 66
  proteins keep their Reactome id (and their residues) and still `is_a` their accession.
- Left as Reactome gives them, recorded in `reactome_import_summary.json` (`protein_forms`): 22
  ranges run past today's UniProt length (sequence revised since, mostly SARS-CoV-2 polyproteins),
  and 5 proteins carry two residues at one position (`ProteinForm.valid` is false), such as C4B's
  thioester residue 1013.
- Statements 55,539 to 63,786 (13 reaction modules): every kept range now states its `is_a`, not only
  ranges the probe's two-ranges-in-one-reaction rule flagged.

Lost now: entity with no id outside Reactome 387 (only loss in 299), polymer unit 136 (97), range end
unknown 77 (19), "required" regulation 4 (3). Polymer units stay lost: the form does not cover them
(G2.8b). The tables below are G2.8's, before forms.

## Answer (G2.8, before forms)

- **All 1,917 immune reactions are in Lean: 55,539 statements in 12 modules of at most 5,000, plus 4
  entity modules and a thin index (`BioLean.Lib.Immune.Reactome`, in the default build).**
- **G2 reactions share: 1,894 of 1,917 (98.8 percent)** are stated with at least one paper. "Stated"
  means at least one input or output has an id outside Reactome (UniProt, ChEBI, Ensembl, miRBase),
  as in the probe. With the reaction's own human papers only: 1,788 (93.3 percent). Stated in full
  (nothing Reactome says is dropped) with a paper: 505 (26.3 percent).
- The other 23: 12 have no paper at all, and 11 have no input or output with an outside id (an
  "antigen", "partially digested Ag", viral RNA).
- **First step, the probe's 100 rebuilt from BioPAX alone:** inputs, outputs, stoichiometry,
  catalysis with its GO function and papers agree for all 100; the verdict for 99. The differences
  are explained below; none changes the route.

## What was done

`scripts/immunology/import_reactome.py` reads three pinned sources:

| source | what it gives |
|---|---|
| `biopax.zip` (sha256 5ff50502d2a3…) | participants, stoichiometry, compartments of participants, complexes, sets, modified residues (kind and position), fragment ranges, catalysis and its GO function, regulation, pathways and their GO process, paper years |
| `ReactionPMIDS.txt` | each reaction's own papers (BioPAX mixes in the papers of the curator's summary) |
| content service, pinned in `data/immunology/reactome_service.json` | what BioPAX drops: the reaction's compartment, candidate set members, "required" regulation, the reaction a human one was inferred from (and its papers), and which bare entities are polymers |
| content service, pinned in `data/immunology/reactome_polymers.json` | each polymer's repeated unit, and any unit (with its parts) BioPAX lacks (G2.8b) |

Each reaction is a list of claims, as in `BioLean/Examples/ReactomeProbe.lean`: `has_input`,
`has_output`, `consumes` and `produces` (stoichiometry), `occurs_in` its compartment, `enables` (the
catalyst), `is_a` its GO function, a signed `effect` of each regulator, `part_of` each pathway it is
in and the pathway `is_a` its GO process, and every complex part (with counts), set member and
fragment reachable from its participants. Every claim carries the reaction's papers as author
statements with a traceable reference (GO TAS, ECO:0000304), as in the probe.

- **Papers from another species (108 reactions).** Of the 120 reactions with no paper of their own,
  108 were inferred by Reactome from a reaction in another species that has papers: mouse 82, rat 16,
  chicken 7, rabbit, fly and cow 1 each. They take that reaction's papers, marked with the species
  (`Evidence.taxon`) and the source reaction in the note.
- **Candidate set members (1,436 statements)** are stated with the reaction's papers as `hypothesis`
  evidence (weight 0), as the probe proposed, so they are kept but add no belief.
- `data/immunology/reactome_stated.tsv` has one row per reaction: statements, papers and where they
  came from, verdict, what is lost, catalyst functions, pathways, and entities without an id.

## What is lost per reaction

| lost | reactions | the only loss |
|---|---:|---:|
| position of a modified residue | 989 | 553 |
| range of a fragment | 510 | 177 |
| entity with no id outside Reactome | 387 | 130 |
| a polymer's repeated unit (BioPAX writes the polymer as a bare entity) | 136 | 33 |
| "required" regulation, said as a positive effect | 4 | 1 |

Verdicts: 510 in full, 1,396 with loss, 11 not at all. The fragment rule is the probe's (an
accession seen with two ranges in one reaction), applied once over all 1,917, so a form named as a
fragment in one reaction is named so everywhere; this counts more fragments than the probe's
per-reaction rule would.

## First step: the probe's sample from BioPAX alone

`data/immunology/reactome_biopax_sample.tsv` rebuilds the probe's 100 rows from BioPAX without the
content service; `reactome_import_summary.json` (`probe_sample_from_biopax`) lists, per column, the
rows that agree and those that differ.

| column | agree of 100 | why they differ |
|---|---:|---|
| inputs, outputs, stoichiometry, catalyst, papers | 100 | |
| verdict | 99 | R-HSA-8848335: the probe saw two ranges of IL18R1; BioPAX gives one |
| complexes | 99 | polymer (below) |
| sets | 94 | polymer; BioPAX cannot tell a candidate set from a defined one |
| what is lost | 92 | polymer (7; one also has a candidate set BioPAX cannot see), fragment ranges (1) |
| modified residues | 89 | polymer: the residues of the repeated unit are gone |
| entities without id | 89 | polymer; the probe named viral entities by class, BioPAX by name |
| compartments | 84 | the probe also counted the reaction's own compartment, which BioPAX does not give |

**One thing BioPAX drops that the probe did not list: polymers.** Reactome's polymers (K63
polyubiquitin, "BCL10 oligomer", "MALT1 oligomer") are written in BioPAX as a bare entity with
no parts, so the repeated unit, its id and its modified residues are lost. 136 reactions have one.
The content service has the unit (`repeatedUnit`); since G2.8b the import states it.

## Build

The 12 reaction modules took about 5 to 15 s and about 3.5 GB each; the whole import builds in about
2 minutes on this machine (see the PR). Each module checks its reaction and statement counts and
that every paper has a nonzero PubMed id; the index checks the totals.

## Limits

- "Stated" follows Reactome's records, not the papers. Whether a paper says what the reaction says is
  task G2.7. 729 reactions rest on one paper (task C2).
- Cross-species papers count toward the share. Without them the share is 93.3 percent.
- The pathway `is_a` GO process claims repeat in every reaction of the pathway, each with that
  reaction's papers, like the complex structure. They are Reactome's mapping, not the paper's.
- Regulation by an event (BioPAX names a pathway as regulator) would be dropped and recorded; none
  of the 1,917 has one.
