"""List every quote on a DisMech Parkinson's link, with its paper's abstract (program 12, E1).

Writes data/stress/12/e1/items.json (one row per evidence item on a link) and
data/stress/12/e1/papers.json (title, abstract and PMC id per paper, from PubMed).
`in_abstract` is a mechanical test: the quote, with case, spacing and punctuation
dropped, is a substring of the title plus abstract.

Run: uv run --with pyyaml python scripts/stress/dismech_quotes.py
"""
import json
import re
import unicodedata
import urllib.request
import xml.etree.ElementTree as ET
from pathlib import Path

import yaml

ROOT = Path(__file__).parents[2] / "data/stress/12"
EUTILS = "https://eutils.ncbi.nlm.nih.gov/entrez/eutils/efetch.fcgi?db=pubmed&retmode=xml&id="


def squash(text):
    text = unicodedata.normalize("NFKD", text).lower()
    return re.sub(r"[^a-z0-9α-ω]+", "", text)


def fetch(pmids):
    with urllib.request.urlopen(EUTILS + ",".join(pmids), timeout=60) as response:
        root = ET.fromstring(response.read())
    papers = {}
    for article in root.iter("PubmedArticle"):
        pmid = article.findtext("MedlineCitation/PMID")
        abstract = " ".join("".join(part.itertext()) for part in article.iter("AbstractText"))
        pmc = next((i.text for i in article.iter("ArticleId") if i.get("IdType") == "pmc"), None)
        title = "".join(article.find(".//ArticleTitle").itertext())
        papers[pmid] = {"title": title, "abstract": abstract, "pmc": pmc,
                        "year": article.findtext(".//JournalIssue/PubDate/Year"),
                        "types": [t.text for t in article.iter("PublicationType")]}
    return papers


def main():
    doc = yaml.safe_load((ROOT / "dismech/Parkinsons_Disease.yaml").read_text(encoding="utf-8"))
    items = []
    for step in doc["pathophysiology"]:
        for link in step.get("downstream") or []:
            for evidence in link.get("evidence") or []:
                items.append({
                    "id": f"Q{len(items) + 1:02d}",
                    "source": step["name"],
                    "target": link["target"],
                    "link_type": link.get("causal_link_type"),
                    "link_description": " ".join((link.get("description") or "").split()),
                    "source_description": " ".join((step.get("description") or "").split()),
                    "pmid": evidence["reference"].removeprefix("PMID:"),
                    "stated_title": evidence.get("reference_title"),
                    "supports": evidence["supports"],
                    "quote": evidence.get("snippet"),
                    "explanation": " ".join((evidence.get("explanation") or "").split()),
                })
    papers = fetch(sorted({i["pmid"] for i in items}))
    for item in items:
        paper = papers.get(item["pmid"], {})
        text = squash(paper.get("title", "") + " " + paper.get("abstract", ""))
        item["in_abstract"] = bool(item["quote"]) and squash(item["quote"]) in text
        item["title_matches"] = squash(item["stated_title"] or "").rstrip() == squash(paper.get("title", ""))
    (ROOT / "e1/items.json").write_text(json.dumps(items, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
    (ROOT / "e1/papers.json").write_text(json.dumps(papers, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
    links = {(i["source"], i["target"]) for i in items}
    print(f"items {len(items)}, links {len(links)}, papers {len(papers)} of {len({i['pmid'] for i in items})} found")
    print(f"quote in title or abstract: {sum(i['in_abstract'] for i in items)}")
    print(f"stated title matches PubMed: {sum(i['title_matches'] for i in items)}")
    print(f"papers with a PMC copy: {sum(1 for p in papers.values() if p['pmc'])}")


if __name__ == "__main__":
    main()
