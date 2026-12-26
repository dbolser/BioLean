"""Checked quotes for the lineage, markers and functions of the immune cells whose definition cites no paper (task G2.16b).

A cell counts for the G2 cells share when its lineage, a marker and a function are each stated with a paper. 33 cells
have all three in CL but no paper on their lineage, because their CL definitions cite only textbooks, curators or web
pages (G2.16); 20 of them have no cited marker either, and a few have no function with a paper. This script turns each
missing piece into one statement about the cell for the G3.5 evidence search (`scripts/evidence/link_evidence.py`,
cell mode):

    is_a      the cell is one of its CL is_a parents ("a neutrophil is a granulocyte");
    marker    the cell carries one of its CL markers (has plasma membrane part, high or low amount, expresses);
    function  the cell can do one of its CL functions (only when no function of the cell has a paper).

Any one object of the statement will do; the checker names the one the quote states. Step out first (rule 4): each
statement is seeded with papers already in the repository before any open search: the definition papers of the cell's
CL parents and children (for is_a and marker), the PMIDs of its CL comment, the papers HuBMAP's ASCT+B rows cite for it
(G2.16c), and the papers of its GO function annotations (G2.14, G2.17, G2.17c), at most SEEDS of them.

Haiku searches and checks; Opus rechecks every quote Haiku marks sound (`check --checker-model opus`), and only quotes
Opus also marks sound, for a listed object, count, less any a reviewer rejected (cell_quotes_rejected.tsv). `pin` writes them to data/immunology/cell_quotes.tsv with the
species of the cells each quote is about; import_cl.py states them in Lean (`CellQuotes.lean`).

Usage:
  uv run python scripts/immunology/cell_quotes.py links          # write data/immunology/cell_quote_links.json
  uv run python scripts/evidence/link_evidence.py run --links data/immunology/cell_quote_links.json \\
      --out data/evidence/immune_cells --searcher-model haiku --checker-model haiku --link-workers 6 --pending P
  uv run python scripts/immunology/cell_quotes.py sound          # Haiku's sound quotes, for the Opus recheck
  uv run python scripts/evidence/link_evidence.py check --links data/immunology/cell_quote_links.json \\
      --quotes data/evidence/immune_cells/sound.tsv --out data/evidence/immune_cells-opus --checker-model opus --pending P
  uv run python scripts/immunology/cell_quotes.py pin            # write data/immunology/cell_quotes.tsv

Second round, reviews (task G2.16d). Primary papers assume a cell's lineage ("neutrophils" and "granulocytes" side by
side); reviews state it. `reviews` writes the statements the first round left without a confirmed quote (G2.16d is_a
only; G2.16e added marker and function, whose is_a links then rerun from the cache), with no
seeds (round one read them) and every query limited to reviews (`query_filter` PUB_TYPE:review); they run as above
into data/evidence/immune_cells-reviews and immune_cells-reviews-opus (`sound --round reviews`, `--max-papers 48`),
and `pin` reads both rounds:
  uv run python scripts/immunology/cell_quotes.py reviews        # write data/immunology/cell_quote_review_links.json
  uv run python scripts/evidence/link_evidence.py run --links data/immunology/cell_quote_review_links.json \\
      --out data/evidence/immune_cells-reviews --searcher-model haiku --checker-model haiku --max-papers 48 \\
      --per-query 12 --link-workers 6 --pending P
  uv run python scripts/immunology/cell_quotes.py sound --round reviews
  uv run python scripts/evidence/link_evidence.py check --links data/immunology/cell_quote_review_links.json \\
      --quotes data/evidence/immune_cells-reviews/sound.tsv --out data/evidence/immune_cells-reviews-opus \\
      --checker-model opus --pending P

Candidate functions (task G2.17h). Some cells have lineage, a paper and a marker but no function anywhere: not in CL,
GO, GO-CAM or MGI (G2.17, G2.17g). data/immunology/cell_function_candidates.tsv pins, by hand, candidate GO processes
for them from review text, never a parent's or child's function (Dan's D9). `candidates` writes one `function`
statement per cell whose objects are those processes (`capable_of`), seeded with the candidate's own papers, then the
cell's definition, comment and HuBMAP papers; they run as the first round, into data/evidence/immune_cells-functions,
and `pin` reads that round too. import_cl.py accepts a quoted function that is a pinned candidate, not only a CL axiom:
  uv run python scripts/immunology/cell_quotes.py candidates     # write data/immunology/cell_candidate_links.json
  uv run python scripts/evidence/link_evidence.py run --links data/immunology/cell_candidate_links.json \\
      --out data/evidence/immune_cells-functions --searcher-model haiku --checker-model haiku --link-workers 6 --pending P
  uv run python scripts/immunology/cell_quotes.py sound --round g2.17h
  uv run python scripts/evidence/link_evidence.py check --links data/immunology/cell_candidate_links.json \\
      --quotes data/evidence/immune_cells-functions/sound.tsv --out data/evidence/immune_cells-functions-opus \\
      --checker-model opus --pending P

Candidate markers (task G2.18a). 197 cells have no CL marker axiom and no HuBMAP row, so no quote could give them a
marker (docs/g2-cells-route.md). data/immunology/cell_marker_candidates.tsv pins, by hand, candidate markers for them
(a PR protein or an HGNC gene) from the CL definition's text or a paper, never a parent's or child's marker
(Dan's D9; import_cl.candidate_markers refuses one). `marker-candidates` writes one `marker` statement per cell whose
objects are those markers (`expresses`), seeded with the rows' papers, then the cell's definition and comment papers;
they run as the first round, into data/evidence/immune_cells-markers, and `pin` reads that round too:
  uv run python scripts/immunology/cell_quotes.py marker-candidates  # write data/immunology/cell_marker_candidate_links.json
  uv run python scripts/evidence/link_evidence.py run --links data/immunology/cell_marker_candidate_links.json \\
      --out data/evidence/immune_cells-markers --searcher-model haiku --checker-model haiku --link-workers 6 --pending P
  uv run python scripts/immunology/cell_quotes.py sound --round g2.18a
  uv run python scripts/evidence/link_evidence.py check --links data/immunology/cell_marker_candidate_links.json \\
      --quotes data/evidence/immune_cells-markers/sound.tsv --out data/evidence/immune_cells-markers-opus \\
      --checker-model opus --pending P
G2.18c pinned candidate markers for broad groupings (T cell, lymphocyte, PBMC) in the same file; their search runs
into data/evidence/immune_cells-markers-g2.18c (`--ids` those cells' links, `sound --round g2.18c`), so it and another
batch's run into immune_cells-markers never edit one marks file. Its round 2 adds a second candidate for the 5 cells
the first left without a sound quote and reruns them at `--max-papers 48` into immune_cells-markers-g2.18c2
(`sound --round g2.18c2`).
G2.18d pins both a candidate marker and a candidate function for tissue cells with a definition paper but neither
(group C), in a block of each file; their runs go into immune_cells-markers-g2.18d and immune_cells-functions-g2.18d
(`--ids` the batch's links, `sound --round g2.18d-markers` and `g2.18d-functions`).
G2.18b batch 2 pins 20 more marker-only cells (group B) in its own block of the file; their run goes into
immune_cells-markers-g2.18b2 (`--ids` the block's links, `sound --round g2.18b2`).
G2.18b round 3 pins a second candidate for its 5 cells left short after the reviews round, from definition-style
sentences found by phrase search (their definition papers have no open full text); their run goes into
immune_cells-markers-g2.18b3 (`--ids` the 5 cells' marker links, `sound --round g2.18b3`).
G2.18b round 4 pins, the same way, a further candidate for 7 of the 16 cells that lack only a marker; their run goes
into immune_cells-markers-g2.18b4 (`--ids` the 7 cells' marker links, `sound --round g2.18b4`).
G2.18b round 5 (task G2.18b-next) pins human cluster sentences for 5 of the 10 cells still lacking only a marker
(non-MKI67 cycling genes for the cycling cells, as D9 bars MKI67 off cycling T cell's and mononuclear phagocyte's kin);
their run goes into immune_cells-markers-g2.18b5 (`--ids` the 5 cells' marker links, `sound --round g2.18b5`).
G2.18d batch 2 pins 17 more group-C cells in a block of each file; their runs go into immune_cells-markers-g2.18d2 and
immune_cells-functions-g2.18d2 (`--ids` the batch's links, `sound --round g2.18d2-markers` and `g2.18d2-functions`).
G2.18d batch 3 pins 7 of the 19 group-C cells left after batch 2 the same way, into immune_cells-markers-g2.18d3 and
immune_cells-functions-g2.18d3 (`sound --round g2.18d3-markers` and `g2.18d3-functions`).
`block-reviews --block B` rereads one batch's short cells (G2.18b batch 2's too, less its cycling cells, REVIEW_SKIP): the candidate statements of the `# B` blocks that no other
round confirmed, unseeded and limited to reviews. Batch 1 runs into immune_cells-g2.18d-reviews (`sound --round
g2.18d-reviews`), batch N > 1 into immune_cells-g2.18dN-reviews (`--round g2.18dN-reviews`), each with its own links
file (`--max-papers 48 --per-query 12`):
  uv run python scripts/immunology/cell_quotes.py block-reviews --block "G2.18d batch 2"  # cell_g2.18d2_review_links.json
  uv run python scripts/immunology/cell_quotes.py block-reviews --block "G2.18d batch 3"  # cell_g2.18d3_review_links.json
G2.19f pins, in its own block of cell_function_candidates.tsv, processes no GO annotation line states whose GO logical
definition names a G2 cell (docs/g2-processes-route.md, route f): the definition's cell and process, seeded with the GO
definition's papers. The cell may already have functions; a sound quote counts the process for the processes share.
Batch N's run goes into immune_cells-functions-g2.19f (`--ids` the block's links, `sound --round g2.19f`). A cell an
earlier block already holds gets a statement of its own for the batch's rows (`-function2`), so batch 1's statements and
marks stay as they are; batch 2 runs with `--search-anyway`, so a statement whose seeds settle one process still
searches for the others.
Batch 3 runs the same way. Its reviews round rereads batch 2's processes (`block-reviews --block "G2.19f batch 2"`,
round g2.19f2-reviews): for a G2.19f block the round keys on the process, not the cell, so a cell with other functions
confirmed still has its missed processes reread, each statement cut to them.
G2.19f-a: a processes round counts only human or unstated quotes as confirmed (a process whose only quotes are mouse
is reread), and each statement's meaning carries its processes' GO definitions (`go_meanings`). Batch 3's round is
g2.19f3-reviews (`block-reviews --block "G2.19f batch 3"`); batch 2's round was rerun with the definitions
(`--keep-earlier`).
G2.17k: the 2 cells G2.17h's reviews round left without a quote (thymic medullary macrophage, immature NK T cell)
are seeded, in a `# G2.17k` block, with papers whose full text names the cell and the process (Europe PMC phrase
search), and run seeds-only into immune_cells-functions-g2.17k (`--ids` their `-function2` links, `--max-papers 0`,
`sound --round g2.17k`).
G2.17m: thymic medullary macrophage gets new candidate processes from the two papers that name "thymic medullary
macrophages" with a function (`# G2.17m` block, its `-function3` link), run the same way into
immune_cells-functions-g2.17m (`sound --round g2.17m`).
G2.17e batch 8: the CL-marker cells both rounds left without a quote get candidate processes from sentences that name
the cell itself, found by Europe PMC phrase search (`# G2.17e batch 8` block, each cell's next `-functionN` link), run
seeds-only into immune_cells-functions-g2.17e8 (`sound --round g2.17e8`).
G2.17e batch 9: the same route for the other pinned cells with a short name (CCR4+ Treg splits, CD117+ ILCs, DC and
Langerhans maturation states, immature NK subsets by marker, ...) and a second phrase for 4 cells batch 8 turned down
(`# G2.17e batch 9` block), run seeds-only into immune_cells-functions-g2.17e9 (`sound --round g2.17e9`).
G2.17e batch 10: the same route for the last pinned cells with a short name (`# G2.17e batch 10` block), run seeds-only
into immune_cells-functions-g2.17e10 (`sound --round g2.17e10`).
G2.19g-a: batch 4's processes with mouse quotes only are reread in round g2.19f4-reviews (`block-reviews --block
"G2.19f batch 4"`).

Mouse sorting gates (task G2.18g). Group-F cells have a CL marker axiom but no function and no paper (their CL
definitions cite only ImmGen's site), so `links` never lists them. The `# G2.18g sample` block of
cell_function_candidates.tsv pins a candidate function for 10 of them; `gates` writes their is_a and CL marker
statements, seeded as `links` seeds, and `candidates` their function statements. They run into
data/evidence/immune_cells-gates and immune_cells-functions-g2.18g (`--ids` the block's function links;
`sound --round g2.18g` and `g2.18g-functions`):
  uv run python scripts/immunology/cell_quotes.py gates          # write data/immunology/cell_gate_links.json

Lineage of candidate-marker cells (task G2.18c). A cell with no marker was never in `links`, so one with no definition
paper has no is_a statement either. `candidate-lineage` writes one for each cell of cell_marker_candidates.tsv with no
definition paper and none in `links`, unseeded and limited to reviews (G2.16d's round), into
data/evidence/immune_cells-lineage-reviews:
  uv run python scripts/immunology/cell_quotes.py candidate-lineage  # write data/immunology/cell_candidate_lineage_links.json
  uv run python scripts/evidence/link_evidence.py run --links data/immunology/cell_candidate_lineage_links.json \\
      --out data/evidence/immune_cells-lineage-reviews --searcher-model haiku --checker-model haiku --per-query 12 \\
      --link-workers 6 --pending P
  uv run python scripts/immunology/cell_quotes.py sound --round g2.18c-lineage
  uv run python scripts/evidence/link_evidence.py check --links data/immunology/cell_candidate_lineage_links.json \\
      --quotes data/evidence/immune_cells-lineage-reviews/sound.tsv --out data/evidence/immune_cells-lineage-reviews-opus \\
      --checker-model opus --pending P

Lineage by phrase search (task G2.16f). Two review rounds found no sound is_a quote for 11 cells: open queries return
papers that use the cell's name, not ones that define it. data/immunology/cell_lineage_seeds.tsv pins, by hand, papers
whose full text holds a definition-style sentence naming the cell and its CL parent ("Tregs are a subset of mature T
cells"), found by exact-phrase search of Europe PMC open-access full texts. `lineage` writes the is_a statements of
those cells that no earlier round confirmed, seeded with those papers only; they run as the first round (a seed round
that finds nothing falls back to the round's cached search), into data/evidence/immune_cells-lineage:
  uv run python scripts/immunology/cell_quotes.py lineage        # write data/immunology/cell_lineage_links.json
  uv run python scripts/evidence/link_evidence.py run --links data/immunology/cell_lineage_links.json \\
      --out data/evidence/immune_cells-lineage --searcher-model haiku --checker-model haiku --link-workers 7 --pending P
  uv run python scripts/immunology/cell_quotes.py sound --round g2.16f
  uv run python scripts/evidence/link_evidence.py check --links data/immunology/cell_lineage_links.json \\
      --quotes data/evidence/immune_cells-lineage/sound.tsv --out data/evidence/immune_cells-lineage-opus \\
      --checker-model opus --pending P
Round 2 of G2.16f (the 11 cells left after G2.16e that the first phrase search did not reach) adds a `statement` column
to the seeds file: a marker or function statement of `links` is seeded as its is_a is, from sentences that give the
cell's defining phenotype as an exact phrase ("BM macrophages (CD45+CD11b+LY6G-MHC-II-F4/80+)"). Run it with `--ids`
the new statements' links, so the first round's marks stay as they are.

Stale votes (task C21-e-fa-d). Each marks row records the wording of the link it was judged under (`link_hash`). `pin`
names, on stderr, every row whose link has been reworded since (C22 dropped synonyms that name a broader cell), and says
which of them sit in counted quotes. `recheck` checks those again, one link at a time, each vote with its own checker
(Haiku for the round's folder, Opus for its `-opus` folder), and puts the answers in place (two_vote.py); then `pin`:
  uv run python scripts/immunology/cell_quotes.py recheck --round g2.17h --ids CL_0000920-function
"""
import argparse, collections, csv, json, pathlib, re, sys

ROOT = pathlib.Path(__file__).parents[2]
sys.path.insert(0, str(pathlib.Path(__file__).parent))
import import_cl as ic  # noqa: E402
import two_vote  # noqa: E402

LINKS = ROOT / 'data' / 'immunology' / 'cell_quote_links.json'
QUOTES = ROOT / 'data' / 'immunology' / 'cell_quotes.tsv'
MARKS = ROOT / 'data' / 'evidence' / 'immune_cells' / 'marks.tsv'
SOUND = ROOT / 'data' / 'evidence' / 'immune_cells' / 'sound.tsv'
OPUS = ROOT / 'data' / 'evidence' / 'immune_cells-opus' / 'marks.tsv'
REVIEW_LINKS = ROOT / 'data' / 'immunology' / 'cell_quote_review_links.json'
EVIDENCE = ROOT / 'data' / 'evidence'
ROUNDS = {'g2.16b': EVIDENCE / 'immune_cells', 'reviews': EVIDENCE / 'immune_cells-reviews',
          'g2.17h': EVIDENCE / 'immune_cells-functions',
          'g2.17h-reviews': EVIDENCE / 'immune_cells-functions-reviews',
          'g2.16f': EVIDENCE / 'immune_cells-lineage',
          'g2.18a': EVIDENCE / 'immune_cells-markers',
          'g2.18c': EVIDENCE / 'immune_cells-markers-g2.18c',
          'g2.18c2': EVIDENCE / 'immune_cells-markers-g2.18c2',
          'g2.18c-lineage': EVIDENCE / 'immune_cells-lineage-reviews',
          'g2.18d-markers': EVIDENCE / 'immune_cells-markers-g2.18d',
          'g2.18d-functions': EVIDENCE / 'immune_cells-functions-g2.18d',
          'g2.18b2': EVIDENCE / 'immune_cells-markers-g2.18b2',
          'g2.18d-reviews': EVIDENCE / 'immune_cells-g2.18d-reviews',
          'g2.18d2-markers': EVIDENCE / 'immune_cells-markers-g2.18d2',
          'g2.18d2-functions': EVIDENCE / 'immune_cells-functions-g2.18d2',
          'g2.18d2-reviews': EVIDENCE / 'immune_cells-g2.18d2-reviews',
          'g2.18d3-markers': EVIDENCE / 'immune_cells-markers-g2.18d3',
          'g2.18d3-functions': EVIDENCE / 'immune_cells-functions-g2.18d3',
          'g2.18d3-reviews': EVIDENCE / 'immune_cells-g2.18d3-reviews',
          'g2.18b2-reviews': EVIDENCE / 'immune_cells-g2.18b2-reviews',
          'g2.18b3': EVIDENCE / 'immune_cells-markers-g2.18b3',
          'g2.18b4': EVIDENCE / 'immune_cells-markers-g2.18b4',
          'g2.18b5': EVIDENCE / 'immune_cells-markers-g2.18b5',
          'g2.19f': EVIDENCE / 'immune_cells-functions-g2.19f',
          'g2.19f2-reviews': EVIDENCE / 'immune_cells-g2.19f2-reviews',
          'g2.19f3-reviews': EVIDENCE / 'immune_cells-g2.19f3-reviews',
          'g2.19f4-reviews': EVIDENCE / 'immune_cells-g2.19f4-reviews',
          'g2.19f5-reviews': EVIDENCE / 'immune_cells-g2.19f5-reviews',
          'g2.19f6-reviews': EVIDENCE / 'immune_cells-g2.19f6-reviews',
          'g2.19f7-reviews': EVIDENCE / 'immune_cells-g2.19f7-reviews',
          'g2.19f8-reviews': EVIDENCE / 'immune_cells-g2.19f8-reviews',
          'g2.19f9-reviews': EVIDENCE / 'immune_cells-g2.19f9-reviews',
          'g2.18g': EVIDENCE / 'immune_cells-gates',
          'g2.18g-functions': EVIDENCE / 'immune_cells-functions-g2.18g',
          'g2.17k': EVIDENCE / 'immune_cells-functions-g2.17k',
          'g2.17m': EVIDENCE / 'immune_cells-functions-g2.17m',
          'g2.17e8': EVIDENCE / 'immune_cells-functions-g2.17e8',
          'g2.17e9': EVIDENCE / 'immune_cells-functions-g2.17e9',
          'g2.17e10': EVIDENCE / 'immune_cells-functions-g2.17e10'}  # Opus: the dir + '-opus'
CANDIDATES = ROOT / 'data' / 'immunology' / 'cell_function_candidates.tsv'  # G2.17h: (cell, GO process) by hand
CANDIDATE_LINKS = ROOT / 'data' / 'immunology' / 'cell_candidate_links.json'
MARKER_CANDIDATE_LINKS = ROOT / 'data' / 'immunology' / 'cell_marker_candidate_links.json'  # G2.18a
CANDIDATE_LINEAGE_LINKS = ROOT / 'data' / 'immunology' / 'cell_candidate_lineage_links.json'  # G2.18c
GATE_LINKS = ROOT / 'data' / 'immunology' / 'cell_gate_links.json'  # G2.18g: is_a and marker of group-F cells
GATE_BLOCK = 'G2.18g sample'  # the block of CANDIDATES whose cells `gates` writes
ALL_LINKS = (LINKS, CANDIDATE_LINKS, MARKER_CANDIDATE_LINKS, CANDIDATE_LINEAGE_LINKS, GATE_LINKS)  # every links file `pin` reads
REVIEW_BLOCKS = ('G2.18d batch 1', 'G2.18d batch 2', 'G2.18b batch 2', 'G2.18d batch 3',
                 'G2.19f batch 2', 'G2.19f batch 3', 'G2.19f batch 4', 'G2.19f batch 5',
                 'G2.19f batch 6', 'G2.19f batch 7', 'G2.19f batch 8', 'G2.19f batch 9')  # blocks of both candidate files whose short cells `block-reviews` rereads
PROCESS_BLOCK = 'G2.19f'  # a block for the processes share: `block-reviews` rereads its processes, not its cells
PROCESS_SPECIES = tuple(s for s, mouse in ic.QUOTE_SPECIES.items() if not mouse)  # what counts a process: human, not stated
# cells a block's reviews round leaves out: the cycling cells' searches ran dry at 9 to 32 papers on Ki-67 and TOP2A;
# they need new queries, not more papers (G2.18b)
REVIEW_SKIP = {'G2.18b batch 2': {'CL:4033078', 'CL:4033077', 'CL:4033070', 'CL:4033072'}}
REVIEW_FILTER = 'PUB_TYPE:review'
LINEAGE_SEEDS = ROOT / 'data' / 'immunology' / 'cell_lineage_seeds.tsv'  # G2.16f: (cell, pmid, sentence) by hand
LINEAGE_LINKS = ROOT / 'data' / 'immunology' / 'cell_lineage_links.json'
REJECTED = ROOT / 'data' / 'immunology' / 'cell_quotes_rejected.tsv'  # (link, pmid, reason, by): a reviewer's rejections
SEEDS = 12  # seed papers per statement: two extraction calls of six papers
# CL relation of a marker -> how the statement reads it
MARKER_RELS = {'RO:0002104': '{}', 'RO:0002292': '{}', 'RO:0015015': 'high amounts of {} on the cell surface',
               'RO:0015016': 'low amounts of {} on the cell surface'}
FUNCTION_RELS = ('RO:0002215', 'RO:0000056')
QUOTE_COLUMNS = ['cell', 'label', 'statement', 'rel', 'object', 'object_label', 'pmid', 'year', 'species', 'quote',
                 'haiku_reason', 'opus_reason']


def label(curie, terms):
    """The object's label, with its CD name when it has one and the label lacks it ("integrin alpha-M (CD11b)")."""
    name = terms[curie]['name']
    cd = next((s for s in ic.exact_synonyms(terms[curie]) if re.fullmatch(r'CD\d+[a-z]?', s)), None)
    return f'{name} ({cd})' if cd and cd not in name else name


def definition(stanza):
    for tag, val in stanza.get('lines', []):
        if tag == 'def':
            return re.match(r'"((?:[^"\\]|\\.)*)"', val)[1].replace('\\"', '"')
    return ''


def comment_pmids(stanza):
    return [int(p) for tag, val in stanza.get('lines', []) if tag == 'comment' for p in re.findall(r'PMID:(\d+)', val)]


def todo(built):
    """The cells with lineage, a marker and a function but no paper on their lineage, and what each lacks:
    {cell: {'is_a', 'marker'?, 'function'?}}, in the G2 list's order. As `import_cl.main` counts them."""
    (terms, cells, facts, entities, left_out, papers, gofn, go_left, camfn, by_ref, pmid_of, mousefn, mouse_left,
     deffn, srchfn, ldfn, ld_left, hub) = built
    import import_gocam
    cam_paper = {c for c, d in camfn.items() if any(import_gocam.pmid(r) in import_gocam.KNOWN for ev in d.values()
                                                    for _, r, _ in ev)}
    fn_paper = gofn.keys() | mousefn.keys() | deffn.keys() | srchfn.keys() | ldfn.keys() | cam_paper
    out = {}
    for c in cells:
        f = facts[c]
        has_fn = f['functions'] or c in gofn or c in camfn or c in mousefn or c in deffn or c in srchfn or c in ldfn
        if papers[c] or not (f['lineage'] and (f['markers'] or c in hub) and has_fn): continue
        need = ['is_a'] + ['marker'] * (c not in hub) + ['function'] * (c not in fn_paper)
        out[c] = need
    return out


def seeds(c, what, built, children):
    """Papers already in the repository that may state the cell's `what`, best first, at most SEEDS."""
    (terms, cells, facts, entities, left_out, papers, gofn, go_left, camfn, by_ref, pmid_of, mousefn, mouse_left,
     deffn, srchfn, ldfn, ld_left, hub) = built
    parents = [o for r, o, *_ in facts[c]['lineage'] if r == 'is_a']
    kin = [p for k in (parents if what == 'is_a' else []) + children.get(c, [])
           for p in ic.def_refs(terms[k]) if isinstance(p, int)]
    hubp = [p for _, (_, ev) in sorted(hub.get(c, {}).items()) for p, *_ in ev]  # hub: {gene: (symbol, evidence)}
    fn = collections.Counter(p for d in (gofn, mousefn) for ev in d.get(c, {}).values() for p, *_ in ev)
    fn.update(p for ev in ldfn.get(c, {}).values() for p, *_ in ev)
    gop = [p for p, _ in sorted(fn.items(), key=lambda x: (-x[1], x[0]))]  # papers annotating most functions first
    order = kin + comment_pmids(terms[c]) + hubp + gop if what != 'marker' else hubp + kin + comment_pmids(terms[c]) + gop
    return [str(p) for p in list(dict.fromkeys(order))[:SEEDS]]


def statements(built, need_of=None):
    """The links file's statements: one per cell and missing piece, with its objects and seed papers. `need_of`
    ({cell: pieces}) defaults to `todo`'s cells."""
    terms, cells, facts = built[0], built[1], built[2]
    children = collections.defaultdict(list)
    for k, st in terms.items():
        for tag, val in st.get('lines', []):
            if tag == 'is_a' and k.startswith('CL:'): children[val.split()[0]].append(k)
    links = []
    for c, need in (todo(built) if need_of is None else need_of).items():
        syn = ic.cell_synonyms(c, terms)
        meaning = definition(terms[c]) + (f' Also called: {"; ".join(syn)}.' if syn else '')
        for what in need:
            if what == 'is_a':
                objs = {label(o, terms): (r, o) for r, o, *_ in facts[c]['lineage'] if r == 'is_a'}
            elif what == 'marker':
                objs = {MARKER_RELS[r].format(label(o, terms)): (r, o) for r, o, how, h, neg in facts[c]['markers']
                        if r in MARKER_RELS and not neg}
            else:
                objs = {label(o, terms): (r, o) for r, o, *_ in facts[c]['functions'] if r in FUNCTION_RELS}
            if not objs: sys.exit(f'{c}: no CL object for its {what} statement')
            links.append({'id': f'{c.replace(":", "_")}-{what.replace("_", "")}', 'kind': 'cell', 'agent': terms[c]['name'],
                          'effect': what, 'targets': list(objs), 'need': 1, 'meaning': meaning,
                          'seed_pmids': seeds(c, what, built, children), 'cell': c,
                          'objects': {t: {'rel': r, 'curie': o} for t, (r, o) in objs.items()}})
    return links


def candidate_rows():
    """The pinned candidate functions (G2.17h), in file order, each with `block`: the comment line above it."""
    block = ['']
    def lines(f):
        for l in f:
            if l.startswith('#'): block[0] = l[1:].strip()
            else: yield l
    with open(CANDIDATES, newline='', encoding='utf-8') as f:
        return [r | {'block': block[0]} for r in csv.DictReader(lines(f), delimiter='\t')]


UNDERGONE = ' (cells of this type undergo it: the quote must say they are what it acts on, not that they do it to others)'


def candidate_target(r):
    """The text the searcher and checker see for a candidate row: its GO label, and for a participates_in row (G2.19g)
    that the cell undergoes the process, since the checker's rule for a function is that the cell does it (T-helper 2
    cell activation: Th2 cells are activated, not Th2 cells activate B cells). The relation is so part of the prompt,
    and of its cache key: a row whose relation changes is searched and checked again (CodeRabbit on PR 288)."""
    return r['go_label'] + (UNDERGONE if r['rel'] == 'RO:0000056' else '')


def candidate_statements(terms, hub):
    """One `function` statement per cell of CANDIDATES: its objects the cell's candidate GO processes (capable_of, or
    participates_in since G2.19g, as each row pins),
    its seeds the candidates' papers, then the cell's definition, comment and HuBMAP papers, at most SEEDS. A cell's
    rows in a later block than its first make a statement of their own (id `-function2`, `-function3`, ...), so a new
    batch never changes, or reruns, a statement an earlier batch searched (G2.19f batch 2)."""
    by, blocks = collections.defaultdict(list), collections.defaultdict(list)
    for r in candidate_rows():
        if terms[r['cell']]['name'] != r['label']: sys.exit(f'{r["cell"]}: CL names it {terms[r["cell"]]["name"]!r}')
        if r['block'] not in blocks[r['cell']]: blocks[r['cell']].append(r['block'])
        by[r['cell'], blocks[r['cell']].index(r['block'])].append(r)
    links = []
    for (c, n), rows in by.items():
        syn = ic.cell_synonyms(c, terms)
        meaning = definition(terms[c]) + (f' Also called: {"; ".join(syn)}.' if syn else '')
        own = [p for r in rows for p in (r['seed_pmids'] or '').split('|') if p]
        hubp = [str(p) for _, (_, ev) in sorted(hub.get(c, {}).items()) for p, *_ in ev]
        kin = [str(p) for p in ic.def_refs(terms[c]) if isinstance(p, int)] + [str(p) for p in comment_pmids(terms[c])]
        links.append({'id': f'{c.replace(":", "_")}-function' + (str(n + 1) if n else ''), 'kind': 'cell', 'agent': terms[c]['name'],
                      'effect': 'function', 'targets': [candidate_target(r) for r in rows], 'need': 1, 'meaning': meaning,
                      'seed_pmids': list(dict.fromkeys(own + kin + hubp))[:SEEDS], 'cell': c,
                      'objects': {candidate_target(r): {'rel': r['rel'], 'curie': r['go_id']} for r in rows}})
    return links


def cmd_candidates(check):
    built = ic.build(ic.fetch(check=check), check)
    links = candidate_statements(built[0], built[17])
    text = json.dumps({'context': 'immune cell types (Cell Ontology)', 'links': links}, indent=1, ensure_ascii=False) + '\n'
    if check:
        if not CANDIDATE_LINKS.exists() or CANDIDATE_LINKS.read_text(encoding='utf-8') != text:
            sys.exit(f'stale: {CANDIDATE_LINKS}; rerun `candidates`')
    else:
        CANDIDATE_LINKS.write_text(text, encoding='utf-8')
    print(f'{len(links)} function statements on candidate GO processes, {sum(len(k["targets"]) for k in links)} objects, '
          f'{sum(len(k["seed_pmids"]) for k in links)} seed papers')


def marker_candidate_statements(terms, hub):
    """One `marker` statement per cell of import_cl.MARKER_CANDIDATES (G2.18a): its objects the cell's candidate
    markers (`expresses`), its seeds the rows' papers, then the cell's definition and comment papers, at most SEEDS."""
    cmk = ic.candidate_markers(terms, hub)  # exits on a row D9 or the file's rules refuse
    by = collections.defaultdict(list)
    for r in ic.candidate_marker_rows(): by[r['cell']].append(r)
    links = []
    for c, rows in by.items():
        syn = ic.cell_synonyms(c, terms)
        meaning = definition(terms[c]) + (f' Also called: {"; ".join(syn)}.' if syn else '')
        own = [p for r in rows for p in (r['seed_pmids'] or '').split('|') if p]
        kin = [str(p) for p in ic.def_refs(terms[c]) if isinstance(p, int)] + [str(p) for p in comment_pmids(terms[c])]
        objs = {(label(r['marker'], terms) if r['marker'] in terms else r['marker_label']): r['marker'] for r in rows}
        assert all((c, m) in cmk for m in objs.values())
        links.append({'id': f'{c.replace(":", "_")}-marker', 'kind': 'cell', 'agent': terms[c]['name'],
                      'effect': 'marker', 'targets': list(objs), 'need': 1, 'meaning': meaning,
                      'seed_pmids': list(dict.fromkeys(own + kin))[:SEEDS], 'cell': c,
                      'objects': {t: {'rel': ic.MARKER_REL, 'curie': m} for t, m in objs.items()}})
    return links


def cmd_marker_candidates(check):
    built = ic.build(ic.fetch(check=check), check)
    links = marker_candidate_statements(built[0], built[17])
    text = json.dumps({'context': 'immune cell types (Cell Ontology)', 'links': links}, indent=1, ensure_ascii=False) + '\n'
    if check:
        if not MARKER_CANDIDATE_LINKS.exists() or MARKER_CANDIDATE_LINKS.read_text(encoding='utf-8') != text:
            sys.exit(f'stale: {MARKER_CANDIDATE_LINKS}; rerun `marker-candidates`')
    else:
        MARKER_CANDIDATE_LINKS.write_text(text, encoding='utf-8')
    print(f'{len(links)} marker statements on candidate markers, {sum(len(k["targets"]) for k in links)} objects, '
          f'{sum(len(k["seed_pmids"]) for k in links)} seed papers')


def candidate_lineage_statements(built):
    """G2.18c: one is_a statement per cell of import_cl.MARKER_CANDIDATES that has no definition paper and no
    statement in `links` (which holds only cells with a CL or HuBMAP marker), in the file's order, unseeded."""
    terms, facts, papers = built[0], built[2], built[5]
    have = {k['cell'] for k in statements(built)}
    links = []
    for c in dict.fromkeys(r['cell'] for r in ic.candidate_marker_rows()):
        if papers[c] or c in have: continue
        syn = ic.cell_synonyms(c, terms)
        objs = {label(o, terms): (r, o) for r, o, *_ in facts[c]['lineage'] if r == 'is_a'}
        if not objs: sys.exit(f'{c}: no CL is_a parent for its is_a statement')
        links.append({'id': f'{c.replace(":", "_")}-isa', 'kind': 'cell', 'agent': terms[c]['name'], 'effect': 'is_a',
                      'targets': list(objs), 'need': 1,
                      'meaning': definition(terms[c]) + (f' Also called: {"; ".join(syn)}.' if syn else ''),
                      'seed_pmids': [], 'cell': c, 'objects': {t: {'rel': r, 'curie': o} for t, (r, o) in objs.items()}})
    return links


def cmd_candidate_lineage(check):
    built = ic.build(ic.fetch(check=check), check)
    links = candidate_lineage_statements(built)
    text = json.dumps({'context': 'immune cell types (Cell Ontology)', 'query_filter': REVIEW_FILTER, 'links': links},
                      indent=1, ensure_ascii=False) + '\n'
    if check:
        if not CANDIDATE_LINEAGE_LINKS.exists() or CANDIDATE_LINEAGE_LINKS.read_text(encoding='utf-8') != text:
            sys.exit(f'stale: {CANDIDATE_LINEAGE_LINKS}; rerun `candidate-lineage`')
    else:
        CANDIDATE_LINEAGE_LINKS.write_text(text, encoding='utf-8')
    print(f'{len(links)} is_a statements for candidate-marker cells with no lineage paper, reviews only')


def cmd_links(check):
    built = ic.build(ic.fetch(check=check), check)
    links = statements(built)
    text = json.dumps({'context': 'immune cell types (Cell Ontology)', 'links': links}, indent=1, ensure_ascii=False) + '\n'
    if check:
        if not LINKS.exists() or LINKS.read_text(encoding='utf-8') != text: sys.exit(f'stale: {LINKS}; rerun `links`')
    else:
        LINKS.write_text(text, encoding='utf-8')
    by = collections.Counter(k['effect'] for k in links)
    print(f'{len({k["cell"] for k in links})} cells, {len(links)} statements ({", ".join(f"{k} {v}" for k, v in sorted(by.items()))}), '
          f'{sum(len(k["seed_pmids"]) for k in links)} seed papers')


def read_tsv(path):
    with open(path, newline='', encoding='utf-8') as f:
        return list(csv.DictReader(f, delimiter='\t'))


def opus_dir(d):
    return d.with_name(d.name + '-opus')


REVIEW_EFFECTS = ('is_a', 'marker', 'function')  # G2.16d reviewed is_a only; G2.16e added marker and function


def review_links(links, quotes):
    """The second round's statements: the statements of `links` with no confirmed quote in `quotes` that import_cl.py
    states (a quote about other species is left out), unseeded, every query limited to reviews."""
    have = {(r['cell'], r['statement']) for r in quotes if r['species'] in ic.QUOTE_SPECIES}
    return [k | {'seed_pmids': []} for k in links if k['effect'] in REVIEW_EFFECTS and (k['cell'], k['effect']) not in have]


def rejected_pairs():
    return {(r['link'], r['pmid']) for r in read_tsv(REJECTED)} if REJECTED.exists() else set()


def cmd_reviews(check):
    links = json.loads(LINKS.read_text(encoding='utf-8'))['links']
    first = confirmed(links, read_tsv(MARKS), read_tsv(OPUS), rejected_pairs())  # the first round alone
    out = review_links(links, first)
    text = json.dumps({'context': 'immune cell types (Cell Ontology)', 'query_filter': REVIEW_FILTER, 'links': out},
                      indent=1, ensure_ascii=False) + '\n'
    if check:
        if not REVIEW_LINKS.exists() or REVIEW_LINKS.read_text(encoding='utf-8') != text:
            sys.exit(f'stale: {REVIEW_LINKS}; rerun `reviews`')
    else:
        REVIEW_LINKS.write_text(text, encoding='utf-8')
    by = collections.Counter(k['effect'] for k in out)
    print(f'{len(out)} statements without a confirmed quote ({", ".join(f"{k} {v}" for k, v in sorted(by.items()))}), '
          f'{len({k["cell"] for k in out})} cells, reviews only')


def block_cells(path, block):
    """The cells of the rows under the comment line `# {block}` of a candidate file, up to the next comment line."""
    out, inside = [], False
    with open(path, encoding='utf-8') as f:
        for line in f:
            if line.startswith('#'): inside = line[1:].strip().startswith(block); continue
            if inside: out.append(line.split('\t', 1)[0])
    return list(dict.fromkeys(out))


def block_round(block):
    """A block's reviews round and links file: 'G2.18d batch 1' -> g2.18d-reviews, cell_g2.18d_review_links.json;
    batch N > 1 -> g2.18dN-reviews, cell_g2.18dN_review_links.json (each batch its own file, so no round overwrites
    another's)."""
    m = re.fullmatch(r'(G\d+\.\d+[a-z]*) batch (\d+)', block)
    if not m: sys.exit(f'not a block name: {block!r} (want e.g. "G2.18d batch 2")')
    slug = m[1].lower() + ('' if m[2] == '1' else m[2])
    return f'{slug}-reviews', ROOT / 'data' / 'immunology' / f'cell_{slug}_review_links.json'


def confirmed_elsewhere(this, species=tuple(ic.QUOTE_SPECIES)):
    """(cell, statement, object) of the quotes every round but `this` confirmed in one of `species` (by default those
    import_cl.py states, mouse included), so a round's links file does not change once it has run."""
    every = [k for f in ALL_LINKS if f.exists() for k in json.loads(f.read_text(encoding='utf-8'))['links']]
    have = set()
    for rnd, d in ROUNDS.items():
        if rnd != this and (opus_dir(d) / 'marks.tsv').exists():
            have |= {(r['cell'], r['statement'], r['object']) for r in confirmed(every, read_tsv(d / 'marks.tsv'),
                     read_tsv(opus_dir(d) / 'marks.tsv'), rejected_pairs()) if r['species'] in species}
    return have


def go_meanings(curies):
    """' What <process> is: <GO definition>' for each GO process, so the searcher and checker read the process as GO
    defines it (G2.19f-a: helper T cell diapedesis is passage between tight junctions; both models took the
    transcellular route for it when they saw only its name, PR 283)."""
    if not hasattr(go_meanings, 'terms'):
        go_meanings.terms = {t['id']: t for t in ic.bl.obo.terms(ic.bl.fetch('go'))}
    return ''.join(f' What {go_meanings.terms[c]["name"]} is: {go_meanings.terms[c]["definition"]}' for c in curies)


def block_review_links(block, have):
    """The statements `block-reviews` rereads, unseeded. A cells block (G2.18): each file's statements of the cells of
    its own block (a cell's statement from another block stays out) with no confirmed quote. A processes block
    (G2.19f): the block's own (cell, process) rows with no confirmed quote, each statement cut to those objects,
    since its cells may have other functions and only the process counts."""
    skip = REVIEW_SKIP.get(block, set())
    if block.startswith(PROCESS_BLOCK):
        pairs = {(r['cell'], r['go_id']) for r in candidate_rows() if r['block'].startswith(block)}
        out = []
        for k in json.loads(CANDIDATE_LINKS.read_text(encoding='utf-8'))['links']:
            objs = {t: o for t, o in k['objects'].items() if (k['cell'], o['curie']) in pairs
                    and (k['cell'], k['effect'], o['curie']) not in have}
            if objs: out.append(k | {'targets': list(objs), 'objects': objs, 'seed_pmids': [],
                                     'meaning': k['meaning'] + go_meanings(o['curie'] for o in objs.values())})
        return out
    links = [k for f, cells in ((MARKER_CANDIDATE_LINKS, set(block_cells(ic.MARKER_CANDIDATES, block)) - skip),
                                (CANDIDATE_LINKS, set(block_cells(CANDIDATES, block)) - skip))
             for k in json.loads(f.read_text(encoding='utf-8'))['links'] if k['cell'] in cells]
    stated = {(c, s) for c, s, _ in have}
    return [k | {'seed_pmids': []} for k in links if (k['cell'], k['effect']) not in stated]


def cmd_block_reviews(block, check):
    """G2.18d: the candidate marker and function statements of `block`'s cells that no other round confirmed,
    unseeded, every query limited to reviews (G2.16d's round), into the round's directory (block_round). G2.19f: the
    block's processes no round confirmed (block_review_links)."""
    this, out_file = block_round(block)
    if this not in ROUNDS: sys.exit(f'add round {this} to ROUNDS first')
    # a processes block counts a process on a human or unstated quote only (import_go.HUMAN_SPECIES), so a process
    # whose only confirmed quotes are mouse is reread (G2.19f-a; CodeRabbit on PR 283)
    out = block_review_links(block, confirmed_elsewhere(this, PROCESS_SPECIES if block.startswith(PROCESS_BLOCK) else
                                                        tuple(ic.QUOTE_SPECIES)))
    text = json.dumps({'context': 'immune cell types (Cell Ontology)', 'query_filter': REVIEW_FILTER, 'links': out},
                      indent=1, ensure_ascii=False) + '\n'
    if check:
        if not out_file.exists() or out_file.read_text(encoding='utf-8') != text:
            sys.exit(f'stale: {out_file}; rerun `block-reviews --block "{block}"`')
    else:
        out_file.write_text(text, encoding='utf-8')
    by = collections.Counter(k['effect'] for k in out)
    print(f'{len(out)} statements of {block} without a confirmed quote ({", ".join(f"{k} {v}" for k, v in sorted(by.items()))}), '
          f'{len({k["cell"] for k in out})} cells, {sum(len(k["targets"]) for k in out)} objects, reviews only')


def gate_statements(built):
    """G2.18g: the is_a and CL marker statements of the cells of CANDIDATES' GATE_BLOCK (group F, mouse sorting gates:
    a CL marker axiom but no function and no paper, so `todo` never lists them); their function statements are the
    block's rows, written by `candidates`."""
    cells = block_cells(CANDIDATES, GATE_BLOCK)
    if not cells: sys.exit(f'no rows under "# {GATE_BLOCK}" in {CANDIDATES.name}')
    terms, facts, papers = built[0], built[2], built[5]
    for c in cells:
        if papers[c] or not (facts[c]['lineage'] and facts[c]['markers']):
            sys.exit(f'{c}: not a group-F cell (it has a definition paper, or no CL lineage or marker)')
    return statements(built, {c: ['is_a', 'marker'] for c in cells})


def cmd_gates(check):
    built = ic.build(ic.fetch(check=check), check)
    links = gate_statements(built)
    text = json.dumps({'context': 'immune cell types (Cell Ontology)', 'links': links}, indent=1, ensure_ascii=False) + '\n'
    if check:
        if not GATE_LINKS.exists() or GATE_LINKS.read_text(encoding='utf-8') != text: sys.exit(f'stale: {GATE_LINKS}; rerun `gates`')
    else:
        GATE_LINKS.write_text(text, encoding='utf-8')
    print(f'{len({k["cell"] for k in links})} group-F cells, {len(links)} is_a and marker statements, '
          f'{sum(len(k["seed_pmids"]) for k in links)} seed papers')


def cmd_lineage(check):
    """G2.16f: the is_a statements no round has confirmed, seeded only with the papers of LINEAGE_SEEDS, whose
    sentences were found by phrase search of Europe PMC full texts (definition-style sentences that name the cell
    and its parent). Same ids as the first round, so `pin` reads them as it reads the reviews round. Since G2.18c it
    also seeds the is_a statements of `candidate-lineage` (cells with a candidate marker and no definition paper).
    Since G2.16f round 2 the seeds file names the statement each paper is for (is_a, marker or function), so a cell
    short of a marker or a function is seeded the same way with sentences that give its defining phenotype."""
    links = json.loads(LINKS.read_text(encoding='utf-8'))['links']
    every = links + [k for f in ALL_LINKS[1:] if f.exists()
                     for k in json.loads(f.read_text(encoding='utf-8'))['links']]
    seeds = collections.defaultdict(list)
    for r in read_tsv(LINEAGE_SEEDS): seeds[r['cell'], r['statement']].append(r['pmid'])
    have = set()  # confirmed by an earlier round (not this one, so the file does not change once it has run)
    for rnd, d in ROUNDS.items():
        if rnd != 'g2.16f' and (opus_dir(d) / 'marks.tsv').exists():
            have |= {(r['cell'], r['statement']) for r in confirmed(every, read_tsv(d / 'marks.tsv'),
                     read_tsv(opus_dir(d) / 'marks.tsv'), rejected_pairs()) if r['species'] in ic.QUOTE_SPECIES}
    lineage = links + (json.loads(CANDIDATE_LINEAGE_LINKS.read_text(encoding='utf-8'))['links']  # G2.18c's cells too
                       if CANDIDATE_LINEAGE_LINKS.exists() else [])
    out = [k | {'seed_pmids': list(dict.fromkeys(seeds[key]))} for k in lineage
           if (key := (k['cell'], k['effect'])) in seeds and key not in have]
    text = json.dumps({'context': 'immune cell types (Cell Ontology)', 'links': out}, indent=1, ensure_ascii=False) + '\n'
    if check:
        if not LINEAGE_LINKS.exists() or LINEAGE_LINKS.read_text(encoding='utf-8') != text:
            sys.exit(f'stale: {LINEAGE_LINKS}; rerun `lineage`')
    else:
        LINEAGE_LINKS.write_text(text, encoding='utf-8')
    by = collections.Counter(k['effect'] for k in out)
    print(f'{len(out)} statements ({", ".join(f"{k} {v}" for k, v in sorted(by.items()))}), '
          f'{sum(len(k["seed_pmids"]) for k in out)} seed papers')


def cmd_sound(rnd):
    """Haiku's sound quotes of a round, as the `--quotes` file of the Opus recheck."""
    marks, sound = ROUNDS[rnd] / 'marks.tsv', ROUNDS[rnd] / 'sound.tsv'
    rows = [r for r in read_tsv(marks) if r['sound'] == 'yes']
    with open(sound, 'w', newline='', encoding='utf-8') as f:
        w = csv.DictWriter(f, fieldnames=['id', 'link', 'pmid', 'quote', 'stance'], delimiter='\t', lineterminator='\n')
        w.writeheader()
        w.writerows({'id': r['id'], 'link': r['link'], 'pmid': r['pmid'], 'quote': r['quote'],
                     'stance': r['proposed_stance']} for r in rows)
    print(f'{len(rows)} sound quotes of {len(read_tsv(marks))} written to {sound.relative_to(ROOT)}')


def confirmed(links, haiku, opus, rejected=()):
    """Rows of QUOTES: quotes both Haiku and Opus marked sound and supporting, for the object Opus names, less the
    (link, pmid) pairs in `rejected`, in the order of `links`."""
    return [r for _, r in confirmed_by_link(links, haiku, opus, rejected)]


def confirmed_by_link(links, haiku, opus, rejected=()):
    """`confirmed`'s rows, each beside the id of its link, sorted by the link's place in `links`."""
    by_id, rejected = {k['id']: k for k in links}, set(rejected)
    hk = {(r['link'], r['pmid'], r['quote']): r for r in haiku if r['sound'] == 'yes' and r['mark'] == 'supports'}
    out = []
    for r in opus:
        h = hk.get((r['link'], r['pmid'], r['quote']))
        if not (h and r['sound'] == 'yes' and r['mark'] == 'supports' and r['object'] != 'none'): continue
        if (r['link'], r['pmid']) in rejected: continue
        k = by_id[r['link']]
        o = k['objects'][r['object']]
        out.append((r['link'], {'cell': k['cell'], 'label': k['agent'], 'statement': k['effect'], 'rel': o['rel'],
                    'object': o['curie'], 'object_label': r['object'].removesuffix(UNDERGONE), 'pmid': r['pmid'], 'year': r['year'],
                    'species': r['species'], 'quote': r['quote'], 'haiku_reason': h['reason'], 'opus_reason': r['reason']}))
    order = {k['id']: i for i, k in enumerate(links)}
    out.sort(key=lambda x: (order[x[0]], x[1]['object'], int(x[1]['pmid'])))
    return out


def links_by_file():
    """{links file: its links, parsed as `link_evidence` reads them}, for the files `pin` reads."""
    return {f: two_vote.le.parse_links(json.loads(f.read_text(encoding='utf-8'))) for f in ALL_LINKS if f.exists()}


def round_links(rnd):
    """Links file a round's checker answered when it holds its own cut or seeded copy (`reviews`, `lineage`, `block-reviews`)."""
    if rnd == 'reviews' and REVIEW_LINKS.exists(): return REVIEW_LINKS
    if rnd == 'g2.16f' and LINEAGE_LINKS.exists(): return LINEAGE_LINKS
    for b in REVIEW_BLOCKS:
        r, path = block_round(b)
        if r == rnd and path.exists(): return path
    return None


def stale_rows(links, rejected):
    """Per round, (folder, its stale rows (row, why), the (link, pmid, quote) of the quotes `pin` counts), for both
    votes: a row judged under another wording of its link than that round's links file holds now (C21-e-fa-d)."""
    parsed = {k.id: k for ks in links_by_file().values() for k in ks}
    out = {}
    for rnd, d in ROUNDS.items():
        if not (opus_dir(d) / 'marks.tsv').exists(): continue
        rp = round_links(rnd)
        own = parsed | {k.id: k for k in two_vote.le.parse_links(json.loads(rp.read_text(encoding='utf-8')))} if rp else parsed
        haiku, opus = read_tsv(d / 'marks.tsv'), read_tsv(opus_dir(d) / 'marks.tsv')
        counted = {(link, r['pmid'], r['quote']) for link, r in confirmed_by_link(links, haiku, opus, rejected)}
        out[rnd] = [(f, two_vote.stale(rows, own), counted) for f, rows in ((d, haiku), (opus_dir(d), opus))]
    return out


def cmd_recheck(rnd, ids):
    """Check again, link by link, the stale rows of a round's counted quotes, each vote with its own checker (Haiku,
    then Opus), under the link as it reads now; then rerun `pin`."""
    if rnd not in ROUNDS: sys.exit(f'no round {rnd}')
    files = links_by_file()
    rp = round_links(rnd)
    rks = {k.id for k in two_vote.le.parse_links(json.loads(rp.read_text(encoding='utf-8')))} if rp else set()
    links = [k for f in ALL_LINKS if f.exists() for k in json.loads(f.read_text(encoding='utf-8'))['links']]
    for f, found, counted in stale_rows(links, rejected_pairs()).get(rnd, []):
        model = 'opus' if f.name.endswith('-opus') else 'haiku'
        for link in ids:
            keys = {(r['pmid'], r['quote']) for r, _ in found if r['link'] == link and (link, r['pmid'], r['quote']) in counted}
            if not keys: print(f'{f.name} {link}: no stale counted rows'); continue
            path = rp if link in rks else next(p for p, ks in files.items() if any(k.id == link for k in ks))
            before, after = two_vote.recheck(f, path, link, model, keys)
            for b, a in zip(before, after):
                print(f'{f.name}\t{link}\t{b["pmid"]}\t{b["mark"]}/{b["sound"]}/{b.get("object", "")} -> '
                      f'{a["mark"]}/{a["sound"]}/{a.get("object", "")}\t${float(a["checker_cost_usd"] or 0):.4f}')


def cmd_pin():
    links = [k for f in ALL_LINKS if f.exists()
             for k in json.loads(f.read_text(encoding='utf-8'))['links']]
    ids = collections.Counter(k['id'] for k in links)
    if dup := [i for i, n in ids.items() if n > 1]: sys.exit(f'one id in two links files: {dup}')
    rejected = rejected_pairs()
    n = c = 0
    for rnd, votes in stale_rows(links, rejected).items():  # named, as `link_evidence.py review` names them
        for f, found, counted in votes:
            two_vote.name(f.relative_to(ROOT), found, counted)
            n += len(found)
            c += sum((r['link'], r['pmid'], r['quote']) in counted for r, _ in found)
    if n: print(f'{n} rows judged under an older wording of their link, {c} of them in counted quotes '
                '(`recheck --round R --ids LINK` checks those again)', file=sys.stderr)
    rows, seen = [], set()
    for d in ROUNDS.values():  # a review round's statements are first-round statements under the same ids
        if not (opus_dir(d) / 'marks.tsv').exists(): continue
        for link, r in confirmed_by_link(links, read_tsv(d / 'marks.tsv'), read_tsv(opus_dir(d) / 'marks.tsv'), rejected):
            if (key := (r['cell'], r['statement'], r['pmid'], r['quote'])) not in seen:
                seen.add(key)
                rows.append((link, r))
    order = {k['id']: i for i, k in enumerate(links)}
    rows.sort(key=lambda x: (order[x[0]], x[1]['object'], int(x[1]['pmid'])))
    rows = [r for _, r in rows]
    with open(QUOTES, 'w', newline='', encoding='utf-8') as f:
        f.write('# G2.16b, G2.16d, G2.17h, G2.18a, G2.18b, G2.18c, G2.18d and G2.18g quotes Haiku and Opus both marked sound (scripts/immunology/cell_quotes.py pin); '
                'species is that of the cells the quote is about\n')
        w = csv.DictWriter(f, fieldnames=QUOTE_COLUMNS, delimiter='\t', lineterminator='\n')
        w.writeheader()
        w.writerows(rows)
    got = collections.Counter((r['cell'], r['statement']) for r in rows)
    print(f'{len(rejected)} rejected in review; {len(rows)} confirmed quotes on {len(got)} of {len(links)} statements, {len({c for c, _ in got})} cells; '
          'by species: ' + ', '.join(f'{k} {v}' for k, v in collections.Counter(r['species'] for r in rows).most_common()))


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('cmd', choices=['links', 'reviews', 'candidates', 'marker-candidates', 'lineage',
                                    'candidate-lineage', 'block-reviews', 'gates', 'sound', 'pin', 'recheck'])
    ap.add_argument('--check', action='store_true', help='links, reviews, candidates: fail if the committed links file is stale (offline)')
    ap.add_argument('--round', choices=list(ROUNDS), default='g2.16b', help='sound, recheck: which round')
    ap.add_argument('--ids', default='', help='recheck: comma-separated link ids, checked one at a time')
    ap.add_argument('--block', choices=REVIEW_BLOCKS, default=REVIEW_BLOCKS[0],
                    help='block-reviews: which block of the candidate files; its links file and round follow from it')
    a = ap.parse_args()
    {'links': lambda: cmd_links(a.check), 'reviews': lambda: cmd_reviews(a.check),
     'candidates': lambda: cmd_candidates(a.check),
     'marker-candidates': lambda: cmd_marker_candidates(a.check),
     'lineage': lambda: cmd_lineage(a.check),
     'candidate-lineage': lambda: cmd_candidate_lineage(a.check),
     'block-reviews': lambda: cmd_block_reviews(a.block, a.check),
     'gates': lambda: cmd_gates(a.check),
     'sound': lambda: cmd_sound(a.round), 'pin': cmd_pin,
     'recheck': lambda: cmd_recheck(a.round, [x for x in a.ids.split(',') if x])}[a.cmd]()


if __name__ == '__main__':
    main()
