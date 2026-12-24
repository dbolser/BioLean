"""Tests for scripts/coverage/g3.py (G3 disease coverage and Parkinson's baseline)."""

from __future__ import annotations

import json
import subprocess
import sys
from fractions import Fraction
from pathlib import Path

import pytest

from scripts.coverage.g3 import (
    REPO_ROOT,
    LeanClaim,
    LeanEntity,
    LeanDerivationBranch,
    LeanEvidence,
    LeanStatement,
    _parse_skeleton,
    compute_g3_report,
    drop_unreached_sign_branches,
    _resolve_item_entities,
    format_report,
    is_frequent_hpo_value,
    load_term_mappings,
    load_lean_disease_model,
    main,
    shows_symptom,
    sound_link_reaches,
    step_symptom_reached,
    strip_lean_comments,
)


def test_strip_lean_comments() -> None:
    src = 'def a := "keep -- and /- not a comment -/" -- line comment\n/- outer /- nested -/ still comment -/\ndef b := 1\n'
    cleaned = strip_lean_comments(src)
    assert '"keep -- and /- not a comment -/"' in cleaned
    assert "line comment" not in cleaned
    assert "nested" not in cleaned
    assert "def b := 1" in cleaned


@pytest.mark.parametrize(
    ("raw", "expected"),
    [
        ("HP:0040280", True),  # Obligate (100%)
        ("HP:0040281", True),  # Very frequent (80-99%)
        ("HP:0040282", True),  # Frequent (30-79%)
        ("HP:0040283", False),  # Occasional (5-29%)
        ("HP:0040284", False),  # Very rare (1-4%)
        ("3/10", True),
        ("1/3", True),
        ("2/10", False),
        ("0/12", False),
        ("30%", True),
        ("29.9%", False),
        ("", False),
    ],
)
def test_is_frequent_hpo_value(raw: str, expected: bool) -> None:
    assert is_frequent_hpo_value(raw) is expected


def test_parkinsons_lean_model_matches_kernel_pins() -> None:
    model = load_lean_disease_model(["BioLean.Stress.Parkinsons"], repo_root=REPO_ROOT)
    assert len(model.statements) == 12
    # `flipped` uses inline record update `{ autophagy_aggregation with ... }` and must be excluded.
    assert "flipped" not in model.derivations
    assert {"toBradykinesia", "toRigidity", "toTremor", "toInstability", "stressToVesicles"} <= set(
        model.derivations
    )

    # Exact opinion & verdict pins from BioLean/Stress/Parkinsons.lean lines 76-84.
    expected_pins = {
        "trafficking_autophagy": (Fraction(3, 4), Fraction(0), "unsupported"),
        "autophagy_aggregation": (Fraction(27, 47), Fraction(14, 47), "contested"),
        "aggregation_inflammation": (Fraction(25, 28), Fraction(0), "established"),
        "inflammation_neuronLoss": (Fraction(43, 63), Fraction(2, 9), "unsupported"),
        "neuronLoss_dopamine": (Fraction(101, 107), Fraction(0), "established"),
        "dopamine_circuit": (Fraction(97, 103), Fraction(0), "established"),
        "circuit_bradykinesia": (Fraction(29, 35), Fraction(0), "established"),
        "circuit_rigidity": (Fraction(11, 13), Fraction(0), "established"),
        "circuit_tremor": (Fraction(2, 3), Fraction(1, 6), "unsupported"),
        "circuit_instability": (Fraction(9, 11), Fraction(0), "established"),  # 5/6 before study type other got its own kind
        "stress_mitochondria": (Fraction(13, 19), Fraction(3, 19), "unsupported"),
        "mitochondria_vesicles": (Fraction(43, 49), Fraction(0), "established"),
    }
    for name, (exp_b, exp_d, exp_v) in expected_pins.items():
        op = model.statements[name].opinion()
        assert op.belief == exp_b, name
        assert op.disbelief == exp_d, name
        assert op.verdict() == exp_v, name


def test_real_repo_g3_baseline() -> None:
    report = compute_g3_report(repo_root=REPO_ROOT)
    assert report.large_total == 10
    assert report.small_total == 100
    assert report.large_at_90 == 0
    assert report.small_at_90 == 5  # cystinosis 83 of 92 symptoms (90.2, G3.15z-c); atypical HUS (G3.12k); sickle cell 27 of 28 symptoms (96.4, G3.12n; 24 before); cystic fibrosis (G3.12r-s); malaria (G3.32-n)

    by_slug = {d.slug: d for d in report.large_diseases}
    pd = by_slug["parkinsons"]
    assert pd.has_model is True
    assert pd.all_checklists_imported is True
    assert pd.meets_headline is False
    # D4 (2026-12-13) took the symptoms annotated only to the 8 atypical syndromes off the checklist (124 to 58), so
    # steps were the lowest share; symptoms were 19 of 124 (fatigue and freezing of gait stay joined in the model).
    # G3.16c raised steps to 13 of 38, so genes (11 of 39) are the lowest share again.
    # G3.13e raised symptoms to 21 of 58, so genes (14 of 39) were the lowest share again; G3.17p raised genes to 16.
    # G3.13f raised symptoms to 25 of 58, so genes (16 of 39) were the lowest share again; G3.17q raised genes to 18,
    # so symptoms (25 of 58) were the lowest share.
    # G3.16d: Opus reread the 15 zero-paper step links; 14 gained 2 sound papers, raising steps to 35 of 38 and
    # symptoms to 27 of 58 (hallucinations, dysphagia), so genes (18 of 39) are the lowest share again.
    # G3.17s raised genes to 26 of 39, so symptoms (27 of 58) are the lowest share.
    # G3.13g raised symptoms to 30 of 58 (dystonia, monotonic speech, visual hallucination); still the lowest share.
    # G3.13i raised symptoms to 33 of 58 (hyperactive bladder, postural tremor, neuronal loss); still the lowest share.
    # G3.13n raised symptoms to 34 of 58 (myoclonus, levodopa-induced); still the lowest share.
    # G3.13n-a raised symptoms to 35 of 58 (frequent falls off freezing of gait); still the lowest share.
    # G3.13n-b raised symptoms to 36 of 58 (diplopia through impaired convergence); still the lowest share.
    # G3.13n-c raised symptoms to 37 of 58 (hypomimic face off bradykinesia); still the lowest share.
    # G3.13n-d raised symptoms to 38 of 58 (mask-like facies off bradykinesia); still the lowest share.
    # G3.13n-e raised symptoms to 39 of 58 (cogwheel rigidity off tremor); still the lowest share.
    # G3.13o raised symptoms to 40 of 58 (nigral gliosis); still the lowest share, just under genes (27 of 39).
    # G3.13o-b raised symptoms to 41 of 58 (personality changes); genes (27 of 39) set the lowest share.
    # G3.44-pd raised genes to 28 of 39 (PACRG on endoplasmic reticulum stress), so symptoms (41 of 58) set it again.
    assert pd.lowest_share == 41 / 58  # genes 27 / 39 before G3.44-pd; symptoms 40 / 58 before G3.13o-b; 39 / 58 before G3.13o; 38 / 58 before G3.13n-e; 37 / 58 before G3.13n-d; 36 / 58 before G3.13n-c; 35 / 58 before G3.13n-b; 34 / 58 before G3.13n-a; 33 / 58 before G3.13n; 30 / 58 before G3.13i; 27 / 58 before G3.13g; genes 18 / 39 before G3.17s

    # G3.13c: sleep disturbance, anxiety, fatigue, dyskinesia; G3.16e: constipation, autonomic dysfunction;
    # G3.13e: depression (serotonergic route), hyposmia; G3.13f: dementia, micrographia, weak voice, urinary urgency
    # G3.13g: +dystonia, +monotonic speech (41682687, read for weak voice), +visual hallucination (contested)
    # G3.13i: new links +spastic/hyperactive bladder, +postural tremor, +neuronal loss in the CNS
    # G3.13n: new links +myoclonus (levodopa); frequent falls 1 paper; diplopia, loss of ambulation none
    # G3.13n-a: new links +frequent falls (freezing of gait); myoclonus also by alpha-synuclein aggregation
    # G3.13n-b: new links +diplopia (circuit -> impaired convergence -> diplopia)
    # G3.13n-c: new link +hypomimic face (bradykinesia -> hypomimic face)
    # G3.13n-d: new link +mask-like facies (bradykinesia -> mask-like facies)
    # G3.13n-e: new link +cogwheel rigidity (tremor -> cogwheel rigidity, 4 papers)
    # G3.13o: sentence-search seeds +nigral gliosis (4 papers); focal dystonia 0 and loss of ambulation 1 after review
    assert pd.checklists["symptoms"].covered == 41  # 40 before G3.13o-b (personality changes); 39 before G3.13o; 38 before G3.13n-e; 37 before G3.13n-d; 36 before G3.13n-c; 35 before G3.13n-b; 34 before G3.13n-a; 33 before G3.13n; 30 before G3.13i; 27 before G3.13g; G3.16d: +hallucinations, +dysphagia
    assert pd.checklists["symptoms"].total == 58
    assert pd.checklists["symptoms"].unfiltered_total == 82
    assert pd.checklists["genes"].covered == 28  # G3.8 (11); G3.17f: FYN, SH3GL2, STK39; G3.17p: RIT2, APOE; G3.17q: GPNMB, RAB29;
    # G3.17s: LRRK2, FBXO7, MAPT, NR4A2, TMEM175, CTSB, ITPKB, CD38; G3.17t: VPS13C (3 papers; GAK still short); G3.44-pd: PACRG (ER stress)
    assert pd.checklists["genes"].total == 39  # D12: Open Targets >= 0.7 (38) and SYNJ1, Mendelian below the cut
    # G3.8; 2 of them joined to a symptom only. D13 drops ioflupane (diagnostic agent), D6 atropine (DailyMed only).
    assert pd.checklists["treatments"].covered == 22  # G3.13n-e: istradefylline 1 paper after review (PR 326); 20 before G3.13n-d: +trihexyphenidyl, +benztropine (Opus search); 18 before G3.13n-c: +ropinirole, +biperiden (Opus search)
    # A drug stated on a symptom must not make the symptom count as explained by a cause.
    # G3.16d covered hallucinations (posterior cortical and limbic atrophy, step 12); G3.13n-d covered mask-like facies
    # (bradykinesia); G3.13n-e cogwheel rigidity (tremor). Shuffling gait has one paper (G3.13n-d, still at 48 in
    # G3.13n-e) and stays uncovered.
    assert "HP:0000298 (Mask-like facies)" not in pd.checklists["symptoms"].mapped_uncovered_items
    assert "HP:0002362 (Shuffling gait)" in pd.checklists["symptoms"].mapped_uncovered_items
    assert "HP:0002396 (Cogwheel rigidity)" not in pd.checklists["symptoms"].mapped_uncovered_items
    # G3.31-a-b: the unplaced items close the partition of the kept symptoms.
    sym = pd.checklists["symptoms"]
    parts = [sym.covered_items, sym.mapped_uncovered_items, sym.unplaced_items]
    assert sum(map(len, parts)) == sym.total and len(set().union(*parts)) == sym.total
    assert sym.unplaced_items
    assert pd.checklists["treatments"].total == 27
    # G3.13c states serotonergic transmission, not step 11 (raphe neuron loss); G3.16a, b add iron accumulation
    # (step 29) and REM atonia loss (step 22), and put 27 more steps in the model (StepEntities.lean)
    # G3.16c: mitochondria, oxidative stress, ER stress, BBB, descending drive; G3.16e: pontine pathology, the gut
    # chain (dysbiosis, intestinal inflammation, enteric seeding), the baroreflex chain (denervation, norepinephrine,
    # baroreflex failure); G3.13e: raphe neuron loss (step 11), by a hand link to serotonergic transmission
    # G3.16d: Opus reread the 15 zero-paper links (rewritten meanings naming the nuclei and measure), 24 then 48
    # papers, rechecking every found quote; all 15 reached 2 sound papers, raising steps 21 to 35 of 38. #36
    # (intermediolateral neuron loss, a separate link whose target step 37 already covers) stays at 0 papers.
    assert pd.checklists["steps"].covered == 35  # 21 before G3.16d
    assert pd.checklists["steps"].total == 38
    assert len(pd.checklists["steps"].mapped_uncovered_items) == 1  # #36 only; 15 before G3.16d

    assert pd.readouts is not None
    # 12 of program 12, 35 gene and treatment joins (G3.8), 29 symptom (G3.13 to G3.13d; G3.13d +2 one-paper links,
    # anosmia -1), 14 DisMech step links (G3.16a, b, c, e; 14 at the bar), 5 GO-placed gene joins (G3.17f; 3 at
    # the bar; 7 since PR 136's review, which added HIP1R and GPNMB); G3.13e: the raphe and depression links
    # G3.13f: pill-rolling tremor loses its statement (its one quote against says resting tremor; one rule both ways)
    # G3.17q: HIP1R's statement gone (dropped), RAB29's on step 13 added (GAK still has no sound quote)
    # G3.16d: the 14 rewritten links now at the bar each add a statement (15 statements, 14 new links counted)
    # G3.17s: +5 statements (NR4A2, TMEM175, CTSB, ITPKB, CD38); 8 more gene links reach the bar
    # G3.13g: visual hallucination gains its statement
    # G3.13i: +3 statements (the three new symptom links that found a sound quote)
    # G3.18a: cortical atrophy's sound quote (G3.13i) rendered at last; 1 paper, below the bar
    assert pd.readouts.statement_count == 148  # G3.44-pd: +PACRG (ER stress); 147 before; G3.21a-d-i-t-d-a-a-c-a-a-a-c: +8 links into steps (C3, dysbiosis, tight junction, vagal, pontine, senescence, blood-brain barrier, cardiac denervation); 139 before; G3.13o-b: +personality changes; 138 before; G3.13o: +nigral gliosis, +loss of ambulation (1 paper); 136 before; G3.13n-f: -hypokinesia -> shuffling gait (both quotes turned down); 137 before; G3.13n-e: +tremor -> cogwheel rigidity, +istradefylline (1 paper); 135 before; G3.13n-d: +mask-like facies, +hypokinesia -> shuffling gait, +rigidity -> cogwheel rigidity, +trihexyphenidyl, +benztropine; 130 before; G3.13n-c: +bradykinesia -> hypomimic face; 129 before; G3.13n-b: +circuit -> impaired convergence, +impaired convergence -> diplopia; 127 before; G3.13n-a: +freezing -> frequent falls, +aggregation -> myoclonus; 125 before; G3.13n: +frequent falls, +myoclonus; 123 before; 122 before G3.18a; 119 before G3.13i; 118 before G3.13g; 113 before G3.17s; 98 before G3.16d; 99 before G3.13f
    # 49 before G3.13b, 52 before G3.13c, 56 before G3.16a, 58 before G3.16c, 64 before G3.17f, 67 before G3.16e
    # 76 since G3.13e, 78 since G3.17p, 82 since G3.13f, 84 since G3.17q; 99 since G3.16d (15 links reached the bar)
    assert pd.readouts.qualifying_link_count == 137  # G3.44-pd: +PACRG reaches the 2-paper bar; 136 before; G3.21a-d-i-t-d-a-a-c-a-a-a-c-a: +dysbiosis (#15, 35257836) and +tight junction (#16, 37271045), each a second sound paper; 134 before; G3.21a-d-i-t-d-a-a-c-a-a-a-c: +6 of the 8 links in (not dysbiosis or tight junction, 1 paper each); 128 before; G3.13o-b: +personality changes (2 papers); 127 before; G3.13o: +nigral gliosis; 126 before; G3.13n-e: +tremor -> cogwheel rigidity; 125 before; G3.13n-d: +mask-like facies, +trihexyphenidyl, +benztropine; 122 before; G3.13n-c: +ropinirole, +biperiden, +bradykinesia -> hypomimic face; 119 before; G3.13n-b: +the two convergence links; 117 before; G3.13n-a: +freezing -> frequent falls, +aggregation -> myoclonus; 115 before; G3.13n: +myoclonus; 114 before; G3.17t: VPS13C reaches the 2-paper bar; 113 before; 110 before G3.13i; 107 before G3.13g (dystonia, monotonic speech, visual hallucination); 99 before G3.17s
    assert pd.readouts.verdicts == {
        # 47 before PR 136's review; 48 before G3.16e; 53 before G3.13e; 53 after G3.17q
        # G3.16d: +12 of the reread links are established; PR 163's review keeps a paper's sound dissent beside its
        # support, so LRRK2 autophagy, intestinal tight junction and entacapone fall to unsupported (65 and 44 before)
        "established": 82,  # G3.21a-d-i-t-d-a-a-c-a-a-a-c-a: +dysbiosis (#15) and +tight junction (#16) off striatal dopamine, second sound paper each; 80 before; G3.21a-d-i-t-d-a-a-c-a-a-a-c: +the 6 links in at the bar; 74 before; study type other no longer weighs as a review: cabergoline to dopaminergic transmission falls to unsupported; 75 before; G3.13o: +nigral gliosis (4 papers); 74 before; G3.13n-e: +tremor -> cogwheel rigidity (4 papers); 73 before; G3.13n-d: +benztropine (4 papers); 72 before; G3.13n-c: +ropinirole (13 papers), +biperiden (3), +bradykinesia -> hypomimic face (3); 69 before; G3.13n-b: +impaired convergence -> diplopia (3 papers); 68 before; G3.13i: +neuronal loss; 62 before G3.17s
        "unsupported": 62,  # G3.44-pd: +PACRG (ER stress; 3 sound papers meet the bar but observational/in-vitro background quotes keep belief below established); 61 before; G3.21a-d-i-t-d-a-a-c-a-a-a-c-a: -dysbiosis (#15) and -tight junction (#16), each now established with a second sound paper; 63 before; G3.21a-d-i-t-d-a-a-c-a-a-a-c: +dysbiosis and tight junction off striatal dopamine (1 paper each); 61 before; cabergoline (study type other); 60 before; G3.13o-b: +personality changes (2 hedged reviews); 59 before; G3.13o: +loss of ambulation (1 paper); 58 before; G3.13n-f: -shuffling gait off hypokinesia (both quotes turned down); 59 before; G3.13n-e: +istradefylline (1 paper); 58 before; G3.13n-d: +mask-like facies, +trihexyphenidyl (2 papers each), +shuffling gait, +cogwheel rigidity (1 each); 54 before; G3.13n-c: -ropinirole, -biperiden (1 paper each before); 56 before; G3.13n-b: +circuit -> impaired convergence (2 papers); 55 before; G3.13n-a: +freezing -> frequent falls, +aggregation -> myoclonus (2 papers each); 53 before. G3.13n: +frequent falls (1 paper), +myoclonus (3 for, 1 against); 51 before. G3.18a: +cortical atrophy (1 paper, rendered at last); 50 before. G3.13i: +hyperactive bladder, +postural tremor; 47 before G3.17s; 41 before G3.16d (G3.16d's reread links that fell short of the bar stay unsupported)
        "contested": 4,  # G3.13g: +visual hallucination (20563819 against); 4 before G3.17s (FBXO7, 1 for and 1 against, now 5 for); GPNMB (G3.17q) stays contested
        "refuted": 0,
    }
    # G3.16d: +1 against (PP2A); PR 163's review: +3 (LRRK2 autophagy, intestinal tight junction and entacapone keep
    # the sound dissent of a paper that also supports them)
    assert pd.readouts.links_with_sound_quote_against == 20  # G3.21a-d-i-t-d-a-a-c-a-a-a-c: +enteric seeding to vagal propagation (43081068, no brain pathology in primates); 19 before; G3.13n: +myoclonus (17216651); 18 before; 17 before G3.13g; 16 before G3.17s (+TMEM175); 12 before G3.16d
    # G3.18a: Opus's study types reach the marks: 42824211, 42263400, 42572736, 42905881, 42921079 now human (+5)
    assert pd.readouts.human_evidence_count == 108  # G3.44-pd: +2 (26236009, 35076500 human; 29760428 in vitro); 106 before; G3.21a-d-i-t-d-a-a-c-a-a-a-c: +5 on the links in; 101 before; G3.43-d-d: -1 (35341012 ropinirole, retracted); 102 before; G3.13o-b: +1 (personality changes); 101 before; G3.13o: unchanged (the two observational quotes turned down in review); G3.13n-e: +2 cogwheel rigidity (7276968, 41038844); 99 before; G3.13n-d: +3 (42393353 mask-like facies; 39557871, 42764833 benztropine); 96 before; G3.13n-c: +4 (ropinirole, biperiden, hypomimia quotes); 92 before; G3.13n-b: +1 (41750213); 91 before; G3.13n-a: +2 (41772259, 41792827); 89 before; G3.13n: +5 (4 myoclonus, 1 frequent falls); 84 before; 79 before G3.18a's recheck fix; +1 cortical atrophy; 78 before; 76 before G3.13i; 72 before G3.13g; 65 before G3.16d
    # G3.16d +72 (the 15 reread links' sound quotes); PR 163's review: +3 dissents, -1 Slc10a4 quote; 373 before
    # G3.13g +6 (dystonia 1, monotonic speech 1, visual hallucination 4)
    # G3.13i +8 (hyperactive bladder 2, postural tremor 2, neuronal loss 4); G3.17t +2 VPS13C sound supports (37001140, 40211074)
    assert pd.readouts.evidence_count == 605  # G3.44-pd: +3 PACRG quotes (one per paper); 602 before; G3.21a-d-i-t-d-a-a-c-a-a-a-c-a: +1 dysbiosis (35257836, #15), +1 tight junction (37271045, #16); 600 before; G3.21a-d-i-t-d-a-a-c-a-a-a-c: +49 sound quotes on the 8 links in; 551 before; G3.43-d-d: -1 ropinirole (retracted); 552 before; G3.13o-b: +2 personality changes; 550 before; G3.13o: +4 nigral gliosis, +1 loss of ambulation; 545 before; G3.13n-f: -1 shuffling gait off hypokinesia (36590154 rejected); 546 before; G3.13n-e: +4 cogwheel rigidity, +1 istradefylline; 541 before; G3.13n-d: +2 mask-like facies, +1 shuffling gait, +1 cogwheel rigidity, +2 trihexyphenidyl, +4 benztropine; 531 before; G3.13n-c: +12 ropinirole, +2 biperiden, +3 hypomimic face; 514 before; G3.13n-b: +2 impaired convergence, +3 diplopia; 509 before; G3.13n-a: +2 frequent falls, +2 myoclonus; 505 before; G3.13n: +4 myoclonus, +1 frequent falls; 500 before; G3.16f: +1 independent REM paper (41548850); 499 before: G3.18a +1 cortical atrophy; 498 before; 496 before G3.17t; 488 before G3.13i; 482 before G3.13g; 447 before G3.17s

    # G3.10: rheumatoid arthritis. The model is the DisMech skeleton; steps join by DisMech name, symptoms and
    # genes by exact HPO and HGNC id. G3.10b adds step-to-symptom statements: anemia (cytokine production),
    # ACPA positivity (NET formation) and rheumatoid factor (B cell responses) have 2 papers. G3.8c joins 7 genes and
    # 30 treatments (drug entities match by CHEMBL.COMPOUND id, no mapping file). G3.10d (Opus rereads, Haiku checks,
    # Opus rechecks) joins 7 more symptoms and synovial hyperplasia (osteolysis); genes are now the lowest share.
    # G3.10c signs the 12 DisMech step-to-step links; chained onto the joined symptoms they put more steps on a derivation.
    # G3.8d places 10 more checklist genes on a step by their GO annotations (9 genes join, STAT4 among them) and joins
    # 3 more treatments; links with a first sound quote gain a statement (86 in all). G3.10f reads reviews for the
    # symptoms one paper short and adds cytokines to CRP and JAK/STAT to ESR: abnormal joint morphology, CRP (both
    # links) and synovitis join; on them destruction, cellular heterogeneity, JAK/STAT and the autoimmune response chain.
    # G3.8f adds the remaining 8 curated GO-placed genes and 4 second-step links (9 new genes join: 16 to 25 of 72, after the PR 112 review turned down CCR6 and PADI2 quotes;
    # genes stay the lowest share, just under symptoms 13 of 36). G3.8r hand-places 9 genes (steps 1, 8, 9) and an Opus
    # recheck joins IL23R and PADI2: genes 25 to 36 of 72, so symptoms (13 of 36) are now the lowest share.
    # G3.10e chains the 8 Felty infections onto neutropenia (symptom-to-symptom links); 4 join: symptoms 13 to 17 of 36.
    # G3.10h adds a second step for the 4 symptoms one paper short and seeds 3 papers found by one link into another:
    # joint swelling and limited mobility join (symptoms 17 to 19 of 36), so genes are the lowest. The landing review
    # turned down an intra-osseous nodule quote and an ESR quote with no direction, so nodules and ESR stayed at 1 paper.
    # G3.10i joined both (symptoms 19 to 21 of 36), so genes are the lowest again. C21-e-fa-d's recheck under the
    # rewritten meaning joins recurrent pneumonia (21 to 22 of 36); genes stay the lowest.
    # G3.8s-next seeds PMC sentence-search papers: CD226, CCL21, NCF2 and IL13 join, and RASGRP1, CD83 and FCRL3 are
    # placed by hand on step 1 and join (genes 41 to 48 of 72), level with symptoms (24 of 36).
    # G3.10j: swan neck off synovitis (a sign-to-sign link) and lymphadenopathy off B cell responses join
    # (symptoms 24 to 26 of 36), so genes are the lowest share alone.
    # G3.8s-next-a: BLK gains a second link, lowering the autoimmune response (Blk-knockout autoimmunity), and joins
    # (genes 48 to 49 of 72).
    # G3.21a-d-i-t-a-c: FLT3 placed by hand on step 2 (lowers cytokine production) from the mouse Flt3 row; joins on
    # 2 papers, 2 against (contested), so genes 49 to 50 of 72.
    ra = by_slug["rheumatoid_arthritis"]
    assert ra.has_model is True
    assert ra.all_checklists_imported is True
    assert ra.lowest_share == 55 / 72  # 50 / 72 before G3.8s-next-c (ANKRD55, SPRED2, ARID5B, MACIR on step 7, CCR6 meaning); 49 / 72 before G3.21a-d-i-t-a-c (FLT3 on step 2); 48 / 72 before G3.8s-next-a (BLK on step 1); genes alone since G3.10j (symptoms 28 / 36 since G3.10j-a; 26 / 36 before); genes and symptoms (24 / 36) level since G3.8s-next; 41 / 72 before; genes since G3.10i; symptoms 19/36 before, since G3.8s (genes 36->41 of 72)
    in_model = {
        k: len(c.covered_items) + len(c.mapped_uncovered_items) for k, c in ra.checklists.items()
    }
    assert {k: (c.covered, c.total) for k, c in ra.checklists.items()} == {
        "symptoms": (28, 36),  # G3.10j-a: abnormal lymphocyte morphology (autoimmune response) and splenomegaly (B cells); 26 before, G3.10j: swan neck (synovitis) and lymphadenopathy (B cells); 24 before, G3.30a-remaining-next: arthralgia off arthritis (2nd paper 42842145); 23 before, G3.30a (remaining diseases): fatigue off anaemia; 22 before, recurrent pneumonia joins on C21-e-fa-d's recheck (39768896); 21 before, 19 before G3.10i (nodules, ESR), 17 before G3.10h, 13 before G3.10e; D6: psoriasis-related JIA's own signs off
        "genes": (55, 72),  # 50 before G3.8s-next-c (ANKRD55, SPRED2, ARID5B, MACIR, CCR6); 49 before G3.21a-d-i-t-a-c (FLT3); 48 before G3.8s-next-a (BLK); 41 before G3.8s-next (CD226, CCL21, NCF2, IL13, RASGRP1, CD83, FCRL3); 36 before G3.8s (TAGAP, UBASH3A, PLCL2, TNFSF15, LBH), 25 before G3.8r
        "treatments": (26, 33),  # D6: 22 drugs resting on a DailyMed label alone off, 7 of them joined
        "steps": (13, 16),
    }
    assert ra.checklists["symptoms"].unfiltered_total == 50
    assert in_model == {"symptoms": 34, "genes": 56, "treatments": 33, "steps": 16}  # genes 53 before G3.8s-next-c placed ANKRD55, SPRED2, ARID5B; 52 before G3.21a-d-i-t-a-c placed FLT3; symptoms 32 before G3.10j-a (splenomegaly, abnormal lymphocyte morphology); genes 49 before G3.8s-next placed RASGRP1, CD83 and FCRL3; 39 before G3.8s placed 10
    assert ra.readouts is not None
    # 16 symptom statements (5 G3.10b, 11 more G3.10d), 46 gene or treatment statements (G3.8c), 10 step statements
    # (G3.10c, all at the bar), 2 symptom statements (G3.10f), plus G3.8d and G3.8f gene/treatment statements (99 in all),
    # plus G3.8r's 9 hand-placed genes (108), plus G3.10e's 6 Felty infections with a sound quote (114), plus G3.10h's
    # 3 second-step symptom statements (117).
    # Skeleton's `UnsignedLink.statement` is a function, not a link.
    # G3.8s adds 9 gene statements with a sound quote (BLK, CCL21, CD226, NCF2, TAGAP, UBASH3A, PLCL2, TNFSF15, LBH;
    # CLNK's one quote is not sound, so no statement), so statement_count 117 -> 126 and qualifying links 100 -> 105
    # (5 of the 10 new links meet the 2-quote bar).
    # G3.10i's landing audit took chronic otitis media's one quote off (acute otitis media, the parent term, D5), so
    # its statement goes: 126 -> 125.
    assert ra.readouts.statement_count == 142  # 138 before G3.8s-next-c (ANKRD55, SPRED2, ARID5B, MACIR on step 7); 137 before G3.21a-d-i-t-a-c (FLT3); 136 before G3.8s-next-a (BLK lowers the autoimmune response); 133 before G3.10j-a (autoimmune -> abnormal lymphocytes, B cells -> splenomegaly, LGL -> splenomegaly); 131 before G3.10j (synovitis -> swan neck, B cells -> lymphadenopathy); 127 before G3.8s-next (IL13, RASGRP1, CD83, FCRL3); 125 before G3.30a (anaemia -> fatigue, arthritis -> arthralgia); 126 before G3.10i, 117 before G3.8s, 114 before G3.10h; 99 before G3.8r
    assert ra.readouts.qualifying_link_count == 129  # G3.43-d-a-a-a: B cell and plasma cell responses -> subcutaneous nodule gains its second sound paper (37123690); 128 before; 123 before G3.8s-next-c (4 new gene links and CCR6); 122 before G3.21a-d-i-t-a-c (FLT3); 121 before G3.8s-next-a (BLK); 119 before G3.10j-a (2 symptom links; LGL -> splenomegaly has 1 paper); 117 before G3.10j (2 symptom links); 110 before G3.8s-next (7 gene links); 109 before G3.30a-remaining-next (arthritis -> arthralgia); 108 before G3.30a (anaemia -> fatigue); 107 before C21-e-fa-d (recurrent pneumonia), 105 before G3.10i (nodules, ESR), 100 before G3.8s, 98 before G3.10h; 82 before G3.8r
    assert ra.readouts.unsigned_link_count == 12

    # G3.1b filled MS from DisMech phenotypes and Open Targets genes.
    ms = by_slug["multiple_sclerosis"]
    assert ms.checklists["symptoms"].total == 22
    assert ms.checklists["genes"].total == 15
    assert ms.checklists["treatments"].total == 27  # D6: 4 DailyMed-only drugs off
    assert ms.all_checklists_imported is True

    # `no_good_import` checklists must be reported as "no checklist", never 0 or 100.
    # Tuberculosis has no gene at Open Targets genetic_association >= 0.7.
    tb = by_slug["tuberculosis"]
    assert tb.checklists["genes"].status == "no_checklist"
    assert tb.checklists["genes"].share is None
    assert tb.all_checklists_imported is False

    rendered = format_report(report)
    assert "no checklist" in rendered
    assert "G3 headline: 0/10 large diseases at >= 90%, 5/100 small diseases at >= 90%" in rendered


def _write_synthetic_repo(
    root: Path,
    *,
    support_pmids_per_link: list[int],
    missing_genes_checklist: bool = False,
) -> None:
    """Create a minimal synthetic repo with one large and one small disease."""
    (root / "lakefile.toml").write_text(
        'name = "BioLean"\n'
        'defaultTargets = ["BioLeanLib"]\n\n'
        "[[lean_lib]]\n"
        'name = "BioLeanLib"\n'
        'roots = ["BioLean.TestDisease"]\n',
        encoding="utf-8",
    )

    ev_lines = ",\n".join(
        f'    {{ pmid := {p}, year := 2020, kind := .mechanistic, polarity := .supports, note := "Quote from {p}." }}'
        for p in support_pmids_per_link
    )
    (root / "BioLean").mkdir(parents=True, exist_ok=True)
    (root / "BioLean" / "TestDisease.lean").write_text(
        f"""import BioLean
namespace BioLean.TestDisease
open Derivation

def g1 : Entity .gene := ⟨"HGNC:1001", "GENE1"⟩
def stepA : Entity .process := ⟨"GO:0000001", "step A"⟩
def sym1 : Entity .phenotype := ⟨"HP:0000001", "Symptom 1"⟩
def drug1 : Entity .chemical := ⟨"CHEBI:12345", "Drug 1"⟩

def gene_step : Statement where
  id := "gene_step"
  text := "gene1 affects stepA"
  claim := .effect g1 .neg (.process stepA)
  evidence := [
{ev_lines}
  ]

def step_sym : Statement where
  id := "step_sym"
  text := "stepA affects sym1"
  claim := .effect stepA .neg (.phenotype sym1)
  evidence := [
{ev_lines}
  ]

def drug_step : Statement where
  id := "drug_step"
  text := "drug1 activates stepA"
  claim := .effect drug1 .pos (.process stepA)
  evidence := [
{ev_lines}
  ]

def toSym : Derivation (.effect g1 .pos (.phenotype sym1)) :=
  viaProcess (lit gene_step) (lit step_sym)

end BioLean.TestDisease
""",
        encoding="utf-8",
    )

    ddir = root / "data" / "diseases"
    chk = ddir / "checklists" / "demo"
    maps = ddir / "mappings"
    chk.mkdir(parents=True, exist_ok=True)
    maps.mkdir(parents=True, exist_ok=True)

    (ddir / "large.tsv").write_text(
        "slug\tname\tmondo_id\tmondo_label\tmesh_id\tdismech_file\tdismech_mondo_id\tdismech_match\n"
        "demo\tDemo Large\tMONDO:0000001\tdemo\tMESH:D000001\tDemo.yaml\tMONDO:0000001\texact\n",
        encoding="utf-8",
    )
    (ddir / "small.tsv").write_text(
        "slug\tname\tmondo_id\tmondo_label\tcategory\tdismech_file\tcausal_gene\thpo_symptom_count\n"
        "demo_small\tDemo Small\tMONDO:0000002\tdemo small\tsingle_gene_dismech\tDemo.yaml\tGENE1\t1\n",
        encoding="utf-8",
    )

    (chk / "symptoms.tsv").write_text(
        "hpo_id\thpo_label\tdatabase_id\tdisease_name\tmatch_scope\tmondo_id\tfrequency\tonset\tevidence\treference\n"
        "HP:0000001\tSymptom 1\tOMIM:1\tdemo\texact\tMONDO:0000001\tHP:0040281\t\tPCS\tPMID:1\n",
        encoding="utf-8",
    )
    (chk / "genes.tsv").write_text(
        "gene_symbol\thgnc_id\tmondo_id\tdisease_title\tmatch_scope\tclassification\tmoi\tsources\tsubmitters\n"
        + ("" if missing_genes_checklist else "GENE1\tHGNC:1001\tMONDO:0000001\tdemo\texact\tDefinitive\tAD\tGenCC\tGenCC\n"),
        encoding="utf-8",
    )
    (chk / "treatments.tsv").write_text(
        "parent_molecule_chembl_id\tmolecule_name\tmax_phase_for_ind\tmesh_id\tmesh_heading\tefo_id\tref_types\trefs\n"
        "CHEMBL999\tDRUG1\t4.0\tMESH:D000001\tdemo\tMONDO:0000001\tFDA\tFDA:1\n",
        encoding="utf-8",
    )
    (chk / "steps.tsv").write_text(
        "step_index\tname\tbiological_scale\tcell_types\tlocations\tbiological_processes\tdownstream_targets\tdismech_file\tdismech_match\n"
        "1\tStep A\tCELLULAR\t\t\tGO:0000001|step A\tSymptom 1\tDemo.yaml\texact\n",
        encoding="utf-8",
    )
    (maps / "demo.tsv").write_text(
        "checklist\titem_id\titem_label\tlean_entity\tlean_curie\tnote\n"
        "steps\t1\tStep A\tstepA\tGO:0000001\tstep mapping\n"
        "treatments\tCHEMBL999\tDRUG1\tdrug1\tCHEBI:12345\tdrug mapping\n",
        encoding="utf-8",
    )

    genes_meta = (
        {"path": "data/diseases/checklists/demo/genes.tsv", "status": "no_good_import"}
        if missing_genes_checklist
        else {"path": "data/diseases/checklists/demo/genes.tsv", "status": "imported"}
    )
    chk_entry = {
        "name": "Demo",
        "mondo_id": "MONDO:0000001",
        "symptoms": {"path": "data/diseases/checklists/demo/symptoms.tsv", "status": "imported"},
        "genes": genes_meta,
        "treatments": {"path": "data/diseases/checklists/demo/treatments.tsv", "status": "imported"},
        "steps": {"path": "data/diseases/checklists/demo/steps.tsv", "status": "imported"},
    }
    manifest = {
        "lists": {
            "large": {"path": "data/diseases/large.tsv", "count": 1},
            "small": {"path": "data/diseases/small.tsv", "count": 1},
        },
        "checklists": {"demo": chk_entry, "demo_small": chk_entry},
    }
    (ddir / "manifest.json").write_text(json.dumps(manifest), encoding="utf-8")
    models = {
        "models": {
            "demo": {
                "lean_modules": ["BioLean.TestDisease"],
                "mapping_file": "data/diseases/mappings/demo.tsv",
            },
            "demo_small": {
                "lean_modules": ["BioLean.TestDisease"],
                "mapping_file": "data/diseases/mappings/demo.tsv",
            },
        }
    }
    (ddir / "lean_models.json").write_text(json.dumps(models), encoding="utf-8")


def test_quote_bar_distinguishes_large_and_small_and_distinct_papers(tmp_path: Path) -> None:
    # Two quotes from the SAME paper (PMID 111 twice): counts as 1 paper!
    # Should fail large (>= 2) and pass small (>= 1).
    _write_synthetic_repo(tmp_path, support_pmids_per_link=[111, 111])
    report_dup = compute_g3_report(repo_root=tmp_path)
    assert report_dup.large_at_90 == 0
    assert report_dup.small_at_90 == 1
    assert report_dup.large_diseases[0].lowest_share == 0.0
    assert report_dup.small_diseases[0].lowest_share == 1.0

    # Two quotes from DIFFERENT papers (PMID 111 and 222): passes both large and small!
    _write_synthetic_repo(tmp_path, support_pmids_per_link=[111, 222])
    report_two = compute_g3_report(repo_root=tmp_path)
    assert report_two.large_at_90 == 1
    assert report_two.small_at_90 == 1
    assert report_two.large_diseases[0].lowest_share == 1.0


def test_no_good_import_blocks_headline_and_is_not_zero_or_100(tmp_path: Path) -> None:
    _write_synthetic_repo(
        tmp_path, support_pmids_per_link=[111, 222], missing_genes_checklist=True
    )
    report = compute_g3_report(repo_root=tmp_path)
    d = report.large_diseases[0]
    assert d.checklists["genes"].status == "no_checklist"
    assert d.checklists["genes"].share is None
    assert d.checklists["symptoms"].share == 1.0
    assert d.checklists["treatments"].share == 1.0
    assert d.checklists["steps"].share == 1.0
    assert d.all_checklists_imported is False
    assert d.meets_headline is False
    assert report.large_at_90 == 0


def test_gene_joined_only_to_a_sign_is_beside_not_covered(tmp_path: Path) -> None:
    # D1 (G3.45): a gene joins through a step it acts on. A gene whose only derivation runs straight to a
    # checklist sign is reported beside the genes share, not in it.
    _write_synthetic_repo(tmp_path, support_pmids_per_link=[111, 222])
    lean = tmp_path / "BioLean" / "TestDisease.lean"
    src = lean.read_text(encoding="utf-8")
    step_sym = src[src.index("def step_sym") : src.index("def drug_step")]
    gene_sym = (
        step_sym.replace("step_sym", "gene_sym")
        .replace("stepA affects", "gene1 affects")
        .replace(".effect stepA .neg", ".effect g1 .pos")
    )
    src = src.replace(
        "def toSym : Derivation (.effect g1 .pos (.phenotype sym1)) :=\n  viaProcess (lit gene_step) (lit step_sym)",
        gene_sym + "def toSym : Derivation (.effect g1 .pos (.phenotype sym1)) :=\n  lit gene_sym",
    )
    lean.write_text(src, encoding="utf-8")
    genes = compute_g3_report(repo_root=tmp_path).large_diseases[0].checklists["genes"]
    assert genes.covered == 0
    assert genes.beside_items == ["GENE1 (HGNC:1001)"]
    assert genes.mapped_uncovered_items == ["GENE1 (HGNC:1001)"]

    # The fixture's own route, gene -> step -> sign, covers the gene and puts nothing beside.
    _write_synthetic_repo(tmp_path, support_pmids_per_link=[111, 222])
    genes = compute_g3_report(repo_root=tmp_path).large_diseases[0].checklists["genes"]
    assert genes.covered == 1
    assert genes.beside_items == []


def test_drug_lowering_a_symptom_does_not_cover_it(tmp_path: Path) -> None:
    # G3.21a-d-i-t-d-b-b-c: drug1 raises step A, which lowers symptom 1, so the drug lowers the symptom. That joins
    # the drug (treatments) but is a treatment effect: it covers neither the symptom nor the step on the way.
    _write_synthetic_repo(tmp_path, support_pmids_per_link=[111, 222])
    lean = tmp_path / "BioLean" / "TestDisease.lean"
    # drug1 keeps its CHEBI curie: the treatments mapping row alone marks it a drug.
    src = lean.read_text(encoding="utf-8").replace(
        "def toSym : Derivation (.effect g1 .pos (.phenotype sym1)) :=\n  viaProcess (lit gene_step) (lit step_sym)",
        "def toSym : Derivation (.effect drug1 .neg (.phenotype sym1)) :=\n  viaProcess (lit drug_step) (lit step_sym)",
    )
    lean.write_text(src, encoding="utf-8")
    d = compute_g3_report(repo_root=tmp_path).large_diseases[0].checklists
    assert d["treatments"].covered == 1
    assert d["symptoms"].covered == 0
    assert d["steps"].covered == 0


def test_uncompiled_module_rejected(tmp_path: Path) -> None:
    _write_synthetic_repo(tmp_path, support_pmids_per_link=[111, 222])
    with pytest.raises(ValueError, match="not in lakefile.toml"):
        load_lean_disease_model(["BioLean.NotInLakefile"], repo_root=tmp_path)


def test_cli_json_and_filter(capsys: pytest.CaptureFixture[str]) -> None:
    rc = main(["--disease", "parkinsons", "--json"])
    assert rc == 0
    payload = json.loads(capsys.readouterr().out)
    assert payload["large_at_90"] == 0
    assert payload["large_total"] == 10
    assert len(payload["large_diseases"]) == 1
    assert payload["large_diseases"][0]["slug"] == "parkinsons"

    rc_bad = main(["--disease", "nonexistent_slug"])
    assert rc_bad == 1


def test_cli_uv_run_entrypoint() -> None:
    proc = subprocess.run(
        [sys.executable, str(REPO_ROOT / "scripts/coverage/g3.py"), "--disease", "parkinsons"],
        capture_output=True,
        text=True,
        check=False,
    )
    assert proc.returncode == 0
    assert "parkinsons" in proc.stdout
    assert "70.7% (41/58)" in proc.stdout
    assert "92.1% (35/38)" in proc.stdout


def _stmt(
    name: str, kind: str, agent: str, target: str, target_kind: str = "phenotype", sign: str = "pos"
) -> LeanStatement:
    return LeanStatement(name, name, "", LeanClaim(kind, agent, target, target_kind, sign), [], "M")


def _branch(*links: tuple[str, str, str]) -> LeanDerivationBranch:
    """A branch along `links` = (statement name, agent, target)."""
    return LeanDerivationBranch(
        start_entity=links[0][1],
        end_entity=links[-1][2],
        end_target_kind="phenotype",
        axioms=[n for n, _, _ in links],
        nodes={e for _, a, t in links for e in (a, t)},
    )


def test_step_symptom_reached_rule() -> None:
    # G3.15ad-b: a checklist symptom that is a skeleton step joins when a sound effect link reaches the step.
    stmts = {
        "up_step": _stmt("up_step", "effect", "s_up", "s_step"),
        "step_sym": _stmt("step_sym", "effect", "s_step", "p_sym"),
        "gene_step": _stmt("gene_step", "effect", "g_gene", "s_first"),
        "drug_step": _stmt("drug_step", "effect", "drug", "s_drugged", sign="neg"),
        "drug_causes": _stmt("drug_causes", "effect", "drug", "s_caused"),
        "isa_step": _stmt("isa_step", "rel", "p_kind", "s_kindof", "isA"),
        "kindof_sym": _stmt("kindof_sym", "effect", "s_kindof", "p_sym"),
    }
    mid = _branch(("up_step", "s_up", "s_step"), ("step_sym", "s_step", "p_sym"))
    first = _branch(("gene_step", "g_gene", "s_first"))
    drugged = _branch(("drug_step", "drug", "s_drugged"))
    caused = _branch(("drug_causes", "drug", "s_caused"))
    isa = _branch(("isa_step", "p_kind", "s_kindof"), ("kindof_sym", "s_kindof", "p_sym"))
    branches = [mid, first, drugged, caused, isa]
    drugs = {"drug"}
    assert step_symptom_reached("s_step", branches, stmts, drugs)  # mid-chain, a sound link into it
    assert step_symptom_reached("s_first", branches, stmts, drugs)  # first step, by its joined gene
    assert not step_symptom_reached("s_up", branches, stmts, drugs)  # only ever a branch start
    assert not step_symptom_reached("s_drugged", branches, stmts, drugs)  # a drug lowering it is no sign it occurs
    assert step_symptom_reached("s_caused", branches, stmts, drugs)  # a drug causing it, on one link (shows_symptom)
    assert not step_symptom_reached("s_kindof", branches, stmts, drugs)  # reached only by isA, not an effect
    assert not step_symptom_reached("s_step", [], stmts, drugs)  # no qualifying branch at all


def test_shows_symptom_rule() -> None:
    # G3.21a-d-i-t-d-b-b-c: a drug shows a symptom only as one link that raises it (levodopa raises dyskinesia).
    stmts = {s.name: s for s in [
        _stmt("causes", "effect", "drug", "p_sym"),
        _stmt("treats", "effect", "drug", "p_sym", sign="neg"),
        _stmt("lowers_x", "effect", "drug", "p_x", sign="neg"),
        _stmt("x_raises", "effect", "p_x", "p_sym"),
        _stmt("x_lowers", "effect", "p_x", "p_sym", sign="neg"),
        _stmt("is_a", "rel", "drug", "p_sym", "isA"),
        _stmt("restores", "effect", "drug", "s_deficiency", "activity"),
        _stmt("gene_lowers", "effect", "g_gene", "p_sym", sign="neg"),
    ]}
    drugs = {"drug"}
    assert shows_symptom(_branch(("causes", "drug", "p_sym")), stmts, drugs)
    assert not shows_symptom(_branch(("treats", "drug", "p_sym")), stmts, drugs)  # a treatment effect
    # insulin lowers insulin deficiency, which raises polyphagia: the drug lowers it, read through the model
    assert not shows_symptom(_branch(("lowers_x", "drug", "p_x"), ("x_raises", "p_x", "p_sym")), stmts, drugs)
    # raises at the end of two links, yet no quote names the drug and the symptom (dasiglucagon -> polyuria)
    raising_chain = _branch(("lowers_x", "drug", "p_x"), ("x_lowers", "p_x", "p_sym"))
    assert not shows_symptom(raising_chain, stmts, drugs)
    assert not shows_symptom(_branch(("is_a", "drug", "p_sym")), stmts, drugs)  # not an effect link
    assert not shows_symptom(_branch(("restores", "drug", "s_deficiency")), stmts, drugs)  # enzyme replacement
    assert shows_symptom(_branch(("gene_lowers", "g_gene", "p_sym")), stmts, drugs)  # any sign from a non-drug
    assert shows_symptom(raising_chain, stmts, set())  # only a drug start is read this way


def test_sound_link_reaches_rule() -> None:
    # G3.21a-d-i-t-d-a-a-c-a-a-a: a step is reached by an effect link at the quote bar, not from a drug.
    def quoted(name: str, agent: str, target: str, papers: int, kind: str = "effect") -> LeanStatement:
        st = _stmt(name, kind, agent, target, "isA" if kind == "rel" else "phenotype")
        st.evidence = [LeanEvidence(pmid, 2020, "observational", "supports", "a quote") for pmid in range(1, papers + 1)]
        return st

    stmts = {s.name: s for s in [
        quoted("two", "s_a", "s_two", 2),
        quoted("one", "s_a", "s_one", 1),
        quoted("drug", "drug", "s_drugged", 5),
        quoted("isa", "s_a", "s_kind", 5, kind="rel"),
    ]}
    assert sound_link_reaches({"s_two"}, stmts, 2, {"drug"})
    assert not sound_link_reaches({"s_one"}, stmts, 2, {"drug"})  # under the large-disease bar
    assert sound_link_reaches({"s_one"}, stmts, 1, {"drug"})  # at the small-disease bar
    assert not sound_link_reaches({"s_drugged"}, stmts, 1, {"drug"})  # a drug's link is no sign the step occurs
    assert not sound_link_reaches({"s_kind"}, stmts, 1, {"drug"})  # isA is not an effect link
    assert not sound_link_reaches({"s_a"}, stmts, 1, {"drug"})  # only ever an agent
    inner = {"in": quoted("in", "s_x", "s_y", 5)}
    assert not sound_link_reaches({"s_x", "s_y"}, inner, 1, set())  # a link inside the step does not reach it
    assert sound_link_reaches({"s_y"}, inner, 1, set())


def test_parse_skeleton_step_links() -> None:
    links = """def links : List UnsignedLink := [
  { id := "a__b", agent := s_a, target := .process s_b, targetKind := .step, linkType := "DIRECT" },
  { id := "b__sym", agent := s_b, target := .phenotype p_sym, targetKind := .symptom }]"""
    _, n_links, step_links = _parse_skeleton([("links", links)], {})
    assert (n_links, step_links) == (2, [("s_a", "s_b")])


def test_real_repo_unlinked_covered_steps(capsys: pytest.CaptureFixture[str]) -> None:
    # G3.21a-d-i-t-d-a-a-c-a-a: Huntington's #7 is covered on two sound links out, while its one DisMech link in
    # (from juvenile-range CAG expansion) has no sound quote. It is reported beside the share, not taken from it.
    report = compute_g3_report(repo_root=REPO_ROOT, disease_filter="huntington_disease")
    steps = report.small_diseases[0].checklists["steps"]
    assert "#7 Highly Expanded Pediatric HD Cerebral Hypometabolic State" in steps.covered_items
    assert "#7 Highly Expanded Pediatric HD Cerebral Hypometabolic State" in steps.unlinked_items
    assert "#1 HTT CAG Repeat Expansion" not in steps.unlinked_items  # a DisMech root
    assert set(steps.unlinked_items) <= set(steps.covered_items)
    assert steps.covered == 17  # the default figure keeps them
    assert main(["--unlinked-steps"]) == 0
    out = capsys.readouterr().out
    assert "huntington_disease" in out and "57.1% (12/21)" in out
    assert "G3 at 90 or more, now -> strict:" in out


def test_real_repo_unlinked_steps_parkinsons() -> None:
    # PR 598 review: program 12's Parkinson's model does not import its DisMech skeleton, so the step links are
    # read from `skeleton_module` by step name. #10 has a DisMech link in from neuroinflammation and none stated.
    report = compute_g3_report(repo_root=REPO_ROOT, disease_filter="parkinsons")
    steps = report.large_diseases[0].checklists["steps"]
    # G3.21a-d-i-t-d-a-a-c-a-a-a-c-a: #15 (35257836) and #16 (37271045) each gained a second sound paper; 2 of the 10 are left.
    assert steps.unlinked_items == [
        "#21 Loss of Descending Drive to Inhibitory Premotor Neurons",  # parent pontine pathology: 0 (G3.16c)
        "#34 Pharyngeal Peripheral Nerve Alpha-Synuclein Pathology",  # parent alpha-synuclein aggregation: not searched
    ]
    assert not any(item.startswith("#1 ") for item in steps.unlinked_items)  # a DisMech root
    assert set(steps.unlinked_items) <= set(steps.covered_items)


def test_real_repo_unlinked_steps_ahus_cf(capsys: pytest.CaptureFixture[str]) -> None:
    # G3.21a-d-i-t-d-a-a-c-a-a-a-b: aHUS #7 and #8 (from platelet aggregation) and cystic fibrosis #9 (from CFTR
    # dysfunction) each have a sound link in, so both stay at 90 under the strict rule.
    for disease in ("atypical_hemolytic_uremic_syndrome", "cystic_fibrosis"):
        report = compute_g3_report(repo_root=REPO_ROOT, disease_filter=disease)
        assert report.small_diseases[0].checklists["steps"].unlinked_items == []
    assert main(["--unlinked-steps"]) == 0
    assert "small 5 -> 5 of 100" in capsys.readouterr().out  # 4 before G3.15z-c (cystinosis)


def test_drop_unreached_sign_branches() -> None:
    # G3.23-b-b: a branch from a sign counts only when that sign is reached, transitively, from a step.
    ents = {
        n: LeanEntity(n, k, "CHEMBL1" if n == "drug" else "X:" + n, n, "M")
        for n, k in [("s_step", "phenotype"), ("g_gene", "gene"), ("p_a", "phenotype"), ("p_b", "phenotype"),
                     ("p_c", "phenotype"), ("p_lone", "phenotype"), ("p_sym", "phenotype"), ("drug", "chemical"),
                     ("p_treated", "phenotype")]
    }
    seed = _branch(("g_s", "g_gene", "s_step"), ("s_a", "s_step", "p_a"))
    a_b = _branch(("a_b", "p_a", "p_b"))  # p_a is reached by the seed
    b_c = _branch(("b_c", "p_b", "p_c"))  # p_b only once a_b is kept: the rule runs to a fixed point
    step_sym = _branch(("s_sym", "s_step", "p_sym"))  # a step is never a sign
    lone = _branch(("lone_sym", "p_lone", "p_sym"))  # nothing reaches p_lone (Gaucher: decreased fetal movement)
    drugged = _branch(("d_t", "drug", "p_treated"))  # kept, but a drug reaches nothing
    treated = _branch(("t_sym", "p_treated", "p_sym"))
    branches = [b_c, lone, seed, a_b, step_sym, drugged, treated]
    kept = drop_unreached_sign_branches(branches, ents, {"s_step"}, {"drug"})
    assert kept == [b_c, seed, a_b, step_sym, drugged]  # input order kept
    assert drop_unreached_sign_branches([lone], ents, {"p_lone"}, set()) == [lone]  # a step-alias is a step


def test_real_repo_gaucher_fetal_movement_hub_reached() -> None:
    # G3.23-b-b: decreased fetal movement -> arthrogryposis is sound, but it joins only once a sound link reaches
    # decreased fetal movement (55 of 147 then). G3.23-b-a: neuronal dysfunction and loss -> decreased fetal movement
    # is sound (27364156), so the hub, arthrogryposis, high palate and thoracic hypoplasia join (59 of 147).
    report = compute_g3_report(repo_root=REPO_ROOT)
    g = {d.slug: d for d in report.large_diseases + report.small_diseases}["gaucher_disease"].checklists["symptoms"]
    for item in ("HP:0001558 (Decreased fetal movement)", "HP:0002804 (Arthrogryposis multiplex congenita)",
                 "HP:0000218 (High palate)", "HP:0005257 (Thoracic hypoplasia)"):
        assert item in g.covered_items
    assert (g.covered, g.total) == (74, 147)  # 59 before G3.30a-gaucher-next, 63 before -a, 65 before -b, 67 before -c,
    # 70 before -e, 71 before G3.31-a-b-a-gaucher, 75 before G3.17g-a-next-2-ms-genes-c-next-b-a (progressive spasticity
    # lost its one quote, and with it gait disturbance and flexion contracture), 73 before G3.31-a-b-a-gaucher-a


def test_real_repo_gaucher_semmed_unplaced_signs_join() -> None:
    # G3.31-a-b-a-gaucher: four unplaced signs SemMedDB proposed join off joined signs through HAND entries (dementia
    # off cerebral atrophy, apnea off seizures, cough and anorexia off dysphagia); respiratory distress found only ARDS.
    report = compute_g3_report(repo_root=REPO_ROOT)
    g = {d.slug: d for d in report.large_diseases + report.small_diseases}["gaucher_disease"].checklists["symptoms"]
    for item in ("HP:0000726 (Dementia)", "HP:0002104 (Apnea)", "HP:0012735 (Cough)", "HP:0002039 (Anorexia)"):
        assert item in g.covered_items
    assert "HP:0002098 (Respiratory distress)" not in g.covered_items


def test_real_repo_gaucher_growth_delay_joins() -> None:
    # G3.31-a-b-a-gaucher-a: growth delay joins off feeding difficulties and anaemia (HAND), both on sentence-search
    # and SemMedDB seeds; every kept quote is about another disease (G3.15s).
    report = compute_g3_report(repo_root=REPO_ROOT)
    g = {d.slug: d for d in report.large_diseases + report.small_diseases}["gaucher_disease"].checklists["symptoms"]
    assert "HP:0001510 (Growth delay)" in g.covered_items


def test_real_repo_gaucher_microcephaly_joins_esotropia_does_not() -> None:
    # G3.30a-gaucher-next-e: microcephaly joins off neuronal dysfunction and loss on sentence-search seeds; esotropia's
    # one sound quote (31727115, abducens motoneuron "affection") is a lead turn-down.
    report = compute_g3_report(repo_root=REPO_ROOT)
    g = {d.slug: d for d in report.large_diseases + report.small_diseases}["gaucher_disease"].checklists["symptoms"]
    assert "HP:0000252 (Microcephaly)" in g.covered_items
    assert "HP:0000565 (Esotropia)" not in g.covered_items


def test_real_repo_gaucher_short_sign_links_join() -> None:
    # G3.30a-gaucher-next: four sign-to-sign links on sentence-search seeds; failure to thrive through a hand link in
    # the skeleton links file whose agent, feeding difficulties, is a placed checklist term (SymptomEntities import).
    report = compute_g3_report(repo_root=REPO_ROOT)
    g = {d.slug: d for d in report.large_diseases + report.small_diseases}["gaucher_disease"].checklists["symptoms"]
    # Flexion contracture's spasticity link left with G3.17g-a-next-2-ms-genes-c-next-b-a: the spasticity it hangs off
    # is progressive spasticity, whose one quote names no progression.
    for item in ("HP:0001640 (Cardiomegaly)", "HP:0002205 (Recurrent respiratory infections)",
                 "HP:0001508 (Failure to thrive)"):
        assert item in g.covered_items
    assert "HP:0001371 (Flexion contracture)" not in g.covered_items


def test_real_repo_gaucher_hepatosplenomegaly_and_body_weight_join() -> None:
    # G3.30a-gaucher-next-a: hepatosplenomegaly off its infiltration placement on Gaucher sentence-search seeds (no
    # parent-child ruling needed), and decreased body weight through a HAND link off the joined feeding difficulties.
    report = compute_g3_report(repo_root=REPO_ROOT)
    g = {d.slug: d for d in report.large_diseases + report.small_diseases}["gaucher_disease"].checklists["symptoms"]
    for item in ("HP:0001433 (Hepatosplenomegaly)", "HP:0004325 (Decreased body weight)"):
        assert item in g.covered_items


def test_real_repo_gaucher_purpura_and_coagulation_join() -> None:
    # G3.30a-gaucher-next-b: purpura off thrombocytopenia and abnormality of coagulation off visceral
    # reticuloendothelial infiltration join on sentence-search seeds; raised AST does not (no sound sentence).
    report = compute_g3_report(repo_root=REPO_ROOT)
    g = {d.slug: d for d in report.large_diseases + report.small_diseases}["gaucher_disease"].checklists["symptoms"]
    for item in ("HP:0000979 (Purpura)", "HP:0001928 (Abnormality of coagulation)"):
        assert item in g.covered_items
    assert not any(i.startswith("HP:0031956 ") for i in g.covered_items)


def test_real_repo_gaucher_gaze_palsy_atrophy_and_immunoglobulin_join() -> None:
    # G3.30a-gaucher-next-c: supranuclear gaze palsy and cerebral atrophy off neuronal dysfunction and loss (general and
    # other-disease sentences), and increased circulating immunoglobulin off lysolipid-reactive B-cell stimulation (two
    # Gaucher papers); that sound link out of step 18 also reaches the step (steps 18 to 19 of 21).
    report = compute_g3_report(repo_root=REPO_ROOT)
    d = {d.slug: d for d in report.large_diseases + report.small_diseases}["gaucher_disease"]
    for item in ("HP:0000605 (Supranuclear gaze palsy)", "HP:0002059 (Cerebral atrophy)",
                 "HP:0010702 (Increased circulating immunoglobulin concentration)"):
        assert item in d.checklists["symptoms"].covered_items
    assert "#18 Lysolipid-Reactive B-Cell Stimulation" in d.checklists["steps"].covered_items


def test_real_repo_symptoms_that_are_skeleton_steps() -> None:
    # G3.15ad-b (cystic fibrosis) and G3.15ad-a-fabry: hand mapping rows send these checklist symptoms to the
    # skeleton step that is the symptom; each joins because a sound link reaches the step.
    report = compute_g3_report(repo_root=REPO_ROOT)
    small = {d.slug: d for d in report.small_diseases}
    cf = small["cystic_fibrosis"].checklists["symptoms"]
    for item in ("HP:0002110 (Bronchiectasis)", "HP:0001738 (Exocrine pancreatic insufficiency)", "HP:0002024 (Malabsorption)",
                 "HP:0012873 (Absent vas deferens)",  # since G3.12r-d
                 "HP:0006536 (Airway obstruction)"):  # G3.12r-e: mucus plugging -> small-airway obstruction is sound
        assert item in cf.covered_items
    assert "HP:0002150 (Hypercalciuria)" in cf.covered_items  # G3.12r-q: hand link off CF bone disease
    for item in ("HP:0002014 (Diarrhea)", "HP:6000725 (Salty tasting skin)"):  # G3.12r-r: new seeds, sound
        assert item in cf.covered_items
    assert (cf.covered, cf.total) == (19, 21)  # 17 before G3.12r-r; 16 before G3.12r-q; clubbing off bronchiectasis, G3.30a; 15 before; 5 before G3.15ad-b, 8 before G3.12r-d, 12 before G3.12r-e, 14 before C21-d
    # 15 before G3.12r-d, whose placed symptom links out of steps 10 and 25 reach them; mapping rows add none;
    # 17 before G3.12r-e, which reaches Small-Airway Obstruction and a symptom (FEV1) out of it; 18 before G3.12r-g,
    # whose hand link bronchiectasis -> recurrent respiratory infections and sound elastase injury -> airway remodeling
    # put Neutrophil Elastase-Mediated Tissue Injury, Airway Remodeling and Bronchiectasis on a chain to a symptom;
    # 21 before G3.12r-j, whose hand placement CF-related diabetes -> reduced FEV1 reaches CF-Related Diabetes and
    # Impaired Pancreatic Organogenesis (its sound link into the diabetes step); 23 before G3.12r-q, whose hand link
    # CF bone disease -> hypercalciuria reaches CF Bone Disease, and the sound fat-soluble vitamin deficiency -> CF
    # bone disease link then reaches Fat-Soluble Vitamin Deficiency; 25 before G3.12r-s, whose respiratory failure ->
    # clubbing (meaning widened to chronic hypoxaemia) and hand link hyponatremic dehydration -> failure to thrive
    # (read as sodium depletion) reach Respiratory Failure and Hyponatremic Dehydration
    assert small["cystic_fibrosis"].checklists["steps"].covered == 27
    # G3.30a-fabry-next-b: hand links out of steps 5, 9 (through arrhythmia) and 15 light Fabry's last three steps
    assert small["fabry_disease"].checklists["steps"].covered == 18
    fabry = small["fabry_disease"].checklists["symptoms"]
    assert "HP:0034864 (Decreased alpha-galactosidase A activity)" in fabry.covered_items
    assert "HP:0012532 (Chronic pain)" in fabry.covered_items  # G3.30a-fabry-next-b: small-fibre neuropathy seeds
    assert "HP:0003326 (Myalgia)" in fabry.covered_items  # G3.30a-fabry-next-c: a general small-fibre sentence
    assert "HP:0000962 (Hyperkeratosis)" in fabry.covered_items  # G3.31-a-a: off angiokeratoma, SemMedDB-proposed
    assert (fabry.covered, fabry.total) == (50, 67)  # 49 before G3.31-a-a (added hyperkeratosis; G3.30a-fabry-next-d added optic atrophy, 48->49), 47 before G3.30a-fabry-next-c, 46 before G3.30a-fabry-next-b, 38 before G3.30a-fabry-next-a, 25 before G3.30a-fabry-next, 20 before G3.30a (Fabry), 19 before G3.15ad-a-fabry


def test_phenylketonuria_hyperphenylalaninemia_maps_to_its_step() -> None:
    # G3.15ad-c: the checklist symptom HP:0004923 is DisMech step 5 "Hyperphenylalaninemia" (a local id), so a hand
    # row sends it to the step; it joins by step_symptom_reached once a sound link reaches the step.
    cfg = json.loads((REPO_ROOT / "data/diseases/lean_models.json").read_text())["models"]["phenylketonuria"]
    model = load_lean_disease_model(cfg["lean_modules"], repo_root=REPO_ROOT)
    mappings = load_term_mappings(REPO_ROOT / cfg["mapping_file"])
    ents = _resolve_item_entities("symptoms", "HP:0004923", ["HP:0004923"], mappings, model)
    assert "s_hyperphenylalaninemia" in ents
    assert "s_hyperphenylalaninemia" in model.skeleton_steps.values()


def test_achondroplasia_floppy_infant_through_a_symptom_link() -> None:
    # G3.15y: a symptom-to-symptom link (small foramen magnum raises floppy infant, as RA's G3.10e) chains through the
    # held symptom by viaPhenotype, so floppy infant joins from the skeleton (19 of 63 before).
    report = compute_g3_report(repo_root=REPO_ROOT)
    small = {d.slug: d for d in report.small_diseases}
    sym = small["achondroplasia"].checklists["symptoms"]
    assert "HP:0008947 (Floppy infant)" in sym.covered_items
    # G3.15y-a: the sound quote on ossification -> bowing of the legs (PMID 41140768) says "genu varum", so a mapping
    # row lets the checklist's HP:0002970 count for the skeleton symptom too (G3.15x's rule: the quote names the term).
    assert "HP:0002979 (Bowing of the legs)" in sym.covered_items
    assert "HP:0002970 (Genu varum)" in sym.covered_items
    # G3.15y-b: two checklist terms the skeleton lacks, placed by hand (`symptom_placement.HAND`) under the step whose
    # sound quote names them: upper airway obstruction (step 9) and short long bone (step 5).
    assert "HP:0002781 (Upper airway obstruction)" in sym.covered_items
    assert "HP:0003026 (Short long bone)" in sym.covered_items
    # G3.15p-achondroplasia: hearing impairment (import), recurrent otitis media and brain stem compression (hand,
    # the last off the small foramen magnum by viaPhenotype) join on seed papers.
    assert "HP:0000365 (Hearing impairment)" in sym.covered_items
    assert "HP:0000403 (Recurrent otitis media)" in sym.covered_items
    assert "HP:0002512 (Brain stem compression)" in sym.covered_items
    # G3.15p-achondroplasia-next: craniocervical junction constriction (hand, off the synchondrosis step) and motor
    # delay (off the floppy infant, the small foramen magnum and the bone-growth step) join on sentence-search seeds.
    assert "HP:6000920 (Craniocervical junction constriction)" in sym.covered_items
    assert "HP:0001270 (Motor delay)" in sym.covered_items
    # G3.15p-achondroplasia-next-b: four spine signs join on sentence-search seeds (cervical stenosis and lumbar
    # hyperlordosis on skeleton links; the two interpedicular-distance terms on import placements).
    assert "HP:0008445 (Cervical spinal canal stenosis)" in sym.covered_items
    assert "HP:0002938 (Lumbar hyperlordosis)" in sym.covered_items
    assert "HP:0008450 (Narrow vertebral interpedicular distance)" in sym.covered_items
    assert "HP:0005733 (Spinal stenosis with reduced interpedicular distance)" in sym.covered_items
    # G3.15p-achondroplasia-next-c: short ribs (placed by hand off FGFR3 signalling), thoracic hypoplasia off short ribs
    # (a symptom-to-symptom hand link) and limited elbow extension (a hand link off FGFR3 signalling).
    assert "HP:0000773 (Short ribs)" in sym.covered_items
    assert "HP:0005257 (Thoracic hypoplasia)" in sym.covered_items
    assert "HP:0001377 (Limited elbow extension)" in sym.covered_items
    # G3.15p-achondroplasia-next-d: pulmonary hypoplasia off thoracic hypoplasia (a `HAND` entry).
    assert "HP:0002089 (Pulmonary hypoplasia)" in sym.covered_items
    # G3.15p-achondroplasia-next-e: kyphosis off the floppy infant and the ossification step (`HAND` entries).
    assert "HP:0002808 (Kyphosis)" in sym.covered_items
    # G3.15p-achondroplasia-next-g: short femoral neck off the ossification step (a `HAND` entry).
    assert "HP:0100864 (Short femoral neck)" in sym.covered_items
    # G3.15p-achondroplasia-next-h, -i: choanal stenosis and limited hip extension (hand links off the craniofacial
    # step and joined signs) and three femur signs off the G380R mutation, from a knock-in mouse (`HAND` entries).
    for t in ("HP:0000452 (Choanal stenosis)", "HP:0003093 (Limited hip extension)", "HP:0003097 (Short femur)",
              "HP:0003015 (Flared metaphysis)", "HP:0002980 (Femoral bowing)"):
        assert t in sym.covered_items
    # G3.15p-achondroplasia-next-k: short middle phalanx (hand links off the ossification and chondrocyte steps) and
    # neonatal short-limb short stature (a `HAND` entry off the chondrocyte step), one step upstream.
    assert "HP:0005819 (Short middle phalanx of finger)" in sym.covered_items
    assert "HP:0008921 (Neonatal short-limb short stature)" in sym.covered_items
    # G3.21a-d-i-t-d-c-d-a-a: short nasal bridge off the G380R mutation, from the Fgfr3 knock-in mice's short nasal bones.
    assert "HP:0003194 (Short nasal bridge)" in sym.covered_items
    # G3.21a-d-i-t-d-c-d-a-a-a: short proximal phalanx (a seed on the skeleton link off reduced longitudinal growth, an
    # other-disease case report). Malar flattening is placed off the craniofacial step, but its one quote is turned down.
    assert "HP:0010241 (Short proximal phalanx of finger)" in sym.covered_items
    assert "HP:0000272 (Malar flattening)" in sym.mapped_uncovered_items
    # G3.15z-d: polyhydramnios off the floppy infant and premature rupture of membranes off polyhydramnios (sign-to-sign
    # `HAND` entries on general sentences); parietal bossing's new hand link off hydrocephalus holds no sound quote.
    assert "HP:0001561 (Polyhydramnios)" in sym.covered_items
    assert "HP:0001788 (Premature rupture of membranes)" in sym.covered_items
    assert "HP:0000242 (Parietal bossing)" in sym.mapped_uncovered_items
    assert (sym.covered, sym.total) == (51, 63)  # 49 before G3.15z-d; 48 before G3.21a-d-i-t-d-c-d-a-a-a; 47 before G3.21a-d-i-t-d-c-d-a-a; 45 before next-k; 40 before next-h, -i; 39 before next-g; 38 before next-e; 37 before next-d; 35 before G3.30a
