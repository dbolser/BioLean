"""Tests for the DisMech-to-Lean skeleton converter (task G3.3)."""

from __future__ import annotations

import csv
import sys
from pathlib import Path

import pytest
import yaml

REPO_ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(REPO_ROOT / "scripts" / "diseases"))
import dismech_skeleton as ds  # noqa: E402

DOC = yaml.safe_load(
    r"""
name: Toy Disease
disease_term: {preferred_term: toy, term: {id: "MONDO:0000001", label: toy disease}}
pathophysiology:
  - name: One Term
    biological_processes:
      - {preferred_term: Autophagy, term: {id: "GO:0006914", label: autophagy}, modifier: DECREASED}
    cell_types:
      - {term: {id: "CL:0000700", label: dopaminergic neuron}}
    locations:
      - {term: {id: "UBERON:0002038", label: substantia nigra}}
      - {term: {id: "UBERON:0002435", label: striatum}}
    downstream:
      - target: Two Terms
        causal_link_type: DIRECT
        evidence:
          - {reference: "PMID:111", supports: SUPPORT, snippet: "a \"quoted\" back\\slash\nand a new line"}
          - {reference: "PMID:222", supports: REFUTE, snippet: against}
          - {reference: "DOI:10.1/x", supports: SUPPORT}
      - target: Tremor
      - target: A Marker
      - target: Nowhere
  - name: Two Terms
    biological_processes:
      - {term: {id: "GO:0000001", label: first}}
      - {term: {id: "GO:0000002", label: second}}
  - name: No Term
    cell_types:
      - {term: {id: "CL:0000700", label: dopaminergic neuron}}
  - name: A Chemical
    chemical_entities:
      - {term: {id: "CHEBI:18243", label: dopamine}}
    locations:
      - {term: {id: "UBERON:0002435", label: striatum}}
    downstream:
      - target: Tremor
phenotypes:
  - name: Tremor
    phenotype_term: {term: {id: "HP:0002322", label: Resting tremor}}
  - name: Odd Sign
biochemical:
  - name: A Marker
genetic:
  - name: SNCA
    gene_term: {term: {id: "hgnc:11138", label: SNCA}}
  - name: no term
"""
)


@pytest.fixture(scope="module")
def sk() -> ds.Skeleton:
    return ds.convert(DOC, "toy", "Toy.yaml")


def test_grounding_rule(sk):
    one, two, none, chem = sk.steps
    assert (one.grounding, one.kind) == ("term", "process")
    # One cell type is context; two sites single none out, so no site.
    assert "cellType := some" in one.lean and "anatomy" not in one.lean
    assert one.curie == "GO:0006914&BFO:0000066=(CL:0000700)"
    assert (two.grounding, two.curie) == ("severalTerms", "BIOLEAN:toy.two_terms")
    assert (none.grounding, none.kind) == ("noTerm", "phenotype")
    assert (chem.kind, chem.target) == ("chemical", ".amount s_aChemical")
    # Every term DisMech gives stays on the step, with its modifier.
    assert ("biological_processes", "GO:0006914", "autophagy", "DECREASED") in one.annotations
    assert len(two.annotations) == 2


UNDIRECTED_DOC = yaml.safe_load(
    """
name: Toy Disease
pathophysiology:
  - name: Blood-brain barrier dysfunction
    biological_processes:
      - {term: {id: "GO:0030198", label: extracellular matrix organization}, modifier: DYSREGULATED}
  - name: Mucus Plugging
    biological_processes:
      - {term: {id: "GO:0070254", label: mucus secretion}, modifier: ABNORMAL}
  - name: Impaired Coagulation
    biological_processes:
      - {term: {id: "GO:0007596", label: blood coagulation}, modifier: DECREASED}
  - name: Half Marked
    biological_processes:
      - {term: {id: "GO:0006954", label: inflammatory response}, modifier: DYSREGULATED}
    pathways:
      - {term: {id: "GO:0006954", label: inflammatory response}}
"""
)


def test_a_term_marked_only_as_disordered_does_not_name_the_step():
    # PR 132 review: DisMech grounds "Blood-brain barrier dysfunction" by extracellular matrix organization, marked
    # DYSREGULATED. That says the process is disordered, not which way it moves, so the step is not the process:
    # a local phenotype, with the term kept as an annotation. ABNORMAL says no more. A direction keeps the term, and so
    # does an unmarked mention of it.
    bbb, mucus, coag, half = ds.convert(UNDIRECTED_DOC, "toy", "Toy.yaml").steps
    for step, mod in ((bbb, "DYSREGULATED"), (mucus, "ABNORMAL")):
        assert (step.grounding, step.kind) == ("undirectedTerm", "phenotype")
        assert step.curie == f"BIOLEAN:toy.{ds.snake(step.name)}" and step.target == f".phenotype {step.ident}"
        assert [a[3] for a in step.annotations] == [mod]
    assert (bbb.curie, bbb.lean) == ("BIOLEAN:toy.blood_brain_barrier_dysfunction",
                                     '⟨"BIOLEAN:toy.blood_brain_barrier_dysfunction", "Blood-brain barrier dysfunction"⟩')
    assert (coag.grounding, coag.curie) == ("term", "GO:0007596")
    assert (half.grounding, half.curie) == ("term", "GO:0006954")
    stats = ds.convert(UNDIRECTED_DOC, "toy", "Toy.yaml").stats()
    assert (stats["grounded"], stats["local_undirected_term"]) == (2, 2)


RELATED_DOC = yaml.safe_load(
    """
name: Toy Disease
pathophysiology:
  - name: Dopaminergic Neuron Loss
    biological_processes:
      - {term: {id: "GO:0042416", label: dopamine biosynthetic process}}
  - name: Alpha-Synuclein Aggregation
    biological_processes:
      - {term: {id: "GO:0070841", label: inclusion body assembly}}
  - name: Enteric Alpha-Synuclein Seeding
    biological_processes:
      - {term: {id: "GO:0070841", label: inclusion body assembly}}
    cell_types:
      - {term: {id: "CL:0007011", label: enteric neuron}}
"""
)


def test_a_term_judged_related_does_not_name_the_step_and_two_steps_never_share_one():
    # G3.4b: a person reads each step whose one term is unmarked and says whether the term is the step (keep) or a
    # related process (local, term kept as an annotation). G3.15d: two steps on one term are refused until a person
    # says which, if either, the term names; the rest become local. A term in a new place is still the same term.
    judged = {("toy", "Dopaminergic Neuron Loss"): ("GO:0042416", "local"),
              ("toy", "Alpha-Synuclein Aggregation"): ("GO:0070841", "keep"),
              ("toy", "Enteric Alpha-Synuclein Seeding"): ("GO:0070841", "local")}
    loss, aggregation, seeding = ds.convert(RELATED_DOC, "toy", "Toy.yaml", judged).steps
    for step in (loss, seeding):
        assert (step.grounding, step.kind, step.curie) == ("relatedTerm", "phenotype", f"BIOLEAN:toy.{ds.snake(step.name)}")
        assert step.annotations[0][1] in ("GO:0042416", "GO:0070841")
    assert (aggregation.grounding, aggregation.curie) == ("term", "GO:0070841")
    stats = ds.convert(RELATED_DOC, "toy", "Toy.yaml", judged).stats()
    assert (stats["grounded"], stats["local_related_term"], stats["shared_ids"]) == (1, 2, 0)
    with pytest.raises(ValueError, match="share a term"):
        ds.convert(RELATED_DOC, "toy", "Toy.yaml", {})
    with pytest.raises(ValueError, match="judge it again"):  # a row on a term DisMech no longer gives is stale
        ds.convert(RELATED_DOC, "toy", "Toy.yaml", {**judged, ("toy", "Dopaminergic Neuron Loss"): ("GO:1", "keep")})


def test_every_unmarked_or_shared_term_of_the_pinned_skeletons_is_judged():
    """Each step whose one term DisMech leaves unmarked has a step_terms.tsv row with a reason, and each row is used."""
    cache = ds.DEFAULT_CACHE_DIR / "dismech"
    picked = ds.pinned_diseases()
    if not all((cache / p[2]).exists() for p in picked):
        pytest.skip("DisMech files not cached; run scripts/diseases/dismech_skeleton.py")
    judged, seen, unjudged = ds.load_step_terms(), set(), []
    for slug, _, dismech_file in picked:
        sk = ds.convert(yaml.safe_load((cache / dismech_file).read_text(encoding="utf-8")), slug, dismech_file)
        for step in sk.steps:
            if (slug, step.name) in judged:
                seen.add((slug, step.name))
            elif step.grounding == "term":
                base = step.curie.split("&", 1)[0]
                if {m for slot, c, _, m in step.annotations if c == base and slot in ds.WHAT_SLOTS} == {""}:
                    unjudged.append((slug, step.name))
    assert not unjudged
    assert seen == set(judged)
    # 59 since G3.40-c's 5: one each in DOCK8, VODI, immunodeficiency 49 and Griscelli 2 (a step sharing a term) and ITK's Fas ligand step (unmarked); 54 since NF1's mast cell microenvironment and glial progenitor steps (G3.43-c); 52 since chronic granulomatous disease's mitochondrial ROS signalling step (G3.43-b); 51 since COPD's airflow limitation, NLRP3 inflammasome and airway remodelling steps (G3.43-a); 48 since Duchenne's 7 steps whose term is a consequence or another step's (G3.42); 41 since Huntington's somatic expansion and break accumulation steps (G3.41); 39 since G3.4d's 6 marked terms that do not name their step; 33 since Rett's glial injury and soma size steps (G3.15b); 31 since phenylketonuria's protein insufficiency step (G3.12u); 30 since Fabry's peripheral storage step (G3.15b)
    assert sum(v == "local" for _, v in judged.values()) == 59


def test_links_are_unsigned_with_candidates(sk):
    to_step, to_symptom, to_other, unresolved, chem = sk.links
    assert [link.target.node_kind for link in sk.links] == ["step", "symptom", "other", "unresolved", "symptom"]
    assert [(c[0], c[1]) for c in to_step.candidates] == [(111, "supports"), (222, "refutes")]
    assert to_step.other_refs == ["DOI:10.1/x"]
    assert to_symptom.target.curie == "HP:0002322" and not to_symptom.candidates
    assert to_other.target.curie == "BIOLEAN:toy.biochemical.a_marker"
    assert unresolved.target.curie == "BIOLEAN:toy.unresolved.nowhere"
    stats = sk.stats()
    assert (stats["steps"], stats["grounded"], stats["local_no_term"], stats["local_several_terms"]) == (4, 2, 1, 1)
    assert (stats["links"], stats["candidates"], stats["links_without_candidate"], stats["other_refs"]) == (5, 2, 4, 1)
    assert (stats["symptoms"], stats["local_symptoms"], stats["genes"]) == (2, 1, 1)


def test_render(sk):
    text = ds.render(sk, "test")
    assert "namespace BioLean.Diseases.Toy" in text
    # No sign, no `Statement` and no `Evidence` anywhere in a generated module.
    for word in (".pos", ".neg", "Statement", "evidence :=", "kind :="):
        assert word not in text
    assert r'snippet := "a \"quoted\" back\\slash and a new line"' in text
    assert 'def g_snca : Entity .gene := ⟨"HGNC:11138", "SNCA"⟩' in text
    assert "(4, 2, 1, 1, 0, 0, 0, 2, 1, 1)" in text and "(5, 1, 2, 1, 1, 2, 4)" in text
    # Lean names are unique.
    names = [line.split()[1] for line in text.splitlines() if line.startswith("def ")]
    assert len(names) == len(set(names))


def test_names_do_not_collide():
    doc = {"pathophysiology": [{"name": "A b"}, {"name": "A-B"}], "phenotypes": [{"name": "A b"}]}
    sk = ds.convert(doc, "x", "x.yaml")
    assert [s.ident for s in sk.steps] == ["s_aB", "s_aB_2"]
    assert sk.symptoms[0].ident == "p_aB"
    # Ungrounded steps get our own CURIEs, which must differ too, or they would count as a shared id.
    assert [s.curie for s in sk.steps] == ["BIOLEAN:x.a_b", "BIOLEAN:x.a_b_2"]
    assert sk.stats()["shared_ids"] == 0


def test_module_name_never_starts_with_a_digit():
    assert ds.module_name("parkinsons") == "Parkinsons"
    assert ds.module_name("22q11_2_deletion") == "D22q112Deletion"


def test_pinned_forty_nine():
    picked = ds.pinned_diseases()  # 31 before phenylketonuria and cerebrotendinous xanthomatosis (G3.12u); 33 before Huntington (G3.41); 34 before Duchenne (G3.42); 35 before COPD (G3.43-a); 36 before chronic granulomatous disease (G3.43-b); 37 before NF1 (G3.43-c); 38 before Smith-Magenis syndrome (G3.43-d); 39 before G3.40-c's 10
    assert len(picked) == 49 and len({p[0] for p in picked}) == 49 and len({p[2] for p in picked}) == 49
    assert sum(p[1] == "large" for p in picked) == 10
    assert [p[0] for p in picked[-29:]] == list(ds.SMALL_ADDED)


def test_stats_table_matches_modules():
    with ds.STATS_PATH.open(encoding="utf-8") as fh:
        rows = list(csv.DictReader(fh, delimiter="\t"))
    assert [(r["slug"], r["size"], r["dismech_file"]) for r in rows] == ds.pinned_diseases()
    for row in rows:
        assert row["compiles"] == "yes", row["slug"]
        text = (ds.LEAN_DIR / f"{ds.module_name(row['slug'])}.lean").read_text(encoding="utf-8")
        # The module pins the same counts with `#guard`, so the table cannot drift from the Lean.
        assert (f"({row['steps']}, {row['grounded']}, {row['local_no_term']}, {row['local_several_terms']}, "
                f"{row['local_undirected_term']}, {row['local_related_term']}, {row['shared_ids']}, {row['symptoms']}, "
                f"{row['local_symptoms']}, {row['genes']})") in text
        assert int(row["steps"]) == sum(int(row[k]) for k in ("grounded", "local_no_term", "local_several_terms",
                                                              "local_undirected_term", "local_related_term"))
        assert row["shared_ids"] == "0", row["slug"]  # two steps never share an entity (G3.15d)
        assert int(row["links"]) == sum(
            int(row[k]) for k in ("links_to_step", "links_to_symptom", "links_to_other", "links_unresolved"))


def test_modules_regenerate_from_cache():
    """With the pinned DisMech files in the local cache, the committed modules are what the script writes."""
    cache = ds.DEFAULT_CACHE_DIR / "dismech"
    picked = ds.pinned_diseases()
    if not all((cache / p[2]).exists() for p in picked):
        pytest.skip("DisMech files not cached; run scripts/diseases/dismech_skeleton.py")
    for slug, _, dismech_file in picked:
        doc = yaml.safe_load((cache / dismech_file).read_text(encoding="utf-8"))
        text = ds.render(ds.convert(doc, slug, dismech_file), f"commit {ds.DISMECH_COMMIT[:7]}")
        assert text == (ds.LEAN_DIR / f"{ds.module_name(slug)}.lean").read_text(encoding="utf-8"), slug


def test_ids_dismech_gives_are_kept():
    """A symptom with a non-HP id, and a biochemical target with an id, keep the id."""
    doc = {
        "pathophysiology": [{"name": "Step", "downstream": [{"target": "Serum 7DHC"}]}],
        "phenotypes": [{"name": "ABPA", "phenotype_term": {"term": {"id": "MONDO:0015243", "label": "abpa"}}}],
        "biochemical": [{"name": "Serum 7DHC",
                         "biomarker_term": {"term": {"id": "CHEBI:17759", "label": "7-dehydrocholesterol"}}}],
    }
    sk = ds.convert(doc, "x", "x.yaml")
    assert sk.symptoms[0].curie == "MONDO:0015243" and sk.stats()["local_symptoms"] == 0
    (link,) = sk.links
    assert (link.target.node_kind, link.target.kind, link.target.curie) == ("other", "chemical", "CHEBI:17759")
    assert link.target.target == ".amount o_serum7DHC"


def test_a_biomarker_on_a_steps_term_takes_a_local_id():
    """G3.4c: a biomarker on a step's own term is that pool measured in a fluid; on the term, the step's link to it
    would raise itself (Smith-Lemli-Opitz's serum 7-dehydrocholesterol), so it takes a local id."""
    dhc = {"term": {"id": "CHEBI:17759", "label": "7-dehydrocholesterol"}}
    doc = {
        "pathophysiology": [{"name": "7DHC Accumulation", "chemical_entities": [{**dhc, "modifier": "INCREASED"}],
                             "downstream": [{"target": "Serum 7DHC"}]}],
        "biochemical": [{"name": "Serum 7DHC", "biomarker_term": dhc}],
    }
    (step,), (link,) = (sk := ds.convert(doc, "x", "x.yaml", {})).steps, sk.links
    assert step.curie == "CHEBI:17759"
    assert (link.target.kind, link.target.curie) == ("phenotype", "BIOLEAN:x.biochemical.serum_7dhc")


def test_genes_without_hgnc_id_are_counted(sk):
    assert sk.stats()["genes_without_id"] == 1


@pytest.mark.parametrize("said", ["NO_EVIDENCE", "PARTIAL", None])
def test_unknown_polarity_stops_the_run(said):
    """A citation DisMech does not mark SUPPORT or REFUTE must not become a supporting candidate."""
    doc = {"pathophysiology": [{"name": "A", "downstream": [
        {"target": "B", "evidence": [{"reference": "PMID:1", "supports": said}]}]}, {"name": "B"}]}
    with pytest.raises(ValueError, match="only SUPPORT, REFUTE"):
        ds.convert(doc, "x", "x.yaml")
