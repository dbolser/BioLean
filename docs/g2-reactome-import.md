# G2.8: Reactome's immune reactions in Lean

2026-12-12. Task G2.8. Reactome release 98. Follows the route G2.6 chose (`docs/g2-reactome-probe.md`)
and the module size C1 measured (`docs/c1-scale-test.md`).

## Answer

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
The content service has the unit (`repeatedUnit`); the import records the loss rather than fetching it.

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
