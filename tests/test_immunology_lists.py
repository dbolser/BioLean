"""The G2 immunology lists parse, have unique well-formed ids, and match the row counts in their manifest."""
import csv, json, pathlib, re

import pytest

DIR = pathlib.Path(__file__).parents[1] / 'data' / 'immunology'
MANIFEST = json.loads((DIR / 'manifest.json').read_text())
ID = {'cells': r'CL:\d{7}', 'processes': r'GO:\d{7}', 'genes': r'(UniProtKB:[A-Z0-9-]+|RNAcentral:URS[0-9A-F]+_9606)',
      'reactions': r'R-HSA-\d+', 'iei': r'\S.* / \S.* / T\d+(\.\d+)?'}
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


def test_gene_list_rules(tmp_path):
    """Experimental, non-NOT, human annotations to the regulates closure count; `core` marks is_a/part_of hits."""
    import gzip, sys
    sys.path.insert(0, str(DIR.parents[1] / 'scripts' / 'immunology'))
    import build_lists
    (tmp_path / 'go.obo').write_text('format-version: 1.2\n\n' + '\n'.join(
        f'[Term]\nid: {i}\nname: {n}\n{extra}' for i, n, extra in [
            ('GO:0002376', 'immune system process', ''),
            ('GO:0000001', 'child', 'is_a: GO:0002376\n'),
            ('GO:0000002', 'regulation of it', 'relationship: regulates GO:0002376\n'),
            ('GO:0000003', 'elsewhere', '')]))
    line = lambda acc, go, code, qual='involved_in': '\t'.join(
        ['UniProtKB', acc, acc, qual, go, 'PMID:1', code, '', 'P', '', '', 'protein', 'taxon:9606', '', '', '', ''])
    with gzip.open(tmp_path / 'h.gaf.gz', 'wt') as f:
        f.write('!gaf-version: 2.2\n' + '\n'.join([
            line('P00001', 'GO:0000001', 'IDA'),                      # core
            line('P00002', 'GO:0000002', 'IMP'),                      # via regulates only
            line('P00003', 'GO:0000001', 'IEA'),                      # not experimental
            line('P00004', 'GO:0000001', 'IDA', 'NOT|involved_in'),   # negated
            line('P00005', 'GO:0000003', 'IDA')]) + '\n')             # not immune
    got = {g['id']: g['core'] for g in build_lists.gene_list(tmp_path / 'go.obo', tmp_path / 'h.gaf.gz')}
    assert got == {'UniProtKB:P00001': 'yes', 'UniProtKB:P00002': 'no'}
