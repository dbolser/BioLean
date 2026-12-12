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
