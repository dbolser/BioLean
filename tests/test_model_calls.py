"""C13: the shared model-call helper (biolean/model_calls.py) and its pending route for subagents."""
import json
import pathlib

import pytest

from biolean import model_calls as mc

SCHEMA = {'type': 'object', 'additionalProperties': False, 'required': ['sound', 'species', 'reason'],
          'properties': {'sound': {'type': 'boolean'}, 'species': {'enum': ['human', 'mouse', 'other']},
                         'reason': {'type': 'string'}}}
FACTS = {'type': 'object', 'required': ['stated', 'reason'],
         'properties': {'stated': {'type': 'array', 'items': {'type': 'string', 'enum': ['F1', 'F2']}},
                        'reason': {'type': 'string'}}}


def test_invalid_checks_types_enums_fields_and_arrays():
    assert mc.invalid({'sound': True, 'species': 'human', 'reason': 'r'}, SCHEMA) == ''
    assert 'not a boolean' in mc.invalid({'sound': 'false', 'species': 'human', 'reason': 'r'}, SCHEMA)
    assert 'not in' in mc.invalid({'sound': True, 'species': 'rat', 'reason': 'r'}, SCHEMA)
    assert 'lacks' in mc.invalid({'sound': True}, SCHEMA)
    assert 'unknown field' in mc.invalid({'sound': True, 'species': 'human', 'reason': 'r', 'x': 1}, SCHEMA)
    assert mc.invalid({'stated': ['F2'], 'reason': 'r'}, FACTS) == ''
    assert 'stated[0]' in mc.invalid({'stated': ['F3'], 'reason': 'r'}, FACTS)
    assert 'not a array' in mc.invalid({'stated': 'F1', 'reason': 'r'}, FACTS)
    bounded = {'type': 'array', 'minItems': 2, 'maxItems': 3}
    assert mc.invalid([1, 2], bounded) == '' and 'has 1 items' in mc.invalid([1], bounded)
    assert 'has 4 items' in mc.invalid([1, 2, 3, 4], bounded)


def test_cache_then_pending_then_fill_then_hit(tmp_path):
    ran = []
    def fake(model, system, prompt, schema):
        ran.append(prompt)
        return mc.Reply({'sound': True, 'species': 'human', 'reason': 'cli'}, 0.01, 'claude-haiku')
    calls = mc.ModelCalls(tmp_path / 'cache', 'v1', run=fake)
    assert calls('haiku', 's', 'p1', SCHEMA).output['reason'] == 'cli'
    assert calls('haiku', 's', 'p1', SCHEMA).cost == 0.01 and ran == ['p1']  # second call from the cache
    calls.pending()
    for _ in range(2):  # the same call twice is recorded once
        with pytest.raises(mc.Pending):
            calls('opus', 's', 'p2', SCHEMA)
    assert calls('haiku', 's', 'p1', SCHEMA).output['reason'] == 'cli'  # cached calls still answer
    pend = tmp_path / 'pending.json'
    assert calls.write_pending(pend) == 1 and ran == ['p1']
    [c] = json.loads(pend.read_text())
    assert c['model'] == 'opus' and c['prompt'] == 'p2' and c['cache'].endswith(f"{c['key']}.json")
    ans = tmp_path / 'answers.json'

    def fill(answer, model='opus'):
        ans.write_text(json.dumps([{'key': c['key'], 'answer': answer}]))
        return mc.fill(pend, ans, model)
    with pytest.raises(ValueError, match='not a boolean'):
        fill({'sound': 'false', 'species': 'human', 'reason': 'r'})
    with pytest.raises(ValueError, match='asked for opus'):
        fill({'sound': True, 'species': 'human', 'reason': 'r'}, model='haiku')
    ans.write_text(json.dumps([{'key': 'nope', 'answer': {}}]))
    with pytest.raises(ValueError, match='not a pending call'):
        mc.fill(pend, ans, 'opus')
    assert fill({'sound': False, 'species': 'mouse', 'reason': 'agent'}) == 1
    r = mc.ModelCalls(tmp_path / 'cache', 'v1', run=fake)('opus', 's', 'p2', SCHEMA)
    assert (r.output['reason'], r.model, r.cost) == ('agent', 'opus (agent)', 0.0) and ran == ['p1']


def test_version_and_inputs_change_the_key(tmp_path):
    a, b = mc.ModelCalls(tmp_path, 'v1'), mc.ModelCalls(tmp_path, 'v2')
    assert a.path('haiku', 's', 'p') != b.path('haiku', 's', 'p') != a.path('haiku', 's', 'q')
    assert a.path('haiku', 's', 'p') != a.path('opus', 's', 'p')


def test_draws_are_cached_apart_and_draw_0_keeps_the_old_key(tmp_path):
    a = mc.ModelCalls(tmp_path, 'v1')
    p0 = a.path('haiku', 's', 'p')
    assert a.path('haiku', 's', 'p', draw=0) == p0 and a.path('haiku', 's', 'p', draw=2).name == f'{p0.stem}-d2.json'
    a.pending()
    for d in (0, 1, 1):
        with pytest.raises(mc.Pending):
            a('haiku', 's', 'p', SCHEMA, draw=d)
    pend = tmp_path / 'pending.json'
    assert a.write_pending(pend) == 2
    paths = mc.split(pend, tmp_path / 'b', 20)  # one batch a draw: no subagent sees one call twice
    assert [len(json.loads(p.read_text())) for p in paths] == [1, 1]


def test_def_functions_keeps_its_cache_keys():
    """G2.17b's answers are cached under the old key scheme; the helper must find them."""
    import hashlib, pathlib, sys
    sys.path.insert(0, str(pathlib.Path(__file__).parents[1] / 'scripts' / 'immunology'))
    import def_functions as d
    old = hashlib.sha256(json.dumps([d.PROMPT_VERSION, 'model', ['haiku', 's', 'p']], sort_keys=True).encode()).hexdigest()[:20]
    assert d.MODEL.path('haiku', 's', 'p') == d.CACHE / 'model' / f'{old}.json'


def test_split_makes_per_model_batches(tmp_path):
    calls = [{'key': f'k{i}', 'cache': '', 'model': m, 'system': 's', 'prompt': 'p', 'schema': {}}
             for i, m in enumerate(['haiku'] * 3 + ['opus'])]
    (tmp_path / 'p.json').write_text(json.dumps(calls))
    paths = mc.split(tmp_path / 'p.json', tmp_path / 'b', 2)
    assert [p.name for p in paths] == ['haiku-01.json', 'haiku-02.json', 'opus-01.json']
    assert [c['key'] for c in json.loads(paths[1].read_text())] == ['k2'] and 'cache' not in json.loads(paths[0].read_text())[0]


def test_fill_holds_back_an_answer_that_quotes_another_calls_prompt(tmp_path):
    """PR 125: a subagent filed G-INHBB-03's and -04's answers under each other's keys. An answer whose quoted words
    are not in its own call's prompt is not cached, nor is the answer of the call whose prompt holds them; both calls
    stay pending. A dropped citation number, two words swapped or an editor's "[s]" still pass."""
    calls = mc.ModelCalls(tmp_path / 'cache', 'v1')
    calls.pending()
    prompts = ('Quote: "Activin B did not change insulin secretion in islets."',
               'Quote: "Activin B signalling may inhibit basal insulin secretion [12]."',
               'Quote: "GRB14 binds and inhibits the insulin receptor kinase in liver cells."')
    for p in prompts:
        with pytest.raises(mc.Pending):
            calls('haiku', 'Check one quote.', p, SCHEMA)
    pend = tmp_path / 'pending.json'
    calls.write_pending(pend)
    a, b, c = json.loads(pend.read_text())
    ans = tmp_path / 'answers.json'

    def answer(key, reason):
        return {'key': key, 'answer': {'sound': True, 'species': 'human', 'reason': reason}}
    ans.write_text(json.dumps([
        answer(a['key'], "The quote says 'activin B signalling may inhibit … insulin secretion'."),  # b's words
        answer(b['key'], 'It says "Activin B signalling may inhibit basal insulin secretion".'),  # right, but its
        # prompt holds the words a's answer quotes, so it may be a's answer: held too
        answer(c['key'], "It says GRB14 'bind[s] and inhibits the insulin receptor kinase in cells, liver' [3].")]))
    suspect = []
    assert mc.fill(pend, ans, 'haiku', suspect=suspect) == 1
    assert [x.split(':')[0] for x in suspect] == [a['key'], b['key']]
    assert "quotes 'activin B signalling may inhibit'" in suspect[0] and f"for {a['key']}" in suspect[1]
    assert [pathlib.Path(x['cache']).exists() for x in (a, b, c)] == [False, False, True]
    assert mc.unquoted({'reason': ['says "Lysosome failure [46] raises aggregation" here']},
                       'Lysosome failure raises aggregation.') == []
    # Search queries write their own quoted phrases (PR 126 review): not checked against the prompt.
    assert mc.unquoted({'queries': [{'query': 'glipizide AND "adenosine triphosphate sensitive potassium channels"',
                                     'angle': 'for'}]}, 'Link: glipizide closes KATP channels.') == []
    # Written facts may quote a term of their own (PR 126 review: 'survival of the fittest'); a reason may not.
    assert mc.unquoted({'facts': ["Natural selection is called 'survival of the fittest' in older texts."]},
                       'Row 3.4.4-3: natural selection.') == []
    assert mc.unquoted({'items': [{'reason': "It says 'survival of the fittest drives change'."}]},
                       'Row 3.4.4-3: natural selection.') == ['survival of the fittest drives change']
