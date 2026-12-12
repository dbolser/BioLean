# A CC BY biology textbook with no clause against language models (task G1.15)

Checked 2026-12-12. This is a reading of published terms, not legal advice.

## Answer first

**Use *Biology* by John W. Kimball ("Kimball's Biology Pages").** It is plain CC BY 3.0, written by
one author, not derived from OpenStax, and neither its own site nor its LibreTexts copy says anything
about language models. By page titles it covers 31 of the 39 AQA topics in sections 3.1 to 3.8 fully
and 8 in part.

**The *Concepts of Biology* claims in `data/textbook/` were not made under terms that allowed it.**
They were extracted by Claude in October 2026 from a copy that was by then CC BY-NC-SA, seven months
after the licence change and more than two years after OpenStax posted its notice against language-model
use. Detail and a possible repair are in the last section.

## What counts as an "AI clause"

Three different things turned up. They are not equally strong.

| kind | example | what it restricts |
|---|---|---|
| A notice from the publisher beside the licence | OpenStax | training and any "ingestion" into a model |
| A machine-readable signal in `robots.txt` | BCcampus (`ai-train=no`) | collecting pages to train models; says nothing either way about giving text to a model as input |
| Nothing | Kimball, LibreTexts, Open Oregon | nothing beyond the licence |

Our use is input, not training: a model reads the text and writes claims. OpenStax's notice forbids both.

## Candidates

Coverage is judged from chapter and page titles, not row by row.

| book | licence | AI clause | AQA coverage | notes |
|---|---|---|---|---|
| **Biology** (Kimball), [own site](https://www.biology-pages.info/), [LibreTexts copy](https://bio.libretexts.org/Bookshelves/Introductory_and_General_Biology/Biology_(Kimball)) | CC BY 3.0 Unported: "Kimball's Biology Pages © John W. Kimball, distributed under a Creative Commons Attribution 3.0 Unported (CC BY 3.0) license" | none on either site | 31 of 39 topics, 8 in part (table below) | independent of OpenStax; last updated 11 June 2025; university first-year level, so some pages go past A-level |
| **Principles of Biology** (Bartee, Shriner, Creech; Open Oregon, 2017), [book](https://openoregon.pressbooks.pub/mhccmajorsbio/) | CC BY 4.0: "licensed under a Creative Commons Attribution 4.0 International License, except where otherwise noted" | none; `robots.txt` has no AI rule | 3.1, 3.2 (not immunity), 3.4, 3.5, 3.7, 3.8; nothing on 3.3 or 3.6 | largely a remix of OpenStax text taken under CC BY before the notice; see "Blocked on Dan" |
| **Cell and Molecular Biology: What We Know and How We Found Out, 5e** (Bergtrom), [Open Textbook Library](https://open.umn.edu/opentextbooks/subjects/biology) | CC BY (as listed there; the book's own page did not load today) | none seen | 3.1, 3.2.1 to 3.2.3, 3.4.1 to 3.4.3, 3.5.1, 3.5.2, 3.8 | independent; cell and molecular only, no physiology, ecology or inheritance |
| **Concepts of Biology, 1st Canadian Edition** (Molnar, Gair; BCcampus, 2015), [book](https://opentextbc.ca/biology/) | CC BY 4.0 (from memory; the site blocked automated reading today) | `robots.txt`: "Content-Signal: search=yes,ai-train=no,use=reference", and ClaudeBot, GPTBot and others disallowed ([file](https://opentextbc.ca/robots.txt)) | as OpenStax Concepts of Biology | OpenStax remix, and the host signals against AI training: not recommended |
| **OpenStax Biology 2e / Concepts of Biology, copy of 14 November 2023** ([repository](https://github.com/openstax/osbooks-biology-bundle), commit `fd79b50`) | CC BY 4.0 at that commit | none at that date; added to the website by 24 February 2024 | nearly all of 3.1 to 3.8 | the "older edition before the clause"; allowed by the licence, against the publisher's stated wish today |
| OpenStax Biology 2e, Concepts of Biology, current | CC BY-NC-SA 4.0 since 19 March 2026 | "This book may not be used in the training of large language models or otherwise be ingested into large language models or generative AI offerings without OpenStax's prior written permission." ([preface](https://openstax.org/books/concepts-biology/pages/preface)) | nearly all | ruled out (Dan, 2026-12-12) |

Looked at and set aside:

- **LibreTexts biology shelf** (12 books): besides Kimball, the general books are OpenStax copies, CK-12
  (non-commercial), Boundless (CC BY-SA, so not plain CC BY) and lab manuals. LibreTexts' own
  [terms](https://libretexts.org/terms-conditions) (effective 15 October 2020) have no term on AI or
  automated reading: "Content can be downloaded or copied consistent with the licensing of the material."
  Its `robots.txt` asks only for a 5 second delay between requests.
- **Open Textbook Library** (88 biology books, all 11 listing pages read): about 35 are plain CC BY or CC0. The
  only broad ones are the three in the table and the OpenStax books (still listed there as CC BY, which
  is out of date). The rest are single subjects or lab manuals; *Environmental Biology* (Fisher, CC BY)
  could add ecology but is also built from OpenStax text.
- **OER Commons**: a catalogue, not a publisher. Its terms have no AI term, and a search found no broad
  CC BY biology textbook beyond those above.
- **CC0**: only a lab booklet (Farrell). No CC0 textbook found.

## Kimball against the AQA topics

"Yes" means a page or group of pages on the topic exists; "part" means only some of the topic has one.

| section | yes | part |
|---|---|---|
| 3.1 Biological molecules | 3.1.1 to 3.1.6 | 3.1.7 water (hydrogen bonds only), 3.1.8 ions |
| 3.2 Cells | 3.2.1 to 3.2.4 (immunity is the strongest part: about 35 pages) | |
| 3.3 Exchange | 3.3.2 gas exchange, 3.3.3 digestion, 3.3.4 circulation, xylem, phloem | 3.3.1 surface area to volume |
| 3.4 Genetic information | 3.4.1 to 3.4.4 | 3.4.5 courtship, 3.4.6 community biodiversity, 3.4.7 measuring diversity |
| 3.5 Energy transfers | 3.5.1 to 3.5.3 | 3.5.4 (nitrogen cycle yes, phosphorus not seen) |
| 3.6 Response | 3.6.1 to 3.6.4 | |
| 3.7 Genetics, populations | 3.7.1 to 3.7.3 | 3.7.4 (populations yes, succession not seen) |
| 3.8 Gene expression | 3.8.1 to 3.8.4 | |

The weak spots are the ecology rows on biodiversity, succession and sampling. *Principles of Biology*
covers those, if Dan allows OpenStax-derived text (below).

## How to use it (for G1.10)

- Source: the LibreTexts copy, 20 units, each page marked CC BY 3.0. Keep to one request per 5 seconds.
  Kimball's own site is the original, but its home page now carries injected adverts, so treat its
  pages as untrusted text.
- Attribution to keep with any quoted sentence: John W. Kimball, *Kimball's Biology Pages*, CC BY 3.0.
- It needs a new extractor: `scripts/textbook/extract_openstax.py` reads OpenStax's file format only.

## Were the *Concepts of Biology* claims made under terms that allowed it?

No. The dates:

| date | what happened | source |
|---|---|---|
| to 9 December 2023 | CC BY 4.0, no AI notice on the preface page | [archived page](https://web.archive.org/web/20231209175656/https://openstax.org/books/concepts-biology/pages/preface) |
| by 24 February 2024 | still CC BY 4.0; notice added: "This book may not be used in the training of large language models or otherwise be ingested into large language models or generative AI offerings without OpenStax's permission." | [archived page](https://web.archive.org/web/20240224231046/https://openstax.org/books/concepts-biology/pages/preface) |
| 19 March 2026 | licence changed to CC BY-NC-SA 4.0 in OpenStax's repository; on the website by 11 May 2026 | commit `4ea6132`, "updating license to CC BY NC-SA" |
| 27 October 2026 | our extraction from the repository as it then stood (commit `8f2f1a3` here) | `docs/textbook-milestone.md` |

So the copy we used was CC BY-NC-SA with the notice in force. The non-commercial and share-alike terms
we do meet (`data/textbook/README.md`). The notice we did not: no permission was asked.

Two facts soften this, and Dan should weigh them:

- The notice is a statement on the website. It is not in the repository we read, and it is not a term
  of the Creative Commons licence.
- 3,351 of the 3,726 distinct source sentences in `data/textbook/claims/` (90 percent) appear word for
  word in the 14 November 2023 copy, which was CC BY 4.0 with no notice. A CC BY 4.0 grant cannot be
  withdrawn for copies already released. The work could be re-based on that copy by dropping or
  re-checking the other 375 sentences.

Options: (1) ask OpenStax for permission after the fact, naming the use; (2) re-base on the November
2023 copy; (3) redo the seven chapters from Kimball and retire the OpenStax-derived claims. This is
under "Blocked on Dan" in `TODO.md`.

## What was not checked

- Coverage row by row against `data/alevel/spec.tsv`; only titles were read.
- The licence pages of Bergtrom's book and the BCcampus edition (both failed to load).
- Whether every figure in Kimball is the author's own; we use text only.

## G1.10: the extractor, the page lists and the rule 5 sample (2026-12-12)

**Extractor.** `scripts/textbook/extract_kimball.py` reads the LibreTexts HTML pages (the site's API is
closed to robots), at most one request per 5 seconds, caching each page so a rerun makes no request.
It keeps paragraphs and list items under their headings and drops tables, figures, MathJax macros and the
footer. It reads each page's licence from the page's own tags (`license:ccby`, `licenseversion:30`) and
keeps LibreTexts' attribution line. A page that is not CC BY 3.0 would keep its manifest line but no
text; none is. The subpages come from the page's hidden subpage list, not its links: a section page such
as 16.2 links only its first subpage (16.2A) but has six. `data/textbook/kimball/pages.tsv` lists every
page with URL, licence and word count. `scripts/textbook/kimball_claims.py` splits pages into sentences
and asks a model for claims in the OpenStax record shape (claim, kind, bin, missing construct,
entities, relation), each quoting its sentence. Grounding and the round-2 fields come later, as for OpenStax.

**Page lists of the target units** (all 158 pages CC BY 3.0; 136,000 words). The unit numbers on the
board were right. What is in them:

| unit | pages | words | for the untouched AQA topics |
|---|---:|---:|---|
| 1 Chemical basis | 8 | 5,893 | 3.1.7 water: only 1.5 Hydrogen Bonds (302 words) |
| 2 Molecules of life | 14 | 6,581 | 3.1 already covered by OpenStax claims; a check, not a gap |
| 5 DNA | 15 | 8,571 | 3.8.3 and 3.8.4: 5.7 restriction enzymes, 5.8 and 5.12 sequencing, 5.9 to 5.11 genomes |
| 8 Genetic consequences of meiosis | 8 | 5,775 | 3.7.1: 8.1 monohybrid, 8.4 dihybrid and linkage, 8.2 and 8.5 crossing over and mapping. 8.3, 8.7 and 8.8 are history and phage mapping, past A-level |
| 11 Genomics | 13 | 16,029 | 3.8.4: 11.1 cloning, 11.2 PCR, 11.5 and 11.6 transgenics, 11.7 RFLP, 11.8 gel blotting, 11.3 and 11.4 gene therapy, 11.9 screening |
| 16 Plants | 34 (5 sections, 29 subpages) | 21,896 | 3.3 and OCR 3.1.3: 16.2A xylem, 16.2B phloem, 16.2C transpiration; 3.6.1: 16.2F tropisms, 16.5B auxin |
| 17 Ecology | 24 (4 sections, 20 subpages) | 21,013 | 3.5.3: 17.1A productivity, 17.1B food webs; 3.5.4: 17.2A carbon, 17.2B and 17.2C nitrogen; 3.7.2 and 3.7.4: 17.3B population growth, 17.4A symbiosis |
| 18 Evolution | 12 | 20,075 | 3.4.4 and 3.7.3: 18.1 adaptation, 18.2 speciation, 18.6 Hardy-Weinberg, 18.7 polymorphisms |
| 19 Diversity of life | 30 (3 sections, 27 subpages) | 30,073 | 3.4.5: 19.1.1 taxonomy (3,370 words); the rest is organism profiles |

Not in these units by title: sex linkage (7.6 Sex Chromosomes, unit 7), taxes and kineses (15.11
Behavior, unit 15), codominance and epistasis, the chi-squared test (20.5 Statistical Methods may have
it), surface area to volume, succession and biodiversity indices (as found above). Eleven pages have no
text: nine section pages that only list subpages, 16.3A and 19.1.8 (a figure only).

**Rule 5 sample.** Pages 8.1 and 8.4 (1,906 words), one prompt, three models. Then the first 30 claims
Opus made (page 8.1, 13 sentences) were the reference. Opus as judge, seeing each sentence with the two
before it, marked which reference claims each cheaper model also states, and whether each of the cheaper
model's claims is true to its sentence.

| model | claims from 8.1 and 8.4 | cost | states the 30 Opus claims | its own claims true to the text |
|---|---:|---:|---:|---:|
| Haiku 5.5 | 128 | $0.023 | 23 of 30 | 26 of 26 |
| Sonnet 5.5 | 89 | $0.140 | 24 of 30 (21 in a first judge run) | 14 of 15 |
| Opus 5.5 | 120 | $0.409 | reference | 30 of 30 by my own reading |

- Haiku's 7 misses: 5 are one list sentence, where Opus wrote "seed texture is a qualitative trait"
  per trait and Haiku wrote "pea seed texture has round and wrinkled variants": a matter of grain.
  One is a real miss (the P generation's name). The last is stated in passing ("random union of equal
  numbers of R and r gametes").
- Sonnet packs a sentence into fewer, longer claims. One goes too far ("round pea seeds have genotype
  RR", where the sentence says this of the pure-breeding parent). It marked two narrative sentences
  ("Mendel crossed ...") as not claims, where Opus kept them.
- The models rarely agree on `kind` (Haiku and Opus 14 of 22 pairs). They agree on `bin` (20 of 22,
  nearly all `missing_construct`). `kind` is a weak label; round 2 re-annotates every claim anyway.
- A first judge run saw only the sentence itself. It marked one of Sonnet's claims wrong for naming
  self-pollination, which the sentence before states. The judge now sees the two sentences before. The
  same rerun moved Sonnet from 21 to 24 of 30: three claims' worth of judge noise.
- Judge cost $0.47 a run for both models.

**Choice: Haiku for the bulk run.** It costs a sixth of Sonnet and an eighteenth of Opus. Every one of its
claims was true to the text, and it found as much as Sonnet within judge noise. It writes the most atomic
claims, which suits the Lean round. The sample is small and from one topic (monohybrid crosses), so the
bulk run should check 30 claims a unit the same way, and stop if a unit falls below 25 of 30 true.
Cost at Haiku's rate ($0.012 per 1,000 words): about **$1.60 for the 136,000 words** of the nine units,
plus about $2.50 for a 30-claim Opus check per unit. Fetching the text takes about 15 minutes (done
for these units; cached locally).

## G1.10b: the bulk run (2026-12-12, Sonnet 5.5 ran it)

Haiku 5.5, one call a page, current `kimball_claims.py` (sentence splitter that keeps "e.g." whole).
Claims are in `data/textbook/kimball/claims/unit-NN.json`, in the OpenStax record shape; grounding and
round-2 fields are empty. The text was refetched first (the cache was gone); 15 of the 158 pages changed
by a few words since PR 28, so `pages.tsv` is updated.

**What was run:** 124 pages, 115,600 words. Left out: 8.3, 8.7 and 8.8 (past A-level), 23 of unit 19's
30 pages (organism profiles; kept 19.1.1 taxonomy, 19.1.9 barcoding, 19.2A bacteria, 19.2B archaea,
19.2C antibiotics, 19.3A viruses, 19.3E retroviruses) and the 11 pages with no text. Cost **$1.39**
($0.012 per 1,000 words, as estimated).

| unit | pages | records | claims | cost |
|---|---:|---:|---:|---:|
| 1 Chemical basis | 8 | 423 | 411 | $0.06 |
| 2 Molecules of life | 14 | 584 | 569 | $0.09 |
| 5 DNA | 15 | 653 | 602 | $0.11 |
| 8 Meiosis | 5 | 232 | 206 | $0.04 |
| 11 Genomics | 13 | 1,154 | 1,092 | $0.19 |
| 16 Plants | 29 | 1,928 | 1,822 | $0.30 |
| 17 Ecology | 21 | 1,694 | 1,540 | $0.25 |
| 18 Evolution | 12 | 1,431 | 1,334 | $0.21 |
| 19 Diversity | 7 | 1,105 | 1,045 | $0.15 |
| **all** | **124** | **9,204** | **8,621** | **$1.39** |

By `bin`: missing_construct 6,677 (77 percent), with_context 1,036, now 908 (so only 11 percent of these
claims already fit the Lean core). 583 records are `not_claim`.

**Per-unit check (rule 5).** For each unit, Opus 5.5 made claims from one to three pages of the topic
(the 30 reference claims are its first 30 in order), and Opus judged, per sentence (seeing the two
sentences before), which reference claims Haiku also states and whether each Haiku claim is true to the
sentence. Files: `data/textbook/kimball/check/`.

| unit | pages checked | reference claims Haiku states (of 30) | Haiku's claims on those sentences true to text |
|---|---|---:|---:|
| 1 | 1.5, 1.6 | 27 | 27 of 27 |
| 2 | 2.3 | 29 | 30 of 30 |
| 5 | 5.4, 5.5, 5.6 | 27 | 23 of 23 |
| 8 | 8.2, 8.5 | 29 | 26 of 26 |
| 11 | 11.2, 11.8 | 28 | 27 of 27 |
| 16 | 16.2C | 28 | 26 of 28 |
| 17 | 17.1A | 29 | 28 of 29 |
| 18 | 18.6 | 29 | 41 of 41 |
| 19 | 19.1.9 | 30 | 34 of 34 |
| **all** | | **256 of 270 (95 percent)** | **262 of 265 (99 percent)** |

No unit is below 25 of 30 on either reading of the board's rule (states the reference claim; claim true
to text), so none was stopped. The 3 untrue claims: 16.2C moved "largely" from "because light largely
stimulates opening" onto the stimulation, and swapped the bubble's direction in a potometer sentence;
17.1A dropped "estimated" from "humans appropriate about 20 percent of net productivity". The 14 misses
are mostly short definitions inside a longer sentence ("a proton is a hydrogen ion", "water is a polar
molecule") and one hedged restatement. Cost of the checks: **$4.05** (Opus reference $1.32, judge
$2.73), more than the $2.50 estimated because the judge runs about $0.30 a unit. Total spend $5.44.

**Reading the numbers.** The check samples 14 to 23 sentences a unit from one topic page, so it
catches a unit-wide failure but not a rare one: 3 untrue claims in 265 is a rate of about 1 percent,
with a wide margin (the judge's own noise was about 3 in 30 in PR 28). Lists are one sentence: the
extractor joins list items with ";" into one sentence, and the claims follow the list items (16.5C
cytokinin signalling gives 7 claims from one "sentence").

**What review found.** CodeRabbit left 27 minor comments on single claims (of 8,621): about half ask for
a qualifier kept (a condition, a comparison's baseline), a few say a `now` claim has no signed effect
(binding, participation), one says a name stayed unresolved. Same kinds of fault as the 3 untrue claims
above, at a similar rate. Two were new: **19 of the 5,639 sentences (0.3 percent; 7 in unit 1, 11 in
2.10, 1 in unit 17) got no record at all**, not even `not_claim`; and `bin` is the weakest label, so a
compile pass over the `now` claims must check each has a signed effect.

**Not done:** 7.6, 15.11 and 20.5 (sex linkage, taxes and kineses, chi-squared). The extractor fetches
whole units, so these need a page-level option or a small fetch of units 7, 15 and 20. Grounding,
round-2 fields and a Lean pass are next (board).

## G1.11b: the `now` and `with_context` claims to Lean (2026-12-12, Opus 5.5)

**152 of the 1,944 claims compile** (112 of 908 `now`, 40 of 1,036 `with_context`), in
`BioLean/Lib/TextbookClaimsKimball/` (one module per unit, at most 66 statements; a default build target).
The bulk run's bins said 1,944 "fit the core", but its records had no CURIEs and no subject, sign or target;
grounding, not the logic, is what stops the rest. Pipeline (`scripts/textbook/kimball_lean.py`):

1. OLS4 search for each of the 2,543 entity mentions, in the ontologies BioLean has a kind for (GO, CHEBI, PR,
   CL, UBERON, PATO, HP, MP, MONDO, NCBITaxon); 1,648 get at least one candidate.
2. One Sonnet 5.5 pass, 12 claims a call, for the round-3 fields (constructor, subject, relation, object, sign,
   target, context, quantifier, blocker), each term as a CURIE with the label the model believes it has; $7.32.
   Sonnet was not sample-checked against a cheaper model (rule 5): it is the tier OpenStax round 2 used.
   Without candidates, Sonnet grounded almost nothing (1 of 70 claims in units 1 and 8 compiled; 8 of 70 with).
3. Every CURIE looked up in OLS4: 405 of 406 exist and are current; a claim is dropped if any term's label is
   not the term's label or synonym (3 claims). Entities keep the full OLS4 label (a cut label can change the
   meaning: "HMG-CoA reductase inhibitor" cut to "reductase").
4. Claims whose statement would drop a context the claim needs (blocker `context_required`) are not emitted: without
   the restriction the statement says more than the source (30 claims; review of PR 41).
5. Emitted through `emit_lean_m3.statements()`, the OpenStax round-3 reader. Lean rejected 1 (respiration
   "produces" CO2: RO's domain wants a continuant; it should be has output), listed in
   `data/textbook/kimball/lean/skip.tsv`. The same list leaves out 12 statements a review found unsound because the
   agent or an experimental condition changed: LEAFY alone where the source says LEAFY plus UFO (twice), the taxon
   Sorghum for the mutation it carries, the XPB protein for mutations in it, rapamycin and glucose effects seen only
   in engineered mice stated for mice (4), a GATA3-targeted antisense drug stated for all antisense oligonucleotides,
   two gene-transplant results, and a germfree-mouse finding stated for all organisms. A scan of every compiled
   claim whose sentence describes an experiment found these; the rest state what the sentence states. Most compound-sentence claims are sound (one conjunct of an
   "and" is a true weakening); joint agents are not, and the round-3 fields cannot state them.
6. `check`: each compiled statement's English read-back is read beside its sentence; one not implied by it is left out.
   Review kept finding one or two per round, so all 189 were checked: 8 unsound (a vacuous "cell increases the amount
   of atom", an unstated temperature effect, ozone from nitrogen oxide alone, lifespan as "determination of adult
   lifespan", Prx1 "increases forelimb", cholera bacteria "decrease salt", omega-3 with its "some studies suggest"
   dropped, and "DNA has part uracil"). The script calls Opus for this; the `claude` CLI login had expired, so this
   run was done by hand by the agent and is marked so in `data/textbook/kimball/lean/check.tsv`.
7. CodeRabbit's four reviews of PR 41 found 25 more that say more than their sentence, all where the core has no form
   for what the sentence says: gene expression or transcription read as the protein's amount (AP1 twice, FT
   twice), inhibition read as less of the thing (ABA and gibberellic acid twice, penicillin and bacterial growth
   twice), efflux read as less tetracycline with no compartment, an infection's state or history dropped (latent
   or lytic EBV and HPV, three; chickenpox on first and shingles on second infection; untreated chlamydia; newborns'
   pneumonia; adults' pneumonia; bacteria sensitive to the antibiotic), every dsRNA for an mRNA-antisense duplex, carbohydrate for glycoproteins' carbohydrate, an engineered
   insulin analogue for human insulin, far-red light without the night interruption it follows, and three broader terms (every organophosphorus compound
   for organophosphate insecticides, abnormal maternal nurturing for reduced care, every zebrafish miRNA for one in
   the blastula). Unit 19
   (microbes and disease) had 13 of the 25: its sentences carry conditions the round-3 fields drop. Marked unsound in `check.tsv` (by
   hand) and left out. One "most" that quantified ATP's activities, not the cases, was dropped from the record, and three bare
   (universal) claims from "a mycoplasma", "can often" and one oligonucleotide were weakened to "some" and rechecked.
   A scan of all 156 left by then for the same faults found 4 more (alkaptonuria dropped from "the kidney
   excretes homogentisic acid", "probably" dropped before ABA, dwarf beans stated as beans, every carbamate for
   carbamate insecticides; left out) and 3 more bare claims (weakened to "some"). A
   rejection now holds only for the record it was made on (`record_sha256`), so a corrected record is emitted and
   checked again; `check` fails if a batch leaves a statement without a verdict, or if the Lean on disk is not
   what the current records give (run `emit` and build first).

Why the other 1,763 were dropped: 1,509 have a thing no term fits (plant anatomy, which needs PO; soils, food
chains and habitats, ENVO; genes and loci, SO; lab apparatus; hydrogen bonds and electronegativity); 90 "other";
41 need a context the fields cannot hold (11 with no statement, 30 with one); 21 no sign; 21 a process description;
14 a quantity; 24 orderings, compound sentences, necessity, disjunctions or definitions; 3 label mismatches; then the
round-3 reader dropped 15 effects whose target did not fit the object's kind and 4 disjunctions; Lean rejected 1;
review left out 12; the read-back check 8; CodeRabbit's reviews 25; the agent's scan 4.

**Signed effects in the `now` claims** (PR 37 review; counted at 189 statements, before the last 37 cuts): of 908 `now` claims, 128 compile: 64 effects with a sign,
53 relations and 11 quantified statements. 16 `now` claims state an effect with no direction ("regulates",
"affects"): dropped as `no_sign`. 35 of the 53 relations are "X causes disease Y", stated as RO's "causes or
contributes to condition", which has no sign; that is the honest form. 10 are "interacts with".

**A spot check of 20 read-backs** (before the context fix): 18 say what the claim says; 2 are off (a HoxB6
transplant with its context on the wrong entity; "glucose increases insulin", true in general but the sentence was
about an experiment).

**G1, measured with 189 statements before the read-back check cut 8 (rerun pending: the `claude` login expired),
after rerunning the selector and the judge on main with G1.4's written claims: 12.6 to 13.6 percent (38 to 41
of 301 rows whole).** One of the three is Kimball's: row 3.6.4.2-1 (what changes blood glucose) is whole with
Kimball's "insulin lowers blood glucose" beside OpenStax's adrenaline and glucagon claims. The other two (3.1.8-3
and 3.4.2-3 to whole) are selector reruns, which G1.4 also saw move about 2 rows: adding claims shifts the retriever's weights, so 17 of
the 52 section 3.1 rows got new candidates though none chose a Kimball claim; facts stated stay 58. G1.4's Opus
second-judge file (`written-3.1-opus.tsv`) is now a record of G1.4's inputs, not of today's. 11 rows chose
a Kimball claim; 8 of them went from no claim or "no" to "in part" (vaccination against tetanus, HIV and AIDS, a
carcinogen in mice, acetylcholinesterase at the synapse twice, adrenaline's action on blood glucose, transcription
factors, miRNA silencing). Selector and judge $0.49.
