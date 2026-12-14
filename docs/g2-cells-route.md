# G2 cells share: is there a route to 90 percent? (G2.18)

Written 2026-12-14 against Cell Ontology `releases/2026-11-13` and main at 223149f0 (cells share 189 of 576, 32.8
percent). Counts marked "measured" come from `import_cl.build` and the cell tables in `data/immunology/`; counts marked
"estimate" are judgement from the yields of earlier batches.

## The answer

**90 percent of the 576 cells (519) is out of reach, and no rule change Dan has been asked about gets there.**

- Under today's rules the realistic end point is about 255 cells (44 percent), for roughly 25 agent-hours; about
  275 (48 percent) if Dan says yes to decisions 2 and 3 below (estimate, section 3).
- The code has a hard ceiling today of 379 (65.8 percent): a marker can only be a CL axiom or a HuBMAP row, and 197
  cells have neither (measured).
- Dropping the paper requirement altogether gives 208 (36.1 percent). The paper rule is not what holds the share
  down (measured).
- Mouse evidence already counts (D8), so it is not binding either.
- Letting a cell take markers and functions from any ancestor (reversing D10 and D9) and take its lineage from its own
  name gives 493 (85.6 percent), still under 519. Most of those cells would then count on what CL says about
  "leukocyte" or "lymphocyte", which says nothing about the cell (measured).

**The binding rule is the 576 list itself.** It is every CL term under leukocyte. 359 of the 576 have never been seen
in human single-cell data (CELLxGENE's human cell types plus HuBMAP's tables hold 217 of them, measured). The rest are
mostly mouse sorting gates, marker splits CL made itself, and "cell type X found in tissue Y" terms. For these CL
states no marker or no function, and papers do not name them with one, so there is nothing to import and nothing to
quote.

One thing to know before spending on this: cells set G2 only until they pass processes (39.0 percent). That needs
225 cells, 36 more than now. Groups B, E and D below come to about 30 to 38 (estimate); a yes to decision 2 makes
it safe.

## 1. What the 387 missing cells lack (measured)

A cell counts when it has a lineage statement, a marker and a function, each with a paper.

| group | cells | has | lacks | what they are |
|---|---|---|---|---|
| A | 100 | lineage, marker, paper | function | the pool G2.17e worked: 24 B-cell marker splits, 66 pinned with no quote found, 10 others |
| B | 48 | lineage, function, paper | marker only | well-known types CL defines without a surface marker: plasmacytoid dendritic cell, M1 and M2 macrophage, Tr1, T-helper 22, the innate lymphoid groups, 11 "cycling" cells |
| C | 54 | lineage, paper | marker and function | tissue macrophages (lung, uterus, placenta, brain borders), osteoclasts, resident memory T cells |
| D | 9 | marker, function | a paper for lineage | B cell, CD4 and CD8 T cells, mature T cell (the "by name" question already under Blocked on Dan) |
| E | 20 | function | marker and a paper | broad groupings: T cell, lymphocyte, mature B cell, memory T cell, PBMC, splenocyte |
| F | 75 | a CL marker axiom | function and any paper | mouse sorting gates from ImmGen's site: 12 Ly49 and CD94 NK subsets, MHC-II monocyte splits, langerin and CD103 dendritic cells, thymocyte gates |
| G | 81 | a name only | marker, function and paper | 30 by place ("B cell of anorectum"), 14 antibody-secreting cells split by immunoglobulin class, 14 gamma-delta cells split by V segment |

Why 197 cells have no marker (groups B, C, E, G): CL defines them by something else. 69 by place (`part_of` or
`located_in` a tissue), 28 by a state (cycling, mononuclear, immature), 26 by a part or product (has part, produces
an immunoglobulin class), 74 by text only. The importer leaves those relations out.

By kind of cell (sorted by name pattern, so rough):

| kind | in the 576 | missing |
|---|---|---|
| tissue or place subset | 103 | 88 |
| developmental stage | 107 | 82 |
| named functional type | 145 | 71 |
| mouse-only state | 55 | 47 |
| marker-defined subset | 86 | 41 |
| B-cell CD38/B220/CD24 splits | 24 | 24 |
| broad grouping | 16 | 14 |
| human-only state | 30 | 11 |
| "cycling" state (from atlases) | 12 | 11 |

## 2. Sources tested (rule 4)

| source | test | result |
|---|---|---|
| CL, relations not yet imported | counted on the 387 | No marker source: 5 no-marker cells have a `has_part` protein. `produces` gives 14 antibody-secreting cells a function, but none of them has a paper. Place and state axioms are on 97 no-marker cells: usable only if Dan lets them stand where a marker would (Blocked on Dan) |
| CL definition text | read a sample of 6 per group | Group A and F definitions are marker lists (96 of 100, 69 of 70 mention a marker); functions are rare there (20 of 100, 7 of 70). Groups B and C: about 40 percent name a marker (by word match) that CL never turned into an axiom. This is the best lead for group B |
| Cell Taxonomy (CNCB, 226,222 rows, cell to marker to PMID, with CL ids) | downloaded; joined on CL id; checked 79 marker-paper pairs for the 24 group-B cells it covers | Covers 58 of the 197 no-marker cells with a hand-curated row. But only 4 of 24 cells had an abstract sentence naming the marker with the cell (6 of 79 pairs); the 6 tissue macrophages all point at one paper about macrophages in general. 43,801 of its rows are CellMarker's (turned down, PR 39), and its own licence is "free for academic use only". Not worth importing; weak even as a list of leads |
| CELLxGENE (human cell types in the Census) | listed 860 human cell types | 191 are in our 576; 97 of those count now. Useful as a list (section 4), not as marker evidence: its marker genes are computed and carry no paper (not tested further) |
| HuBMAP ASCT+B | already imported (G2.16c) | 84 of our cells; 63 count now |
| GO-CAM, GO annotations, GO logical definitions, MGI | already imported | no new rows on the 387 (re-run of `--check`) |
| IEDB, ImmPort, Azimuth | not re-tested | batch 7's judgement stands: broad cell labels or gating tables, no function. Azimuth's markers are computed, as CELLxGENE's |

No source fills any group at scale. Where cells can still be gained it is by the checked-quote route, on cells the
literature really writes about.

## 3. Cells gained and cost per group (estimate)

Earlier batches gave a sound quote for about half the cells pinned while the cells were well known (67 of 121), then
1 cell from 16 once they were not.

| group | cells | route | gain | agent-hours |
|---|---|---|---|---|
| B | 48 | allow hand-pinned candidate markers (as G2.17h did for functions), pin from the definition text, search | 20 to 25 | 1 code + 2 |
| E | 20 | candidate marker plus a lineage quote from reviews (G2.16d route) | 8 | 2 |
| C | 54 | candidate marker and candidate function from the definition's own papers | 15 | 5 |
| D | 9 | Dan's "by name" call; otherwise a lineage quote | 5 if yes, 2 if no | 0.5 |
| A | 100 | stop: both search rounds are spent; 24 can never count | 5 | 3 |
| F | 75 | three quotes per cell for mouse gates; sample 10 first | 8 | 6 |
| G | 81 | three quotes per cell; mostly not named in papers | 5 | 6 |
| total | 387 | | 63 to 71 (to about 255, 44 percent) | about 25 |

If Dan lets CL's place or state axiom stand where a marker would, 29 group-B cells count at once with no search
(measured), and group B's search shrinks to 17 cells.

## 4. What would make 90 percent mean something: a different list

| list | cells | count now | share | to reach 90 |
|---|---|---|---|---|
| all leukocytes in CL (today) | 576 | 189 | 32.8 | 330 more of 387 |
| without the 24 splits and the mouse-named cells | about 495 | 181 | 36.6 | 265 more |
| cells whose CL definition cites a paper | 375 | 175 | 46.7 | 163 more |
| seen in human data: CELLxGENE human or HuBMAP | 217 | 112 | 51.6 | 84 more of 105 |
| CELLxGENE human only | 191 | 97 | 50.8 | 75 more of 94 |
| HuBMAP tables only | 84 | 63 | 75.0 | 13 more of 21 |

The 105 missing from the 217 list are the cells an immunologist would expect: T cell, B cell, lymphocyte,
plasmacytoid dendritic cell, M1 and M2 macrophage, IgG plasma cell, the innate lymphoid groups, lung and brain
macrophages. My estimate for that list with the routes above is 160 to 175 of 217 (74 to 81 percent). 90 percent
there would still need about 20 cells that papers name only by their parent, so it is not certain either; but every
hour spent would go on a cell that matters.

## 5. Decisions for Dan

1. **Which list is the cells share measured on?** (a) keep 576: the share stops near 45 percent and G2 can never
   reach 90; (b) the 217 cells seen in human data, with the 576 figure printed beside; (c) HuBMAP's 84 only.
   Recommendation: (b). The goal is human immunology; (c) is too small and is also our marker source.
2. **May CL's place or state axiom stand where a marker would?** For a cell CL defines by where it is or what state
   it is in ("alveolar macrophage that is cycling"), that axiom is what tells it apart; a surface marker is not.
   (a) no; (b) yes, with the same paper rule: 29 cells count at once. Recommendation: (b), printed as its own line.
3. **The "by name" lineage question** already under Blocked on Dan (G2.16f) matters more than its 3 to 5 cells
   suggest: 102 cells with no lineage paper have a parent their own name states (by word match), so each of them
   that later gains a marker and a function would still be held out. Recommendation unchanged: (b).
4. **Reversing D10 or D9 is not recommended.** From the direct parent only it would give 299 (51.9 percent); from any
   ancestor 391; neither reaches 90 and both count cells on statements about another cell.

## How the numbers were made

Per cell: lineage paper = a definition paper or a lineage quote; marker = a CL marker axiom or HuBMAP row, with a
definition paper, HuBMAP paper or marker quote; function = any imported or quoted function with a paper; exactly as
`share()` in `scripts/immunology/import_cl.py`. The split scripts were run from a scratch directory and are not in
the repo; task G2.18f lands them as `import_cl.py --gaps`.
