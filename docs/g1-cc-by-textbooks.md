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
