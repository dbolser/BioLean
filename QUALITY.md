# Quality debt

One line each: what is wrong, the fix, and where it was found.

## scripts/stress/attack_rediscovery.py, attack2_rediscovery.py, attack2_amyloid.py

- A home directory path for elan is hard-coded (`/outsee5/home/danbolser/.elan`). Fix: read it from `ELAN_HOME` or `PATH`. Found in the programs 11 and 11b pull request.

## scripts/stress/attack2_score.py

- The "best run setting, chosen case by case" row in `data/stress/11b/scores.tsv` reads 107, 26, 28, 8, while the audited table in `docs/programs/11b-attack-rules.md` reads 107, 21, 33, 8 (the doc explains the tie-break). Fix: make the scorer reproduce the audited tie-break, or label the row as the original tally. Found in the programs 11 and 11b pull request.

## scripts/stress/dismech_count.py

- Two recursive walkers each define what counts as an evidence item. Fix: one traversal for the whole-file and per-section totals. Found in the program 12 pull request.

## scripts/search/closure.py

- The forward search, hole search and closure emitter do not know `viaProcess`, `viaPhenotype` or `Target.disease` (the emitter would raise `KeyError` if either rule reached it; today the search never produces them). Fix: add the two rules and the disease target to the rule and target tables. Found when pull request 1 was merged.

## BioLean/Stress/Feedback.lean

- `chainable` mirrors only `viaActivity` and `viaAmount`, so the "cannot be chained" rows describe the core of 2026-11-01. Fix: re-run program 02b on the current core. Found when pull request 1 was merged.

## BioLean/Derivation.lean, Claim.lean, Ontology.lean

- `Target.disease`, `Kind.variant`, `viaProcess` and `viaPhenotype` are used by no test, example or theorem on main. Fix: a smoke test under `BioLean/Tests/` (construction, sign composition, `opinion`, `render`), or merge the IPF library that uses them. Found when pull request 1 was merged.

## BioLean/Proto/AttackRules.lean

- Duplicated logic: `kindNotes` re-inlines `refutingKind`; `opinionAtN_of_settled` repeats `state_eq_of_masses`; `forall_opinionAtN` and `rival_belief_le` copy inductions from `Proto/Attack.lean`. Fix: share them, if this prototype is carried forward. Found in the programs 11 and 11b pull request.
- `recordedAgainst` is undated (it reads `s.evidence`, not `.asOf y`), so a shared paper in a later year suppresses the re-identification rule in earlier years too. Fix: date it. Found in the programs 11 and 11b pull request.

## scripts/stress/attack2_score.py (second entry)

- `flag = DROPPED_OVERRIDE.get((study, cid), flag)` inside `for cid in ids:` would leak an override to later ids on the same row (no row has two today). Fix: a loop-local variable. Found in the programs 11 and 11b pull request.

## biolean/emit_lean.py

- `check` still skips grounded MONDO disease objects, although `Target.disease` now exists. Fix: emit them as disease targets. Found when pull request 1 was merged.

## BioLean/Proto/Attack.lean

- `bracketAt` may return bounds that do not bound later rounds when an attack undercuts a refuting item of its own statement (claimed by a review bot; not reproduced). Fix: check `w.sparesAttackers` and `w.spares s` first, or return no bracket. Found in the programs 11 and 11b pull request.

## scripts/stress/attack2_rivals03.py

- R08c is marked PASS under the re-identification rule on its verdict alone, although the rule adds disbelief the case says it should not (`R08c_S2_one_paper_twice`). Fix: after Dan's choice in `docs/programs/11b-attack-rules.md` section 12, score the full criterion or report the verdict-only count separately. Found in the programs 11 and 11b pull request.

## tests/test_symptom_papers.py

- `test_pinned_rechecks_follow_the_first_check` compares `(link, pmid)` sets, while `pin` keys on
  `(link, pmid, norm(quote))`, so a dropped second quote from the same paper goes unnoticed. Fix: compare on the same
  three-part key. Found in PR 372 (G2.9l-a, Carbon review).

## scripts/immunology/import_cl.py, import_go.py, import_iei.py and their tests

- The cached-download path (`CACHE / sha256(url)[:12] / name`) is rebuilt by hand in three importers and three tests.
  Fix: call `build_lists.cache_path(key)` (added in G3.43-b-a-d) there. Found in the G2.9 pull request.
- `marker_names` in `import_cl.py` parses EXACT synonyms inline (no `\"` unescaping) instead of calling
  `exact_synonyms`. Fix: call it. Found in the C22 pull request (Carbon F1).
- `write_mouse` in `import_cl.py` emits its `#guard (...).all Statement.taxonConsistent` even with no mouse functions,
  which is invalid Lean (`#guard ().all ...`); `write_deftext` guards this. Fix: `if mousefn:` as there. Found in the
  G2.17b pull request (Carbon review).

## scripts/evidence/link_evidence.py (`plain`)

- A `--max-papers 0` rerun of a searched link keeps the earlier search quotes but overwrites the link's `papers_read`
  and `cost_searcher_usd` in `summary.json` with the seed rerun's (RA `S-nodule` 69 -> 7). Fix: keep the larger
  `papers_read` and add the costs, as `--keep-earlier` keeps quotes. Found in G3.43-d-a-a-a (Carbon F1).
- `EuropePMC.search(..., abstract=True)` asks `HAS_ABSTRACT:Y`, which misses papers whose record has `abstractText`
  (39314969, 38903088); since G3.43-d-a-a only those in PMC are rescued. Fix: keep a no-filter hit that carries
  `abstractText`. Found in G3.43-d-a-a-a (Carbon F2).
- `plain` strips tags before `html.unescape`, so entity-escaped tags in Europe PMC titles (`&lt;sup&gt;+&lt;/sup&gt;`,
  PMID 39369473) survive as literal `<sup>+</sup>`. Fix: unescape first, then strip. Found in the G2.17b pull request.
- `run` writes `summary.json` totals (`cost_*_usd`) for the links run this time only, while per-link records keep
  earlier links' costs, so the totals understate a file's spend after a partial `--ids` run. Fix: sum the retained
  per-link records, or name the totals as run-only. Found in PR 341 (CodeRabbit).
- `load_seed_texts` falls back to `seed_paragraphs` (20 body paragraphs) when no recorded sentence is in the kept
  paragraphs, even when the sentence is in the abstract. Fix: count the abstract as holding it. Found in C21-d (Carbon).
- With `--keep-earlier`, an earlier extractor quote that equals a newly recorded seed sentence keeps its old
  `proposed_stance` and `searcher_model`, so the row does not say a person chose it (the verdict is unaffected: the
  checker sees neither). Fix: in `read_papers`, relabel a `seen` candidate that `seed_quotes` also proposes. Found in
  PR 378 (Sol).
- `apply_rejections` rewrites only rows with `sound == "yes"`, so editing a reason in a `*-rejected.tsv` and rerunning
  `review` leaves the old "rejected in review" text in `marks.tsv` (hand-synced in G3.23-b-a). Fix: replace an
  existing rejection prefix too. Found in G3.23-b-a (Carbon F1).

## scripts/evidence/dismech_quotes.py (`cmd_check` call)

- Builds an `argparse.Namespace` by hand for `le.cmd_check` instead of `le.parser()`, so it misses newer `check`
  options (`pending`, `full_text`). Fix: parse a `check` argument list through `le.parser()`. Found in C21 (Carbon).

## scripts/immunology/import_iei.py (Orphadata)

- Orphadata's URLs (`www.orphadata.com/data/xml/en_product*.xml`) are not versioned, so the sha256 pins fail on a fresh machine once Orphanet publishes its next release (twice a year). Fix: pin a dated mirror (Orphanet's GitHub or Zenodo release, if one carries these products) or commit the small slice the importer reads. Found in the G2.9c pull request.

## BioLean/Lib/TextbookClaimsR2/Entities.lean (osmosis)

- Line 286 labels GO:0006833 as "osmosis", but GO:0006833 is water transport in general. PR 44 fixed the same
  slip in the A-level claims with a local osmosis term `is_a` GO:0006833. Fix: do the same here and regenerate.

## scripts/diseases/symptom_seed_papers.py

- `seed` prints the number of candidate links, not the links that gained a paper ("19 seed papers added to 23 links"
  on Fabry, where 19 links gained one). Count only links `add_seeds` changed. Found in G3.15q-next (Gemini Carbon F1).

## scripts/diseases/symptom_seed_papers.py, symptom_seeds.py, trial_seeds.py (links-file writes)

- Each writes links files by its own rule (indent sniffing, hard-coded `indent=1` or `2`; `symptom_seeds.py`
  overwrites `seed_pmids` from HPO plus `imported_pmids`, dropping hand seeds). Fix: write through
  `scripts/evidence/links_file.py` (`write`, `keep_seeds`). Found in G3.28-b (Carbon F1).

## data/evidence (integer seed PMIDs)

- 7 links in `gaucher_disease_join_links.json`, `parkinsons_symptom_links.json` and
  `rheumatoid_arthritis_step_links.json` hold integer `seed_pmids`, so a string PMID never deduplicates against them.
  Fix: make them strings. Found in G3.28-b (Carbon F3).

## scripts/diseases/symptom_placement.py

- The abbreviation rule in `Obo.names` has no test that fails without it: the `PNA` fixture sits on unqualified
  `Pneumonia`. Fix: put an `EXACT abbreviation` synonym on `Recurrent pneumonia` in the fixture and assert it stays.
  Found by Sol after PR 373 merged (G3.12r-l, S1).
- `cmd_links` checks `--new-meaning needs --ids` only after loading the ontologies and paper texts, so on a cold
  cache a fetch error hides the argument error. Fix: check it first. Sol after PR 373 (S2, nit).

- The links file's `_about` (`placed_links`) says every link runs from a DisMech step to a checklist symptom, but a
  `HAND_NODE` adds links into and out of an off-checklist intermediate. Fix: say so in `_about` when the disease has a
  node. The same holds for `SymptomEntities.lean`'s header (every entity a checklist symptom) and `cmd_links`'s printed
  "symptoms" count, which counts node ids too. Found in G3.43-b-a-a-a-a (Sol F1, Carbon F1).

- `quoted_papers()` reads only the `links` and `joins` folders, so a disease's `steps/` and direct `*-opus/` marks
  (type 1 diabetes: `steps`, `joins-opus`) never give earlier quoted papers as seeds. Fix: read every marks folder
  `check_marks_current.marks_folders()` lists. Found in G3.21a-d-i-t-d-b-b (Gemini Carbon review).

- `links --ids` renders `SymptomEntities.lean` from every current placement, not the links it keeps, so a partial run
  writes entities for placements the file lacks. Fix: render entities from the links written. Found in G3.43-b-a-d
  (Carbon F2).
- `cached = cached or HAND_SEEDS...` files hand-found papers under `imported_pmids` "earlier quoted papers that name
  the symptom" when a link has none, mixing two sources. Give hand seeds their own key. Found in G3.15q-next (Carbon F3).

## scripts/diseases/gene_links.py (decision rows)

- `steps_for` counts gene -> sign links (`lean.onward`) toward a step's inferred `claim_target`; CAD step 2 now ties
  11-11 between `p_hypercholesterolemia` and the step entity and is settled by list order. Fix: count only links whose
  target is the step. Found in G3.21a-d-i-t-d-c-d-a-a (Carbon F1, PR 601).

- `plan` keys decisions by gene (`dec = {r["gene"]: r ...}`), so a second row for the same disease and gene silently
  wins; `gene_link_decisions.tsv` holds two `parkinsons HIP1R` rows (G3.17f sign, G3.17q exclude). Fix: fail on a
  duplicate (disease, gene) and drop the stale G3.17f row. Found in G3.21a-d-i-p (Carbon F2).

## scripts/diseases/treatment_step_check.py (hand steps)

- `ordered` sorts gene placement step indexes with `key=int`, so a treatment whose target gene sits on a hand step
  ("H1", `hand_steps.tsv`) would raise `ValueError`; none does today. Fix: sort with `target_steps.step_order`.
  Found in G3.26-b (Sol S5).
- `hand_steps` reads a link's `dismech_step` with `re.findall(r"\d+", ...)`, so a treatment link on hand step "H1"
  would be read as checklist step 1; none exists today. Fix: split on separators and keep whole indexes. Found in
  G3.26-b (Carbon F1).

## scripts/diseases/render_joins.py

- `by_agent` keeps the last statement per agent, so amount-link rendering depends on link order when an agent has
  several statements. Fix: key by (agent, target) or fail on a clash. Found in G3.21a-d-i-t-d-c-d-a-a (Sol F1, PR 601).

- `module = ".".join(statements_path.with_suffix("").parts)` gives `import /.tmp...` for an absolute statements path
  (as the tests pass); the CLI is run with repo-relative paths, so no rendered file is wrong today. Fix: make the
  path relative to `ROOT` first. Found in G3.26-b-a (Carbon F1).

## tests/test_disease_joins.py (large diseases)

- The checklist-item, entity and skeleton-step checks cover Parkinson's, RA, type 2 diabetes, asthma and the small
  diseases, not `alzheimers_join_links.json` or the other large diseases. Fix: add them to the parametrised list.
  Found in G3.21a-d-i-p (Carbon F1).

## scripts/evidence/check_marks_current.py

- `Pair.command()` prints `--lean <the Lean file its 'Rendered by' line names>`, which a shell reads as a redirect if
  pasted. Fix: look the path up as `render_command()` does (`rendered_lean()`). Found in G3.21a-d-i-t-d-c-d-a-a-b (Carbon F1).
- `pairs()` needs `<folder>/marks.tsv` beside `<folder>-opus/marks.tsv`, so an Opus-only folder (type 1 diabetes
  `symptoms-opus`) is never checked for an unapplied `*-rejected.tsv` row. Fix: also pair an Opus-only folder with its
  rejected file. Found in G3.21a-d-i-t-d-b-b (Gemini Carbon review).
- `FOLDERS` checks `summary.json` against `marks.tsv` only in reviewed folders, not the `*-opus` recheck folders,
  where about 16 committed summaries have drifted behind their marks. Fix: check recheck folders too, then rerun the
  cached `check` on the stale ones. Found in G3.32-g (Carbon F1).

## scripts/diseases/mouse_phenotypes.py (`checklist_symptoms`)

- `checklist_symptoms` repeats `g3.evaluate_disease`'s frequent-or-no-frequency rule (so does
  `symptom_placement.kept_terms`); the three can drift. Fix: one shared helper in `g3.py`. Found in G3.21a-d-i-t-d-c
  (Sol F1).

## scripts/coverage/g3.py (`_split_top_level_defs`)

- A `def` chunk runs to the next `def`, trimming `#guard`, `end`, `theorem` and the like but not `open`, `namespace`,
  `section` or `variable`, so those stay in the chunk. `render_step_chains.lone_derivations` therefore reads only the
  first line after `:=`, and misses `(lit y)`, `.lit y` and primed names. Fix: trim those commands too, then match a
  lone `lit` by `_tokenize_expr`. Found in G3.21a-d-i-t-d-b-b-b-c (Gemini Carbon C1, F1).

## scripts/diseases/render_step_chains.py (`derived_alone`)

- Scans only the `.lean` files beside `--out`, not a model's root module one level up (`BioLean/Stress/Parkinsons.lean`
  derives `toAutophagy := lit trafficking_autophagy`), and scans files the model does not import (`Searched.lean`).
  No duplicate results today. Fix: scan the modules `g3.load_lean_disease_model` loads for the disease. Found in
  G3.21a-d-i-t-d-b-b-b-c (Gemini Carbon C2, PR 603).

## scripts/evidence/stamp_link_hash.py

- `--only <arg>` keeps marks files under that path (`is_relative_to`), so a bare disease slug (`--only friedreich_ataxia`,
  as `docs/g3-joins.md` wrote twice) matches nothing and exits 0 with `total: `. Fix: take a slug too, or exit non-zero
  when `--only` matches no file. Found in G3.21a-d-i-t-d-c-d-b (Gemini Carbon F1).

## tests/test_other_disease_quotes.py

- `test_committed_reads_carry_the_sentence_they_read` checks only that a read's `quote` is non-empty, not that it matches
  the rendered `ev.note`; `other_disease_quotes.py` then drops the read silently (two `huntington_disease` reads on
  11391734 do so now). Fix: assert each read on an active (slug, statement, pmid) matches a note. Found in PR 637.
