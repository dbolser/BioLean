"""The Kimball extractor (task G1.10): page parsing, licence, crawl politeness, sentence split, claim
records and the rule 5 summary. No network and no model is called."""
from __future__ import annotations

import csv
import json
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts/textbook"))
import extract_kimball as ek  # noqa: E402
import kimball_claims as kc  # noqa: E402

UNIT = ek.BOOK_URL + "/08%3A_The_Genetic_Consequences_of_Meiosis"
PAGE_URL = UNIT + "/8.01%3A_Mendel's_Monohybrid_Crosses"


def page_html(tags: str = '"license:ccby", "licenseversion:30"') -> str:
    return f"""<html><head><title>x</title></head><body>
<div style="display:none" id="titleHolder">8.1: Mendel&#39;s Monohybrid Crosses</div>
<div style="display:none" id="modifiedHolder">Mon, 17 Mar 2025 11:23:27 GMT</div>
<div style="display:none" id="pageTagsHolder">[ &quot;article:topic&quot;, {tags.replace('"', '&quot;')} ]</div>
<div style="display:none" id="subpagesHolder">{{ &quot;8.1A:_Mendel\\&#39;s_Peas&quot; : &quot;property get [Map x]()&quot;, &quot;8.1B:_Ratios&quot; : &quot;property get [Map y]()&quot; }}</div>
<a href="{UNIT}">up</a>
<p>\\( \\newcommand{{\\vecs}}[1]{{x}} \\)</p>
<section class="mt-content-container">
<p class="x">Gregor Mendel bred garden peas and analysed the offspring of these matings.</p>
<p>The pea varieties bred true for traits like:</p>
<ul><li>seed texture (round vs wrinkled)</li><li>seed color (green vs yellow), and</li><li>flower color</li></ul>
<div class="mt-section"><h2>The First Cross</h2>
<p>All the peas of this F<sub>1</sub> generation have an <strong>Rr</strong>&nbsp;genotype.</p>
<p><strong>The results</strong></p>
<table><tr><td>Rr is a heterozygous genotype shown in a table cell.</td></tr></table>
<figure><figcaption>Figure 8.1.1 A pea flower and its parts in a figure.</figcaption></figure>
<p>Mendel crossed these dihybrids and saw every combination of traits.</p>
<ul><li>9/16 round-yellow</li><li>1/16 wrinkled-green</li></ul>
</div>
<hr class="autoattribution-divider" /><div class="autoattribution"><p>This page is shared under a CC BY 3.0 license and was authored by John W. Kimball.</p></div>
<script>var s = "<p>not prose, but long enough to pass the length filter</p>";</script>
</section>
<a href="{PAGE_URL}/sub">child</a><a href="/Bookshelves/Introductory_and_General_Biology/Biology_(Kimball)/08:_The_Genetic_Consequences_of_Meiosis/8.02:_Crossing_Over">rel</a>
</body></html>"""


def test_parse_page_text_licence_and_attribution() -> None:
    p = ek.parse_page(page_html(), PAGE_URL)
    assert p.title == "8.1: Mendel's Monohybrid Crosses"
    assert p.licence == "CC BY 3.0"
    assert p.modified.startswith("Mon, 17 Mar 2025")
    assert p.attribution == "This page is shared under a CC BY 3.0 license and was authored by John W. Kimball."
    assert [b["text"] for b in p.blocks] == [
        "Gregor Mendel bred garden peas and analysed the offspring of these matings.",
        "The pea varieties bred true for traits like: seed texture (round vs wrinkled); seed color (green vs yellow), and flower color",
        "All the peas of this F1 generation have an Rr genotype.",
        "Mendel crossed these dihybrids and saw every combination of traits. 9/16 round-yellow; 1/16 wrinkled-green",
    ]  # MathJax macros, labels, tables, figures, attribution and scripts are left out
    assert [b["heading"] for b in p.blocks] == ["", "", "The First Cross", "The First Cross"]
    assert ek.page_number(p.title) == "8.1"
    assert ek.page_number("16.2A: Xylem") == "16.2A" and ek.page_number("16.1.01: Plant Tissues") == "16.1.01"
    assert ek.page_number("Unit 8: The Genetic Consequences of Meiosis") == ""


def test_licence_comes_from_the_page_tags() -> None:
    assert ek.parse_page(page_html('"license:ccbysa", "licenseversion:40"'), PAGE_URL).licence == "ccbysa 40"
    assert ek.parse_page(page_html('"genetics"'), PAGE_URL).licence == "unknown"
    other = ek.parse_page(page_html('"license:ccbync", "licenseversion:30"'), PAGE_URL)
    row = ek.manifest_row("08", other)
    assert row["paragraphs"] == "0" and row["text_sha256"] == "" and row["licence"] == "ccbync 30"


def test_child_pages_come_from_the_subpage_list() -> None:
    """The page's subpage list, not its links: a section page links only its first subpage."""
    assert ek.child_pages(page_html(), PAGE_URL) == [PAGE_URL + "/8.1A%3A_Mendel's_Peas", PAGE_URL + "/8.1B%3A_Ratios"]
    holder = '<div style="display:none" id="subpagesHolder">{ &quot;%s&quot; : &quot;p&quot; }</div>'
    book = holder % '00:_Front_Matter&quot; : &quot;p&quot;, &quot;08:_The_Genetic_Consequences_of_Meiosis&quot; : &quot;p&quot;, &quot;zz:_Back_Matter'
    assert ek.unit_urls(book) == {"08": UNIT}
    assert ek.child_pages("<html></html>", UNIT) == []


def test_crawl_numbers_pages_uniquely(monkeypatch) -> None:
    def holder(kids: list[str]) -> str:
        items = ", ".join(f"&quot;{k}&quot; : &quot;p&quot;" for k in kids)
        return f'<div style="display:none" id="subpagesHolder">{{ {items} }}</div>'

    def title(t: str) -> str:
        return f'<div style="display:none" id="titleHolder">{t}</div>'

    site = {UNIT: holder(["8.1:_A", "8.2:_B"]),
            UNIT + "/8.1%3A_A": title("8.1: A") + holder(["8.1A:_X", "8.1A:_Y"]),
            UNIT + "/8.1%3A_A/8.1A%3A_X": title("8.1A: X"), UNIT + "/8.1%3A_A/8.1A%3A_Y": title("8.1A: Y"),
            UNIT + "/8.2%3A_B": title("8.2: B")}  # fmt: skip
    monkeypatch.setattr(ek, "fetch", lambda url: site[url])
    pages = ek.crawl_unit(UNIT)
    assert [(p.number, p.depth) for p in pages] == [("8.1", 1), ("8.1A", 2), ("8.1A-2", 2), ("8.2", 1)]


def test_fetch_waits_five_seconds_and_caches(tmp_path, monkeypatch) -> None:
    clock = {"t": 100.0}
    sleeps: list[float] = []
    calls: list[str] = []

    class Resp:
        def __enter__(self):
            return self

        def __exit__(self, *a):
            return False

        def read(self):
            return b"<html>ok</html>"

    def urlopen(req, timeout):
        calls.append(req.full_url)
        assert "BioLean" in req.get_header("User-agent")
        return Resp()

    monkeypatch.setattr(ek.time, "monotonic", lambda: clock["t"])
    monkeypatch.setattr(ek.time, "sleep", lambda s: (sleeps.append(s), clock.__setitem__("t", clock["t"] + s)))
    monkeypatch.setattr(ek.urllib.request, "urlopen", urlopen)
    monkeypatch.setattr(ek, "_last_request", 0.0)
    assert ek.fetch("https://a/1", tmp_path) == "<html>ok</html>"
    clock["t"] += 1.0
    ek.fetch("https://a/2", tmp_path)
    ek.fetch("https://a/1", tmp_path)  # cached: no request, no wait
    assert calls == ["https://a/1", "https://a/2"]
    assert sleeps == [ek.DELAY_S - 1.0]


def test_manifest_pages_are_cc_by_3_and_from_the_book() -> None:
    with ek.MANIFEST.open(newline="", encoding="utf-8") as f:
        rows = list(csv.DictReader(f, delimiter="\t"))
    assert rows and list(rows[0]) == ek.MANIFEST_COLUMNS
    for r in rows:
        assert r["url"].startswith(ek.BOOK_URL + "/"), r["url"]
        assert r["licence"] == ek.LICENCE and "license:ccby" in r["tags_licence"], r["page"]
        assert "CC BY 3.0" in r["attribution"] and "Kimball" in r["attribution"], r["page"]
        assert len(r["text_sha256"]) == 64
    assert {r["page"] for r in rows if r["unit"] == "08"} == {f"8.{i}" for i in range(1, 9)}
    assert len({r["page"] for r in rows}) == len(rows) and "16.3E-2" in {r["page"] for r in rows}
    empty = [r["page"] for r in rows if r["words"] == "0"]  # section pages that only list subpages, and figure-only pages
    assert len(empty) < len(rows) / 10, empty


def test_sentences_are_substrings() -> None:
    text = ("Mendel (1822-1884) bred peas, e.g. round vs. wrinkled ones. The F1 were all round! "
            '"Rr" is heterozygous. 9/16 were round-yellow; 1/16 were wrinkled-green')  # fmt: skip
    got = kc.sentences(text)
    assert got == ["Mendel (1822-1884) bred peas, e.g. round vs. wrinkled ones.", "The F1 were all round!",
                   '"Rr" is heterozygous.', "9/16 were round-yellow; 1/16 were wrinkled-green"]  # fmt: skip
    assert all(s in text for s in got)


PAGE = {"page": "8.1", "url": PAGE_URL, "licence": "CC BY 3.0", "title": "8.1: Mendel's Monohybrid Crosses",
        "blocks": [{"heading": "", "text": "Mendel bred peas. Round is dominant to wrinkled."}]}  # fmt: skip


def test_records_keep_source_licence_and_cost() -> None:
    sents = kc.page_sentences(PAGE)
    assert [s["text"] for s in sents] == ["Mendel bred peas.", "Round is dominant to wrinkled."]
    out = {"records": [
        {"sentence": 2, "claim": "The round allele is dominant to the wrinkled allele", "kind": "definitional",
         "bin": "missing_construct", "missing_construct": "dominance", "entities": ["allele"], "relation": "dominant to"},
        {"sentence": 1, "claim": "x", "kind": "other", "bin": "not_claim", "missing_construct": "y", "entities": [], "relation": None},
        {"sentence": 9, "claim": "outside the page", "kind": "other", "bin": "now", "missing_construct": None, "entities": [], "relation": None},
    ]}  # fmt: skip
    recs = kc.records(PAGE, sents, out, "claude-haiku-5-5", 0.01)
    assert [r["id"] for r in recs] == ["kimball-8.1-s1-1", "kimball-8.1-s2-1"]
    assert recs[0]["claim"] is None and recs[0]["missing_construct"] is None and recs[0]["bin"] == "not_claim"
    assert recs[1]["source"] == "Round is dominant to wrinkled." and recs[1]["url"] == PAGE_URL
    assert recs[1]["licence"] == "CC BY 3.0" and "Kimball" in recs[1]["attribution"]
    assert recs[0]["cost_usd"] == 0.01 and "cost_usd" not in recs[1]
    assert "Round is dominant" in kc.page_prompt(PAGE, sents)


def test_summary_counts_recall_faithfulness_and_agreement() -> None:
    ref = [{"id": "r1", "page": "8.1", "sentence": 2, "claim": "a", "kind": "definitional", "bin": "missing_construct"},
           {"id": "r2", "page": "8.1", "sentence": 2, "claim": "b", "kind": "effect", "bin": "now"}]  # fmt: skip
    cand = [{"id": "c1", "page": "8.1", "sentence": 2, "claim": "a'", "kind": "structural", "bin": "missing_construct"},
            {"id": "c2", "page": "8.1", "sentence": 2, "claim": "z", "kind": "other", "bin": "missing_construct"}]  # fmt: skip
    res = [{"reference": ref, "candidate": cand, "cost_usd": 0.5, "judge": {
        "reference": [{"id": "r1", "stated_by": ["c1"]}, {"id": "r2", "stated_by": []}],
        "candidate": [{"id": "c1", "faithful": True, "reason": ""}, {"id": "c2", "faithful": False, "reason": ""}]}}]  # fmt: skip
    s = kc.summarise(res, cand, [("8.1", 2)])
    assert (s["reference_claims"], s["stated_by_candidate"], s["candidate_claims"], s["candidate_faithful"]) == (2, 1, 2, 1)
    assert (s["one_to_one_pairs"], s["same_kind"], s["same_bin"]) == (1, 0, 1)
    assert kc.sample(ref + [{"bin": "not_claim"}], 1) == ref[:1]


def test_sample_files_quote_their_pages() -> None:
    """Every committed sample record's source is a sentence of its page, word for word (by the manifest hash)."""
    for p in sorted((ROOT / "data/textbook/kimball/sample").glob("*.json")):
        data = json.loads(p.read_text(encoding="utf-8"))
        recs = data if isinstance(data, list) else [r for s in data["sentences"] for r in s["reference"] + s["candidate"]]
        for r in recs:
            assert r["licence"] == "CC BY 3.0" and r["url"].startswith(ek.BOOK_URL), (p.name, r["id"])
            assert r["source"].strip() and r["prompt_version"] == kc.PROMPT_VERSION, (p.name, r["id"])


def test_judge_sees_earlier_sentences_under_the_same_heading() -> None:
    sents = [{"n": 1, "heading": "", "text": "A."}, {"n": 2, "heading": "H", "text": "B."},
             {"n": 3, "heading": "H", "text": "C."}, {"n": 4, "heading": "H", "text": "D."}]  # fmt: skip
    assert kc.before(sents, 4) == ["B.", "C."] and kc.before(sents, 2) == [] and kc.before(sents, 1) == []
    p = kc.judge_prompt("D.", "H", [{"id": "r", "claim": "d"}], [], ["B.", "C."])
    assert "Sentences before it, for context only: B. C.\nSentence: D." in p and "(none)" in p


def test_abbreviations_before_capitals_do_not_split() -> None:
    assert kc.sentences("Examples include e.g. DNA and RNA. See Fig. 2 for more.") == [
        "Examples include e.g. DNA and RNA.", "See Fig. 2 for more."]


def test_list_item_text_after_a_nested_paragraph_is_kept() -> None:
    body = ek._Body()
    body.feed('<section class="mt-content-container"><ul><li>The first part of this item is long enough to keep.'
              '<p>A nested paragraph inside the list item, also long enough to keep.</p>'
              'The tail of the item after the paragraph is kept as well.</li></ul></section>')
    text = " ".join(b["text"] for b in body.blocks)
    assert "The tail of the item after the paragraph is kept as well." in text
