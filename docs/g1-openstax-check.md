# Can an open textbook supply the facts for heading rows? (task G1.14)

## Answer first

**Not OpenStax Biology 2e, and not without permission.** The test was not run. The task assumed
Biology 2e is CC BY 4.0. It is not:

- The licence is **CC BY-NC-SA 4.0**. The book's preface says so, the collection file in
  OpenStax's own bundle says so (`collections/biology-2e.collection.xml`, `md:license`), and so does
  the site footer. It is also the licence of *Concepts of Biology* and *Biology for AP Courses 2e*.
- The preface (checked 2026-12-12) adds: "This book may not be used in the training of large
  language models or otherwise be ingested into large language models or generative AI offerings
  without OpenStax's prior written permission." Its licence page says "Our licensing has recently
  changed" (https://openstax.org/books/biology-2e/pages/preface, https://openstax.org/license).

Every route in the task puts OpenStax text into a language model: Haiku judging the match, or
Sonnet and Opus completing a seed. So all three routes (fact source, seed, check) need OpenStax's
written permission first. The heading-row facts stay on the route in `docs/g1-judge.md`, last
section: Sonnet writes, Opus prunes, written from biology knowledge.

## What was done

- Cloned https://github.com/openstax/osbooks-biology-bundle (commit a731b7d, 2026-12-11) and read
  its licence lines and the structure of one module. Each section carries what the task wanted: the
  "By the end of this section" objectives (in `md:abstract`), a glossary and a "Section Summary".
- Wrote an extractor for those three parts, then deleted it, with the clone, once the terms were
  read. Nothing from the book is committed.
- No heading row was matched or scored.

## What this touches beyond G1.14

- The extracted text from *Concepts of Biology* (`data/textbook/`, round 2 and 3 claims in
  `BioLean/Lib/`) was made by Claude from OpenStax text in October and November 2026. If the clause
  above applied then, that work needed permission too. When the clause started is not known here.
- G1.10 plans to extract more OpenStax chapters by model, and G2.10 may use open chapters too: both
  meet the same terms.

## Options for Dan

1. Ask OpenStax for written permission (the preface links a request form), naming the use:
   research, non-commercial, short derived facts in our own words, no training.
2. Test a textbook that is CC BY with no AI clause instead (some LibreTexts biology books); not
   checked here.
3. Drop textbooks as a source for heading rows; the Sonnet and Opus route does not need one.
