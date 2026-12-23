"""G3.19: when Europe PMC answers 5xx after its retries, the evidence search falls back to NCBI E-utilities.
G3.24: so does a timeout, and full texts fall back on their own. HTTP is faked; no network."""
from __future__ import annotations

import json
import pathlib
import sys
import urllib.error
import urllib.parse

ROOT = pathlib.Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts/evidence"))
import link_evidence as le  # noqa: E402
import pytest  # noqa: E402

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
    # A bracketed group with one level of nesting keeps its parentheses and loses the field prefix (searches
    # all fields); without this the prefix leaked and the PubMed query matched nothing (G3.17g-a-next: TYK2).
    assert le.pubmed_query("TITLE_ABS:(a AND (b OR c))") == "(a AND (b OR c))"
    # A searcher's PubMed-style TITLE/ABSTRACT: is read as Europe PMC's TITLE_ABS: before translation.
    assert le.pubmed_query('TITLE/ABSTRACT:(TYK2 AND (interferon OR IFN) AND ("type 1 diabetes" OR islet))') == \
        '(TYK2 AND (interferon OR IFN) AND ("type 1 diabetes" OR islet))'
    assert le.pubmed_query("TITLE/ABS:kinase") == "kinase[tiab]"


def test_records_have_europe_pmc_shape() -> None:
    recs = le.pubmed_records(EFETCH)
    assert [r["pmid"] for r in recs] == ["222", "111"]
    r = recs[1]
    assert r == {"pmid": "111", "pmcid": "PMC111", "pubYear": "2020", "title": "First paper",
                 "abstractText": "BACKGROUND: Lysosome failure. RESULTS: It raised aggregation.",
                 "isOpenAccess": "Y", "source": "pubmed"}  # fmt: skip
    assert recs[0]["pmcid"] == "" and recs[0]["pubYear"] == "2019" and recs[0]["title"] == "Second paper"
    p = le.Paper.from_epmc(r)
    assert (p.pmid, p.pmcid, p.year) == ("111", "PMC111", "2020")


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
    assert le.pubmed_query("EXT_ID:111") == "111[uid]"
    epmc.search("EXT_ID:111", 1, abstract=False)  # the second ask for a paper with no abstract (G3.43-d-a-a)
    term = urllib.parse.parse_qs(urllib.parse.urlparse(web.calls[-2]).query)["term"][0]
    assert term == "111[uid]"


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


PMC_FIXTURE = (ROOT / "tests/fixtures/pmc3531190_efetch.xml").read_text(encoding="utf-8")  # recorded 2026-12-17


class Silent(Web):
    """Europe PMC's full texts never answer (a timeout, as on 2026-12-17); its search answers; PMC serves a
    recorded efetch reply."""

    def __call__(self, url: str) -> str | None:
        self.calls.append(url)
        if url.startswith(le.EPMC) and url.endswith("/fullTextXML"):
            raise TimeoutError("The read operation timed out")
        if url.startswith(le.EPMC):
            return json.dumps({"resultList": {"result": []}})
        assert urllib.parse.parse_qs(urllib.parse.urlparse(url).query)["db"] == ["pmc"]
        return PMC_FIXTURE


def test_silent_full_texts_come_from_pmc_while_search_stays_on_europe_pmc(tmp_path: pathlib.Path) -> None:
    web, cache = Silent(), le.Cache(tmp_path)
    epmc = le.EuropePMC(cache, web, le.PubMed(web, api_key="", limit=no_wait()))
    assert epmc.full_text("PMC3531190") == PMC_FIXTURE and epmc.text_down and not epmc.down
    paras = le.full_text_paragraphs(PMC_FIXTURE)  # PMC's <pmc-articleset> wrapper reads like Europe PMC's XML
    assert len(paras) > 20 and paras[0].startswith("GenBank (1) is a comprehensive public database")
    rec = cache.get("http", le._key(f"{le.EPMC}/PMC3531190/fullTextXML"))
    assert rec["source"] == "pmc" and rec["body"] == PMC_FIXTURE
    # The next full text skips Europe PMC; the search still asks it.
    epmc.full_text("PMC2")
    assert epmc.search("x", 5) == [] and not epmc.down
    assert [u.startswith(le.EPMC) for u in web.calls] == [True, False, False, True]


def test_a_search_timeout_falls_back_to_pubmed() -> None:
    import socket

    web = Web()
    epmc = le.EuropePMC(le.Cache(None), lambda u: (_ for _ in ()).throw(urllib.error.URLError(socket.timeout()))
                        if u.startswith(le.EPMC) else web(u), le.PubMed(web, api_key="", limit=no_wait()))  # fmt: skip
    assert [h["pmid"] for h in epmc.search("x", 5)] == ["111", "222"] and epmc.down


def test_is_down() -> None:
    http = lambda code: urllib.error.HTTPError("u", code, "", None, None)  # type: ignore[arg-type]  # noqa: E731
    assert le.is_down(http(500)) and le.is_down(http(503)) and le.is_down(TimeoutError())
    assert le.is_down(http(429)) and le.is_down(urllib.error.URLError("refused")) and not le.is_down(http(403)) and not le.is_down(ValueError())


def test_refetch_pubmed_asks_europe_pmc_again_and_replaces_the_record(tmp_path: pathlib.Path) -> None:
    down, cache = Web(), le.Cache(tmp_path)
    le.EuropePMC(cache, down, le.PubMed(down, api_key="", limit=no_wait())).search("x", 5)  # cached from PubMed
    up = Silent()  # Europe PMC's search answers again (with no hits)
    assert le.EuropePMC(cache, up).search("x", 5) != []  # by default the PubMed answer stays
    assert le.EuropePMC(cache, up, refetch_pubmed=True).search("x", 5) == []
    assert len(up.calls) == 1 and le.EuropePMC(cache, up).search("x", 5) == []  # replaced: no source, no call
    # While Europe PMC is still down, the PubMed record stands and PubMed is not asked again.
    le.EuropePMC(cache, down, le.PubMed(down, api_key="", limit=no_wait())).search("y", 5)
    n = len(down.calls)
    again = le.EuropePMC(cache, down, le.PubMed(down, api_key="", limit=no_wait()), refetch_pubmed=True)
    assert [h["pmid"] for h in again.search("y", 5)] == ["111", "222"] and again.down
    assert [h["pmid"] for h in again.search("y", 5)] == ["111", "222"] and len(down.calls) == n + 1  # Europe PMC only


def test_a_pmc_copy_without_a_body_is_not_cached(tmp_path: pathlib.Path) -> None:
    web, cache = Web(), le.Cache(tmp_path)
    web_nobody = lambda u: "<pmc-articleset><article><front/></article></pmc-articleset>" if "db=pmc" in u else web(u)  # noqa: E731
    epmc = le.EuropePMC(cache, web_nobody, le.PubMed(web_nobody, api_key="", limit=no_wait()))
    assert epmc.full_text("PMC5") is None and cache.get("http", le._key(f"{le.EPMC}/PMC5/fullTextXML")) is None


def test_a_persistent_429_falls_back_to_pubmed() -> None:
    web = Web()
    busy = lambda u: (_ for _ in ()).throw(urllib.error.HTTPError(u, 429, "", None, None)) if u.startswith(le.EPMC) else web(u)  # noqa: E731
    epmc = le.EuropePMC(le.Cache(None), busy, le.PubMed(web, api_key="", limit=no_wait()))
    assert [h["pmid"] for h in epmc.search("x", 5)] == ["111", "222"] and epmc.down


def test_a_reset_mid_read_retries_then_falls_back_to_pubmed() -> None:
    """G3.24-a: a TCP reset or TLS drop during read() is a bare ConnectionError or ssl.SSLError, not a URLError."""
    import ssl

    for err in (ConnectionResetError(104, "Connection reset by peer"), ssl.SSLError("record layer failure")):
        class Dropped:
            def __enter__(self) -> "Dropped":
                return self

            def __exit__(self, *a: object) -> None:
                pass

            def read(self) -> bytes:
                raise err

        opened: list[str] = []
        waits: list[float] = []

        def epmc_fetch(url: str) -> str | None:
            return le.urllib_fetch(url, sleep=waits.append,
                                   open_url=lambda req, timeout: opened.append(req.full_url) or Dropped())  # noqa: ARG005

        web = Web()
        epmc = le.EuropePMC(le.Cache(None), lambda u: epmc_fetch(u) if u.startswith(le.EPMC) else web(u),
                            le.PubMed(web, api_key="", limit=no_wait()))  # fmt: skip
        assert [h["pmid"] for h in epmc.search("x", 5)] == ["111", "222"] and epmc.down
        assert len(opened) == 3 and waits == [1.0, 2.0]  # other_tries, then the fallback
        assert le.is_down(err)


def test_full_text_from_pmc_never_asks_europe_pmc_and_keeps_its_cache(tmp_path: pathlib.Path,
                                                                    monkeypatch: pytest.MonkeyPatch) -> None:  # fmt: skip
    """G3.24-b: `text_from="pmc"` reads uncached full texts from PMC's efetch from the start, cached under the Europe
    PMC URL as the fallback caches them; a text Europe PMC served earlier is read from the cache."""
    web, cache = Silent(), le.Cache(tmp_path)
    cache.put("http", le._key(f"{le.EPMC}/PMC7/fullTextXML"), {"url": "u", "body": "<article>old</article>"})
    epmc = le.EuropePMC(cache, web, le.PubMed(web, api_key="", limit=no_wait()), text_from="pmc")
    assert epmc.text_down and not epmc.down
    assert epmc.full_text("PMC3531190") == PMC_FIXTURE and epmc.full_text("PMC7") == "<article>old</article>"
    assert len(web.calls) == 1 and not web.calls[0].startswith(le.EPMC)
    q = urllib.parse.parse_qs(urllib.parse.urlparse(web.calls[0]).query)
    assert q == {"db": ["pmc"], "id": ["3531190"], "retmode": ["xml"], "tool": ["biolean-evidence"]}  # no email, no key
    rec = cache.get("http", le._key(f"{le.EPMC}/PMC3531190/fullTextXML"))
    assert rec["source"] == "pmc" and rec["body"] == PMC_FIXTURE
    # Same text shape as the Europe PMC path: a later run on the default source reads it and asks nobody.
    again = le.EuropePMC(cache, web, le.PubMed(web, api_key="", limit=no_wait()))
    assert again.full_text("PMC3531190") == PMC_FIXTURE and len(web.calls) == 1
    # The environment chooses too; a misspelt source is an error, not a silent default.
    monkeypatch.setenv("BIOLEAN_FULL_TEXT", "pmc")
    assert le.EuropePMC(le.Cache(None), web).text_down
    with pytest.raises(ValueError, match="full-text source"):
        le.EuropePMC(le.Cache(None), web, text_from="ncbi")


def test_europe_pmc_full_text_is_asked_once_with_a_short_timeout(tmp_path: pathlib.Path) -> None:
    """G3.24-b: fullTextXML connected but never answered (2026-12-18). Its one try waits TEXT_TIMEOUT, not 3 tries of
    60 s, then PMC answers; searches keep the full retries and timeout."""
    timeouts: list[float] = []

    def hang(req: object, timeout: float) -> object:
        timeouts.append(timeout)
        raise urllib.error.URLError(TimeoutError("timed out"))

    web = Silent()
    text_fetch = lambda u: le.quick_fetch(u, open_url=hang, sleep=lambda s: None)  # noqa: E731
    epmc = le.EuropePMC(le.Cache(tmp_path), web, le.PubMed(web, api_key="", limit=no_wait()), text_fetch=text_fetch)
    assert epmc.full_text("PMC3531190") == PMC_FIXTURE and epmc.text_down
    assert timeouts == [le.TEXT_TIMEOUT] and le.TEXT_TIMEOUT <= 15
    assert le.EuropePMC(le.Cache(None)).text_fetch is le.quick_fetch  # the default for the real fetch
    assert le.EuropePMC(le.Cache(None), web).text_fetch is web  # a stand-in fetch serves both


def test_full_text_flag_is_on_run_and_check() -> None:
    for cmd in (["run"], ["check", "--quotes", "q"]):
        a = le.parser().parse_args([*cmd, "--links", "l", "--out", "o", "--full-text", "pmc"])
        assert a.full_text == "pmc"
    assert le.parser().parse_args(["run", "--links", "l", "--out", "o"]).full_text is None  # env, then pmc (G3.24-c)
