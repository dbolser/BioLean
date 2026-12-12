"""Fetch units of John W. Kimball's *Biology* from LibreTexts and extract each page's prose (task G1.10).

Source: https://bio.libretexts.org/Bookshelves/Introductory_and_General_Biology/Biology_(Kimball),
CC BY 3.0 (`docs/g1-cc-by-textbooks.md`). Not OpenStax, and no OpenStax text is read here.

- One request at a time and at least 5 seconds between requests (LibreTexts' `robots.txt`:
  "Crawl-delay: 5", "Request-rate: 1/5"). Only HTML pages are fetched; `robots.txt` forbids `/@api`.
- Raw HTML is cached under `data/textbook/source/kimball/html/` (not committed), so a rerun makes
  no request for a page it already has. Extracted pages go to `data/textbook/source/kimball/pages/`
  (not committed either, as for OpenStax). Fetched pages are untrusted text: they are parsed, never run.
- Every page's URL, title, licence (from its LibreTexts tags) and attribution line go to the
  committed manifest `data/textbook/kimball/pages.tsv`. A page whose tags are not CC BY 3.0 keeps
  its manifest line but no text.

Usage:
    uv run python scripts/textbook/extract_kimball.py --units 8          # list, fetch and extract unit 8
    uv run python scripts/textbook/extract_kimball.py --units 8 --list   # page list only (one request a unit)
"""
from __future__ import annotations

import argparse
import csv
import hashlib
import html
import json
import pathlib
import re
import time
import urllib.request
from dataclasses import dataclass, field
from html.parser import HTMLParser

ROOT = pathlib.Path(__file__).resolve().parents[2]
BOOK_URL = "https://bio.libretexts.org/Bookshelves/Introductory_and_General_Biology/Biology_(Kimball)"
CACHE = ROOT / "data/textbook/source/kimball"
MANIFEST = ROOT / "data/textbook/kimball/pages.tsv"
MANIFEST_COLUMNS = ["unit", "page", "title", "url", "licence", "tags_licence", "modified",
                    "attribution", "paragraphs", "words", "text_sha256"]  # fmt: skip
USER_AGENT = "BioLean-textbook-extractor/0.1 (research; one request per 5 s)"
DELAY_S = 5.0
LICENCE = "CC BY 3.0"
MIN_CHARS = 40  # as `extract_openstax.py`: shorter blocks are labels ("The results"), not prose

_last_request = 0.0


def fetch(url: str, cache: pathlib.Path = CACHE / "html") -> str:
    """The page's HTML, from the cache or from the site, never faster than one request per DELAY_S."""
    global _last_request
    path = cache / (hashlib.sha256(url.encode()).hexdigest()[:16] + ".html")
    if path.exists():
        return path.read_text(encoding="utf-8")
    wait = _last_request + DELAY_S - time.monotonic()
    if wait > 0:
        time.sleep(wait)
    req = urllib.request.Request(url, headers={"User-Agent": USER_AGENT})
    try:
        with urllib.request.urlopen(req, timeout=60) as resp:
            text = resp.read().decode("utf-8", errors="replace")
    finally:
        _last_request = time.monotonic()
    cache.mkdir(parents=True, exist_ok=True)
    path.write_text(text, encoding="utf-8")
    return text


def canonical(url: str) -> str:
    """One spelling per page, as LibreTexts writes its own links: ':' in a path as %3A."""
    scheme, sep, rest = url.partition("://")
    return scheme + sep + rest.replace(":", "%3A") if sep else url.replace(":", "%3A")


def child_pages(page_html: str, url: str) -> list[str]:
    """Pages one level below `url`, in the site's order, from the page's `subpagesHolder` list.
    Not from links: a section page's HTML links only its first subpage (16.2 links 16.2A of A to F)."""
    base = canonical(url).rstrip("/") + "/"
    keys = re.findall(r'"((?:[^"\\]|\\.)+)"\s*:', _holder(page_html, "subpagesHolder"))
    out = [base + canonical(re.sub(r"\\(.)", r"\1", k)) for k in keys]
    return list(dict.fromkeys(out))


def unit_urls(book_html: str) -> dict[str, str]:
    """Unit number ("08") to unit URL, from the book's front page; front and back matter left out."""
    units = {}
    for c in child_pages(book_html, BOOK_URL):
        m = re.match(r"(\d\d)%3A_", c.rsplit("/", 1)[1])
        if m and m.group(1) != "00":  # 00 is the front matter
            units[m.group(1)] = c
    return units


@dataclass
class Page:
    url: str
    title: str = ""
    tags: list[str] = field(default_factory=list)
    modified: str = ""
    attribution: str = ""
    blocks: list[dict] = field(default_factory=list)  # {"heading": str, "text": str}
    number: str = ""  # "8.1", "16.2A"; unique within the book (`crawl_unit`)
    depth: int = 1  # 1 for a unit's sections, 2 for their subpages

    @property
    def licence(self) -> str:
        """CC BY 3.0 only when the page's own tags say so; otherwise what the tags say, or 'unknown'."""
        lic = [t.split(":", 1)[1] for t in self.tags if t.startswith("license:")]
        ver = [t.split(":", 1)[1] for t in self.tags if t.startswith("licenseversion:")]
        if lic == ["ccby"] and ver == ["30"]:
            return LICENCE
        return " ".join(lic + ver) or "unknown"


class _Body(HTMLParser):
    """Text blocks of `section.mt-content-container`: paragraphs and list items under their heading.
    Tables, figures, scripts and styles are skipped; the auto-attribution footer ends the body."""

    SKIP = {"table", "script", "style", "figure", "math", "svg", "noscript"}
    HEAD = {"h1", "h2", "h3", "h4", "h5"}
    BLOCK = {"p", "li", "dd", "dt", "blockquote"}

    def __init__(self) -> None:
        super().__init__(convert_charrefs=True)
        self.depth = 0  # nesting inside the content section; 0 = outside
        self.skip = 0
        self.ended = False
        self.heading = ""
        self.buf: list[str] | None = None
        self.buf_tag = ""
        self.outer: list[str] = []  # block tags a nested block interrupted; their text resumes when it closes
        self.blocks: list[dict] = []
        self.attribution: list[str] | None = None
        self.attribution_text = ""
        self.open_list = False  # the last block ends with a merged list item

    def handle_starttag(self, tag: str, attrs: list) -> None:
        a = dict(attrs)
        if self.ended:
            if tag == "div" and a.get("class") == "autoattribution":
                self.attribution = []
            return
        if self.depth == 0:
            if tag == "section" and "mt-content-container" in (a.get("class") or ""):
                self.depth = 1
            return
        if tag == "hr" and "autoattribution-divider" in (a.get("class") or ""):
            self._flush()
            self.ended = True
            return
        if tag == "section":
            self.depth += 1
        if tag in self.SKIP:
            self.skip += 1
        elif not self.skip and (tag in self.HEAD or tag in self.BLOCK):
            if self.buf is not None and self.buf_tag in self.BLOCK and tag in self.BLOCK:
                self.outer.append(self.buf_tag)
            self._flush()
            self.buf, self.buf_tag = [], tag
        elif tag == "br" and self.buf is not None:
            self.buf.append(" ")

    def handle_endtag(self, tag: str) -> None:
        if self.attribution is not None and tag == "div":
            self.attribution_text = _clean("".join(self.attribution))
            self.attribution = None
            return
        if self.ended or self.depth == 0:
            return
        if tag in self.SKIP and self.skip:
            self.skip -= 1
        elif tag == self.buf_tag:
            self._flush()
            if self.outer:
                self.buf, self.buf_tag = [], self.outer.pop()
        elif tag in self.outer:  # the outer block closes with no text after its nested block
            self._flush()
            while self.outer and self.outer.pop() != tag:
                pass
        if tag == "section":
            self.depth -= 1
            if self.depth == 0:
                self._flush()
                self.ended = True

    def handle_data(self, data: str) -> None:
        if self.attribution is not None:
            self.attribution.append(data)
        elif self.buf is not None and not self.skip:
            self.buf.append(data)

    def _flush(self) -> None:
        if self.buf is None:
            return
        text, tag = _clean("".join(self.buf)), self.buf_tag
        self.buf, self.buf_tag = None, ""
        if tag in self.HEAD:
            self.heading = text
            self.open_list = False
        elif not text or text.startswith("\\("):  # MathJax macro lines
            return
        elif self.blocks and self.blocks[-1]["heading"] == self.heading and (
            _unfinished(self.blocks[-1]["text"]) or (tag == "li" and (len(text) < MIN_CHARS or self.open_list))
        ):
            # A sentence a list breaks ("... two conditions are met:" + items), or a list of short items
            # ("9/16 of the offspring were round-yellow") that belongs to the paragraph before it.
            prev = self.blocks[-1]
            joined = re.search(r"(\band|\bor|[,;:])$", prev["text"])
            sep = "; " if self.open_list and tag == "li" and not joined else " "
            prev["text"] += sep + text
            self.open_list = tag == "li"
        elif len(text) >= MIN_CHARS:
            self.blocks.append({"heading": self.heading, "text": text})
            self.open_list = False


def _unfinished(text: str) -> bool:
    """A block that does not end a sentence: the next list item or paragraph continues it."""
    return not re.search(r"[.!?][\"'”’)\]]*$", text)


def _clean(s: str) -> str:
    return re.sub(r"\s+", " ", s.replace("\xa0", " ")).strip()


def _holder(page_html: str, name: str) -> str:
    m = re.search(rf'<div style="display:none" id="{name}">(.*?)</div>', page_html, re.S)
    return html.unescape(m.group(1)) if m else ""


def parse_page(page_html: str, url: str) -> Page:
    """Title, tags, licence, attribution and text blocks of one LibreTexts page."""
    tags_raw = _holder(page_html, "pageTagsHolder")
    try:
        tags = json.loads(tags_raw) if tags_raw.strip() else []
    except json.JSONDecodeError:
        tags = re.findall(r'"([^"]*)"', tags_raw)
    body = _Body()
    body.feed(page_html)
    body.close()
    return Page(url=canonical(url), title=_clean(_holder(page_html, "titleHolder")), tags=tags,
                modified=_clean(_holder(page_html, "modifiedHolder")), attribution=body.attribution_text,
                blocks=body.blocks)  # fmt: skip


def page_number(title: str) -> str:
    """"8.1: Mendel's ..." -> "8.1", "16.2A: Xylem" -> "16.2A"; a unit or untitled page gives ""."""
    m = re.match(r"(\d+\.\d+[A-Z]?(?:\.\d+)*):", title)
    return m.group(1) if m else ""


def text_sha256(page: Page) -> str:
    return hashlib.sha256("\n".join(b["text"] for b in page.blocks).encode()).hexdigest()


def crawl_unit(unit_url: str) -> list[Page]:
    """Every page under one unit, depth first in the site's order. A page with subpages keeps its own
    text. A page number seen twice (LibreTexts has two 16.3E pages) gets "-2", "-3" on the later ones."""
    pages: list[Page] = []
    todo = [(c, 1) for c in child_pages(fetch(unit_url), unit_url)]
    seen: set[str] = set()
    while todo:
        url, depth = todo.pop(0)
        if url in seen:
            continue
        seen.add(url)
        page_html = fetch(url)
        page = parse_page(page_html, url)
        page.depth = depth
        base = page_number(page.title) or hashlib.sha256(page.url.encode()).hexdigest()[:8]
        taken = {p.number for p in pages}
        page.number = next(n for n in [base] + [f"{base}-{k}" for k in range(2, 100)] if n not in taken)
        pages.append(page)
        todo = [(c, depth + 1) for c in child_pages(page_html, url)] + todo
    return pages


def write_page(unit: str, page: Page, out: pathlib.Path = CACHE / "pages") -> None:
    out.mkdir(parents=True, exist_ok=True)
    rec = {"unit": unit, "page": page.number, "title": page.title, "url": page.url,
           "licence": page.licence, "attribution": page.attribution, "modified": page.modified,
           "blocks": page.blocks if page.licence == LICENCE else []}  # fmt: skip
    (out / f"{page.number}.json").write_text(json.dumps(rec, indent=1, ensure_ascii=False), encoding="utf-8")


def manifest_row(unit: str, page: Page) -> dict[str, str]:
    ok = page.licence == LICENCE
    blocks = page.blocks if ok else []
    return {"unit": unit, "page": page.number, "title": page.title, "url": page.url,
            "licence": page.licence, "tags_licence": ",".join(t for t in page.tags if t.startswith("license")),
            "modified": page.modified, "attribution": page.attribution, "paragraphs": str(len(blocks)),
            "words": str(sum(len(b["text"].split()) for b in blocks)),
            "text_sha256": text_sha256(page) if ok else ""}  # fmt: skip


def update_manifest(rows: list[dict[str, str]], path: pathlib.Path = MANIFEST) -> None:
    """Replace the lines of the units in `rows`; keep the other units' lines."""
    units = {r["unit"] for r in rows}
    old = []
    if path.exists():
        with path.open(newline="", encoding="utf-8") as f:
            old = [r for r in csv.DictReader(f, delimiter="\t") if r["unit"] not in units]
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, MANIFEST_COLUMNS, delimiter="\t", lineterminator="\n")
        w.writeheader()
        w.writerows(sorted(old + rows, key=lambda r: r["unit"]))  # stable: pages stay in the site's order


def main(argv: list[str] | None = None) -> None:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--units", nargs="+", required=True, help='unit numbers, e.g. 8 or 08')
    ap.add_argument("--list", action="store_true", help="print the page tree with word counts; write nothing")
    args = ap.parse_args(argv)
    units = unit_urls(fetch(BOOK_URL))
    for u in args.units:
        u = u.zfill(2)
        if u not in units:
            raise SystemExit(f"no unit {u} on the book page; units are {sorted(units)}")
        pages = crawl_unit(units[u])
        if args.list:
            print(parse_page(fetch(units[u]), units[u]).title)
            for p in pages:
                words = sum(len(b["text"].split()) for b in p.blocks)
                print(f"{'  ' * p.depth}{p.title}  [{words} words, {p.licence}]")
            continue
        for p in pages:
            write_page(u, p)
        rows = [manifest_row(u, p) for p in pages]
        update_manifest(rows)
        bad = [r["page"] or r["url"] for r in rows if r["licence"] != LICENCE]
        words = sum(int(r["words"]) for r in rows)
        print(f"unit {u}: {len(pages)} pages, {words} words; not CC BY 3.0: {bad or 'none'}")


if __name__ == "__main__":
    main()
