# Six Formalisms, Eleven Papers

> **Historical Benchmark (`2026-10-26`):** This blind six-way comparison evaluated BioLean's initial M0 schema before Milestones M1–M4 were built. The extensions motivated below—entity refinement contexts (`BioLean/Context.lean`), hypothesis/rival layers (`BioLean/Rivalry.lean`), `Claim.noEffect`, ECO evidence mapping (`BioLean/Evidence.lean`), and explicit cross-species `Derivation.transport`—are now implemented in the core (see the **[Interactive Tech Tree](https://dbolser.github.io/BioLean/#tech-tree)**).

Six independent annotators encoded the same eleven papers in one formalism each without seeing one another's output. Shared brief: [`BRIEF.md`](BRIEF.md); input abstracts: [`data/formalisms/abstracts.json`](../../data/formalisms/abstracts.json) (five 1950s–1970s chemiosmotic papers without digital abstracts used labelled secondary summaries).

| Formalism | Annotation File | Output Size | Grounding / Validation |
|---|---|---|---|
| GO-CAM / GAF extensions | [`gocam.md`](gocam.md) | 11 models | OLS4 + UniProt |
| INDRA Statements + BioContext | [`indra.md`](indra.md) | ~60 statements | OLS4, UniProt, HGNC, FamPlex |
| Biolink / Translator KGX | [`biolink.md`](biolink.md) | ~75 edges | `biolink-model` v4.4.6 + OLS4 |
| BEL 2.x | [`bel.md`](bel.md) | ~80 statements | OLS4 + UniProt |
| Nanopublications + SEPIO | [`nanopub.md`](nanopub.md) | 49 nanopubs | OLS4; parsed with `rdflib` |
| BioLean (pre-M1 schema) | [`biolean.md`](biolean.md) | ~45 statements | OLS4; compiled with `lake env lean` |

## Expressive Fit (`y` = native, `p` = partial/convention, `n` = free text only)

| Aspect | GO-CAM | INDRA | Biolink | BEL | Nanopub | BioLean (M0 -> Now) |
|---|:-:|:-:|:-:|:-:|:-:|:-:|
| Direction of effect | p | y | p | y | y | p -> **y** |
| Quantitative result | n | n | p | n | p | n -> **p** (`M3`) |
| Species / strain | p | p | p | p | p | p -> **p** (no strain IDs) |
| Age / life stage | n | n | n | p | p | p -> **y** (`Context`) |
| Tissue / cell type | y | y | y | y | y | p -> **y** (`Context`) |
| Disease model | n | p | p | p | p | n -> **y** (`Target.disease`) |
| Dose / duration | n | n | n | p | p | n |
| Hypothesis vs. finding | p | p | y | p | **y** | n -> **y** (`hypothesis`) |
| Rival hypotheses | n | n | n | n | **y** | p -> **y** (`Rivalry`) |
| Evidence type (ECO) | y | p | y | p | y | p -> **y** (`C4` ECO map) |
| Cross-species transfer | n | n | n | n | p | n -> **y** (`transport`) |
| Negative / null results | p | p | p | p | p | p -> **y** (`noEffect`) |

## Cross-Formalism Lessons

1. **No biological formalism encodes dose, duration, exact age, or inbred strain.** Every schema drops them to free text, and no ontology provides an identifier for `C57BL/6N`.
2. **Cross-species pooling is a silent failure mode.** INDRA, Biolink, BEL, and pre-M2 BioLean silently fused mouse and human evidence for the same triple unless context lives inside the proposition itself.
3. **Scientific arguments require assertion-level provenance.** Chemiosmosis vs. Slater's chemical intermediate is an argument between mutually exclusive mechanisms—something wiring-diagram schemas (GO-CAM, INDRA, Biolink, BEL) cannot state natively and SEPIO/Nanopubs handle cleanly.
4. **Membrane gradients and sidedness lack standard ontology classes.** Proton-motive gradients and inside-out submitochondrial vesicles require local or composite representations across all six systems.

## Design Borrowings Adopted into BioLean

| Feature Borrowed | Inspiration | BioLean Implementation |
|---|---|---|
| Zero-weight hypothesis assertions | SEPIO | `EvidenceKind.hypothesis` (`BioLean/Evidence.lean`) |
| Mutual exclusion across competing claims | SEPIO / Nanopub | `Rivalry` (`BioLean/Rivalry.lean`) |
| Claim-internal species, tissue, cell & stage | Biolink qualifiers | `Entity.inCtx` / `Entity.refine` (`BioLean/Context.lean`) |
| Explicit null-effect claims | BEL `causesNoChange` | `Claim.noEffect` (`BioLean/Claim.lean`) |
| ECO-grounded evidence weights | GO-CAM / SEPIO | 2,200-term ECO table (`biolean/evidence.py`) |
| Discounted cross-species inference | Bareinboim & Pearl | `Derivation.transport` (`BioLean/Derivation.lean`) |
