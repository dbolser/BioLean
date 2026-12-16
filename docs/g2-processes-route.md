# G2 processes share: is there a route to 90 percent? (G2.19)

Written 2026-12-16 against GO release 2026-08-05 and main at 981566b3 (processes share 258 of 662, 39.0 percent).
Counts marked "measured" come from the pinned downloads and the generated Lean libraries; counts marked "estimate"
are judgement from the yields of the cell batches.

**Landed 2026-12-16 (PR 183):** routes a and b, 311 of 662 (47.0 percent), as predicted. `import_go.py --gaps` prints
the table of section 2.

## The answer

**Imports and rules take the share from 39 to about 75 percent. The last 15 points need checked quotes, and I
do not expect 90 to be reached.**

- Two code tasks that need no decision give 311 of 662 (47.0 percent), in about 2 agent-hours (measured).
- Mouse evidence adds 89 more (400, 60.4 percent). This needs Dan's yes: the plan says "human gene product".
- Letting a process count when a narrower process is stated adds 85 more (485, 73.3 percent). This needs Dan's
  yes: it is the same question as G3.15x.
- 18 processes are not human at all by GO's own rule (insect blood cells, plant resistance, the bursa of birds).
  Without them the list is 644, the share is 75.3 percent and 90 percent is 580.
- After all of that, 159 processes are left, about 149 of them human. 135 of the 404 missing have no gene
  annotated to them in human or in any of 19 other species files, with any evidence code (measured). GO named
  them from textbooks in 2006 and no curator has used them since. Only a checked quote can state them. Reaching
  580 needs 95 of the 149, a 64 percent yield; the cells route gave about 50 percent on well-known cells and far
  less later. My estimate is 540 to 560 of 644 (84 to 87 percent).
- With every decision answered no, processes stop near 47 percent plus what quotes add.

One thing to know first: G2 is the lowest of five shares and cells are at 40.1 percent (231 of 576). The first
process task lifts G2 from 39.0 to 40.1 and then cells bind again. Both must rise together.

## 1. How the share is computed (measured)

`scripts/immunology/import_go.py` prints it. A process counts when at least one statement in
`BioLean/Lib/Immune/GOAnnotations*.lean` names that exact GO term. A statement there comes from one line of the
human GO annotation file with all of: a protein or miRNA, an experimental evidence code, a PubMed id, and no NOT.
So today a process needs a human experiment that a GO curator filed under that exact term.

The plan's wording is wider: "at least one human gene product or cell is stated as doing it, with evidence"
(`docs/plan-2026-12-goals.md` section 2.3). The code does not yet count cells, or statements in the other
generated libraries.

## 2. What the 404 missing processes lack (measured)

Each process is put in the first group that reaches it, cheapest first.

| group | processes | what exists for them | what is missing |
|---|---|---|---|
| 1 | 20 | a statement with a paper already in Lean, in another library: 16 from cells ("B cell capable of isotype switching"), 4 from Reactome (a pathway is_a the process), 1 from GO-CAM | only the count |
| 2 | 12 | a Cell Ontology axiom in Lean ("capable of granuloma formation") on a cell whose definition cites a paper | the paper is the cell's, not checked against the statement (G2.7) |
| 3 | 21 | a human annotation line with a paper, filed as an author statement, not an experiment (TAS 16, NAS 13, ISS 5, IC 1, of 32 before overlap) | the importer takes experimental codes only |
| 4 | 67 | a narrower process is stated (lymphocyte homeostasis, from B cell homeostasis) | a rule that lets the broader term count |
| 5 | 89 | a mouse experiment with a paper (MGI), or a cell statement already in Lean in a mouse context (12) | no human experiment |
| 6 | 10 | an experiment in rat, zebrafish, chicken, cow or dog only | no human or mouse experiment |
| 7 | 29 | not human: 18 limited by GO to arthropods, plants or birds; 11 more with experiments only in fly or Arabidopsis | nothing to state for a human |
| 8 | 21 | a gene is stated as regulating it (T-helper 1 cell cytokine production), none as doing it | a statement that something does it |
| 9 | 135 | nothing: no annotation line in human or 19 other species files, any code | everything |

Group 9 by name (rough, overlapping): antigen processing variants 19, differentiation and selection steps 19,
tolerance 13, tissue-specific responses 12, receptor gene diversification 11, cell migration 11. Examples:
central B cell anergy, tolerance induction in Peyer's patch, monocyte antigen processing and presentation,
isotype switching to IgD. 56 of the 135 have a GO definition that cites a paper; 32 have a GO logical definition
that names one of the 576 cells.

## 3. Sources tested (rule 4)

Counts are missing processes each source reaches, before the split above (so they overlap).

| source | result |
|---|---|
| Reactome, already in Lean | 31 of the 662 are the GO process of an imported pathway; 27 are already stated, so 4 new. GO's own Reactome-to-GO map adds none beyond these. Reactome at 98.8 percent does not imply the processes |
| GO-CAM, already in Lean | 1 new. GO-CAM models are turned into annotation lines by GO, so they are in the count already |
| cell statements, already in Lean | 41: 16 with a human or unstated-species paper, 12 in a mouse context, 12 a CL axiom with the cell's definition paper, 1 with no paper |
| human annotations, other codes with a paper | 32. 1,092 such lines on the 662 terms, 601 gene products. The cells import already takes these codes (G2.14) |
| human annotations of complexes and other RNA | 0 |
| human annotations with no paper (by similarity or by rule) | 109 processes. For 96 the source gene named on the line has an experiment with a paper on the same term in another species (curated similarity lines 71) |
| mouse annotations (MGI), experimental with a paper | 149. 2,923 such lines on the 662 terms, 1,185 genes, 1,479 papers |
| other species, experimental with a paper | rat 15 (7 not in mouse), zebrafish 27, fly 25, Arabidopsis 10, chicken 3, cow 1, dog 1; none in pig, horse, macaque, chimpanzee, frog, worm, slime mould |
| rule: a narrower process (is_a, part_of) is stated | 88 today (73 by is_a alone), as `import_go.py` already prints |
| rule: a regulation term of it is stated | 71; 110 with regulation of a narrower process |
| GO taxon limits (go-plus) | 18 not human, none of them stated |
| GO definitions | 164 cite a paper; 139 have a logical definition naming one of the 576 cells. Leads for the quote route, not statements |
| IEDB, ImmPort | not tested. Their assays name about 20 broad processes (cytokine release, cytotoxicity, antibody binding), which are stated already; group 9 is fine-grained |

## 4. Routes, gain and cost

| route | needs Dan | processes after | gain | hours | gain per hour |
|---|---|---|---|---|---|
| a. count the statements already in Lean (groups 1 and 2) | no | 290 (43.8) | 32 | 1 | 32 |
| b. import human lines with a paper whatever the code (group 3) | no | 311 (47.0) | 21 | 1 | 21 |
| c. import mouse experimental lines, stated in a mouse context (group 5) | yes | 400 (60.4) | 89 | 2 | 45 |
| d. broader process counts from a narrower one, as a derived statement (group 4 and more) | yes | 485 (73.3) | 85 | 1 | 85 |
| e. drop the 18 non-human terms from the list | yes | 485 of 644 (75.3) | 2.0 points | 0.5 | |
| f. checked quotes for what is left (groups 6, 8, 9) | no | 540 to 560 of 644 (estimate) | 55 to 75 | 8 to 10 | 6 to 8 |

Notes:

- Route a, group 2: the cells share has counted CL axioms with a definition paper since G2.12, so counting them
  here is the same rule. Print them on their own line. Without group 2 the figure is 278 (42.0).
- Route c, weaker form: use only the 71 processes where a GO curator already carried the mouse result to the
  human gene (a similarity line). That gives 363 (54.8) after a and b, and the statement is about a human gene.
- Route c with rat, zebrafish, chicken, cow and dog as well gives 410 (61.9), and 497 (75.1) with route d.
- Route d without mouse gives 386 (58.3) after a and b. The rule is sound in this direction: GO's own rule is
  that a gene in "B cell homeostasis" is in "lymphocyte homeostasis". Dan's D10 refused the other direction
  (parent to child).
- The regulation rule (group 8) would add 17 more (514 of 662 with every species, 77.6). Not recommended: regulating a process is not
  doing it, and the list itself leaves regulation terms out.
- Route f uses the cell pipeline as it is. For a process whose GO logical definition names a cell, pin the pair
  in `cell_function_candidates.tsv` and run `cell_quotes.py candidates`. A sound quote states "cell capable of
  process", which counts the process under route a and gives the cell a function too. 118 of the 351 processes
  missing after a and b name one of the 576 cells, but only 38 of those still missing after c and d. The rest (antigen processing routes,
  tolerance by site) need a cell or gene pinned by hand, and I expect about half the yield.
- A list of only the processes that have an experiment somewhere is not recommended. The share would then be
  true by construction, as the genes share is.

## 5. Decisions for Dan

1. **May mouse evidence count for a process, as D8 allows for cells?** (a) no: processes stop near 47 percent
   before quotes; (b) only where GO already carried it to the human gene: 363 (54.8); (c) any mouse experiment
   with a paper, stated in a mouse context, with the no-mouse number beside: 400 (60.4); (d) as (c) plus rat,
   zebrafish and others: 410 (61.9). Recommendation: (c). It is D8's rule, and (d) adds 10 for six more files.
2. **May a process count when a narrower process is stated?** Same question as G3.15x for symptoms. (a) no;
   (b) yes, as a statement Lean derives, on its own line: 85 more with (c) above, 75 without. Recommendation: (b),
   and no to the regulation rule.
3. **Drop the 18 terms GO limits to arthropods, plants or birds?** List 662 to 644. Recommendation: yes. The goal
   is human immunology and the rule is GO's own, not ours.

## How the numbers were made

Three scripts run from a scratch directory with `uv run`, not in the repo; task G2.19a lands the split as
`import_go.py --gaps`. They read the pinned GO files in `~/.cache/biolean/immunology` (`go-basic.obo`,
`go-plus.json.gz`, `HUMAN-uniprot.gaf.gz`, `MOUSE-mod.gaf.gz`, `reactome2go`), 18 more annotation files of the
same release (rat, mouse UniProt, zebrafish, fly, worm, Arabidopsis, two frogs, slime mould, cow, chicken, pig,
dog, macaque, horse, chimpanzee), and the Lean files under `BioLean/Lib/Immune/`. The first script reproduces
the headline (258) before it splits anything. "With a paper" means a PubMed id other than the PAINT paper
(21873635). "Experimental" is the code set in `build_lists.py`. "Not human" uses go-plus `in taxon` and
`never in taxon` axioms, inherited down is_a and part_of.
