"""G3.5 evidence search: every step with Europe PMC and the models faked. No network, no model call."""
from __future__ import annotations

import json
import pathlib
import sys
import urllib.parse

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

    def __call__(self, system: str, prompt: str, schema: dict) -> le.Reply:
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
    calls = le.model_calls(cache.root, run=lambda m, sy, p, sc: {"s": s, "c": c}[m](sy, p, sc))
    cs, cc = le.CachedModel("s", calls), le.CachedModel("c", calls)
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


def test_check_mode_drops_duplicate_quotes(tmp_path: pathlib.Path, links_file: pathlib.Path) -> None:
    known = tmp_path / "known.tsv"
    row = "K\tX1\t222\toppose\tyes\tno\tLysosomal failure did not change synuclein aggregation in mice.\n"
    known.write_text("id\tlink\tpmid\tstance\tsays_link\tsound\tquote\n" + row + row)
    c = FakeModel("checker", checker_answer)
    le.cmd_check(args(tmp_path, links_file, quotes=str(known), lean=None), c, le.EuropePMC(le.Cache(None), FakeWeb()))
    assert len(le.read_tsv(tmp_path / "out" / "marks.tsv")) == 1 and len(c.calls) == 1


def test_full_text_server_error_falls_back_to_the_abstract(tmp_path: pathlib.Path) -> None:
    """Europe PMC answers some full texts with HTTP 500 every time; that must not stop the link (G3.8)."""
    import urllib.error

    def fetch(url: str) -> str | None:
        raise urllib.error.HTTPError(url, 500, "", None, None)  # type: ignore[arg-type]

    cache = le.Cache(tmp_path)
    assert le.EuropePMC(cache, fetch).full_text("PMC1") is None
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
# C13b: the pending route (subagents answer the model calls)
# ---------------------------------------------------------------------------


def _agents_answer(pending: pathlib.Path, tmp: pathlib.Path) -> int:
    """Stand-in for the subagents: answer every pending call with the fakes' answers, then `fill` per model."""
    from biolean import model_calls as mc

    calls = json.loads(pending.read_text())
    for m in {c["model"] for c in calls}:
        answer = searcher_answer if m == "s" else checker_answer
        ans = tmp / f"answers-{m}.json"
        ans.write_text(json.dumps([{"key": c["key"], "answer": answer(c["system"], c["prompt"])}
                                   for c in calls if c["model"] == m]))  # fmt: skip
        mc.fill(pending, ans, m)
    return len(calls)


def test_old_cache_entries_still_answer(tmp_path: pathlib.Path) -> None:
    """Replies cached before C13b (by `Cache.put` under `[name, CACHE_VERSION, system, prompt, schema]`, field
    "output") are found by the new route, and new replies are written the same way."""
    cache = le.Cache(tmp_path)
    key = le._key(["haiku", le.CACHE_VERSION, "sys", "prompt", le.CHECK_SCHEMA])
    cache.put("model", key, {"output": {"x": 1}, "cost": 0.02, "model": "claude-haiku"})
    calls = le.model_calls(tmp_path, run=lambda *_: pytest.fail("cached call ran"))
    r = le.CachedModel("haiku", calls)("sys", "prompt", le.CHECK_SCHEMA)
    assert (r.output, r.cost, r.model) == ({"x": 1}, 0.02, "claude-haiku")
    new = le.model_calls(tmp_path, run=lambda *_: le.Reply({"y": 2}, 0.03, "m"))
    le.CachedModel("opus", new)("sys", "p2", le.QUERY_SCHEMA)
    assert cache.get("model", le._key(["opus", le.CACHE_VERSION, "sys", "p2", le.QUERY_SCHEMA]))["output"] == {"y": 2}


def test_pending_run_takes_three_rounds_and_matches_a_direct_run(tmp_path: pathlib.Path) -> None:
    """A seeded link short of the bar (seed extraction, seed check, search, extraction, check) through the pending
    route: three rounds of answers, no marks for the link while it waits, its earlier rows kept, then the same
    marks as a direct run, and a fourth run with nothing pending."""
    links = _seeded_links(tmp_path, ["111"])
    direct = le.cmd_run(args(tmp_path, links, out=str(tmp_path / "direct"), lean=None, cache=str(tmp_path / "c0")),
                        FakeModel("s", searcher_answer), FakeModel("c", checker_answer),
                        le.EuropePMC(le.Cache(tmp_path / "c0"), FakeWeb()))  # fmt: skip
    out, pend = tmp_path / "out", tmp_path / "pending.json"
    out.mkdir()
    earlier = {c: "" for c in le.MARK_COLUMNS} | {"id": "X1-01", "link": "X1", "pmid": "1", "sound": "yes"}
    le.write_marks(out / "marks.tsv", [earlier])
    a = args(tmp_path, links, lean=None, pending=str(pend))
    rounds = []
    for _ in range(4):
        # the script's own models (no fakes): in pending mode an uncached call is recorded, never run
        summary = le.cmd_run(a, epmc=le.EuropePMC(le.Cache(tmp_path / "cache"), FakeWeb()))
        rounds.append(summary["calls_pending"])
        if not summary["calls_pending"]:
            break
        assert summary["links_pending"] == 1 and summary["links"] == [{"link": "X1", "pending": True,
                                                                       "earlier_rows_kept": 1}]  # fmt: skip
        assert le.read_tsv(out / "marks.tsv") == [earlier] and summary["sound_quotes"] == 0
        _agents_answer(pend, tmp_path)
    assert len(rounds) == 4 and rounds[-1] == 0 and json.loads(pend.read_text()) == []
    assert rounds[0] == 2  # seed extraction and the search queries, asked side by side
    assert summary["links_pending"] == 0 and summary["cost_total_usd"] == 0
    ours, ref = le.read_tsv(out / "marks.tsv"), le.read_tsv(tmp_path / "direct" / "marks.tsv")
    keep = [c for c in le.MARK_COLUMNS if c not in ("searcher_model", "checker_model", "checker_cost_usd")]
    assert [{k: r[k] for k in keep} for r in ours] == [{k: r[k] for k in keep} for r in ref]
    assert {r["checker_model"] for r in ours if r["checker_model"]} == {"c (agent)"}
    assert summary["links"][0]["papers_with_sound_support"] == direct["links"][0]["papers_with_sound_support"]


def test_pending_check_mode(tmp_path: pathlib.Path, links_file: pathlib.Path) -> None:
    known = tmp_path / "known.tsv"
    known.write_text("link\tpmid\tquote\tstance\nX1\t222\tLysosomal failure did not change synuclein aggregation in "
                     "mice.\toppose\n")  # fmt: skip
    pend = tmp_path / "pending.json"
    a = args(tmp_path, links_file, quotes=str(known), lean=None, pending=str(pend))
    first = le.cmd_check(a, epmc=le.EuropePMC(le.Cache(tmp_path / "cache"), FakeWeb()))
    assert (first["links_pending"], first["calls_pending"]) == (1, 1)
    assert le.read_tsv(tmp_path / "out" / "marks.tsv") == []
    _agents_answer(pend, tmp_path)
    second = le.cmd_check(a, epmc=le.EuropePMC(le.Cache(tmp_path / "cache"), FakeWeb()))
    assert (second["links_pending"], second["calls_pending"]) == (0, 0)
    [row] = le.read_tsv(tmp_path / "out" / "marks.tsv")
    assert (row["mark"], row["sound"], row["checker_model"]) == ("refutes", "yes", "c (agent)")


def test_pending_needs_the_cache(tmp_path: pathlib.Path, links_file: pathlib.Path) -> None:
    with pytest.raises(SystemExit, match="needs the cache"):
        le.cmd_run(args(tmp_path, links_file, no_cache=True, pending=str(tmp_path / "p.json")),
                   epmc=le.EuropePMC(le.Cache(None), FakeWeb()))
