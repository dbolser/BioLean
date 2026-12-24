"""G3.5 evidence search: every step with Europe PMC and the models faked. No network, no model call."""
from __future__ import annotations

import json
import pathlib
import sys
import urllib.parse
from dataclasses import replace

import pytest

ROOT = pathlib.Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts/evidence"))
import link_evidence as le  # noqa: E402

LINK = le.Link(id="X1", agent="Lysosome failure", effect="raises", target="synuclein aggregation",
               context="Parkinson's disease", lean={"name": "lys_agg", "text": "lysosomes lower aggregation",
                                                    "claim": ".effect autophagy .neg (.process inclusionAssembly)"})  # fmt: skip

ABSTRACT_1 = ("<h4>Background</h4>We knocked out GBA1 in neurons. Loss of glucocerebrosidase caused lysosome "
              "failure, which led to accumulation of α‐synuclein aggregates in cultured neurons. Other text.")  # fmt: skip
ABSTRACT_2 = "Lysosomal failure did not change synuclein aggregation in mice. More text follows here."
FULL_TEXT = ("<article><body><sec><p>Short.</p><p>In the knockout neurons, lysosome failure raised synuclein "
             "aggregation threefold, showing that lysosome failure drives synuclein aggregation in neurons.</p>"
             "<p>An unrelated paragraph about the weather in the laboratory, long enough to be kept as text.</p>"
             "</sec></body></article>")  # fmt: skip


def epmc_record(pmid: str, abstract: str, oa: bool = False) -> dict:
    return {"pmid": pmid, "pmcid": f"PMC{pmid}" if oa else "", "pubYear": "2020", "title": f"Paper {pmid}",
            "abstractText": abstract, "isOpenAccess": "Y" if oa else "N"}  # fmt: skip


class FakeWeb:
    """Answers Europe PMC URLs from a table; counts calls."""

    def __init__(self) -> None:
        self.calls: list[str] = []
        self.records = {"111": epmc_record("111", ABSTRACT_1, oa=True), "222": epmc_record("222", ABSTRACT_2)}

    def __call__(self, url: str) -> str | None:
        self.calls.append(url)
        if url.endswith("/PMC111/fullTextXML"):
            return FULL_TEXT
        if "fullTextXML" in url:
            return None
        q = urllib.parse.parse_qs(urllib.parse.urlparse(url).query)["query"][0]
        if "EXT_ID:" in q:
            pmid = q.split("EXT_ID:")[1].split(")")[0]
            hits = [self.records[pmid]] if pmid in self.records else []
        else:
            hits = list(self.records.values())
        return json.dumps({"resultList": {"result": hits}})


class FakeModel:
    def __init__(self, name: str, answer) -> None:
        self.name, self.answer, self.calls = name, answer, []

    def __call__(self, system: str, prompt: str, schema: dict, same_as=None) -> le.Reply:
        self.calls.append((system, prompt))
        return le.Reply(self.answer(system, prompt), 0.01, f"fake-{self.name}")


def searcher_answer(system: str, prompt: str) -> dict:
    if system == le.QUERY_SYSTEM:
        return {"queries": [{"query": "lysosome AND synuclein", "angle": "for"},
                            {"query": "lysosome NOT synuclein", "angle": "against"}]}  # fmt: skip
    return {"quotes": [
        {"pmid": "111", "quote": "Loss of glucocerebrosidase caused lysosome failure, which led to accumulation of "
                                 "α-synuclein aggregates in cultured neurons.", "stance": "support"},
        {"pmid": "111", "quote": "lysosome failure drives synuclein aggregation in neurons", "stance": "support"},
        {"pmid": "222", "quote": "Lysosomal failure did not change synuclein aggregation in mice.", "stance": "oppose"},
        {"pmid": "222", "quote": "This sentence is not in the paper at all, made up.", "stance": "support"},
        {"pmid": "999", "quote": "A paper the search never returned.", "stance": "support"},
    ]}  # fmt: skip


def checker_answer(system: str, prompt: str) -> dict:
    quote = prompt.split('Quote: "')[1]
    if "did not change" in quote:
        return {"study_type": "animal", "says_link": "yes", "right_direction": "not applicable", "mark": "refutes",
                "sound": True, "reason": "no change"}  # fmt: skip
    if "drives" in quote:  # the checker says sound but only partly says the link: the script overrules
        return {"study_type": "cell", "says_link": "partly", "right_direction": "yes", "mark": "supports",
                "sound": True, "reason": "partly"}  # fmt: skip
    return {"study_type": "cell", "says_link": "yes", "right_direction": "yes", "mark": "supports", "sound": True,
            "reason": "states it"}  # fmt: skip


def args(tmp: pathlib.Path, links: pathlib.Path, **kw) -> object:
    base = dict(links=str(links), ids=None, out=str(tmp / "out"), lean=str(tmp / "Out.lean"), cache=str(tmp / "cache"),
                no_cache=False, workers=2, queries=2, per_query=5, max_papers=10, batch=6, paragraphs=3,
                searcher_model="s", checker_model="c", sort="both", link_workers=1)  # fmt: skip
    base.update(kw)
    return type("A", (), base)()


@pytest.fixture
def links_file(tmp_path: pathlib.Path) -> pathlib.Path:
    p = tmp_path / "links.json"
    p.write_text(json.dumps({"context": "Parkinson's disease",
                             "lean": {"imports": ["BioLean"], "namespace": "T"},
                             "links": [{"id": "X1", "agent": LINK.agent, "effect": "raises", "target": LINK.target,
                                        "lean": LINK.lean}]}))  # fmt: skip
    return p


def test_norm_and_find_quote() -> None:
    assert le.norm("α‐synuclein  “x” – y (a )") == 'α-synuclein "x" - y (a)'
    secs = {"abstract": [le.plain(ABSTRACT_1)]}
    assert le.find_quote("which led to accumulation of α-synuclein aggregates", secs) == "abstract"
    assert le.find_quote("which led to accumulation of alpha-synuclein aggregates", secs) == ""
    assert le.find_quote("Background: We knocked out GBA1 in neurons.", secs) == ""  # section label is not text
    assert le.find_quote("short", secs) == ""  # too short to count
    stats = le.plain("<h4>Results</h4>Fewer cells (P < 0.001 and P > 0.2) died.<sup>®</sup> <i>In vivo</i> too.")
    assert stats == "Results Fewer cells (P < 0.001 and P > 0.2) died. ® In vivo too."
    assert le.plain("x <y than z> w") == "x <y than z> w"
    two = {"full text": ["The first paragraph ends here.", "Second unrelated one starts now."]}
    assert le.find_quote("first paragraph ends here. Second unrelated one starts", two) == ""
    assert le.find_quote("Second unrelated one starts", two) == "full text"


def test_full_text_paragraphs_and_pick() -> None:
    paras = le.full_text_paragraphs(FULL_TEXT)
    assert len(paras) == 2  # "Short." dropped
    assert le.pick_paragraphs(paras, LINK, 3) == [paras[0]]  # the weather paragraph names neither end
    assert le.full_text_paragraphs("not xml") == []


def test_pick_reads_unicode_hyphens_and_greek() -> None:
    """PMID 36873087 (PMC9981422) writes "alpha‐mannosidase" with U+2010; its causal paragraph once ranked 15th (G3.15k-b)."""
    real = ("In patients with AM, decreased alpha\u2010mannosidase activity results in increased serum oligosaccharide "
            "levels, and an impaired immune response with decreased serum IgG levels. Thus, a decrease in serum "
            "oligosaccharides and an increase in IgG levels can be indicative of successful treatment in patients with "
            "AM and were evaluated in this pooled analysis.")  # fmt: skip
    rival = ("Circulating immunoglobulin concentration was decreased in two patients; circulating immunoglobulin "
             "concentration was otherwise normal across the cohort and decreased only after infection.")  # fmt: skip
    link = le.Link(id="X", agent="MAN2B1 lysosomal alpha-mannosidase deficiency", effect="raises",
                   target="decreased circulating immunoglobulin concentration", context="alpha-mannosidosis", lean={})
    assert "alpha-mannosidase" in le.words(real)
    assert le.pick_paragraphs([rival, real], link, 1) == [real]  # names both ends, so it outranks the wordier rival
    assert le.words("α‐mannosidase ― β\u00a0cells") == le.words("alpha-mannosidase - beta cells")


def test_full_text_is_read_for_a_pmc_author_manuscript(tmp_path: pathlib.Path) -> None:
    """Europe PMC marks PMC author manuscripts isOpenAccess "N" (31827267/PMC7268202) but serves their full text:
    `run` must read it, as `check` does (C18). A paper with no PMCID is never asked for."""
    web = FakeWeb()
    epmc = le.EuropePMC(le.Cache(tmp_path), web)
    manuscript = le.Paper.from_epmc(epmc_record("111", ABSTRACT_1, oa=True) | {"isOpenAccess": "N"})
    le.load_full_text(epmc, manuscript, LINK, 3)
    assert manuscript.full_text and "threefold" in manuscript.full_text[0]
    no_pmc = le.Paper.from_epmc(epmc_record("222", ABSTRACT_2))
    le.load_full_text(epmc, no_pmc, LINK, 3)
    assert no_pmc.full_text == [] and sum("fullTextXML" in u for u in web.calls) == 1


def test_run_end_to_end(tmp_path: pathlib.Path, links_file: pathlib.Path) -> None:
    web = FakeWeb()
    s, c = FakeModel("searcher", searcher_answer), FakeModel("checker", checker_answer)
    summary = le.cmd_run(args(tmp_path, links_file), s, c, le.EuropePMC(le.Cache(tmp_path / "cache"), web))
    rows = le.read_tsv(tmp_path / "out" / "marks.tsv")
    assert [r["id"] for r in rows] == ["X1-01", "X1-02", "X1-03", "X1-04"]  # PMID 999 was never searched
    by = {r["id"]: r for r in rows}
    assert by["X1-01"]["found_in"] == "abstract" and by["X1-01"]["sound"] == "yes"
    assert by["X1-02"]["found_in"] == "full text" and by["X1-02"]["sound"] == "no"  # says_link partly
    assert by["X1-03"]["mark"] == "refutes" and by["X1-03"]["sound"] == "yes"
    assert by["X1-04"]["found_in"] == "not found" and by["X1-04"]["sound"] == "no"
    assert len(c.calls) == 3  # the checker only sees quotes found in their paper
    searches = [u for u in web.calls if "fullTextXML" not in u]
    assert len(searches) == 4 and sum("sort=CITED+desc" in u for u in searches) == 2  # 2 queries x 2 orders
    assert sum("Full-text paragraph holding the quote" in prompt for _, prompt in c.calls) == 1
    link = summary["links"][0]
    assert (link["sound_supports"], link["sound_refutes"], link["meets_g3_large_bar"]) == (1, 1, False)
    # 2 searcher calls + 3 checker calls at 0.01 each, over 2 sound quotes
    assert summary["cost_per_sound_quote_usd"] == pytest.approx(0.025)
    assert summary["checker_cost_per_sound_quote_usd"] == pytest.approx(0.015)
    lean = (tmp_path / "Out.lean").read_text()
    assert "def lys_agg : Statement where" in lean
    assert "polarity := .supports" in lean and "polarity := .refutes" in lean
    assert "kind := .inVitro" in lean and "kind := .mechanistic" in lean
    assert "made up" not in lean and "drives" not in lean
    assert lean.startswith("import BioLean\n") and lean.rstrip().endswith("end T")


def test_links_in_parallel_keep_their_order(tmp_path: pathlib.Path) -> None:
    p = tmp_path / "links.json"
    p.write_text(json.dumps({"context": "Parkinson's disease", "links": [
        {"id": i, "agent": LINK.agent, "effect": "raises", "target": LINK.target} for i in ("X1", "X2", "X3")]}))
    s, c = FakeModel("searcher", searcher_answer), FakeModel("checker", checker_answer)
    summary = le.cmd_run(args(tmp_path, p, link_workers=3, lean=None), s, c,
                         le.EuropePMC(le.Cache(tmp_path / "cache"), FakeWeb()))  # fmt: skip
    assert [x["link"] for x in summary["links"]] == ["X1", "X2", "X3"]
    ids = [r["id"] for r in le.read_tsv(tmp_path / "out" / "marks.tsv")]
    assert ids == [f"{k}-0{i}" for k in ("X1", "X2", "X3") for i in range(1, 5)]


def test_cache_makes_a_rerun_free(tmp_path: pathlib.Path, links_file: pathlib.Path) -> None:
    web = FakeWeb()
    cache = le.Cache(tmp_path / "cache")
    s, c = FakeModel("searcher", searcher_answer), FakeModel("checker", checker_answer)
    cs, cc = le.CachedModel(s, cache), le.CachedModel(c, cache)
    first = le.cmd_run(args(tmp_path, links_file), cs, cc, le.EuropePMC(cache, web))
    n_web, n_s, n_c = len(web.calls), len(s.calls), len(c.calls)
    second = le.cmd_run(args(tmp_path, links_file), cs, cc, le.EuropePMC(cache, web))
    assert (len(web.calls), len(s.calls), len(c.calls)) == (n_web, n_s, n_c)
    assert second["cost_total_usd"] == first["cost_total_usd"]  # cached replies keep their first cost


def test_check_mode_and_compare(tmp_path: pathlib.Path, links_file: pathlib.Path) -> None:
    known = tmp_path / "known.tsv"
    known.write_text(
        "id\tlink\tpmid\tstance\tsays_link\tsound\tquote\n"
        "K1\tX1\t111\tsupport\tyes\tyes\tLoss of glucocerebrosidase caused lysosome failure, which led to "
        "accumulation of α-synuclein aggregates in cultured neurons.\n"
        "K2\tX1\t111\tsupport\tpartly\tyes\tlysosome failure drives synuclein aggregation in neurons\n"
        "K3\tX1\t222\toppose\tyes\tno\tLysosomal failure did not change synuclein aggregation in mice.\n"
        "K4\tX1\t999\tsupport\tyes\tyes\tA paper Europe PMC does not have at all, in this test.\n")  # fmt: skip
    c = FakeModel("checker", checker_answer)
    a = args(tmp_path, links_file, quotes=str(known), lean=None)
    le.cmd_check(a, c, le.EuropePMC(le.Cache(None), FakeWeb()))
    ours = le.read_tsv(tmp_path / "out" / "marks.tsv")
    assert [r["id"] for r in ours] == ["K1", "K2", "K3", "K4"]
    assert ours[1]["found_in"] == "full text"  # the quote is not in the abstract, so the full text is read
    assert ours[3]["reason"] == "paper not found in Europe PMC" and ours[3]["sound"] == "no"
    assert len(c.calls) == 3
    res = le.compare(le.known_rows(known), ours)
    assert res["quotes_compared"] == 4 and res["sound_agree"] == 1
    assert res["links"][0]["known_papers_sound_support"] == 2 and res["links"][0]["our_papers_sound_support"] == 1


def test_kappa() -> None:
    assert le.kappa([("yes", "yes"), ("no", "no")]) == 1
    assert le.kappa([("yes", "no"), ("no", "yes")]) == -1
    assert le.kappa([]) is None


def test_lean_keeps_a_papers_sound_dissent() -> None:
    """One quote per paper and polarity: a paper's sound refutation stays beside its support (PR 163 review)."""
    def row(pmid: str, mark: str, quote: str) -> dict[str, str]:
        return {"link": "X1", "pmid": pmid, "year": "2020", "study_type": "cell", "mark": mark, "sound": "yes",
                "quote": quote}  # fmt: skip

    rows = [row("111", "refutes", "against"), row("111", "supports", "for"), row("111", "supports", "for again"),
            row("222", "supports", "other")]  # fmt: skip
    lean = le.lean_statements([LINK], rows, {"imports": ["BioLean"]}, "marks.tsv")
    assert lean.count("pmid := 111") == 2 and lean.count("pmid := 222") == 1
    assert lean.index('note := "for"') < lean.index('note := "against"') < lean.index("pmid := 222")
    assert "for again" not in lean


def test_links_file_is_valid() -> None:
    links, cfg = le.load_links(ROOT / "data/evidence/parkinsons_links.json")
    known = {r["link"] for r in le.read_tsv(ROOT / "data/stress/12/chain/marks.tsv")}
    assert {k.id for k in links} == known
    assert all(k.lean["claim"].startswith(".effect ") for k in links)
    with pytest.raises(ValueError):
        le.load_links(ROOT / "data/evidence/parkinsons_links.json", ["nope"])


def test_sound_needs_the_right_direction_for_support() -> None:
    paper = le.Paper.from_epmc(epmc_record("222", ABSTRACT_2))
    cand = le.Candidate("X1", "222", "Lysosomal failure did not change synuclein aggregation in mice.", "support")

    def answer(mark: str, direction: str):
        return FakeModel("c", lambda s, p: {"study_type": "animal", "says_link": "yes", "right_direction": direction,
                                            "mark": mark, "sound": True, "reason": "r"})  # fmt: skip

    assert le.check_quote(LINK, paper, cand, answer("supports", "no"))["sound"] == "no"
    assert le.check_quote(LINK, paper, cand, answer("supports", "yes"))["sound"] == "yes"
    assert le.check_quote(LINK, paper, cand, answer("refutes", "not applicable"))["sound"] == "yes"


def test_check_rerun_keeps_reviewer_rejections(tmp_path: pathlib.Path) -> None:
    """Bug from G2.13e (PR 419): rerunning `check` rewrote the recheck's marks without the reviewer's rejections. Now
    `--rejected` applies after every check, to the rows checked today (a rerun from cache) and to the rows kept for the
    links `--ids` leaves out."""
    quote = ("Loss of glucocerebrosidase caused lysosome failure, which led to accumulation of α-synuclein "
             "aggregates in cultured neurons.")  # fmt: skip
    links = tmp_path / "links.json"
    links.write_text(json.dumps({"context": "Parkinson's disease", "lean": {"imports": ["BioLean"], "namespace": "T"},
                                 "links": [{"id": i, "agent": LINK.agent, "effect": "raises", "target": LINK.target,
                                            "lean": f"{LINK.lean}{i}"} for i in ("X1", "X2")]}))  # fmt: skip
    quotes = tmp_path / "quotes.tsv"
    quotes.write_text("id\tlink\tpmid\tstance\tquote\n" + "".join(f"{i}\t{i}\t111\tsupport\t{quote}\n" for i in ("X1", "X2")))
    rej = tmp_path / "rejected.tsv"
    rej.write_text(f"link\tpmid\treason\tby\tquote\nX1\t111\tnot this disease\ta reviewer\t{quote}\n"
                   "X2\t111\tnot this disease\ta reviewer\t\n", encoding="utf-8")  # fmt: skip
    cache = le.Cache(tmp_path / "cache")
    c = FakeModel("checker", checker_answer)
    sound = lambda: {r["link"]: r["sound"] for r in le.read_tsv(tmp_path / "out" / "marks.tsv")}
    le.cmd_check(args(tmp_path, links, quotes=str(quotes), lean=None), le.CachedModel(c, cache),
                 le.EuropePMC(cache, FakeWeb()))  # the old way: no rejections, both sound
    assert sound() == {"X1": "yes", "X2": "yes"}
    a = lambda ids: args(tmp_path, links, quotes=str(quotes), lean=None, rejected=str(rej), ids=ids)
    for ids in (None, "X1"):  # a full rerun from cache, then one that keeps X2's rows from the earlier marks
        summary = le.cmd_check(a(ids), le.CachedModel(NoCLI("checker"), cache),
                               le.EuropePMC(cache, FakeWeb()))  # NoCLI: no model call  # fmt: skip
        assert sound() == {"X1": "no", "X2": "no"}
        rows = le.read_tsv(tmp_path / "out" / "marks.tsv")
        assert all(r["reason"].startswith("rejected in review (a reviewer): not this disease") for r in rows)
        assert rows[0]["reason"].count("rejected in review") == 1  # applied once, not stacked
        assert summary["links"][0]["papers_with_sound_support"] == 0
        assert rows[1]["reason"].count("rejected in review") == 1  # the kept X2 row too


def test_check_mode_drops_duplicate_quotes(tmp_path: pathlib.Path, links_file: pathlib.Path) -> None:
    known = tmp_path / "known.tsv"
    row = "K\tX1\t222\toppose\tyes\tno\tLysosomal failure did not change synuclein aggregation in mice.\n"
    known.write_text("id\tlink\tpmid\tstance\tsays_link\tsound\tquote\n" + row + row)
    c = FakeModel("checker", checker_answer)
    le.cmd_check(args(tmp_path, links_file, quotes=str(known), lean=None), c, le.EuropePMC(le.Cache(None), FakeWeb()))
    assert len(le.read_tsv(tmp_path / "out" / "marks.tsv")) == 1 and len(c.calls) == 1


def test_full_text_server_error_falls_back_to_the_abstract(tmp_path: pathlib.Path) -> None:
    """Europe PMC answers some full texts with HTTP 500 every time; that must not stop the link (G3.8). PMC is
    asked for its copy (G3.24); when it fails too, the abstract is all we read."""
    import urllib.error

    def fetch(url: str) -> str | None:
        raise urllib.error.HTTPError(url, 500, "", None, None)  # type: ignore[arg-type]

    cache = le.Cache(tmp_path)
    calls = []
    epmc = le.EuropePMC(cache, lambda url: (calls.append(url), fetch(url))[1])
    assert epmc.full_text("PMC1") is None and epmc.full_text("PMC1") is None
    assert len(calls) == 2 and not epmc.text_down  # Europe PMC, then PMC; a failed paper is not asked again
    # but a copy another worker cached meanwhile is used
    cache.put("http", le._key(f"{le.EPMC}/PMC1/fullTextXML"), {"url": "", "body": "<article/>"})
    assert epmc.full_text("PMC1") == "<article/>" and len(calls) == 2
    # The failure is not cached: a later run asks again and gets the text.
    assert le.EuropePMC(cache, lambda url: "<article/>").full_text("PMC1") == "<article/>"


def test_reviewer_rejection_overrides_a_sound_mark(tmp_path: pathlib.Path) -> None:
    p = tmp_path / "rejected.tsv"
    p.write_text("link\tpmid\treason\tby\nL1\t111\tsays alters, not lowers\ta reviewer\n", encoding="utf-8")
    rows = [{"link": "L1", "pmid": "111", "sound": "yes", "reason": "ok"},
            {"link": "L1", "pmid": "222", "sound": "yes", "reason": "ok"},
            {"link": "L2", "pmid": "111", "sound": "yes", "reason": "ok"}]  # fmt: skip
    out = le.apply_rejections(rows, le.load_rejections(p))
    assert [r["sound"] for r in out] == ["no", "yes", "yes"]
    assert out[0]["reason"].startswith("rejected in review (a reviewer): says alters, not lowers")
    assert le.load_rejections(None) == {}


def _seeded_links(tmp_path: pathlib.Path, seeds: list[str]) -> pathlib.Path:
    p = tmp_path / "seeded.json"
    p.write_text(json.dumps({"context": "Parkinson's disease", "lean": {"imports": ["BioLean"], "namespace": "T"},
                             "links": [{"id": "X1", "agent": LINK.agent, "effect": "raises", "target": LINK.target,
                                        "lean": LINK.lean, "seed_pmids": seeds}]}))  # fmt: skip
    return p


def test_seed_papers_are_read_first_and_can_settle_a_link(tmp_path: pathlib.Path) -> None:
    """Two seed papers each with a sound supporting quote: no search is run."""
    web = FakeWeb()
    web.records["333"] = epmc_record("333", "Lysosome failure raised synuclein aggregation in patient neurons today.")

    def answer(system: str, prompt: str) -> dict:
        if system == le.QUERY_SYSTEM:
            raise AssertionError("a settled link is not searched")
        return {"quotes": [
            {"pmid": "111", "quote": "Loss of glucocerebrosidase caused lysosome failure, which led to accumulation of "
                                     "α-synuclein aggregates in cultured neurons.", "stance": "support"},
            {"pmid": "333", "quote": "Lysosome failure raised synuclein aggregation in patient neurons today.",
             "stance": "support"}]}  # fmt: skip

    s, c = FakeModel("searcher", answer), FakeModel("checker", checker_answer)
    summary = le.cmd_run(args(tmp_path, _seeded_links(tmp_path, ["111", "333", "404"])), s, c,
                         le.EuropePMC(le.Cache(tmp_path / "cache"), web))  # fmt: skip
    link = summary["links"][0]
    assert link["settled_by_seeds"] is True and link["meets_g3_large_bar"] is True
    assert (link["seed_pmids"], link["seed_papers_read"], link["seed_papers_with_sound_support"]) == (3, 2, 2)
    assert not [u for u in web.calls if "EXT_ID" not in urllib.parse.unquote_plus(u) and "fullTextXML" not in u]


class AbstractlessWeb(FakeWeb):
    """Europe PMC as it is: a search with `HAS_ABSTRACT:Y` never returns a paper without an abstract."""

    def __call__(self, url: str) -> str | None:
        if url.endswith("/PMC444/fullTextXML"):
            self.calls.append(url)
            return FULL_TEXT
        body = super().__call__(url)
        if body is None or "HAS_ABSTRACT:Y" not in urllib.parse.unquote_plus(url):
            return body
        hits = json.loads(body)["resultList"]["result"]
        return json.dumps({"resultList": {"result": [h for h in hits if h["abstractText"]]}})


def test_a_paper_without_an_abstract_is_found_when_it_is_in_pmc() -> None:
    """G3.43-d-a-a: Boone 2011 (21739587, PMC3140606) has no abstract, so the `HAS_ABSTRACT:Y` lookup missed it and its
    quotes read "paper not found in Europe PMC". A paper in PMC is looked up again without the filter; one without a
    PMC id still is not found (there is nothing to read)."""
    web = AbstractlessWeb()
    web.records["444"] = {**epmc_record("444", "", oa=True), "abstractText": None}
    web.records["555"] = epmc_record("555", "")
    epmc = le.EuropePMC(le.Cache(None), web)
    assert epmc.paper("444")["pmcid"] == "PMC444"
    assert epmc.paper("555") is None
    assert epmc.paper("111")["pmid"] == "111"
    assert sum("EXT_ID:111" in urllib.parse.unquote_plus(u) for u in web.calls) == 1  # one lookup when it has one


def test_a_seed_without_an_abstract_is_read_from_its_full_text(tmp_path: pathlib.Path) -> None:
    web = AbstractlessWeb()
    web.records["444"] = {**epmc_record("444", "", oa=True), "abstractText": None}
    quote = "lysosome failure drives synuclein aggregation in neurons"

    def answer(system: str, prompt: str) -> dict:
        assert system != le.QUERY_SYSTEM
        return {"quotes": [{"pmid": "444", "quote": quote, "stance": "support"}]}

    def check(system: str, prompt: str) -> dict:
        return {"study_type": "cell", "says_link": "yes", "right_direction": "yes", "mark": "supports",
                "sound": True, "reason": "states it"}  # fmt: skip

    web.records["666"] = {**epmc_record("666", "", oa=True), "abstractText": None}  # PMC serves it no text
    s, c = FakeModel("searcher", answer), FakeModel("checker", check)
    summary = le.cmd_run(args(tmp_path, _seeded_links(tmp_path, ["444", "666"]), max_papers=0), s, c,
                         le.EuropePMC(le.Cache(tmp_path / "cache"), web))  # fmt: skip
    link = summary["links"][0]
    assert (link["seed_papers_read"], link["seed_papers_with_sound_support"]) == (1, 1)
    assert "PMID 666" not in s.calls[0][1]  # nothing to read, so not sent
    assert "Abstract:" not in s.calls[0][1]  # no empty abstract line in the extractor's prompt
    assert "No abstract." in c.calls[0][1] and quote in c.calls[0][1]


def test_kept_seed_quotes_still_settle_a_link(tmp_path: pathlib.Path) -> None:
    """`--keep-earlier` with a new extractor: the earlier seed quotes count before the search decision (Codex, PR 94)."""
    web = FakeWeb()
    web.records["333"] = epmc_record("333", "Lysosome failure raised synuclein aggregation in patient neurons today.")

    def first(system: str, prompt: str) -> dict:
        assert system != le.QUERY_SYSTEM
        return {"quotes": [
            {"pmid": "111", "quote": "Loss of glucocerebrosidase caused lysosome failure, which led to accumulation of "
                                     "α-synuclein aggregates in cultured neurons.", "stance": "support"},
            {"pmid": "333", "quote": "Lysosome failure raised synuclein aggregation in patient neurons today.",
             "stance": "support"}]}  # fmt: skip

    def again(system: str, prompt: str) -> dict:
        if system == le.QUERY_SYSTEM:
            raise AssertionError("a link its kept seed quotes settle is not searched")
        return {"quotes": []}

    links, epmc = _seeded_links(tmp_path, ["111", "333"]), le.EuropePMC(le.Cache(tmp_path / "cache"), web)
    c = FakeModel("checker", checker_answer)
    le.cmd_run(args(tmp_path, links), FakeModel("searcher", first), c, epmc)
    summary = le.cmd_run(args(tmp_path, links, keep_earlier=True), FakeModel("searcher", again), c, epmc,
                         FakeModel("extractor", again))  # fmt: skip
    link = summary["links"][0]
    assert link["settled_by_seeds"] is True and link["seed_papers_with_sound_support"] == 2
    assert [r["id"] for r in le.read_tsv(tmp_path / "out" / "marks.tsv")] == ["X1-01", "X1-02"]


def test_kept_full_text_seed_quote_still_settles_a_link(tmp_path: pathlib.Path) -> None:
    """`--keep-earlier`: a kept quote from a seed paper's full text is found again, so it still settles the link
    (G3.15m: the seed's full text was loaded only after the kept quotes were checked, so they read "not found")."""
    quote = "In the knockout neurons, lysosome failure raised synuclein aggregation threefold"

    def first(system: str, prompt: str) -> dict:
        assert system != le.QUERY_SYSTEM
        return {"quotes": [{"pmid": "111", "quote": quote, "stance": "support"}]}

    def again(system: str, prompt: str) -> dict:
        if system == le.QUERY_SYSTEM:
            raise AssertionError("a link its kept full-text seed quote settles is not searched")
        return {"quotes": []}

    links, epmc = _seeded_links(tmp_path, ["111"]), le.EuropePMC(le.Cache(tmp_path / "cache"), FakeWeb())
    data = json.loads(links.read_text())
    data["links"][0]["need"] = 1
    links.write_text(json.dumps(data))
    c = FakeModel("checker", checker_answer)
    le.cmd_run(args(tmp_path, links), FakeModel("searcher", first), c, epmc)
    summary = le.cmd_run(args(tmp_path, links, keep_earlier=True), FakeModel("searcher", again), c, epmc,
                         FakeModel("extractor", again))  # fmt: skip
    assert summary["links"][0]["settled_by_seeds"] is True
    assert [r["found_in"] for r in le.read_tsv(tmp_path / "out" / "marks.tsv")] == ["full text"]


def test_review_counts_the_seed_papers_again(tmp_path: pathlib.Path) -> None:
    """C20: a recheck that turns a second seed paper sound reaches `seed_papers_with_sound_support` and
    `settled_by_seeds` (they were the seed pass's, so Gaucher's spasticity link said 1 while marks held 2)."""
    web = FakeWeb()
    s, c = FakeModel("searcher", searcher_answer), FakeModel("checker", checker_answer)
    links = _seeded_links(tmp_path, ["111", "222"])
    le.cmd_run(args(tmp_path, links, max_papers=0), s, c, le.EuropePMC(le.Cache(tmp_path / "cache"), web))
    out = tmp_path / "out"
    before = json.loads((out / "summary.json").read_text())["links"][0]
    assert (before["seed_papers_with_sound_support"], before["settled_by_seeds"]) == (1, False)
    first = le.read_tsv(out / "marks.tsv")
    row = next(r for r in first if r["pmid"] == "222" and r["sound"] == "yes")  # sound, but it refutes
    re = tmp_path / "out-opus"
    le.write_marks(re / "marks.tsv", [row | {"mark": "supports", "right_direction": "yes", "checker_model": "opus"}])
    ns = type("A", (), dict(links=str(links), out=str(out), lean=None, recheck=str(re), rejected=None))()
    link = le.cmd_review(ns)["links"][0]
    assert (link["papers_with_sound_support"], link["seed_papers_with_sound_support"]) == (2, 2)
    assert link["settled_by_seeds"] is True and link["seed_papers_read"] == 2
    # A rejection takes it back down.
    rej = tmp_path / "rejected.tsv"
    rej.write_text("link\tpmid\treason\tby\nX1\t111\tnot the link\treviewer\n")
    ns.rejected = str(rej)
    link = le.cmd_review(ns)["links"][0]
    assert (link["seed_papers_with_sound_support"], link["settled_by_seeds"]) == (1, False)
    # C30: a seed added to the links file after the run reaches `seed_pmids` (colorectal G-BMP4 said 1 seed, 3 sound)
    data = json.loads(links.read_text())
    data["links"][0]["seed_pmids"].append("333")
    links.write_text(json.dumps(data))
    link = le.cmd_review(ns)["links"][0]
    assert (link["seed_pmids"], link["seed_papers_read"]) == (3, 2)


def test_seed_papers_short_of_the_bar_fall_back_to_the_search(tmp_path: pathlib.Path) -> None:
    """One sound seed paper: the search runs, skips the seed paper, and ids continue across both."""
    web = FakeWeb()
    s, c = FakeModel("searcher", searcher_answer), FakeModel("checker", checker_answer)
    summary = le.cmd_run(args(tmp_path, _seeded_links(tmp_path, ["111"])), s, c,
                         le.EuropePMC(le.Cache(tmp_path / "cache"), web))  # fmt: skip
    link = summary["links"][0]
    assert link["settled_by_seeds"] is False and link["seed_papers_with_sound_support"] == 1
    rows = le.read_tsv(tmp_path / "out" / "marks.tsv")
    ids = [r["id"] for r in rows]
    assert ids == [f"X1-{i:02d}" for i in range(1, len(ids) + 1)]
    assert len({(r["pmid"], r["quote"]) for r in rows}) == len(rows)  # seed quotes are not proposed twice
    assert {r["pmid"] for r in rows} == {"111", "222"}
    assert link["papers_read"] == 2


def test_search_anyway_searches_a_settled_link(tmp_path: pathlib.Path) -> None:
    """G3.15u: `--search-anyway` runs the search though one sound seed paper settles a `need` 1 link."""
    links = _seeded_links(tmp_path, ["111"])
    data = json.loads(links.read_text())
    data["links"][0]["need"] = 1
    links.write_text(json.dumps(data))
    s, c = FakeModel("searcher", searcher_answer), FakeModel("checker", checker_answer)
    summary = le.cmd_run(args(tmp_path, links, search_anyway=True), s, c,
                         le.EuropePMC(le.Cache(tmp_path / "cache"), FakeWeb()))  # fmt: skip
    link = summary["links"][0]
    assert link["settled_by_seeds"] is True and link["papers_read"] == 2
    assert any(system == le.QUERY_SYSTEM for system, _ in s.calls)
    assert {r["pmid"] for r in le.read_tsv(tmp_path / "out" / "marks.tsv")} == {"111", "222"}


def test_max_papers_zero_reads_the_seeds_and_never_searches(tmp_path: pathlib.Path) -> None:
    """G3.15c: one sound seed paper leaves the link short, but `--max-papers 0` writes no query."""
    web = FakeWeb()
    s, c = FakeModel("searcher", searcher_answer), FakeModel("checker", checker_answer)
    summary = le.cmd_run(args(tmp_path, _seeded_links(tmp_path, ["111"]), max_papers=0), s, c,
                         le.EuropePMC(le.Cache(tmp_path / "cache"), web))  # fmt: skip
    link = summary["links"][0]
    assert link["settled_by_seeds"] is False and link["papers_read"] == 1
    assert all(system != le.QUERY_SYSTEM for system, _ in s.calls)
    assert {r["pmid"] for r in le.read_tsv(tmp_path / "out" / "marks.tsv")} == {"111"}


def test_a_seeds_only_run_keeps_the_papers_the_search_found(tmp_path: pathlib.Path) -> None:
    """G3.21a-d-i-t-b-a-b: a seeds-only run reads only `seed_pmids`, so without the earlier quotes a sound paper the
    search had found (PILRA's one primary) dropped out of marks.tsv when a new seed was added. It keeps them now."""
    web = FakeWeb()
    s, c = FakeModel("searcher", searcher_answer), FakeModel("checker", checker_answer)
    epmc = le.EuropePMC(le.Cache(tmp_path / "cache"), web)
    le.cmd_run(args(tmp_path, _seeded_links(tmp_path, ["111"])), s, c, epmc)  # the search finds 222
    first = le.read_tsv(tmp_path / "out" / "marks.tsv")
    assert {r["pmid"] for r in first if r["sound"] == "yes"} == {"111", "222"}
    le.cmd_run(args(tmp_path, _seeded_links(tmp_path, ["111"]), max_papers=0), s, c, epmc)
    again = le.read_tsv(tmp_path / "out" / "marks.tsv")
    assert {(r["pmid"], r["quote"], r["sound"]) for r in again} == {(r["pmid"], r["quote"], r["sound"]) for r in first}


def test_a_rejection_counts_before_the_seed_decision(tmp_path: pathlib.Path) -> None:
    web = FakeWeb()
    web.records["333"] = epmc_record("333", "Lysosome failure raised synuclein aggregation in patient neurons today.")
    rej = tmp_path / "rejected.tsv"
    rej.write_text("link\tpmid\treason\tby\nX1\t333\tnot the link\treviewer\n")

    def answer(system: str, prompt: str) -> dict:
        if system == le.QUERY_SYSTEM:
            return {"queries": [{"query": "lysosome", "angle": "for"}]}
        return {"quotes": [{"pmid": "333", "quote": "Lysosome failure raised synuclein aggregation in patient "
                                                    "neurons today.", "stance": "support"},
                           {"pmid": "111", "quote": "Loss of glucocerebrosidase caused lysosome failure",
                            "stance": "support"}]}  # fmt: skip

    s, c = FakeModel("searcher", answer), FakeModel("checker", checker_answer)
    summary = le.cmd_run(args(tmp_path, _seeded_links(tmp_path, ["111", "333"]), rejected=str(rej)), s, c,
                         le.EuropePMC(le.Cache(tmp_path / "cache"), web))  # fmt: skip
    assert summary["links"][0]["settled_by_seeds"] is False


# ---------------------------------------------------------------------------
# C13b: the pending route (biolean/model_calls.py) for runs without the claude CLI
# ---------------------------------------------------------------------------

from biolean import model_calls as mc  # noqa: E402


class NoCLI:
    """A model that must not be called: every answer comes from the cache or the pending route."""

    def __init__(self, name: str) -> None:
        self.name = name

    def __call__(self, system: str, prompt: str, schema: dict, same_as=None) -> le.Reply:
        raise AssertionError(f"{self.name} called")


def pending_models(cache: le.Cache) -> tuple[le.CachedModel, le.CachedModel]:
    calls = le.model_calls(cache)
    return le.CachedModel(NoCLI("s"), cache, calls), le.CachedModel(NoCLI("c"), cache, calls)


def answer_pending(tmp: pathlib.Path, pend: pathlib.Path) -> list[str]:
    """Stand in for the subagents: answer each pending call as the fakes would, then `fill`. Returns the systems."""
    calls = json.loads(pend.read_text())
    for model, answer in (("s", searcher_answer), ("c", checker_answer)):
        mine = [c for c in calls if c["model"] == model]
        if mine:
            ans = tmp / f"answers-{model}.json"
            ans.write_text(json.dumps([{"key": c["key"], "answer": answer(c["system"], c["prompt"])} for c in mine]))
            assert mc.fill(pend, ans, model) == len(mine)
    return [c["system"] for c in calls]


def test_old_evidence_cache_records_stay_valid(tmp_path: pathlib.Path) -> None:
    """Answers cached before C13b (key [name, CACHE_VERSION, system, prompt, schema], field "output") still hit."""
    cache = le.Cache(tmp_path / "cache")
    key = le._key(["s", le.CACHE_VERSION, "sys", "p", le.QUERY_SCHEMA])
    cache.put("model", key, {"output": {"queries": []}, "cost": 0.5, "model": "claude-sonnet"})
    r = le.CachedModel(NoCLI("s"), cache)("sys", "p", le.QUERY_SCHEMA)
    assert (r.output, r.cost, r.model) == ({"queries": []}, 0.5, "claude-sonnet")
    calls = le.model_calls(cache)
    assert calls.path("s", "sys", "p", le.QUERY_SCHEMA) == cache.path("model", key)
    # a call made through the helper is written in the same old shape
    fake = FakeModel("c", lambda s, p: {"x": 1})
    le.CachedModel(fake, cache)("sys", "q", {})
    rec = json.loads(cache.path("model", le._key(["c", le.CACHE_VERSION, "sys", "q", {}])).read_text())
    assert rec == {"output": {"x": 1}, "model": "fake-c", "cost": 0.01}


def test_pending_run_takes_three_rounds_and_ends_with_the_same_marks(tmp_path: pathlib.Path,
                                                                     links_file: pathlib.Path) -> None:  # fmt: skip
    web = FakeWeb()
    s, c = FakeModel("searcher", searcher_answer), FakeModel("checker", checker_answer)
    want = le.cmd_run(args(tmp_path / "direct", links_file), s, c, le.EuropePMC(le.Cache(None), web))
    want_rows = le.read_tsv(tmp_path / "direct" / "out" / "marks.tsv")

    cache, pend = le.Cache(tmp_path / "cache"), tmp_path / "pending.json"
    stages = []
    for _ in range(4):
        cs, cc = pending_models(cache)
        summary = le.cmd_run(args(tmp_path, links_file, pending=str(pend)), cs, cc, le.EuropePMC(cache, web))
        rows = le.read_tsv(tmp_path / "out" / "marks.tsv")
        if summary["pending_calls"] == 0:
            break
        assert summary["links_waiting"] == 1 and summary["links"][0]["waiting"] and rows == []
        assert "def lys_agg" not in (tmp_path / "Out.lean").read_text()
        stages.append(answer_pending(tmp_path, pend))
    assert stages == [[le.QUERY_SYSTEM], [le.EXTRACT_SYSTEM], [le.CHECK_SYSTEM] * 3]  # all checker calls in one round
    assert summary["links_waiting"] == 0 and json.loads(pend.read_text()) == []
    assert [(r["id"], r["mark"], r["sound"]) for r in rows] == [(r["id"], r["mark"], r["sound"]) for r in want_rows]
    assert {r["checker_model"] for r in rows if r["checker_model"]} == {"c (agent)"}
    assert summary["links"][0]["sound_supports"] == want["links"][0]["sound_supports"] == 1
    assert "def lys_agg : Statement where" in (tmp_path / "Out.lean").read_text()


def test_a_waiting_link_keeps_its_earlier_rows_and_others_are_written(tmp_path: pathlib.Path) -> None:
    p = tmp_path / "links.json"
    p.write_text(json.dumps({"context": "Parkinson's disease", "links": [
        {"id": i, "agent": LINK.agent, "effect": "raises", "target": t}
        for i, t in (("X1", LINK.target), ("X2", "dopamine loss"))]}))  # fmt: skip
    out = tmp_path / "out"
    earlier = {c: "" for c in le.MARK_COLUMNS} | {"id": "X2-01", "link": "X2", "pmid": "5", "sound": "yes",
                                                   "mark": "supports", "reason": "r"}  # fmt: skip
    cache, web = le.Cache(tmp_path / "cache"), FakeWeb()
    s, c = FakeModel("s", searcher_answer), FakeModel("c", checker_answer)
    le.cmd_run(args(tmp_path, p, ids="X1", lean=None), le.CachedModel(s, cache), le.CachedModel(c, cache),
               le.EuropePMC(cache, web))  # X1 is cached; X2 is not  # fmt: skip
    le.write_marks(out / "marks.tsv", le.read_tsv(out / "marks.tsv") + [earlier])
    rej = tmp_path / "rejected.tsv"
    rej.write_text("link\tpmid\treason\tby\nX2\t5\twrong symptom\treviewer\n")
    cs, cc = pending_models(cache)
    summary = le.cmd_run(args(tmp_path, p, lean=None, pending=str(tmp_path / "new" / "pend.json"), rejected=str(rej)),
                         cs, cc, le.EuropePMC(cache, web))  # fmt: skip
    rows = le.read_tsv(out / "marks.tsv")
    assert [r["id"] for r in rows] == ["X1-01", "X1-02", "X1-03", "X1-04", "X2-01"]  # X2's earlier row is kept
    assert rows[-1]["sound"] == "no" and "wrong symptom" in rows[-1]["reason"]  # today's rejections still apply
    assert summary["links_waiting"] == 1 and summary["pending_calls"] == 1
    assert summary["cost_per_sound_quote_usd"] is None  # X2's cost so far is unknown
    assert summary["links"][1] == {"link": "X2", "statement": f"{LINK.agent} raises dopamine loss", "waiting": True,
                                   "earlier_rows_kept": 1}  # fmt: skip


def test_a_run_on_some_ids_keeps_the_other_links(tmp_path: pathlib.Path) -> None:
    """`--ids X1` reruns X1 only; X2's earlier rows, summary entry and Lean statement stay."""
    p = tmp_path / "links.json"
    lean2 = {"name": "lys_dop", "text": "t", "claim": ".effect a .pos (.process b)"}
    p.write_text(json.dumps({"context": "Parkinson's disease", "links": [
        {"id": "X1", "agent": LINK.agent, "effect": "raises", "target": LINK.target, "lean": LINK.lean},
        {"id": "X2", "agent": LINK.agent, "effect": "raises", "target": "dopamine loss", "lean": lean2}]}))  # fmt: skip
    out = tmp_path / "out"
    out.mkdir()
    earlier = {c: "" for c in le.MARK_COLUMNS} | {"id": "X2-01", "link": "X2", "pmid": "5", "sound": "yes",
                                                   "mark": "supports", "year": "2020", "study_type": "review",
                                                   "quote": "q", "reason": "r"}  # fmt: skip
    le.write_marks(out / "marks.tsv", [earlier])
    (out / "summary.json").write_text(json.dumps({"links": [{"link": "X2", "papers_read": 7}]}))
    cache, web = le.Cache(tmp_path / "cache"), FakeWeb()
    s, c = FakeModel("s", searcher_answer), FakeModel("c", checker_answer)
    summary = le.cmd_run(args(tmp_path, p, ids="X1"), le.CachedModel(s, cache), le.CachedModel(c, cache),
                         le.EuropePMC(cache, web))  # fmt: skip
    rows = le.read_tsv(out / "marks.tsv")
    assert [r["id"] for r in rows] == ["X1-01", "X1-02", "X1-03", "X1-04", "X2-01"]
    assert [x["link"] for x in summary["links"]] == ["X1", "X2"] and summary["links"][1]["papers_read"] == 7
    assert summary["links_not_run"] == 1 and summary["cost_per_sound_quote_usd"] is None
    lean = (tmp_path / "Out.lean").read_text()
    assert "def lys_agg : Statement where" in lean and "def lys_dop : Statement where" in lean


def test_a_run_on_some_ids_keeps_a_waiting_summary_as_written(tmp_path: pathlib.Path) -> None:
    """C23: `--ids X1` after a `--pending` round left X2 waiting; X2's summary stays `waiting`, not zeroed counts."""
    p = tmp_path / "links.json"
    p.write_text(json.dumps({"context": "Parkinson's disease", "links": [
        {"id": i, "agent": LINK.agent, "effect": "raises", "target": t}
        for i, t in (("X1", LINK.target), ("X2", "dopamine loss"))]}))  # fmt: skip
    out = tmp_path / "out"
    out.mkdir()
    waiting = {"link": "X2", "statement": f"{LINK.agent} raises dopamine loss", "waiting": True, "earlier_rows_kept": 0}
    (out / "summary.json").write_text(json.dumps({"links": [waiting]}))
    cache, web = le.Cache(tmp_path / "cache"), FakeWeb()
    s, c = FakeModel("s", searcher_answer), FakeModel("c", checker_answer)
    summary = le.cmd_run(args(tmp_path, p, ids="X1", lean=None), le.CachedModel(s, cache), le.CachedModel(c, cache),
                         le.EuropePMC(cache, web))  # fmt: skip
    assert summary["links"][1] == waiting and summary["links_not_run"] == 1
    assert "sound_supports" not in summary["links"][1]


def test_check_keeps_its_mark_when_the_paper_text_changes(tmp_path: pathlib.Path, links_file: pathlib.Path) -> None:
    """C17: a paper's record moved from the PubMed fallback ("BACKGROUND: ...") to Europe PMC ("Background ..."), so the
    checker's prompt changed and a recheck of unchanged quotes was paid for again. Same link, PMID and quote: cached."""
    known = tmp_path / "known.tsv"
    known.write_text("id\tlink\tpmid\tstance\tquote\n"
                     "K1\tX1\t222\toppose\tLysosomal failure did not change synuclein aggregation in mice.\n")
    cache = le.Cache(tmp_path / "cache")
    a = args(tmp_path, links_file, quotes=str(known), lean=None, pending=None)
    c = FakeModel("c", checker_answer)
    le.cmd_check(a, le.CachedModel(c, cache), le.EuropePMC(cache, FakeWeb()))
    first = le.read_tsv(tmp_path / "out" / "marks.tsv")
    assert len(c.calls) == 1 and first[0]["mark"] == "refutes"

    later = le.Cache(tmp_path / "cache")
    for f in (later.root / "http").rglob("*.json"):  # the paper's record now carries other text
        f.unlink()
    web = FakeWeb()
    web.records["222"] = epmc_record("222", "BACKGROUND: " + ABSTRACT_2)
    le.cmd_check(a, le.CachedModel(NoCLI("c"), later), le.EuropePMC(later, web))  # NoCLI: no model call
    assert le.read_tsv(tmp_path / "out" / "marks.tsv") == first

    # the link's meaning is part of the question: change it and the checker is asked again
    d = json.loads(links_file.read_text())
    d["links"][0]["meaning"] = "aggregation in dopamine neurons only"
    links_file.write_text(json.dumps(d))
    pend = tmp_path / "pending.json"
    a.pending = str(pend)
    calls = le.model_calls(later)
    assert le.cmd_check(a, le.CachedModel(NoCLI("c"), later, calls), le.EuropePMC(later, web))["pending_calls"] == 1


def test_same_as_keeps_the_first_answer(tmp_path: pathlib.Path) -> None:
    cache = le.Cache(tmp_path / "cache")
    first = le.CachedModel(FakeModel("c", lambda s, p: {"n": p}), cache)("sys", "p1", {}, same_as=["q"])
    assert le.CachedModel(NoCLI("c"), cache)("sys", "p2", {}, same_as=["q"]).output == {"n": "p1"} == first.output
    other = FakeModel("c", lambda s, p: {"n": p})
    assert le.CachedModel(other, cache)("sys", "p3", {}, same_as=["other"]).output == {"n": "p3"}
    assert le.CachedModel(other, cache)("sys", "p4", {}).output == {"n": "p4"}  # no same_as: prompt key only
    assert len(other.calls) == 2


def test_pending_check_mode(tmp_path: pathlib.Path, links_file: pathlib.Path) -> None:
    known = tmp_path / "known.tsv"
    known.write_text("id\tlink\tpmid\tstance\tquote\n"
                     "K1\tX1\t222\toppose\tLysosomal failure did not change synuclein aggregation in mice.\n")
    cache, pend = le.Cache(tmp_path / "cache"), tmp_path / "pending.json"
    a = args(tmp_path, links_file, quotes=str(known), lean=None, pending=str(pend))
    calls = le.model_calls(cache)
    first = le.cmd_check(a, le.CachedModel(NoCLI("c"), cache, calls), le.EuropePMC(cache, FakeWeb()))
    assert first["links_waiting"] == 1 and first["pending_calls"] == 1
    assert le.read_tsv(tmp_path / "out" / "marks.tsv") == []
    assert answer_pending(tmp_path, pend) == [le.CHECK_SYSTEM]
    second = le.cmd_check(a, le.CachedModel(NoCLI("c"), cache, le.model_calls(cache)), le.EuropePMC(cache, FakeWeb()))
    assert second["links_waiting"] == 0 and second["pending_calls"] == 0
    [row] = le.read_tsv(tmp_path / "out" / "marks.tsv")
    assert (row["mark"], row["sound"]) == ("refutes", "yes")


def test_pending_needs_the_cache(tmp_path: pathlib.Path, links_file: pathlib.Path) -> None:
    cache = le.Cache(None)
    s = le.CachedModel(NoCLI("s"), cache)
    with pytest.raises(SystemExit, match="needs the disk cache"):
        le.cmd_run(args(tmp_path, links_file, no_cache=True, pending=str(tmp_path / "p.json")), s, s,
                   le.EuropePMC(cache, FakeWeb()))  # fmt: skip


def test_fetch_retries_server_errors_with_backoff(monkeypatch: pytest.MonkeyPatch) -> None:
    """Europe PMC's 503 under load is retried (Retry-After honoured); 404 is no record; the last error raises."""
    import io
    import urllib.error

    def http_error(code: int, after: str = "") -> urllib.error.HTTPError:
        return urllib.error.HTTPError("u", code, "x", {"Retry-After": after} if after else {}, None)  # type: ignore[arg-type]

    answers = [http_error(503, "5"), http_error(500), io.BytesIO(b"ok")]

    def urlopen(req: object, timeout: int) -> io.BytesIO:
        a = answers.pop(0)
        if isinstance(a, Exception):
            raise a
        return a

    monkeypatch.setattr(le.urllib.request, "urlopen", urlopen)
    slept: list[float] = []
    assert le.urllib_fetch("http://x", sleep=slept.append) == "ok" and slept == [5.0, 2.0]
    answers[:] = [http_error(404)]
    assert le.urllib_fetch("http://x", sleep=slept.append) is None
    answers[:] = [http_error(503)] * 3
    with pytest.raises(urllib.error.HTTPError):
        le.urllib_fetch("http://x", tries=3, sleep=slept.append)


def test_a_rejection_on_a_link_left_out_by_ids_updates_its_summary(tmp_path: pathlib.Path) -> None:
    """X2 is not rerun, but today's rejection of one of its 2 sound papers must show in its summary."""
    p = tmp_path / "links.json"
    p.write_text(json.dumps({"context": "Parkinson's disease", "links": [
        {"id": i, "agent": LINK.agent, "effect": "raises", "target": t}
        for i, t in (("X1", LINK.target), ("X2", "dopamine loss"))]}))  # fmt: skip
    out = tmp_path / "out"
    out.mkdir()
    base = {c: "" for c in le.MARK_COLUMNS} | {"link": "X2", "sound": "yes", "mark": "supports", "reason": "r",
                                                "found_in": "abstract"}  # fmt: skip
    le.write_marks(out / "marks.tsv", [base | {"id": "X2-01", "pmid": "5"}, base | {"id": "X2-02", "pmid": "6"}])
    (out / "summary.json").write_text(json.dumps({"links": [
        {"link": "X2", "papers_read": 7, "papers_with_sound_support": 2, "meets_g3_large_bar": True,
         "cost_searcher_usd": 0.5, "cost_checker_usd": 0.25}]}))  # fmt: skip
    rej = tmp_path / "rejected.tsv"
    rej.write_text("link\tpmid\treason\tby\nX2\t5\twrong symptom\treviewer\n")
    cache, web = le.Cache(tmp_path / "cache"), FakeWeb()
    s, c = FakeModel("s", searcher_answer), FakeModel("c", checker_answer)
    summary = le.cmd_run(args(tmp_path, p, ids="X1", lean=None, rejected=str(rej)), le.CachedModel(s, cache),
                         le.CachedModel(c, cache), le.EuropePMC(cache, web))  # fmt: skip
    x2 = summary["links"][1]
    assert x2["link"] == "X2" and x2["papers_read"] == 7 and x2["cost_searcher_usd"] == 0.5
    assert x2["papers_with_sound_support"] == 1 and x2["meets_g3_large_bar"] is False
    assert x2["sound_supports"] == 1 and x2["quotes_proposed"] == 2
    assert x2["cost_per_sound_quote_usd"] == 0.75


def test_fetch_retries_a_busy_server_with_backoff() -> None:
    """Europe PMC answers 503 under load: wait and ask again, honour Retry-After, give up only after `tries`. Other
    errors (a 500 it gives for some full texts every time) get `other_tries`."""
    import io
    import urllib.error

    def opener(answers: list):
        def open_url(req, timeout):  # noqa: ARG001
            a = answers.pop(0)
            if isinstance(a, int):
                raise urllib.error.HTTPError(req.full_url, a, "busy", {"Retry-After": "7"} if a == 429 else {}, None)
            return io.BytesIO(a.encode())
        return open_url

    waits: list[float] = []
    got = le.urllib_fetch("https://x", sleep=waits.append, open_url=opener([503, 502, 429, 503, 504, "ok"]))
    assert got == "ok" and waits == [1.0, 2.0, 7.0, 8.0, 16.0]  # more busy answers than other_tries allows
    assert le.urllib_fetch("https://x", sleep=waits.append, open_url=opener([404])) is None
    waits.clear()
    with pytest.raises(urllib.error.HTTPError):  # not busy: other_tries
        le.urllib_fetch("https://x", sleep=waits.append, open_url=opener([500, 500, 500, "never"]))
    assert waits == [1.0, 2.0]
    waits.clear()
    with pytest.raises(urllib.error.HTTPError):
        le.urllib_fetch("https://x", tries=3, sleep=waits.append, open_url=opener([503, 503, 503]))
    assert waits == [1.0, 2.0]
    waits.clear()
    with pytest.raises(urllib.error.HTTPError):  # busy, then other errors: still raises, never a cached None
        le.urllib_fetch("https://x", sleep=waits.append, open_url=opener([503, 503, 503, 500, 500, 500, "never"]))
    assert waits == [1.0, 2.0, 4.0, 8.0, 16.0]
    waits.clear()

    def cut_off(answers: list):  # a chunked body that ends early: http.client.IncompleteRead, asked again
        def open_url(req, timeout):  # noqa: ARG001
            a = answers.pop(0)
            if a is None:
                import http.client
                raise http.client.IncompleteRead(b"")
            return io.BytesIO(a.encode())
        return open_url

    assert le.urllib_fetch("https://x", sleep=waits.append, open_url=cut_off([None, "ok"])) == "ok" and waits == [1.0]

# ---------------------------------------------------------------------------
# Cell statements (G2.16b)
# ---------------------------------------------------------------------------

NEUTRO = "Neutrophils are the most abundant granulocytes in human blood and kill bacteria by phagocytosis."


def _cell_links(tmp_path: pathlib.Path, **kw) -> pathlib.Path:
    p = tmp_path / "cells.json"
    link = {"id": "CL_0000775-isa", "kind": "cell", "agent": "neutrophil", "effect": "is_a",
            "targets": ["granulocyte", "myeloid leukocyte"], "need": 1, "seed_pmids": ["333"],
            "meaning": "A granular leukocyte.", "cell": "CL:0000775"} | kw  # fmt: skip
    p.write_text(json.dumps({"context": "immune cell types", "links": [link]}))
    return p


def cell_checker(obj: str = "granulocyte", species: str = "human", says: str = "yes"):
    return FakeModel("checker", lambda s, p: {"study_type": "review", "says_link": says, "right_direction": "yes",
                                              "mark": "supports", "sound": True, "reason": "says it",
                                              "object": obj, "species": species})  # fmt: skip


def test_cell_links_load_and_validate(tmp_path: pathlib.Path) -> None:
    [link], _ = le.load_links(_cell_links(tmp_path))
    assert (link.kind, link.need, link.targets) == ("cell", 1, ("granulocyte", "myeloid leukocyte"))
    assert link.target == "granulocyte; myeloid leukocyte"
    text = le.link_text(link)
    assert "the neutrophil is a kind of cell listed here" in text and "- myeloid leukocyte" in text and "Disease" not in text
    with pytest.raises(ValueError, match="effect must be one of"):
        le.load_links(_cell_links(tmp_path, effect="raises"))
    with pytest.raises(ValueError, match="needs targets"):
        le.load_links(_cell_links(tmp_path, targets=[]))
    with pytest.raises(ValueError, match="kind must be"):
        le.load_links(_cell_links(tmp_path, kind="other"))


def test_cell_check_uses_cell_prompts_and_names_object_and_species(tmp_path: pathlib.Path) -> None:
    [link], _ = le.load_links(_cell_links(tmp_path))
    paper = le.Paper.from_epmc(epmc_record("333", NEUTRO))
    cand = le.Candidate(link.id, "333", NEUTRO, "support")
    seen = []

    def model(obj: str, species: str = "human") -> FakeModel:
        m = cell_checker(obj, species)
        inner = m.answer
        m.answer = lambda s, p: (seen.append((s, p)), inner(s, p))[1]
        return m

    row = le.check_quote(link, paper, cand, model("granulocyte", "not stated"))
    assert (row["sound"], row["object"], row["species"]) == ("yes", "granulocyte", "not stated")
    assert seen[0][0] == le.CELL_CHECK_SYSTEM and "Statement CL_0000775-isa" in seen[0][1]
    schema = le.check_schema(link)
    assert schema["properties"]["object"]["enum"] == ["granulocyte", "myeloid leukocyte", "none"]
    assert {"object", "species"} <= set(schema["required"]) and le.check_schema(LINK) is le.CHECK_SCHEMA
    # a quote for no listed object is never sound, whatever the checker says
    assert le.check_quote(link, paper, cand, model("none"))["sound"] == "no"
    with pytest.raises(RuntimeError):
        le.check_quote(link, paper, cand, model("platelet"))
    # the causal checker's rules still hold: says the statement only partly, not sound
    assert le.check_quote(link, paper, cand, cell_checker(says="partly"))["sound"] == "no"


def test_cell_run_settles_on_one_seed_paper_and_writes_cell_columns(tmp_path: pathlib.Path) -> None:
    """need 1: one sound seed paper settles the statement, so no search is run; marks carry object and species."""
    web = FakeWeb()
    web.records["333"] = epmc_record("333", NEUTRO)

    def searcher(system: str, prompt: str) -> dict:
        assert system == le.CELL_EXTRACT_SYSTEM, "a settled statement is not searched"
        return {"quotes": [{"pmid": "333", "quote": NEUTRO, "stance": "support"}]}

    summary = le.cmd_run(args(tmp_path, _cell_links(tmp_path), lean=None), FakeModel("s", searcher), cell_checker(),
                         le.EuropePMC(le.Cache(tmp_path / "cache"), web))  # fmt: skip
    link = summary["links"][0]
    assert link["settled_by_seeds"] is True and link["meets_bar"] is True and link["meets_g3_large_bar"] is False
    header = (tmp_path / "out" / "marks.tsv").read_text().splitlines()[0].split("\t")
    assert header == le.MARK_COLUMNS + le.CELL_COLUMNS + [le.STATEMENT_COLUMN, le.LINK_HASH_COLUMN]
    [row] = le.read_tsv(tmp_path / "out" / "marks.tsv")
    assert (row["object"], row["species"], row["sound"]) == ("granulocyte", "human", "yes")


def test_cell_run_searches_with_cell_prompts_when_seeds_fall_short(tmp_path: pathlib.Path) -> None:
    web = FakeWeb()
    web.records["333"] = epmc_record("333", NEUTRO)
    systems = []

    def searcher(system: str, prompt: str) -> dict:
        systems.append(system)
        if system == le.CELL_QUERY_SYSTEM:
            assert "against" not in prompt
            return {"queries": [{"query": "neutrophil granulocyte", "angle": "for"},
                                {"query": "neutrophil", "angle": "for"}]}  # fmt: skip
        return {"quotes": []}

    le.cmd_run(args(tmp_path, _cell_links(tmp_path), lean=None), FakeModel("s", searcher), cell_checker(),
               le.EuropePMC(le.Cache(tmp_path / "cache"), web))  # fmt: skip
    assert systems[0] == le.CELL_EXTRACT_SYSTEM and le.CELL_QUERY_SYSTEM in systems
    assert le.QUERY_SYSTEM not in systems and le.EXTRACT_SYSTEM not in systems


def test_query_filter_limits_every_search_and_the_prompt_says_so(tmp_path: pathlib.Path) -> None:
    """G2.16d: a file-level `query_filter` (reviews only) is ANDed to each query the searcher writes."""
    p = tmp_path / "cells.json"
    link = {"id": "CL_0000775-isa", "kind": "cell", "agent": "neutrophil", "effect": "is_a", "targets": ["granulocyte"],
            "need": 1, "cell": "CL:0000775"}  # fmt: skip
    p.write_text(json.dumps({"context": "immune cell types", "query_filter": "PUB_TYPE:review", "links": [link]}))
    [k], _ = le.load_links(p)
    assert k.query_filter == "PUB_TYPE:review" and "AND PUB_TYPE:review" in le.query_prompt(k, 4)
    web, prompts = FakeWeb(), []

    def searcher(system: str, prompt: str) -> dict:
        prompts.append(prompt)
        return {"queries": [{"query": "neutrophil granulocyte", "angle": "for"}]} if system == le.CELL_QUERY_SYSTEM \
            else {"quotes": []}

    le.cmd_run(args(tmp_path, p, lean=None), FakeModel("s", searcher), cell_checker(),
               le.EuropePMC(le.Cache(tmp_path / "cache"), web))  # fmt: skip
    queries = [urllib.parse.parse_qs(urllib.parse.urlparse(u).query)["query"][0] for u in web.calls if "/search?" in u]
    searched = [q for q in queries if "EXT_ID" not in q]
    assert searched and all("((neutrophil granulocyte) AND PUB_TYPE:review)" in q for q in searched)
    [k0], _ = le.load_links(_cell_links(tmp_path))  # no filter: queries and prompt as before
    assert k0.query_filter == "" and "AND" not in le.query_prompt(k0, 4)


def test_causal_marks_keep_their_columns(tmp_path: pathlib.Path, links_file: pathlib.Path) -> None:
    web = FakeWeb()
    s, c = FakeModel("searcher", searcher_answer), FakeModel("checker", checker_answer)
    le.cmd_run(args(tmp_path, links_file), s, c, le.EuropePMC(le.Cache(tmp_path / "cache"), web))
    assert (tmp_path / "out" / "marks.tsv").read_text().splitlines()[0].split("\t") == le.MARK_COLUMNS + ["statement", "link_hash"]
    # An older marks file, with no row that records its statement, is written back without the column.
    rows = [{k: v for k, v in r.items() if k not in ("statement", "link_hash")} for r in le.read_tsv(tmp_path / "out" / "marks.tsv")]
    le.write_marks(tmp_path / "old.tsv", rows)
    assert (tmp_path / "old.tsv").read_text().splitlines()[0].split("\t") == le.MARK_COLUMNS
    # A file with the link-hash column but no hash in it (no row could be stamped) keeps the column blank (C25).
    le.write_marks(tmp_path / "blank.tsv", [dict(r, link_hash="") for r in rows])
    assert (tmp_path / "blank.tsv").read_text().splitlines()[0].split("\t") == le.MARK_COLUMNS + ["link_hash"]


def test_new_extractor_keeps_earlier_quotes(tmp_path: pathlib.Path, links_file: pathlib.Path) -> None:
    """G3.10d: a second extractor rereads the same papers (the searcher's queries are reused); `--keep-earlier` keeps
    the first run's quotes, so the new extractor only adds."""
    web = FakeWeb()
    s, c = FakeModel("searcher", searcher_answer), FakeModel("checker", checker_answer)
    le.cmd_run(args(tmp_path, links_file), s, c, le.EuropePMC(le.Cache(tmp_path / "cache"), web))

    def extractor_answer(system: str, prompt: str) -> dict:
        assert system != le.QUERY_SYSTEM  # queries stay the searcher's
        return {"quotes": [
            {"pmid": "111", "quote": "lysosome failure drives synuclein aggregation in neurons", "stance": "support"},
            {"pmid": "111", "quote": "In the knockout neurons, lysosome failure raised synuclein aggregation threefold",
             "stance": "support"}]}  # fmt: skip

    e = FakeModel("extractor", extractor_answer)
    summary = le.cmd_run(args(tmp_path, links_file, keep_earlier=True), s, c,
                         le.EuropePMC(le.Cache(tmp_path / "cache"), web), e)  # fmt: skip
    rows = le.read_tsv(tmp_path / "out" / "marks.tsv")
    assert [r["id"] for r in rows] == ["X1-01", "X1-02", "X1-03", "X1-04", "X1-05"]  # only the new quote is added
    assert [r["searcher_model"] for r in rows] == ["searcher"] * 4 + ["extractor"]
    assert rows[0]["sound"] == "yes" and rows[4]["sound"] == "yes"
    assert summary["extractor_model"] == "extractor" and summary["links"][0]["quotes_proposed"] == 5


def test_rejection_of_one_quote_keeps_the_paper(tmp_path: pathlib.Path) -> None:
    """A rejection row with a quote turns down that quote only; without one, every quote of the paper."""
    p = tmp_path / "rejected.tsv"
    p.write_text("link\tpmid\treason\tby\tquote\nX1\t111\tbroad\tme\tA “quoted”  sentence.\nX1\t222\toff\tme\t\n")
    rej = le.load_rejections(p)
    rows = [{"link": "X1", "pmid": "111", "quote": 'A "quoted" sentence.', "sound": "yes", "reason": ""},
            {"link": "X1", "pmid": "111", "quote": "Another sentence.", "sound": "yes", "reason": ""},
            {"link": "X1", "pmid": "222", "quote": "Any sentence.", "sound": "yes", "reason": ""}]  # fmt: skip
    assert [r["sound"] for r in le.apply_rejections(rows, rej)] == ["no", "yes", "no"]


def test_recheck_mark_reaches_the_lean_polarity(tmp_path: pathlib.Path, links_file: pathlib.Path) -> None:
    """`--recheck`: the recheck's mark and sound flag win for the quotes it checked (PR 125's G-INHBB-03: the first
    checker said supports, Opus refutes, and Lean kept supports); a reviewer's rejection still wins over both."""
    web = FakeWeb()
    s, c = FakeModel("searcher", searcher_answer), FakeModel("checker", checker_answer)
    le.cmd_run(args(tmp_path, links_file), s, c, le.EuropePMC(le.Cache(tmp_path / "cache"), web))
    first = le.read_tsv(tmp_path / "out" / "marks.tsv")
    sound = [dict(r) for r in first if r["sound"] == "yes"]  # X1-01 supports (PMID 111), X1-03 refutes (PMID 222)
    assert [(r["id"], r["mark"]) for r in sound] == [("X1-01", "supports"), ("X1-03", "refutes")]
    sound[0].update(mark="refutes", right_direction="not applicable", reason="says the opposite",
                    checker_model="opus (agent)", quote=sound[0]["quote"].replace("α-", "α‐"))  # spelling aside
    sound[1].update(reason="agrees")  # same mark: the first checker's row stays as it was
    re = tmp_path / "out-opus"
    le.write_marks(re / "marks.tsv", sound + [first[3] | {"mark": "supports", "sound": "yes"}])  # never found: ignored
    le.cmd_run(args(tmp_path, links_file, recheck=str(re)), s, c, le.EuropePMC(le.Cache(tmp_path / "cache"), web))
    by = {r["id"]: r for r in le.read_tsv(tmp_path / "out" / "marks.tsv")}
    assert (by["X1-01"]["mark"], by["X1-01"]["sound"], by["X1-01"]["right_direction"]) == ("refutes", "yes", "not applicable")
    assert by["X1-01"]["reason"].startswith("recheck (opus (agent)): says the opposite First checker (fake-checker) said supports")
    assert by["X1-03"]["reason"] == "no change" and by["X1-04"]["sound"] == "no"
    lean = (tmp_path / "Out.lean").read_text()
    assert "polarity := .supports" not in lean and lean.count("polarity := .refutes") == 2
    # A reviewer's rejection applies after the recheck.
    rej = tmp_path / "rejected.tsv"
    rej.write_text("link\tpmid\treason\tby\nX1\t111\tnot the link\treviewer\n")
    le.cmd_run(args(tmp_path, links_file, recheck=str(re / "marks.tsv"), rejected=str(rej)), s, c,
               le.EuropePMC(le.Cache(tmp_path / "cache"), web))  # fmt: skip
    by = {r["id"]: r for r in le.read_tsv(tmp_path / "out" / "marks.tsv")}
    assert by["X1-01"]["sound"] == "no" and by["X1-01"]["reason"].startswith("rejected in review (reviewer)")
    assert le.load_recheck(None) == {}


def test_review_applies_a_recheck_to_written_marks_without_a_model(tmp_path: pathlib.Path,
                                                                    links_file: pathlib.Path) -> None:
    """`review` gives what `run --recheck` gives, from the marks already written, and a second review changes nothing."""
    web = FakeWeb()
    s, c = FakeModel("searcher", searcher_answer), FakeModel("checker", checker_answer)
    le.cmd_run(args(tmp_path, links_file), s, c, le.EuropePMC(le.Cache(tmp_path / "cache"), web))
    out = tmp_path / "out"
    first = le.read_tsv(out / "marks.tsv")
    re = tmp_path / "out-opus"
    le.write_marks(re / "marks.tsv", [first[0] | {"mark": "refutes", "reason": "opposite", "checker_model": "opus"}])
    n_calls = (len(s.calls), len(c.calls), len(web.calls))
    ns = type("A", (), dict(links=str(links_file), out=str(out), lean=str(tmp_path / "Out.lean"), recheck=str(re),
                            rejected=None))()  # fmt: skip
    summary = le.cmd_review(ns)
    assert (len(s.calls), len(c.calls), len(web.calls)) == n_calls
    rows = le.read_tsv(out / "marks.tsv")
    assert rows[0]["mark"] == "refutes" and rows[0]["reason"].startswith("recheck (opus): opposite")
    assert rows[1:] == first[1:]
    link = summary["links"][0]
    assert (link["sound_supports"], link["sound_refutes"], link["papers_read"]) == (0, 2, 2)
    assert "polarity := .supports" not in (tmp_path / "Out.lean").read_text()
    le.cmd_review(ns)
    assert le.read_tsv(out / "marks.tsv") == rows
    # A corrected recheck replaces the earlier recheck's verdict (PR 126 review).
    le.write_marks(re / "marks.tsv", [first[0] | {"mark": "irrelevant", "sound": "no", "reason": "off topic",
                                                  "checker_model": "opus"}])  # fmt: skip
    le.cmd_review(ns)
    row = le.read_tsv(out / "marks.tsv")[0]
    assert (row["mark"], row["sound"]) == ("irrelevant", "no")
    assert row["reason"].startswith("recheck (opus): off topic An earlier recheck said refutes")
    le.cmd_review(ns)
    assert le.read_tsv(out / "marks.tsv")[0] == row
    # Same verdict, corrected reason: the stale recheck reason is replaced (PR 126 review).
    le.write_marks(re / "marks.tsv", [first[0] | {"mark": "irrelevant", "sound": "no", "reason": "not about beta cells",
                                                  "checker_model": "opus"}])  # fmt: skip
    le.cmd_review(ns)
    assert le.read_tsv(out / "marks.tsv")[0]["reason"].startswith("recheck (opus): not about beta cells An earlier")
    # The recheck's found_in comes with its verdict (it may have read full text the first run did not).
    le.write_marks(re / "marks.tsv", [first[0] | {"mark": "supports", "sound": "yes", "reason": "fine",
                                                  "found_in": "full text (recheck)", "checker_model": "opus"}])  # fmt: skip
    le.cmd_review(ns)
    row = le.read_tsv(out / "marks.tsv")[0]
    assert (row["sound"], row["found_in"]) == ("yes", "full text (recheck)")


def test_a_recheck_of_a_link_since_moved_is_not_applied(tmp_path: pathlib.Path, links_file: pathlib.Path,
                                                         capsys: pytest.CaptureFixture[str]) -> None:  # fmt: skip
    """G3.21a-d-i-e: TREM2's Opus refutes were judged when it sat on vascular amyloid; once it moved to
    neuroinflammation, `review --recheck` wrote them onto the new link. A recheck row records the statement it was
    judged against, and one that is not the link's statement now is left out and named; older rows still apply."""
    web = FakeWeb()
    le.cmd_run(args(tmp_path, links_file), FakeModel("searcher", searcher_answer), FakeModel("checker", checker_answer),
               le.EuropePMC(le.Cache(tmp_path / "cache"), web))  # fmt: skip
    out = tmp_path / "out"
    first = le.read_tsv(out / "marks.tsv")
    [link], _ = le.load_links(links_file, [first[0]["link"]])
    assert first[0]["statement"] == le.statement(link)  # the checker records it
    moved = first[0] | {"mark": "refutes", "reason": "vascular", "checker_model": "opus",
                        "statement": f"{link.agent} {link.effect} Vascular amyloid-beta accumulation"}  # fmt: skip
    re = tmp_path / "out-opus"
    le.write_marks(re / "marks.tsv", [moved, first[1] | {"mark": "refutes", "reason": "same link", "checker_model": "opus"}])
    ns = type("A", (), dict(links=str(links_file), out=str(out), lean=None, recheck=str(re), rejected=None))()
    le.cmd_review(ns)
    rows = le.read_tsv(out / "marks.tsv")
    assert rows[0] == first[0], "the moved link's verdict is not applied"
    assert rows[1]["reason"].startswith("recheck (opus): same link") and rows[1]["statement"] == le.statement(link)
    assert "not applied: judged against" in capsys.readouterr().err
    # Without a recorded statement (rows from before G3.21a-d-i-e) the verdict applies as before.
    le.write_marks(re / "marks.tsv", [{k: v for k, v in moved.items() if k != "statement"}])
    le.cmd_review(ns)
    assert le.read_tsv(out / "marks.tsv")[0]["reason"].startswith("recheck (opus): vascular")


def test_a_rewritten_meaning_is_named_and_its_recheck_not_applied(tmp_path: pathlib.Path, links_file: pathlib.Path,
                                                                  capsys: pytest.CaptureFixture[str]) -> None:  # fmt: skip
    """C21-e-fa-c: G3.12r-l rewrote CF's recurrent pneumonia meanings after their rows were judged, and nothing said so.
    Each row records a hash of the link as the checker saw it; once the meaning moves, `review` names the row (its
    verdict stays), and a recheck judged under the old meaning is not applied."""
    web = FakeWeb()
    le.cmd_run(args(tmp_path, links_file), FakeModel("searcher", searcher_answer), FakeModel("checker", checker_answer),
               le.EuropePMC(le.Cache(tmp_path / "cache"), web))  # fmt: skip
    out, re = tmp_path / "out", tmp_path / "out-opus"
    first = le.read_tsv(out / "marks.tsv")
    [old], _ = le.load_links(links_file)
    assert {r["link_hash"] for r in first} == {le.link_hash(old)}
    le.write_marks(re / "marks.tsv", [first[0] | {"mark": "refutes", "reason": "old meaning", "checker_model": "opus"}])
    data = json.loads(links_file.read_text())
    data["links"][0]["meaning"] = "The quote must name aggregates of alpha-synuclein, not of any protein."
    links_file.write_text(json.dumps(data))
    [new], _ = le.load_links(links_file)
    assert le.statement(new) == le.statement(old) and le.link_hash(new) != le.link_hash(old)
    ns = type("A", (), dict(links=str(links_file), out=str(out), lean=None, recheck=str(re), rejected=None))()
    le.cmd_review(ns)
    err = capsys.readouterr().err
    assert le.read_tsv(out / "marks.tsv") == first, "no verdict moves"
    assert "not applied: judged under link" in err
    judged = sum(le.judged(r) for r in first)
    assert 0 < judged < len(first), "a quote no checker saw answers no question, so it is not named"
    assert err.count(f"judged under link {le.link_hash(old)}, the link is now {le.link_hash(new)}") == judged + 1
    assert err.count("check it again") == judged
    # A recheck under the new meaning that agrees with the first checker still dates the row (Carbon C2).
    le.write_marks(re / "marks.tsv", [first[0] | {"reason": "new meaning", "checker_model": "opus",
                                                  "link_hash": le.link_hash(new)}])  # fmt: skip
    le.cmd_review(ns)
    row = le.read_tsv(out / "marks.tsv")[0]
    assert row["link_hash"] == le.link_hash(new) and row["mark"] == first[0]["mark"]
    assert row["reason"].startswith("recheck (opus): new meaning")
    capsys.readouterr()
    le.cmd_review(ns)
    assert le.read_tsv(out / "marks.tsv")[0] == row and f"{row['id']} (" not in capsys.readouterr().err
    # An agreeing recheck can update the reason without erasing the verdict's link binding.
    le.write_marks(re / "marks.tsv", [row | {"reason": "updated reason", "checker_model": "opus",
                                            "link_hash": "", "statement": ""}])  # fmt: skip
    le.cmd_review(ns)
    revised = le.read_tsv(out / "marks.tsv")[0]
    assert revised["reason"].startswith("recheck (opus): updated reason")
    assert (revised["statement"], revised["link_hash"]) == (row["statement"], row["link_hash"])
    le.cmd_review(ns)
    assert le.read_tsv(out / "marks.tsv")[0] == revised
    # A recheck that does not say what it was judged under leaves the row undated, not dated today (Carbon C3).
    le.write_marks(re / "marks.tsv", [first[0] | {"mark": "refutes", "reason": "undated", "checker_model": "opus",
                                                  "link_hash": "", "statement": ""}])  # fmt: skip
    le.cmd_review(ns)
    row = le.read_tsv(out / "marks.tsv")[0]
    assert row["reason"].startswith("recheck (opus): undated") and row["link_hash"] == ""


def test_stamp_finds_the_wording_a_verdict_answers(tmp_path: pathlib.Path, monkeypatch: pytest.MonkeyPatch) -> None:
    """`stamp_link_hash.py`: the cached answer whose mark, study type and reason are the row's names the wording; a
    link with one wording is fresh; a row written before the current wording is stale; the rest stay blank."""
    import stamp_link_hash as st

    now = replace(LINK, meaning="new words")
    old = replace(LINK, meaning="old words")
    cache = le.Cache(tmp_path / "cache")

    def answer(link: le.Link, pmid: str, reason: str, model: str = "opus") -> None:
        key = le._key([model, le.CACHE_VERSION, le.systems(link)[2], ["check", le.link_text(link), pmid, "q"],
                       le.check_schema(link)])  # fmt: skip
        cache.put("same", key, {"output": {"mark": "supports", "study_type": "human", "reason": reason}, "cost": 0,
                                "model": model})  # fmt: skip

    answer(now, "1", "new reason")
    answer(old, "2", "old reason")
    answer(now, "2", "the discarded recheck under the new words")  # same mark, other reason: not this row's verdict
    # Sol S1 (C21-e-fa-i): Haiku judged under the new words, an Opus recheck under the old ones turned only `sound`
    # down; the row quotes Haiku's reason after Opus's, and the verdict is Opus's, so the old words.
    answer(now, "6", "haiku under new words", "haiku")
    answer(old, "6", "opus under old words")

    class Past:  # the links file's history: `old` until commit B, `now` since
        def versions(self, link: le.Link) -> list[le.Link]:
            return [now, old]

        def since(self, link: le.Link) -> str:
            return "B"

        def at(self, sha: str, link_id: str) -> le.Link:
            return old

    monkeypatch.setattr(st, "before", lambda a, b: a == "A" or a == b)  # commit A comes before B
    row = {"link": "X1", "quote": "q", "mark": "supports", "study_type": "human", "found_in": "abstract"}
    rows = [row | {"pmid": "1", "reason": "recheck (opus): new reason"}, row | {"pmid": "2", "reason": "old reason"},
            row | {"pmid": "3", "reason": "uncached"}, row | {"pmid": "4", "reason": "uncached"},
            row | {"pmid": "5", "found_in": "not found", "mark": "irrelevant"},
            row | {"pmid": "6", "reason": "recheck (opus): opus under old words First checker (haiku) said supports, "
                                          "sound yes: haiku under new words"}]  # fmt: skip
    hashes, n = st.stamp(rows, {"X1": now}, Past(), ["C", "C", "A", "B", "C", "C"], cache, ("haiku", "opus"))
    assert hashes == [le.link_hash(now), le.link_hash(old), le.link_hash(old), "", le.link_hash(now), le.link_hash(old)]
    assert n == {"fresh": 1, "stale": 2, "stale, by date": 1, "unknown": 1, "unchecked": 1}
    assert le.verdict_reason("rejected in review (x): no. Checker's reason: recheck (opus (agent)): b An earlier "
                             "recheck said a") == "b"
    m = tmp_path / "marks.tsv"
    m.write_text("id\tlink\na\tX1\nb\tX1\n")
    st.append_column(m, ["h1", ""])
    assert m.read_text() == "id\tlink\tlink_hash\na\tX1\th1\nb\tX1\t\n"


def test_recheck_study_type_alone_reaches_the_lean_kind() -> None:
    """A recheck that keeps the mark but reads the study type otherwise wins (G3.18a: Parkinson's 38744846, `review` by
    Opus, rendered `.mechanistic` from the first checker's `animal`); applying it again changes nothing."""
    first = {"link": "X1", "pmid": "111", "quote": "Q.", "mark": "supports", "sound": "yes", "study_type": "animal",
             "says_link": "yes", "right_direction": "yes", "found_in": "abstract", "reason": "ok", "checker_model": "haiku"}
    recheck = {("X1", "111", "Q."): first | {"study_type": "review", "reason": "a review", "checker_model": "opus"}}
    rows = le.apply_recheck([dict(first)], recheck)
    assert rows[0]["study_type"] == "review"
    assert rows[0]["reason"] == "recheck (opus): a review First checker (haiku) said supports, sound yes, study animal: ok"
    assert le.apply_recheck([dict(rows[0])], recheck) == rows
    assert le.KIND[rows[0]["study_type"]] != le.KIND[first["study_type"]]


def test_an_agreeing_recheck_leaves_an_undated_row_as_it_is() -> None:
    """C24-b: Gaucher's first-vote rows from before G3.21a-d-i-e record no statement; an Opus recheck that agrees with
    them, and records its statement, rewrote 81 reasons on `review`. Blank says nothing about the link the row answers,
    so the row stands; a row that records another wording is still dated (C21-e-fa-c)."""
    first = {"link": "X1", "pmid": "111", "quote": "Q.", "mark": "supports", "sound": "yes", "study_type": "human",
             "says_link": "yes", "right_direction": "yes", "found_in": "abstract", "reason": "ok",
             "checker_model": "haiku", "statement": "", "link_hash": "aaaa"}  # fmt: skip
    recheck = {("X1", "111", "Q."): first | {"reason": "agrees", "checker_model": "opus", "statement": "A raises B"}}
    assert le.apply_recheck([dict(first)], recheck) == [first]
    recheck["X1", "111", "Q."]["link_hash"] = "bbbb"
    [row] = le.apply_recheck([dict(first)], recheck)
    assert row["reason"].startswith("recheck (opus): agrees")
    assert (row["statement"], row["link_hash"]) == ("A raises B", "bbbb")


def test_an_agreeing_recheck_keeps_the_binding_field_it_leaves_blank() -> None:
    """G3.21a-d-i-t-d-c-d-a-a-b-a-a (PR 607 review): a corrected recheck that agrees and records the row's link hash but
    no statement updates the reason and keeps the statement; one that records another hash moves the binding as a pair."""
    row = {"link": "X1", "pmid": "111", "quote": "Q.", "mark": "supports", "sound": "yes", "study_type": "human",
           "says_link": "yes", "right_direction": "yes", "found_in": "abstract", "checker_model": "haiku",
           "reason": "recheck (opus): first pass First checker (haiku) said supports, sound yes: ok",
           "statement": "A raises B", "link_hash": "aaaa"}  # fmt: skip
    recheck = {("X1", "111", "Q."): row | {"reason": "corrected", "checker_model": "opus", "statement": ""}}
    [kept] = le.apply_recheck([dict(row)], recheck)
    assert kept["reason"].startswith("recheck (opus): corrected")
    assert (kept["statement"], kept["link_hash"]) == ("A raises B", "aaaa")
    assert le.apply_recheck([dict(kept)], recheck) == [kept]
    recheck["X1", "111", "Q."]["link_hash"] = "bbbb"
    [moved] = le.apply_recheck([dict(row)], recheck)
    assert (moved["statement"], moved["link_hash"]) == ("", "bbbb")


def test_a_two_vote_folder_takes_no_recheck(tmp_path: pathlib.Path) -> None:
    """G2.20a: the cell and inborn-error marks are the first of two votes, joined to the recheck by cell_quotes.py and
    paper_steps.py; merging the recheck into them would let the recheck alone decide."""
    re = tmp_path / "immune_cells-markers-opus"
    le.write_marks(re / "marks.tsv", [])
    for name in ("immune_cells", "immune_cells-markers", "iei-steps"):
        with pytest.raises(SystemExit, match="first vote"):
            le.load_recheck(re, tmp_path / name)
    assert le.load_recheck(re, tmp_path / "asthma") == {}


# C21: three bugs in the paragraph picker and `check --ids`.


def test_singular_makes_simple_plurals_singular() -> None:
    assert [le.singular(w) for w in ("pains", "infarctions", "arteries", "levels")] == ["pain", "infarction",
                                                                                         "artery", "level"]
    assert [le.singular(w) for w in ("loss", "fibrosis", "virus", "has", "acth")] == ["loss", "fibrosis", "virus",
                                                                                     "has", "acth"]


def test_pick_ignores_a_word_both_ends_share_and_matches_plurals() -> None:
    """34527914 (PMC8445305): "bone" is in both ends of Bone Infarction -> Bone Pain, so every paragraph naming bone
    once scored as naming both, and "pains" and "infarctions" missed the tie-break; its best sentence was never sent."""
    real = "Bone crisis, characterized as severe bone pains, is the consequence of limited bone infarctions."
    rival = "Bone marrow infiltration causes bone pain and bone fragility; bone density falls with age."
    link = le.Link(id="X", agent="Bone Infarction", effect="raises", target="Bone Pain", context="Gaucher disease")
    assert le.pick_paragraphs([rival, real], link, 1) == [real]
    bone_only = "Bone remodelling is slow in adults, and bone turnover markers vary between laboratories."
    assert le.pick_paragraphs([bone_only, rival], link, 2) == [rival]  # names neither end's own word: not kept
    # an end made only of shared words keeps them, or it could never be hit
    link2 = le.Link(id="Y", agent="Bone", effect="raises", target="Bone Pain", context="Gaucher disease")
    assert le.pick_paragraphs([bone_only, rival], link2, 1) == [rival]


def test_pick_keeps_paragraphs_holding_earlier_quotes() -> None:
    """`--keep-earlier` checks old quotes against today's pick: a changed pick must not lose one found in full text."""
    paras = ["Lysosome failure drives synuclein aggregation, the first paragraph says plainly here.",
             "An unrelated paragraph about the weather, with an old quote someone once extracted from it."]
    assert le.pick_paragraphs(paras, LINK, 1) == [paras[0]]
    assert le.pick_paragraphs(paras, LINK, 1, ["an old quote someone once extracted"]) == paras
    assert le.pick_paragraphs(paras, LINK, 1, ["old quote"]) == [paras[0]]  # too short to match, as `find_quote`


def _many_paragraphs(sentence: str, n: int) -> str:
    filler = "".join(f"<p>Lysosome failure and synuclein aggregation, filler paragraph {i} of the review, "
                     f"long enough to keep.</p>" for i in range(n))  # fmt: skip
    return f"<article><body><sec>{filler}<p>{sentence}</p></sec></body></article>"


def test_seed_papers_are_read_with_more_paragraphs(tmp_path: pathlib.Path) -> None:
    """G3.15p-ald: a seed chosen for one sentence (42898843, 34489864) gave no quote at `--paragraphs 6` because its
    paragraph ranked below 6; seeds now keep `--seed-paragraphs` (default 20), searched papers still `--paragraphs`."""
    sentence = "In our cohort the adrenal failure caused raised plasma levels, a separate finding from all the above."
    web, full = FakeWeb(), _many_paragraphs(sentence, 8)

    def fetch(url: str) -> str | None:
        return full if url.endswith("/PMC111/fullTextXML") else web(url)

    for kw, seen in (({}, True), ({"seed_paragraphs": 3}, False)):
        s, c = FakeModel("searcher", searcher_answer), FakeModel("checker", checker_answer)
        out = tmp_path / f"out{seen}"
        le.cmd_run(args(tmp_path, _seeded_links(tmp_path, ["111"]), max_papers=0, out=str(out), **kw), s, c,
                   le.EuropePMC(le.Cache(out / "cache"), fetch))  # fmt: skip
        prompts = [p for system, p in s.calls if system != le.QUERY_SYSTEM]
        assert (sentence in prompts[0]) is seen
    assert le.seed_paragraphs(args(tmp_path, tmp_path, paragraphs=30)) == 30  # never fewer than --paragraphs



def test_a_seed_with_its_found_sentence_keeps_that_paragraph(tmp_path: pathlib.Path) -> None:
    """C21-a: a seed whose found sentence the link records (`seed_sentences`) keeps that sentence's paragraph however
    low it ranks, beside `--paragraphs` (not `--seed-paragraphs`) others; a seed without one still reads 20."""
    sentence = "In our cohort the adrenal failure caused raised plasma levels, a separate finding from all the above."
    web, full = FakeWeb(), _many_paragraphs(sentence, 30)

    def fetch(url: str) -> str | None:
        return full if url.endswith("/PMC111/fullTextXML") else web(url)

    links = _seeded_links(tmp_path, ["111"])
    data = json.loads(links.read_text())
    data["links"][0]["seed_sentences"] = {"111": [sentence]}
    links.write_text(json.dumps(data))
    s, c = FakeModel("searcher", searcher_answer), FakeModel("checker", checker_answer)
    le.cmd_run(args(tmp_path, links, max_papers=0, paragraphs=2, out=str(tmp_path / "out")), s, c,
               le.EuropePMC(le.Cache(tmp_path / "out" / "cache"), fetch))  # fmt: skip
    prompt = next(p for system, p in s.calls if system != le.QUERY_SYSTEM)
    assert sentence in prompt
    assert prompt.count("filler paragraph") == 2  # --paragraphs, not the seed default of 20


def test_only_a_seed_whose_sentence_is_in_its_body_reads_fewer_paragraphs(tmp_path: pathlib.Path) -> None:
    """C21-a: per seed, not per link. 111 records a body sentence (2 paragraphs plus it); 222 records none and 333 a
    title sentence no paragraph holds (a `TITLE:` search row), so both still read `--seed-paragraphs` (20)."""
    sentence = "In our cohort the adrenal failure caused raised plasma levels, a separate finding from all the above."
    full = _many_paragraphs(sentence, 30)
    link = replace(LINK, seed_sentences={"111": (sentence,), "333": ("Paper 333 is only a title, not in the body.",)})
    seeds = [le.Paper(pmid=p, pmcid=f"PMC{p}", year="2020", title=f"Paper {p}", abstract="a") for p in ("111", "222", "333")]
    le.load_seed_texts(le.EuropePMC(le.Cache(tmp_path / "cache"), lambda url: full), seeds, link,
                       args(tmp_path, tmp_path, paragraphs=2))  # fmt: skip
    assert [len(p.full_text) for p in seeds] == [3, 20, 20] and sentence in seeds[0].full_text
    short = "IL-6 causes fever."  # under find_quote's 20 characters, yet the sentence a person chose
    para = f"Of the cytokines measured in this cohort, one stood out for the clinic. {short} Others did not."
    seed = le.Paper(pmid="444", pmcid="PMC444", year="2020", title="t", abstract="a")
    xml = _many_paragraphs(para, 30)
    le.load_seed_texts(le.EuropePMC(le.Cache(tmp_path / "cache2"), lambda url: xml), [seed],
                       replace(LINK, seed_sentences={"444": (short,)}), args(tmp_path, tmp_path, paragraphs=2))
    assert para in seed.full_text and len(seed.full_text) == 3

def test_searched_papers_keep_paragraphs_and_earlier_quotes_keep_theirs(tmp_path: pathlib.Path) -> None:
    """Searched papers still read `--paragraphs`; with `--keep-earlier`, an earlier full-text quote whose paragraph
    today's pick leaves out is still found and checked, and its paragraph is not sent to the extractor (C21)."""
    sentence = "In our cohort the adrenal failure caused raised plasma levels, a separate finding from all the above."
    web, full = FakeWeb(), _many_paragraphs(sentence, 8)

    def fetch(url: str) -> str | None:
        return full if url.endswith("/PMC111/fullTextXML") else web(url)

    def extract_prompts(s: FakeModel) -> list[str]:
        return [p for system, p in s.calls if system != le.QUERY_SYSTEM]

    links = _seeded_links(tmp_path, ["222"])  # 222's one quote refutes, so the link is searched and 111 read
    s, c = FakeModel("searcher", searcher_answer), FakeModel("checker", checker_answer)
    le.cmd_run(args(tmp_path, links), s, c, le.EuropePMC(le.Cache(tmp_path / "cache"), fetch))
    assert all(sentence not in p for p in extract_prompts(s))  # searched: 3 paragraphs, not the seeds' 20

    marks = tmp_path / "out" / "marks.tsv"
    rows = le.read_tsv(marks)
    rows.append(rows[0] | {"id": "X1-99", "pmid": "111", "quote": sentence, "proposed_stance": "support"})
    le.write_marks(marks, rows)
    s = FakeModel("searcher", searcher_answer)
    le.cmd_run(args(tmp_path, links, keep_earlier=True), s, c, le.EuropePMC(le.Cache(tmp_path / "cache"), fetch))
    [kept] = [r for r in le.read_tsv(marks) if r["id"] == "X1-99"]
    assert kept["found_in"] == "full text" and kept["sound"] == "yes"
    assert all(sentence not in p for p in extract_prompts(s))

    # the same for a seed paper read at 3 paragraphs: its extraction reads what it would without the earlier quote
    seeded = _seeded_links(tmp_path, ["111"])
    s = FakeModel("searcher", searcher_answer)
    le.cmd_run(args(tmp_path, seeded, max_papers=0, seed_paragraphs=3, keep_earlier=True), s, c,
               le.EuropePMC(le.Cache(tmp_path / "cache"), fetch))  # fmt: skip
    [kept] = [r for r in le.read_tsv(marks) if r["id"] == "X1-99"]
    assert kept["found_in"] == "full text"
    assert all(sentence not in p for p in extract_prompts(s))


def _two_links(tmp_path: pathlib.Path) -> pathlib.Path:
    p = tmp_path / "two.json"
    two = [{"id": "X1", "agent": LINK.agent, "effect": "raises", "target": LINK.target, "lean": LINK.lean},
           {"id": "X2", "agent": LINK.agent, "effect": "lowers", "target": LINK.target,
            "lean": {"name": "lys_agg2", "text": "t", "claim": ".effect autophagy .pos (.process inclusionAssembly)"}}]
    p.write_text(json.dumps({"context": "Parkinson's disease", "lean": {"imports": ["BioLean"], "namespace": "T"},
                             "links": two}))  # fmt: skip
    return p


def test_check_ids_keeps_the_other_links_verdicts(tmp_path: pathlib.Path) -> None:
    """G3.15p-gaucher-next: `check --ids X1` rewrote marks.tsv, summary.json and the Lean file with X1 alone, so X2's
    earlier verdicts vanished. Now they are kept as written, as `run` keeps links `--ids` leaves out."""
    quotes = tmp_path / "quotes.tsv"
    q = "Lysosomal failure did not change synuclein aggregation in mice."
    quotes.write_text(f"id\tlink\tpmid\tstance\tquote\nK1\tX1\t222\toppose\t{q}\nK2\tX2\t222\tsupport\t{q}\n")
    links = _two_links(tmp_path)
    a = args(tmp_path, links, quotes=str(quotes), pending=None)
    web = FakeWeb()
    le.cmd_check(a, FakeModel("c", checker_answer), le.EuropePMC(le.Cache(tmp_path / "cache"), web))
    first = le.read_tsv(tmp_path / "out" / "marks.tsv")
    assert [(r["link"], r["mark"]) for r in first] == [("X1", "refutes"), ("X2", "refutes")]

    def flipped(system: str, prompt: str) -> dict:
        return {"study_type": "animal", "says_link": "no", "right_direction": "no", "mark": "irrelevant",
                "sound": False, "reason": "recheck"}  # fmt: skip

    a.ids = "X1"
    summary = le.cmd_check(a, FakeModel("opus", flipped), le.EuropePMC(le.Cache(tmp_path / "cache"), web))
    after = le.read_tsv(tmp_path / "out" / "marks.tsv")
    assert [(r["link"], r["mark"]) for r in after] == [("X1", "irrelevant"), ("X2", "refutes")]
    assert after[1] == first[1]  # X2's row as written
    assert [x["link"] for x in summary["links"]] == ["X1", "X2"] and summary["links_not_run"] == 1
    assert summary["links"][1]["sound_refutes"] == 1 and summary["cost_checker_usd"] == 0.01  # today's call only
    assert json.loads((tmp_path / "out" / "summary.json").read_text())["links"][1]["link"] == "X2"
    assert "lys_agg2" in (tmp_path / "Out.lean").read_text()


def test_check_keeps_a_checked_links_rows_that_quotes_does_not_hold(tmp_path: pathlib.Path,
                                                                    links_file: pathlib.Path) -> None:  # fmt: skip
    """G3.43-d-a-a-a-a: `check --ids X1 --quotes NEW` rewrote X1's rows from NEW alone, so X1's rows an earlier round
    wrote into `--out` and never copied into NEW vanished. Now they stay as written, in place; a quote NEW holds is
    checked again in its row's place, and a new quote follows."""
    q1 = ("Loss of glucocerebrosidase caused lysosome failure, which led to accumulation of α-synuclein aggregates "
          "in cultured neurons.")  # fmt: skip
    q2, q3 = "lysosome failure drives synuclein aggregation in neurons", "Lysosomal failure did not change synuclein aggregation in mice."
    head = "id\tlink\tpmid\tstance\tquote\n"
    first = tmp_path / "first.tsv"
    first.write_text(head + f"K1\tX1\t111\tsupport\t{q1}\nK2\tX1\t111\tsupport\t{q2}\n")
    a = args(tmp_path, links_file, quotes=str(first), lean=None, ids="X1")
    le.cmd_check(a, FakeModel("c", checker_answer), le.EuropePMC(le.Cache(None), FakeWeb()))
    before = le.read_tsv(tmp_path / "out" / "marks.tsv")

    def flipped(system: str, prompt: str) -> dict:
        return {"study_type": "cell", "says_link": "no", "right_direction": "no", "mark": "irrelevant",
                "sound": False, "reason": "second round"}  # fmt: skip

    second = tmp_path / "second.tsv"  # the next round's quotes alone: K2 again, and a new one
    second.write_text(head + f"K2\tX1\t111\tsupport\t{q2}\nK3\tX1\t222\toppose\t{q3}\n")
    a.quotes = str(second)
    summary = le.cmd_check(a, FakeModel("c2", flipped), le.EuropePMC(le.Cache(None), FakeWeb()))
    after = le.read_tsv(tmp_path / "out" / "marks.tsv")
    assert [r["id"] for r in after] == ["K1", "K2", "K3"]
    assert after[0] == before[0]  # K1 as written, not dropped
    assert after[1]["reason"] == "second round" and after[2]["reason"] == "second round"
    assert summary["links"][0]["quotes_proposed"] == 3 and summary["links"][0]["papers_with_sound_support"] == 1
    assert summary["cost_checker_usd"] == 0.02  # today's 2 calls only


def test_check_ids_keeps_the_huntington_recheck_rows(tmp_path: pathlib.Path) -> None:
    """The real case (G3.43-d-a-a-a): `check --ids` on the three juvenile Huntington links with `--quotes all-quotes.tsv`
    and `--out opus` dropped the 21 `opus/marks.tsv` rows for them that `all-quotes.tsv` never held. Offline: no paper
    is found and no model is called; those 21 rows must come back as written."""
    import shutil

    hd = ROOT / "data/evidence/huntington_disease"
    ids = ["juvenileRangeCAGExpansion__juvenileOnsetBrainMorphometricDivergence",
           "juvenileOnsetBrainMorphometricDivergence__mediumSpinyNeuronDegeneration",
           "juvenileRangeCAGExpansion__highlyExpandedPediatricHDCerebralHypometabolicState"]  # fmt: skip
    out = tmp_path / "opus"
    out.mkdir()
    shutil.copy(hd / "opus" / "marks.tsv", out / "marks.tsv")
    quoted = {(r["link"], r["pmid"], le.norm(r["quote"])) for r in le.read_tsv(hd / "all-quotes.tsv")}
    unquoted = [r for r in le.read_tsv(out / "marks.tsv")
                if r["link"] in ids and (r["link"], r["pmid"], le.norm(r["quote"])) not in quoted]  # fmt: skip
    assert len(unquoted) == 21

    def nothing(url: str) -> str | None:
        return json.dumps({"resultList": {"result": []}}) if "fullTextXML" not in url else None

    a = args(tmp_path, ROOT / "data/evidence/huntington_disease_links.json", quotes=str(hd / "all-quotes.tsv"),
             out=str(out), lean=None, ids=",".join(ids), pending=None)  # fmt: skip
    le.cmd_check(a, NoCLI("opus"), le.EuropePMC(le.Cache(None), nothing))
    after = le.read_tsv(out / "marks.tsv")
    assert all(r in after for r in unquoted)


REPORTED = [  # (links file, link, PMID, the sentence a person found), from G3.15p-ald and G3.15p-gaucher-next-e
    ("adrenoleukodystrophy_symptom_links.json", "adrenocorticalDysfunction__increasedCirculatingACTHLevel", "42898843",
     "primary adrenal insufficiency is characterised by elevated serum ACTH due to loss of negative feedback"),
    ("adrenoleukodystrophy_symptom_links.json", "adrenocorticalDysfunction__increasedCirculatingACTHLevel", "34489864",
     "leading to insufficient cortisol secretion and increased ACTH levels"),
    ("gaucher_disease_links.json", "boneInfarction__bonePain", "34527914",
     "Bone crisis, characterized as severe bone pains, is the consequence of limited bone infarctions"),
]  # fmt: skip


@pytest.mark.parametrize("links_name,link_id,pmid,sentence", REPORTED)
def test_reported_sentences_are_picked_at_six_paragraphs(links_name: str, link_id: str, pmid: str,
                                                         sentence: str) -> None:  # fmt: skip
    """The three reported cases, read from the local evidence cache (skipped where it does not hold them). Each
    sentence's paragraph was left out at the default 6 paragraphs before C21."""
    cache = le.Cache(le.DEFAULT_CACHE)

    def offline(url: str) -> str | None:
        raise AssertionError("not cached")

    epmc = le.EuropePMC(cache, offline)
    try:
        paper = le.Paper.from_epmc(epmc.paper(pmid) or {})
        xml = epmc.full_text(paper.pmcid) if paper.pmcid else None
    except AssertionError:
        xml = None
    if not xml:
        pytest.skip(f"{pmid}'s full text is not in the local cache")
    [link], _ = le.load_links(ROOT / "data/evidence" / links_name, [link_id])
    assert any(sentence in p for p in le.pick_paragraphs(le.full_text_paragraphs(xml), link, 6))


def test_a_chosen_sentence_goes_to_the_checker_though_the_extractor_skips_it(tmp_path: pathlib.Path) -> None:
    """C21-d, G3.12r-f: a seed's recorded sentence is checked as a proposed quote (stance support) even when the
    extractor proposes nothing for it; it must still match word for word, and the checker is not told who chose it.
    With `--keep-earlier` the rerun proposes it again but checks it once."""
    sentence = "In our cohort the adrenal failure caused raised plasma levels, a separate finding from all the above."
    web, full = FakeWeb(), _many_paragraphs(sentence, 30)

    def fetch(url: str) -> str | None:
        return full if url.endswith("/PMC111/fullTextXML") else web(url)

    links = _seeded_links(tmp_path, ["111"])
    data = json.loads(links.read_text())
    data["links"][0]["seed_sentences"] = {"111": [sentence, "A sentence the paper does not hold at all, made up."]}
    links.write_text(json.dumps(data))
    out = tmp_path / "out"
    own = "Lysosome failure and synuclein aggregation, filler paragraph 0 of the review, long enough to keep."
    s = FakeModel("searcher", lambda system, prompt: {"quotes": [  # the chosen sentence again, and one of its own
        {"pmid": "111", "quote": sentence, "stance": "oppose"}, {"pmid": "111", "quote": own, "stance": "support"}]})
    c = FakeModel("checker", checker_answer)
    epmc = le.EuropePMC(le.Cache(out / "cache"), fetch)
    le.cmd_run(args(tmp_path, links, max_papers=0, paragraphs=2, out=str(out)), s, c, epmc)
    rows = le.read_tsv(out / "marks.tsv")
    assert [(r["quote"], r["found_in"], r["sound"], r["searcher_model"], r["proposed_stance"]) for r in rows] == [
        (sentence, "full text", "yes", le.SEED_SENTENCE, "support"),
        ("A sentence the paper does not hold at all, made up.", "not found", "no", le.SEED_SENTENCE, "support"),
        (own, "full text", "yes", "searcher", "support")]  # the chosen sentence wins the dedupe
    assert len(c.calls) == 2 and all("seed sentence" not in p and "support" not in p for _, p in c.calls)
    c2 = FakeModel("checker", checker_answer)
    le.cmd_run(args(tmp_path, links, max_papers=0, paragraphs=2, out=str(out), keep_earlier=True), s, c2, epmc)
    again = le.read_tsv(out / "marks.tsv")
    assert again == rows and len(c2.calls) == 2  # the earlier found quotes, rechecked once each; nothing new


def test_a_seeds_only_rerun_answers_earlier_quotes_from_the_cache(tmp_path: pathlib.Path) -> None:
    """C21-e-fa-a: recording a seed's chosen sentence and rerunning `--keep-earlier --max-papers 0` asks the checker
    nothing new: the earlier quotes, the chosen sentence among them, are answered from the disk cache, so their marks
    stay. The link's meaning enters the key; changing it asks again, as it should."""
    sentence = "In our cohort the lysosome failure caused raised plasma levels, a separate finding from all the above."
    web, full = FakeWeb(), _many_paragraphs(sentence, 3)  # read whole at first; 2 + the sentence's once recorded

    def fetch(url: str) -> str | None:
        return full if url.endswith("/PMC111/fullTextXML") else web(url)

    links, out, cache = _seeded_links(tmp_path, ["111"]), tmp_path / "out", le.Cache(tmp_path / "cache")
    epmc = le.EuropePMC(cache, fetch)
    s = le.CachedModel(FakeModel("searcher", lambda system, prompt: {"quotes": [
        {"pmid": "111", "quote": sentence, "stance": "support"}]}), cache)  # fmt: skip
    inner = FakeModel("checker", checker_answer)
    a = args(tmp_path, links, max_papers=0, paragraphs=2, out=str(out), lean=None)
    le.cmd_run(a, s, le.CachedModel(inner, cache), epmc)
    rows, asked, read = le.read_tsv(out / "marks.tsv"), len(inner.calls), len(s.inner.calls)
    assert [(r["quote"], r["found_in"]) for r in rows] == [(sentence, "full text")] and asked == 1

    data = json.loads(links.read_text())
    data["links"][0]["seed_sentences"] = {"111": [sentence]}  # fewer paragraphs read; the sentence is proposed too
    links.write_text(json.dumps(data))
    a.keep_earlier = True
    le.cmd_run(a, s, le.CachedModel(inner, cache), epmc)
    assert le.read_tsv(out / "marks.tsv") == rows and len(inner.calls) == asked
    assert len(s.inner.calls) == read + 1  # the extractor read other paragraphs; the checker's question is the same

    data["links"][0]["meaning"] = "Adrenal failure, read narrowly."
    links.write_text(json.dumps(data))
    le.cmd_run(a, s, le.CachedModel(inner, cache), epmc)
    assert len(inner.calls) == asked + 1


def test_keep_earlier_without_recheck_warns_of_rechecked_rows(tmp_path: pathlib.Path, links_file: pathlib.Path,
                                                               capsys: pytest.CaptureFixture[str]) -> None:  # fmt: skip
    """C21-e-fa-a: a row whose verdict a recheck set reads the first checker's mark after `run --keep-earlier`, unless
    the run is given the recheck again. `run` says so, and with `--recheck` the recheck's mark stands."""
    web, out = FakeWeb(), tmp_path / "out"
    s, c = FakeModel("searcher", searcher_answer), FakeModel("checker", checker_answer)
    le.cmd_run(args(tmp_path, links_file), s, c, le.EuropePMC(le.Cache(tmp_path / "cache"), web))
    first = le.read_tsv(out / "marks.tsv")[0]
    re = tmp_path / "opus"
    le.write_marks(re / "marks.tsv", [first | {"mark": "refutes", "reason": "opposite", "checker_model": "opus"}])
    ns = type("A", (), dict(links=str(links_file), out=str(out), lean=None, recheck=str(re), rejected=None))()
    le.cmd_review(ns)
    assert le.rechecked_ids(le.read_tsv(out / "marks.tsv")) == [first["id"]]
    capsys.readouterr()

    le.cmd_run(args(tmp_path, links_file, keep_earlier=True), s, c, le.EuropePMC(le.Cache(tmp_path / "cache"), web))
    assert f"1 earlier rows carry a recheck's verdict ({first['id']})" in capsys.readouterr().err
    assert le.read_tsv(out / "marks.tsv")[0]["mark"] == "supports"  # the first checker's, as warned

    le.cmd_review(ns)
    le.cmd_run(args(tmp_path, links_file, keep_earlier=True, recheck=str(re)), s, c,
               le.EuropePMC(le.Cache(tmp_path / "cache"), web))  # fmt: skip
    assert "recheck's verdict" not in capsys.readouterr().err
    assert le.read_tsv(out / "marks.tsv")[0]["mark"] == "refutes"


def test_search_folder_takes_only_its_disease_links_file():
    """A `search` folder's links come from `<disease>_links.json`; when that file lacks one of the folder's links, no
    other covering file (e.g. `g3.6/links.json`, which has no Lean entries) is picked (PR 451 review)."""
    import stamp_link_hash as st

    own, other = pathlib.Path("data/evidence/parkinsons_links.json"), pathlib.Path("data/evidence/parkinsons/g3.6/links.json")
    marks = pathlib.Path("data/evidence/parkinsons/search/marks.tsv")
    ids = {"L4", "L8a"}
    assert st.links_file_for(marks, ids, {own: dict.fromkeys(ids), other: dict.fromkeys(ids)}) == own
    assert st.links_file_for(marks, ids, {own: {"L8a": None}, other: dict.fromkeys(ids)}) is None


def test_animal_quote_carries_its_kind_not_a_taxon() -> None:
    """C26: an animal quote is marked by kind alone, so taxonConsistent stays vacuous and g3 counts it non-human."""
    sys.path.insert(0, str(ROOT))
    from scripts.coverage.g3 import LeanEvidence

    rows = [{"link": "X1", "pmid": p, "year": "2020", "study_type": t, "mark": "supports", "sound": "yes",
             "quote": t} for p, t in (("111", "animal"), ("222", "human"))]  # fmt: skip
    lean = le.lean_statements([LINK], rows, {"imports": ["BioLean"]}, "marks.tsv")
    assert "taxon :=" not in lean and "kind := .mechanistic" in lean and "kind := .observational" in lean
    human = [LeanEvidence(111, 2020, le.KIND[t], "supports", t).is_human for t in ("animal", "cell", "human")]
    assert human == [False, False, True]
