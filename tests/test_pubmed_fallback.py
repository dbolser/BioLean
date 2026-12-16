"""G3.19: when Europe PMC answers 5xx after its retries, the evidence search falls back to NCBI E-utilities.
HTTP is faked; no network."""
from __future__ import annotations

import json
import pathlib
import sys
import urllib.error
import urllib.parse

ROOT = pathlib.Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts/evidence"))
import link_evidence as le  # noqa: E402

EFETCH = """<?xml version="1.0"?><PubmedArticleSet>
<PubmedArticle><MedlineCitation><PMID>222</PMID><Article><Journal><JournalIssue><PubDate><MedlineDate>2019 Jan-Feb</MedlineDate>
</PubDate></JournalIssue></Journal><ArticleTitle>Second <i>paper</i></ArticleTitle><Abstract>
<AbstractText>Plain abstract.</AbstractText></Abstract></Article></MedlineCitation>
<PubmedData><ArticleIdList><ArticleId IdType="pubmed">222</ArticleId></ArticleIdList></PubmedData></PubmedArticle>
<PubmedArticle><MedlineCitation><PMID>111</PMID><Article><Journal><JournalIssue><PubDate><Year>2020</Year></PubDate>
</JournalIssue></Journal><ArticleTitle>First paper</ArticleTitle><Abstract>
<AbstractText Label="BACKGROUND">Lysosome failure.</AbstractText><AbstractText Label="RESULTS">It raised aggregation.</AbstractText>
</Abstract></Article></MedlineCitation><PubmedData><ArticleIdList><ArticleId IdType="pubmed">111</ArticleId>
<ArticleId IdType="pmc">PMC111</ArticleId></ArticleIdList><ReferenceList><Reference><ArticleIdList>
<ArticleId IdType="pmc">PMC999</ArticleId></ArticleIdList></Reference></ReferenceList></PubmedData></PubmedArticle>
</PubmedArticleSet>"""
PMC_XML = "<pmc-articleset><article><body><p>" + "Full text paragraph. " * 8 + "</p></body></article></pmc-articleset>"


class Web:
    """Europe PMC always 503 (after retries); E-utilities answers from a table."""

    def __init__(self) -> None:
        self.calls: list[str] = []

    def __call__(self, url: str) -> str | None:
        self.calls.append(url)
        if url.startswith(le.EPMC):
            raise urllib.error.HTTPError(url, 503, "Service Unavailable", None, None)  # type: ignore[arg-type]
        q = urllib.parse.parse_qs(urllib.parse.urlparse(url).query)
        assert q["tool"] == ["biolean-evidence"] and "email" not in q
        if "/esearch.fcgi" in url:
            return json.dumps({"esearchresult": {"idlist": ["111", "222"]}})
        if q["db"] == ["pmc"]:
            return PMC_XML
        return EFETCH


def no_wait() -> le.RateLimit:
    return le.RateLimit(0.34, sleep=lambda s: None)


def test_pubmed_query_translates_europe_pmc_fields() -> None:
    assert le.pubmed_query("EXT_ID:123") == "123[uid]"
    assert le.pubmed_query('TITLE:"lysosome failure" AND ABSTRACT:synuclein') == \
        '"lysosome failure"[ti] AND synuclein[tiab]'
    assert le.pubmed_query("(x) AND PUB_TYPE:review") == "(x) AND review[pt]"
    assert le.pubmed_query("x AND OPEN_ACCESS:y") == 'x AND "pubmed pmc open access"[filter]'
    assert le.pubmed_query("TITLE:(a OR b) AND KW:c") == "(a OR b) AND c"
    assert le.pubmed_query('"TNF: a review" AND α-synuclein') == '"TNF: a review" AND α-synuclein'


def test_records_have_europe_pmc_shape() -> None:
    recs = le.pubmed_records(EFETCH)
    assert [r["pmid"] for r in recs] == ["222", "111"]
    r = recs[1]
    assert r == {"pmid": "111", "pmcid": "PMC111", "pubYear": "2020", "title": "First paper",
                 "abstractText": "BACKGROUND: Lysosome failure. RESULTS: It raised aggregation.",
                 "isOpenAccess": "Y", "source": "pubmed"}  # fmt: skip
    assert recs[0]["pmcid"] == "" and recs[0]["pubYear"] == "2019" and recs[0]["title"] == "Second paper"
    p = le.Paper.from_epmc(r)
    assert (p.pmid, p.pmcid, p.year, p.open_access) == ("111", "PMC111", "2020", True)


def test_europe_pmc_down_falls_back_to_pubmed_and_caches_it(tmp_path: pathlib.Path) -> None:
    web, cache = Web(), le.Cache(tmp_path)
    epmc = le.EuropePMC(cache, web, le.PubMed(web, api_key="", limit=no_wait()))
    hits = epmc.search("lysosome AND synuclein", 5)
    assert [h["pmid"] for h in hits] == ["111", "222"]  # PubMed's relevance order kept
    assert all(h["source"] == "pubmed" for h in hits) and epmc.down
    # Europe PMC was asked once; the next search goes straight to NCBI.
    epmc.search("other", 5, "CITED desc")
    assert sum(u.startswith(le.EPMC) for u in web.calls) == 1
    # Full text comes from PMC too, and is cached under the Europe PMC URL.
    assert epmc.full_text("PMC111") == PMC_XML
    assert le.full_text_paragraphs(PMC_XML)
    # The record sits under the Europe PMC URL in its shape, marked with the source; a rerun asks nobody.
    url = f"{le.EPMC}/search?" + urllib.parse.urlencode({"query": "(lysosome AND synuclein) AND SRC:MED AND HAS_ABSTRACT:Y",
                                                         "resultType": "core", "pageSize": 5, "format": "json"})
    rec = cache.get("http", le._key(url))
    assert rec["source"] == "pubmed" and rec["url"] == url and len(rec["via"]) == 2
    assert json.loads(rec["body"])["resultList"]["result"] == hits
    n = len(web.calls)
    again = le.EuropePMC(cache, web, le.PubMed(web, api_key="", limit=no_wait()))
    assert again.search("lysosome AND synuclein", 5) == hits and again.full_text("PMC111") == PMC_XML
    assert len(web.calls) == n


def test_paper_lookup_by_pmid_falls_back() -> None:
    web = Web()
    epmc = le.EuropePMC(le.Cache(None), web, le.PubMed(web, api_key="", limit=no_wait()))
    assert epmc.paper("111")["title"] == "First paper"
    term = urllib.parse.parse_qs(urllib.parse.urlparse(web.calls[1]).query)["term"][0]
    assert term == "(111[uid]) AND hasabstract"


def test_a_404_or_400_is_not_a_fallback() -> None:
    calls = []
    epmc = le.EuropePMC(le.Cache(None), lambda url: (calls.append(url), None)[1])
    assert epmc.search("x", 5) == [] and not epmc.down and len(calls) == 1


def test_api_key_is_sent_and_rate_limit_spaces_calls() -> None:
    web = Web()
    pm = le.PubMed(web, api_key="K")
    assert pm.limit.interval == 0.11 and "api_key=K" in pm.url("esearch", term="x")
    slept, now = [], [0.0]
    lim = le.RateLimit(0.34, sleep=lambda s: (slept.append(round(s, 2)), now.__setitem__(0, now[0] + s)),
                       clock=lambda: now[0])  # fmt: skip
    for _ in range(3):
        lim.wait()
    assert slept == [0.34, 0.34]
