"""The G2 immunology lists parse, have unique well-formed ids, and match the row counts in their manifest."""
import csv, json, pathlib, re

import pytest

DIR = pathlib.Path(__file__).parents[1] / 'data' / 'immunology'
MANIFEST = json.loads((DIR / 'manifest.json').read_text())
ID = {'cells': r'CL:\d{7}', 'processes': r'GO:\d{7}', 'genes': r'(UniProtKB:[A-Z0-9-]+|RNAcentral:URS[0-9A-F]+_9606)',
      'reactions': r'R-HSA-\d+', 'iei': r'\S.* / \S.*'}
REQUIRED = {'cells': 'label', 'processes': 'label', 'genes': 'symbol', 'reactions': 'name', 'iei': 'disease'}


def rows(entry):
    with open(DIR / entry['file'], newline='', encoding='utf-8') as f:
        return list(csv.DictReader(f, delimiter='\t'))


def test_manifest_has_the_lists():
    assert [e['list'] for e in MANIFEST] == ['cells', 'processes', 'genes', 'reactions', 'iei']
    for e in MANIFEST:
        assert e['rows'] > 0 and e['version'] and e['sources'] and e['downloaded']
        assert all(s['url'].startswith('https://') and len(s['sha256']) == 64 for s in e['sources'])


@pytest.mark.parametrize('entry', MANIFEST, ids=lambda e: e['list'])
def test_file_matches_manifest(entry):
    rs = rows(entry)
    assert len(rs) == entry['rows']
    ids = [r['id'] for r in rs]
    assert len(set(ids)) == len(ids)
    assert all(re.fullmatch(ID[entry['list']], i) for i in ids), entry['list']
    assert all(r[REQUIRED[entry['list']]] for r in rs)


def test_roots_are_in():
    by = {e['list']: {r['id'] for r in rows(e)} for e in MANIFEST}
    assert 'CL:0000738' in by['cells'] and 'GO:0002376' in by['processes']
