"""D11: protein forms. The Python curie agrees with the Lean one (`BioLean/ProteinForm.lean`, pinned in
`BioLean/Tests/ProteinForm.lean`), reads back, is one per form, and the Reactome importer emits the terms the worked
example `BioLean/Examples/ReactomeForms.lean` states."""
import pathlib, sys

import pytest

from biolean import protein_form as pf

ROOT = pathlib.Path(__file__).parents[1]
LEAN_TESTS = (ROOT / 'BioLean' / 'Tests' / 'ProteinForm.lean').read_text()
LEAN_EXAMPLE = (ROOT / 'BioLean' / 'Examples' / 'ReactomeForms.lean').read_text()
STAT6, CASP1, PS, PT = 'UniProtKB:P42226', 'UniProtKB:P29466', 'MOD:00046', 'MOD:00047'


@pytest.mark.parametrize('protein, rng, residues, expected', [
    (STAT6, None, [(PS, 407)], 'UniProtKB:P42226+MOD:00046@407'),
    (STAT6, None, [(PT, 645), (PS, 407)], 'UniProtKB:P42226+MOD:00046@407+MOD:00047@645'),
    (STAT6, None, [(PT, None), (PS, None), (PT, 9)], 'UniProtKB:P42226+MOD:00047@9+MOD:00046+MOD:00047'),
    (CASP1, (120, 297), [], 'UniProtKB:P29466[120-297]'),
])
def test_curie_agrees_with_lean(protein, rng, residues, expected):
    assert pf.curie(protein, rng, residues) == expected
    assert f'"{expected}"' in LEAN_TESTS   # the same literal is pinned by a Lean `decide`


def test_bare_form_is_the_protein():
    assert pf.curie(STAT6) == STAT6
    assert pf.parse(STAT6) == (STAT6, None, [])


def test_two_spellings_one_curie():
    assert pf.curie(STAT6, None, [(PS, 407), (PT, 645)]) == pf.curie(STAT6, None, [(PT, 645), (PS, 407)])


def test_modified_form_is_distinct():
    forms = [pf.curie(STAT6), pf.curie(STAT6, None, [(PS, 407)]), pf.curie(STAT6, None, [(PS, 172)]),
             pf.curie(STAT6, None, [(PS, None)]), pf.curie(STAT6, None, [(PS, None), (PS, None)]),
             pf.curie(STAT6, (1, 300)), pf.curie(STAT6, (1, 300), [(PS, None)])]
    assert len(set(forms)) == len(forms)


@pytest.mark.parametrize('rng, residues', [
    (None, []), (None, [(PS, 407)]), ((120, 297), []), ((1, 300), [(PS, None), (PS, None), (PT, 12)]),
])
def test_round_trip(rng, residues):
    assert pf.parse(pf.curie(CASP1, rng, residues)) == (CASP1, rng, pf.canonical_residues(residues))


@pytest.mark.parametrize('bad', ['UniProtKB:P42226[12]', 'UniProtKB:P42226+MOD:00046@x', 'UniProtKB:P42226+',
                                 'UniProtKB:P42226[1-2', 'UniProtKB:P42226[1-2][3-4]'])
def test_parse_rejects(bad):
    assert pf.parse(bad) is None


def test_isoform_accession_keeps_its_dash():
    assert pf.parse(pf.curie('UniProtKB:P42226-2', (5, 9))) == ('UniProtKB:P42226-2', (5, 9), [])


def test_full_length_range_is_no_range():
    assert pf.normalise_range((1, 847), 847) is None
    assert pf.normalise_range((1, 846), 847) == (1, 846)
    assert pf.normalise_range((None, None), 847) is None
    assert pf.normalise_range((1, 847), None) == (1, 847)   # length unknown: kept, so lengths are needed (G2.8f)


def test_valid():
    assert pf.valid(None, [(PS, 407), (PT, 645)]) and pf.valid((120, 297), [])
    assert not pf.valid((297, 120), [])
    assert not pf.valid((120, 297), [(PS, 400)])
    assert not pf.valid(None, [(PS, 407), (PT, 407)])


def test_lean_expr():
    expr = pf.lean_expr('p', None, [(PT, 645), (PS, 407)], lambda m: m.replace(':', '_'))
    assert expr == '(form p none [⟨MOD_00046, some 407⟩, ⟨MOD_00047, some 645⟩])'
    assert pf.lean_expr('p', (120, 297), [], str) == '(form p (some (120, 297)) [])'


def test_importer_emits_the_worked_example():
    """The Reactome importer's `protein_form` gives, from BioPAX, the terms ReactomeForms.lean states. Skipped when the
    BioPAX file is not cached. Lengths are UniProt's (rest.uniprot.org, 2026-12-13)."""
    sys.path.insert(0, str(ROOT / 'scripts' / 'immunology'))
    import import_reactome as ir
    if not ((ir.CACHE / f'biopax-{ir.BIOPAX_SHA256[:12]}.pkl').exists() or (ir.CACHE / 'biopax' / 'biopax.zip').exists()):
        pytest.skip('biopax.zip not cached; run scripts/immunology/import_reactome.py once')
    bp = ir.Biopax(ir.load_biopax(True))
    lengths = {STAT6: 847, 'UniProtKB:Q9UHD2': 729, CASP1: 404}
    expected = {
        'R-HSA-629625': STAT6,                                  # unmodified STAT6: the bare protein
        'R-HSA-3249369': 'UniProtKB:P42226+MOD:00046@407',
        'R-HSA-168379': 'UniProtKB:Q9UHD2+MOD:00046@172',
        'R-HSA-448686': 'UniProtKB:P29466[120-297]',
        'R-HSA-448704': 'UniProtKB:P29466[317-404]',
    }
    for stid, curie in expected.items():
        got_curie, term = ir.protein_form(bp, bp.by_stid[stid], lengths)
        assert got_curie == curie, stid
        if stid != 'R-HSA-629625':
            assert term in LEAN_EXAMPLE, (stid, term)
            assert f'"{curie}"' in LEAN_EXAMPLE, (stid, curie)
