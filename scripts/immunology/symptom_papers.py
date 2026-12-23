"""Task G2.9f: a paper for one immune symptom of each inborn error whose OMIM disease still has none.

G2.9f's rows are the inborn errors (iei_stated.tsv) matched to an OMIM disease with no immune symptom backed by a paper:
HPO annotates their diseases only automatically (IEA) or cites OMIM, Orphanet gives nothing, and GeneReviews (G2.9j)
has no chapter or states no candidate. For each row, one (disease, immune HPO term) pair, checked against papers with the G3.5 search and checker
(scripts/evidence/link_evidence.py):

  candidates  the row's candidate terms (the disease's immune HPO annotations left out and the IUIS row's own HPO
              terms, as G2.9j reads them) and its seed papers: the PMIDs HPO cites for any annotation of the disease,
              and the PMIDs UniProt's "Involvement in disease" note for it cites (ECO:0000269, iei_uniprot.tsv). Rule 4:
              these papers are read before any Europe PMC search. Writes a JSON file for whoever picks the terms.
  links       one link per row from the pinned picks (iei_symptom_picks.tsv: the term, and why), with the seeds, for
              link_evidence.py: "the disease raises the symptom", with the meaning that people with the disease have it.
  pin         the quotes the first checker (Haiku) marked sound, rechecked by a second (Opus, `link_evidence.py check
              --checker-model opus`), into iei_symptom_papers.tsv. A quote counts (`accepted`) only when both mark it
              sound and supporting and no reviewer rejected it (symptom_papers/rejected.tsv, read here too, so a
              recheck rerun without `--rejected` cannot bring one back). import_iei.py reads only that file, so its
              `--check` stays offline.

G2.9h adds the inborn errors no database gives a disease, with a step: the disease is the IUIS row's own
(`import_iei.iuis_disease`, a local id), and the papers are its case reports. Their picks are in iei_case_picks.tsv
(the term from the IUIS row's own HPO terms or the case report, the case reports as seed_pmids, found by hand in
Europe PMC; UniProt's disease notes for these genes name other diseases, so they are not seeds unless they fit). Their
links join the same links file and run, with `--ids` for the new ones, and `pin` pins them in the same file.

G2.13e adds the two inheritance conflicts G2.13c reviewed (IL1R1 CRMO3, recessive STING1 SAVI): HPO's annotations of
their OMIM disease describe another inheritance, so their seeds are only the pick's seed_pmid (papers on the IUIS row's
own subtype), the link says the subtype, and `pin` files the quotes under `import_iei.subtype_key` (`OMIM:615934.AR`).

G2.9l gives some G2.9f rows whose first term found no accepted quote a second term (iei_symptom_picks_second.tsv);
its link's id ends in the term, and it runs with `--ids` like G2.9h's. G2.9l-a: a second pick's seed_pmid (pipe-separated)
joins its link's seeds after the disease's own, so papers about the row's own subtype can be seeded by hand; a row may
have more than one second pick. G2.9l-d: a first pick's seed_pmid joins its seeds the same way. G2.9k-a: `links` keeps
what `sentence_search.py seed` added to a link by hand (seed papers and `seed_sentences`, `links_file.keep_seeds`), so a
sentence a person chose reaches the checker on a rerun.

Usage (the pending route of C13b; see TODO.md, top of Ready):
  uv run python scripts/immunology/symptom_papers.py candidates OUT.json
  uv run python scripts/immunology/symptom_papers.py links
  uv run python scripts/evidence/link_evidence.py run --links data/immunology/iei_symptom_links.json \\
      --out data/immunology/symptom_papers/haiku --searcher-model haiku --checker-model haiku --link-workers 5 \\
      --pending PENDING.json        # split, answer, fill, rerun until 0 wait
  uv run python scripts/immunology/symptom_papers.py sound         # Haiku's sound quotes, for the recheck
  uv run python scripts/evidence/link_evidence.py check --links data/immunology/iei_symptom_links.json \\
      --quotes data/immunology/symptom_papers/haiku-sound.tsv --out data/immunology/symptom_papers/opus \\
      --checker-model opus --rejected data/immunology/symptom_papers/rejected.tsv --pending PENDING.json
                                    # a reviewer's rejections, applied after every check
  uv run python scripts/immunology/symptom_papers.py pin
"""
import argparse, collections, csv, json, pathlib, sys

ROOT = pathlib.Path(__file__).parents[2]
sys.path.insert(0, str(pathlib.Path(__file__).parent))
sys.path.insert(0, str(ROOT / 'scripts' / 'evidence'))
sys.path.insert(0, str(ROOT))
import genereviews as gr  # noqa: E402
import import_iei as ii  # noqa: E402
import link_evidence as le  # noqa: E402
import links_file as lf  # noqa: E402
import two_vote  # noqa: E402

DATA = ROOT / 'data' / 'immunology'
PICKS = DATA / 'iei_symptom_picks.tsv'
CASE_PICKS = DATA / 'iei_case_picks.tsv'  # G2.9h
SECOND_PICKS = DATA / 'iei_symptom_picks_second.tsv'  # G2.9l
LINKS = DATA / 'iei_symptom_links.json'
RUN = DATA / 'symptom_papers'
HAIKU, OPUS = RUN / 'haiku' / 'marks.tsv', RUN / 'opus' / 'marks.tsv'
SOUND = RUN / 'haiku-sound.tsv'
REJECTED = RUN / 'rejected.tsv'  # a reviewer's rejections of Opus-sound quotes (link, pmid, reason, by, quote)
OUT = DATA / 'iei_symptom_papers.tsv'
FIELDS = ['omim', 'disease', 'hpo_id', 'label', 'rows', 'link', 'pmid', 'year', 'title', 'study_type', 'quote',
          'found_in', 'verdict', 'first_check', 'recheck']
VERDICTS = ('accepted', 'rejected_on_recheck')


def tsv(path):
    with open(path, newline='', encoding='utf-8') as f:
        return list(csv.DictReader((l for l in f if not l.startswith('#')), delimiter='\t'))


def conflicts():
    """{row id: IUIS inheritance}: the rows whose disease was matched against HPO's inheritance (G2.13c's reviewed
    conflicts, task G2.13e)."""
    rows, _, _ = ii.disease_rows(ii.sources(check=True), ii.read_picks(), check=True)
    return {r['id']: r['subtype'] for _, r in rows if r.get('inheritance_conflict')}


def todo():
    """G2.9f's rows, their OMIM diseases and candidate terms (genereviews.todo), less the rows GeneReviews gave a
    symptom; with hp labels and definitions, and immune symptom terms. The inheritance conflicts are in (G2.13e)."""
    rows, diseases, labels, defs = gr.todo(sources=('', 'genereviews', 'papers'))
    # 'papers' is what this step's own import writes; keeping those rows makes links and pin rerun the same after it
    rows = [r for r in rows if r['symptom_source'] in ('', 'papers')]
    _, symptom_terms, _, _, _ = ii.immune_terms(ii.sources(check=True)['hp'])
    return rows, diseases, labels, defs, symptom_terms


def seeds(diseases):
    """{OMIM disease: [PMID]}: the papers HPO cites for any annotation of the disease, then those UniProt's disease note
    for it cites (ECO:0000269), each once, in that order."""
    wanted = set(diseases)
    out = collections.defaultdict(dict)
    for a in ii.tsv(ii.sources(check=True)['hpoa']):
        if a['database_id'] in wanted:
            for ref in a['reference'].split(';'):
                if ref.startswith('PMID:'): out[a['database_id']][ref[5:]] = None
    for r in tsv(DATA / 'iei_uniprot.tsv'):
        d = f'OMIM:{r["mim"]}'
        if r['note'] == 'disease' and d in wanted:
            for p in filter(None, r['pmids'].split('|')): out[d][p] = None
    return {d: list(out[d]) for d in diseases}


def case_todo(labels):
    """G2.9h's picked rows: no disease from a database (or the IUIS row's own, after the import), a step with a paper.
    {row id: (local disease id, its label, the IUIS row)}; stops if a pick names another row or a term with another label."""
    iuis = {r['id']: r for r in ii.tsv(DATA / 'iei.tsv')}
    ok = {r['id'] for r in ii.tsv(DATA / 'iei_stated.tsv') if int(r['step_papers']) and r['hgnc_symbol']
          and all(d.startswith(ii.CASE_DISEASE) for d in filter(None, r['diseases'].split('|')))}
    out = {}
    for p in tsv(CASE_PICKS):
        if p['row'] not in ok: sys.exit(f'{CASE_PICKS.name}: {p["row"]} has a database disease or no step')
        if labels.get(p['hpo_id']) != p['label']: sys.exit(f'{p["row"]}: {p["hpo_id"]} is not {p["label"]!r}')
        out[p['row']] = (*ii.iuis_disease(iuis[p['row']]), iuis[p['row']])
    return out


def omim_of(r, diseases):
    ds = [d for d in r['diseases'].split('|') if d in diseases]
    if len(ds) != 1: sys.exit(f'{r["id"]}: {len(ds)} OMIM diseases; G2.9f takes one per row')
    return ds[0]


def candidates(a):
    """A JSON file for the term picker: per row, the disease, candidates and seed papers (title, year, abstract)."""
    rows, diseases, labels, defs, _ = todo()
    sd = seeds(diseases)
    epmc = le.EuropePMC(le.Cache(le.DEFAULT_CACHE))
    out = []
    for r in rows:
        d = omim_of(r, diseases)
        x = diseases[d]
        papers = []
        for p in sd[d]:
            hit = epmc.paper(p)
            if hit and hit.get('abstractText'):  # the picker reads abstracts; `paper()` also admits PMC papers without one
                papers.append({'pmid': p, 'year': hit.get('pubYear', ''), 'title': le.plain(hit.get('title', '')),
                               'abstract': le.plain(hit.get('abstractText', ''))})
        out.append({'row': r['id'], 'gene': r['hgnc_symbol'] or r['gene'], 'omim': d, 'disease': x['name'],
                    'candidates': [{'hpo_id': t, 'label': labels[t], 'from': sorted(x['terms'][t]),
                                    'definition': defs.get(t, '')} for t in sorted(x['terms'])],
                    'seeds': papers})
    pathlib.Path(a.out).write_text(json.dumps(out, indent=1, ensure_ascii=False) + '\n', encoding='utf-8')
    print(f'{len(out)} rows, {sum(len(o["seeds"]) for o in out)} seed papers, written to {a.out}')


def lower(label):
    return label[:1].lower() + label[1:] if label[1:2].islower() else label


def link_id(gene, disease):
    return f'{gene}-{disease.removeprefix("OMIM:").removeprefix(ii.CASE_DISEASE)}'


def meaning(gene, label, defn):
    return (f'People with this disease have {lower(label)}{defn}. The link is a clinical feature of a '
            f'genetic disease: the quote must name the disease or its gene defect (for example "{gene} '
            f'deficiency", "{gene} mutations", "patients lacking the {gene} protein", or the disease\'s name) '
            f'and the feature or a more specific form of it, and say that patients with the defect have, had or '
            f'present with it, or that the disease is characterised by or associated with it (a disease\'s '
            f'feature is such an association, so here it counts as the link); one patient in a case report '
            f'counts. Not the link: a broader or a neighbouring '
            f'feature, the feature only in a relative without the defect, only after treatment, only as a risk '
            f'or in a differential diagnosis, or for another gene\'s disease.')


def links(a):
    rows, diseases, labels, defs, symptom_terms = todo()
    picks = {p['row']: p for p in tsv(PICKS)}
    by_id = {r['id']: r for r in rows}
    if picks.keys() != by_id.keys():
        sys.exit(f'{PICKS.name} and the rows differ: extra {sorted(picks.keys() - by_id.keys())}, '
                 f'missing {sorted(by_id.keys() - picks.keys())}')
    sd, subtype = seeds(diseases), conflicts()
    inherit = {'AD': 'autosomal dominant', 'AR': 'autosomal recessive'}

    def link(i, p, suffix='', extra=()):
        r, d = by_id[i], omim_of(by_id[i], diseases)
        t, gene = p['hpo_id'], r['hgnc_symbol'] or r['gene']
        if t not in symptom_terms or t == ii.IMMUNE_ROOT:
            sys.exit(f'{i}: {t} is not an immune symptom term (below {ii.IMMUNE_ROOT} or {ii.MARROW_ROOT})')
        if p['omim'] != d or p['label'] != labels[t]: sys.exit(f'{i}: pick names {p["omim"]} {p["label"]!r}, not {d} {labels[t]!r}')
        name, iuis = diseases[d]['name'], i.split(' / ')[1]
        defn = f' ({defs[t].rstrip(".")})' if defs.get(t) else ''
        context = f'{name} ({d}), an inborn error of immunity caused by {gene} variants; IUIS calls it "{iuis}"'
        mean, own = meaning(gene, labels[t], defn), sd[d]
        if i in subtype:  # G2.13e: only the IUIS row's own subtype; HPO's papers for the disease are of another
            how = inherit[subtype[i]]
            context += f', {how} ({subtype[i]})'
            mean += (f' Here only the {how} form counts: the quote must be about patients with that form (for example '
                     f'{"biallelic or homozygous" if subtype[i] == "AR" else "heterozygous or de novo"} {gene} variants, '
                     f'or the form\'s name), not the disease\'s other inheritance.')
            own = []
        return {
            'id': link_id(gene, d) + suffix, 'row': i, 'omim': d, 'hpo_id': t,
            'agent': f'{name} ({gene} defect)', 'effect': 'raises', 'target': labels[t],
            'context': context, 'meaning': mean, 'seed_pmids': list(dict.fromkeys([*own, *extra]))}

    # G2.9l-d: a first pick's seed_pmid (pipe-separated) joins its link's seeds too, after the disease's own
    out = [link(i, picks[i], extra=filter(None, picks[i]['seed_pmid'].split('|'))) for i in by_id]
    stated = {r['id']: r for r in ii.tsv(DATA / 'iei_stated.tsv')}
    cases = {p['row']: p for p in tsv(CASE_PICKS)}
    for i, (d, name, iuis) in case_todo(labels).items():  # G2.9h
        t, gene = cases[i]['hpo_id'], stated[i]['hgnc_symbol']
        if t not in symptom_terms or t == ii.IMMUNE_ROOT: sys.exit(f'{i}: {t} is not an immune symptom term')
        defn = f' ({defs[t].rstrip(".")})' if defs.get(t) else ''
        out.append({
            'id': link_id(gene, d), 'row': i, 'omim': d, 'hpo_id': t,
            'agent': f'{iuis["disease"]} ({gene} defect)', 'effect': 'raises', 'target': labels[t],
            'context': f'{iuis["disease"]}, an inborn error of immunity IUIS lists ({iuis["inheritance"]}) and no disease '
                       f'database has yet, caused by {gene} variants; known from case reports',
            'meaning': meaning(gene, labels[t], defn), 'seed_pmids': cases[i]['seed_pmids'].split('|')})
    # G2.9l: a second term for a row whose first found no accepted quote; its id carries the term
    for p in tsv(SECOND_PICKS):
        if p['row'] not in by_id or p['hpo_id'] == picks[p['row']]['hpo_id']:
            sys.exit(f'{SECOND_PICKS.name}: {p["row"]} is not a G2.9f row, or repeats its first term')
        out.append(link(p['row'], p, '-' + p['hpo_id'].replace(':', ''), filter(None, p['seed_pmid'].split('|'))))
    kept = lf.read(LINKS)  # G2.9k-a: a seed paper and sentence added by hand (`sentence_search.py seed`) stay
    out = [lf.keep_seeds(o, kept.get(o['id'])) for o in out]
    lf.write(LINKS, {
        '_about': 'G2.9f: one link per inborn error with an OMIM disease and no immune symptom with a paper '
                  '(scripts/immunology/symptom_papers.py). The term is pinned in iei_symptom_picks.tsv; seed_pmids are '
                  'the papers HPO cites for the disease and those its UniProt disease note cites (ECO:0000269). '
                  'G2.9h: then one per picked inborn error with a step and no database disease, its disease the IUIS '
                  'row\'s own (`omim` holds its local id), seeded with its case reports (iei_case_picks.tsv). G2.9l: '
                  'last, a second term for some G2.9f rows (iei_symptom_picks_second.tsv; the id ends in the term).',
        'links': out})
    print(f'{len(out)} links, {sum(bool(o["seed_pmids"]) for o in out)} with seed papers '
          f'({sum(len(o["seed_pmids"]) for o in out)} in all), written to {LINKS.relative_to(ROOT)}')


def sound(a):
    """Haiku's sound supporting quotes, the input of the Opus recheck."""
    got = [r for r in tsv(HAIKU) if r['sound'] == 'yes' and r['mark'] == 'supports']
    le.write_marks(SOUND, got)
    print(f'{len(got)} sound quotes on {len({r["link"] for r in got})} links, written to {SOUND.relative_to(ROOT)}')


def rechecked(path=OPUS):
    """The Opus marks with the reviewer's rejections applied, whether or not the recheck that wrote them was given
    `--rejected` (bug from G2.13e, PR 419: a rerun without it brought 4 rows' rejected quotes back)."""
    return le.apply_rejections(tsv(path), le.load_rejections(REJECTED if REJECTED.exists() else None))


def pin(a):
    parsed = {k.id: k for k in le.parse_links(json.loads(LINKS.read_text(encoding='utf-8')))}
    for p in (HAIKU, OPUS):  # a verdict under an older wording of its link is named, as `review` names it (C21-e-fa-d)
        two_vote.name(p.parent.relative_to(ROOT), two_vote.stale(tsv(p), parsed))
    ls = {k['id']: k for k in json.loads(LINKS.read_text(encoding='utf-8'))['links']}
    _, diseases, labels, _, _ = todo()
    names = {d: x['name'] for d, x in diseases.items()} | {d: n for d, n, _ in case_todo(labels).values()}
    subtype = conflicts()
    key = lambda link: ii.subtype_key(link['omim'], subtype[link['row']]) if link['row'] in subtype else link['omim']
    first = {(r['link'], r['pmid'], le.norm(r['quote'])): r for r in tsv(SOUND)}
    out = []
    opus = rechecked()
    for r in opus:
        k = first.get((r['link'], r['pmid'], le.norm(r['quote'])))
        if k is None: sys.exit(f'{r["link"]} {r["pmid"]}: rechecked quote not in {SOUND.name}')
        if not r['mark']: sys.exit(f'{r["link"]} {r["pmid"]}: no recheck yet (rerun the Opus check until 0 wait)')
        link = ls[r['link']]
        ok = r['sound'] == 'yes' and r['mark'] == 'supports'
        out.append({'omim': key(link), 'disease': names[link['omim']], 'hpo_id': link['hpo_id'],
                    'label': labels[link['hpo_id']], 'rows': link['row'], 'link': r['link'], 'pmid': r['pmid'],
                    'year': r['year'], 'title': r['title'], 'study_type': r['study_type'], 'quote': r['quote'],
                    'found_in': r['found_in'], 'verdict': 'accepted' if ok else 'rejected_on_recheck',
                    'first_check': f'{k["checker_model"]}: {k["mark"]}, sound. {k["reason"]}',
                    'recheck': f'{r["checker_model"]}: {r["mark"]}, {"sound" if r["sound"] == "yes" else "not sound"}. {r["reason"]}'})
    missing = set(first) - {(r['link'], r['pmid'], le.norm(r['quote'])) for r in opus}
    if missing: sys.exit(f'{len(missing)} sound quotes have no recheck row: {sorted(missing)[:3]}')
    out.sort(key=lambda r: (r['omim'], r['hpo_id'], int(r['pmid'])))
    with open(OUT, 'w', newline='', encoding='utf-8') as f:
        f.write('# G2.9f: quotes for one immune symptom per inborn error, found and marked sound by Haiku, rechecked by '
                'Opus (scripts/immunology/symptom_papers.py); read by import_iei.py\n')
        w = csv.DictWriter(f, FIELDS, delimiter='\t', lineterminator='\n')
        w.writeheader(); w.writerows(out)
    acc = [r for r in out if r['verdict'] == 'accepted']
    print(f'{len(out)} quotes rechecked: {len(acc)} accepted, {len(out) - len(acc)} rejected; links with an accepted quote: '
          f'{len({r["link"] for r in acc})} of {len(ls)}')


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    sub = ap.add_subparsers(dest='cmd', required=True)
    sub.add_parser('candidates').add_argument('out')
    for name in ('links', 'sound', 'pin'): sub.add_parser(name)
    a = ap.parse_args()
    {'candidates': candidates, 'links': links, 'sound': sound, 'pin': pin}[a.cmd](a)


if __name__ == '__main__':
    main()
