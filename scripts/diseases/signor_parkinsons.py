"""Compare the SIGNOR-PD pathway with Parkinson's links still awaiting evidence.

Run with `uv run python scripts/diseases/signor_parkinsons.py`. Use `--input` to
rerun on a saved copy of the SIGNOR API response.
"""

from __future__ import annotations

import argparse
import csv
import hashlib
import io
import json
import re
from pathlib import Path
from urllib.request import urlopen

import yaml

ROOT = Path(__file__).resolve().parents[2]
EVIDENCE = ROOT / "data/evidence"
URL = "https://signor.uniroma2.it/getPathwayData.php?pathway=SIGNOR-PD&relations=only"
OUTPUT = EVIDENCE / "parkinsons/signor.tsv"

# Each mapping gives a step name and the limitation, if any, on using it as
# either endpoint. Accessions of proteins annotated to a step are insufficient
# to identify that step (e.g. LRRK2 protein vs GTPase-domain dysregulation).
ENDPOINTS = {
    ("SIGNOR", "SIGNOR-ST2"): ("Oxidative Stress", "ROS is a marker and cause of oxidative stress"),
    ("UNIPROT", "P37840"): ("Alpha-Synuclein Aggregation", "SNCA protein is not aggregation"),
    ("SIGNOR", "SIGNOR-PH56"): ("Alpha-Synuclein Aggregation", "Lewy body formation represents inclusion assembly"),
    ("SIGNOR", "SIGNOR-PH2"): ("Dopaminergic Neuron Loss", "Generic apoptosis lacks dopaminergic cell specificity"),
    ("SIGNOR", "SIGNOR-ST9"): ("Endoplasmic Reticulum Stress", ""),
}
FIELDS = (
    "link", "signor_id", "regulator_id", "target_id", "signor_effect", "pmid",
    "sign_agreement", "mapping_limits",
)


def compare(rows, links, endpoints=ENDPOINTS):
    by_pair = {(link["agent"], link["target"]): link for link in links}
    for row in rows:
        source_id = row["databasea"], row["ida"]
        target_id = row["databaseb"], row["idb"]
        source, source_limit = endpoints.get(source_id, ("", ""))
        target, target_limit = endpoints.get(target_id, ("", ""))
        link = by_pair.get((source, target))
        sign = {"up-regulates": "raises", "down-regulates": "lowers"}.get(row["effect"].partition(" ")[0])
        pmid = row["pmid"].strip()
        if not (link and sign and re.fullmatch(r"[1-9][0-9]*", pmid)):
            continue
        limits = " | ".join(filter(None, (source_limit, target_limit)))
        agreement = "unassessable" if limits else ("yes" if sign == link["effect"] else "no")
        yield dict(zip(FIELDS, (
            link["id"], row["signor_id"], ":".join(source_id), ":".join(target_id),
            row["effect"], pmid, agreement, limits,
        ), strict=True))


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--input", type=Path, help="local copy of the SIGNOR pathway TSV")
    parser.add_argument("--out", type=Path, default=OUTPUT)
    args = parser.parse_args()
    if args.input:
        payload = args.input.read_bytes()
    else:
        with urlopen(URL, timeout=60) as response:
            payload = response.read()

    # SIGNOR's annotation prose can contain legacy Windows punctuation. The
    # identifiers and effects used here are ASCII.
    reader = csv.DictReader(io.StringIO(payload.decode("utf-8", errors="replace")), delimiter="\t")
    required = {"pathway_id", "databasea", "ida", "databaseb", "idb", "effect", "pmid", "signor_id"}
    if not required.issubset(reader.fieldnames or []):
        parser.error("input lacks the SIGNOR pathway TSV columns")
    rows = list(reader)
    if not rows or any(row["pathway_id"] != "SIGNOR-PD" or None in row.values() for row in rows):
        parser.error("expected nonempty SIGNOR-PD pathway data")

    current = json.loads((EVIDENCE / "parkinsons/dismech/links.json").read_text())["links"]
    known = json.loads((EVIDENCE / "parkinsons_links.json").read_text())["links"]
    known_pairs = {(link["agent"], link["target"]) for link in known}
    pending = [link for link in current if (link["agent"], link["target"]) not in known_pairs]

    original_file = ROOT / "data/stress/12/dismech/Parkinsons_Disease.yaml"
    original = yaml.safe_load(original_file.read_text())["pathophysiology"]
    original_pairs = {(step["name"], link["target"]) for step in original for link in step.get("downstream") or []}
    original_pending = original_pairs - known_pairs
    current_pairs = {(link["agent"], link["target"]) for link in current}
    historical_only = [
        {"id": f"{agent} -> {target}", "agent": agent, "target": target, "effect": "raises"}
        for agent, target in sorted(original_pending - current_pairs)
    ]

    compared_links = pending + historical_only
    matches = sorted(compare(rows, compared_links), key=lambda row: (row["link"], row["signor_id"]))
    with args.out.open("w", newline="", encoding="utf-8") as output:
        writer = csv.DictWriter(output, FIELDS, delimiter="\t", lineterminator="\n")
        writer.writeheader()
        writer.writerows(matches)

    print(f"SIGNOR-PD: {len(rows)} records, sha256 {hashlib.sha256(payload).hexdigest()}")
    original_ids = {link["id"] for link in compared_links if (link["agent"], link["target"]) in original_pending}
    current_ids = {link["id"] for link in pending}
    for label, ids in (("Program 12", original_ids), ("Current skeleton", current_ids)):
        agreeing = {row["link"] for row in matches if row["link"] in ids and row["sign_agreement"] == "yes"}
        disagreeing = {row["link"] for row in matches if row["link"] in ids and row["sign_agreement"] == "no"}
        related = {row["link"] for row in matches if row["link"] in ids and row["sign_agreement"] == "unassessable"}
        print(f"{label}: {len(agreeing | disagreeing)} of {len(ids)} matched "
              f"({len(agreeing)} agree, {len(disagreeing)} disagree) and {len(related)} related")


if __name__ == "__main__":
    main()
