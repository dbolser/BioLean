"""Build data/evidence/evidence_codes.tsv: every GO evidence code and every ECO term to a BioLean
EvidenceKind and its weight (task C4).

Inputs, all pinned:
  - ECO release (is_a graph), fetched from its versioned PURL and checked against ECO_SHA256;
  - data/evidence/gaf-eco-mapping.txt, the ECO project's GO-code-to-ECO file (copied verbatim);
  - data/evidence/eco_anchors.tsv, the hand-chosen anchors and the resolution rule;
  - weights from `EvidenceModel.standard` in BioLean/Evidence.lean.

Usage: uv run python scripts/evidence/build_table.py [path/to/eco.obo]
"""
import hashlib, re, sys, urllib.request
from collections import deque
from fractions import Fraction
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "ontology"))
import obo  # noqa: E402

ROOT = Path(__file__).resolve().parents[2]
DATA = ROOT / "data" / "evidence"
ECO_RELEASE = "2026-07-10"
ECO_URL = f"http://purl.obolibrary.org/obo/eco/releases/{ECO_RELEASE}/eco.obo"
ECO_SHA256 = "c8b52a2da2b0f92224b50a1d8773fd7e3bca0977d920d4e31ef9fde960c84fd4"
GAF_ECO_SOURCE = ("https://github.com/evidenceontology/evidenceontology/blob/"
                  "22ff705069be11190ecfb2e8f94a793c72828319/gaf-eco-mapping.txt")
DROP = "-"


def lean_weights(path=ROOT / "BioLean" / "Evidence.lean") -> dict[str, Fraction]:
    """kind -> weight, read from the `EvidenceModel.standard` instance."""
    src = path.read_text()
    body = src[src.index("instance EvidenceModel.standard"):]
    body = body[: body.index("nonneg :=")]
    w = {k: Fraction(int(a), int(b) if b else 1)
         for k, a, b in re.findall(r"\| \.(\w+) => (\d+)(?: / (\d+))?", body)}
    if len(w) != 13:
        raise SystemExit(f"expected 13 kinds in EvidenceModel.standard, found {len(w)}")
    return w


def read_tsv(path):
    rows = [ln.split("\t") for ln in path.read_text().splitlines() if ln and not ln.startswith("#")]
    head, *rows = rows
    return [dict(zip(head, r)) for r in rows]


def gaf_mapping(path=DATA / "gaf-eco-mapping.txt") -> dict[str, str]:
    """GO evidence code -> ECO id (the 'Default' rows)."""
    out = {}
    for ln in path.read_text().splitlines():
        if ln.startswith("#") or not ln.strip():
            continue
        code, ref, eco = ln.split("\t")
        if ref == "Default":
            out[code] = eco
    return out


def resolve(eco: str, parents: dict[str, list[str]], anchors: list[dict], weight) -> dict | None:
    """The anchor row that sets `eco`'s kind, or None. See eco_anchors.tsv for the rule."""
    order = {a["eco_id"]: i for i, a in enumerate(anchors)}
    by_id = {a["eco_id"]: a for a in anchors}
    dist, queue = {eco: 0}, deque([eco])
    while queue:  # breadth-first: shortest is_a distance to every ancestor
        t = queue.popleft()
        for p in parents.get(t, []):
            if p not in dist:
                dist[p] = dist[t] + 1
                queue.append(p)
    hits = [by_id[t] for t in dist if t in by_id]
    if not hits:
        return None
    over = [a for a in hits if a["override"] == "yes"]
    key = lambda a: (weight(a), order[a["eco_id"]])
    if over:
        return min(over, key=key)
    return min(hits, key=lambda a: (dist[a["eco_id"]],) + key(a))


def build(eco_obo: Path) -> list[dict]:
    weights = lean_weights()
    anchors = read_tsv(DATA / "eco_anchors.tsv")
    for a in anchors:
        if a["kind"] != DROP and a["kind"] not in weights:
            raise SystemExit(f"anchor {a['eco_id']}: unknown kind {a['kind']}")
    weight = lambda a: Fraction(0) if a["kind"] == DROP else weights[a["kind"]]
    terms = {t["id"]: t for t in obo.terms(eco_obo) if t["id"].startswith("ECO:")}
    live = {i: t for i, t in terms.items() if not t["obsolete"]}
    parents = {i: [p for p in t["is_a"] if p in live] for i, t in live.items()}
    for a in anchors:
        if a["eco_id"] not in live:
            raise SystemExit(f"anchor {a['eco_id']} is not a live ECO term")

    rows, kind_of = [], {}
    for i in sorted(live):
        a = resolve(i, parents, anchors, weight)
        if a:
            kind_of[i] = a
            rows.append(dict(code=i, eco_id=i, eco_label=live[i]["name"], kind=a["kind"],
                             weight=str(weight(a)), anchor=a["eco_id"], source="ECO is_a"))
    # retired ids and alt ids point at their live term
    redirects = {}
    for i, t in terms.items():
        if t["obsolete"] and len(t["replaced_by"]) == 1 and t["replaced_by"][0] in kind_of:
            redirects[i] = t["replaced_by"][0]
        for alt in t["alt_id"]:
            if i in kind_of:
                redirects[alt] = i
    for old, new in sorted(redirects.items()):
        a = kind_of[new]
        rows.append(dict(code=old, eco_id=new, eco_label=live[new]["name"], kind=a["kind"],
                         weight=str(weight(a)), anchor=a["eco_id"], source="ECO replaced_by or alt_id"))
    gaf = gaf_mapping()
    for code, eco in sorted(gaf.items()):
        if eco not in kind_of:
            raise SystemExit(f"GO code {code} maps to {eco}, which has no anchor above it")
        a = kind_of[eco]
        rows.append(dict(code=code, eco_id=eco, eco_label=live[eco]["name"], kind=a["kind"],
                         weight=str(weight(a)), anchor=a["eco_id"], source="gaf-eco-mapping Default"))
    print(f"{len(live)} live ECO terms, {len(kind_of)} mapped, {len(live) - len(kind_of)} without an anchor "
          f"(left out); {len(redirects)} retired or alt ids; {len(gaf)} GO codes", file=sys.stderr)
    return rows


def main():
    if len(sys.argv) > 1:
        eco_obo = Path(sys.argv[1])
    else:
        eco_obo = Path("/tmp") / f"eco-{ECO_RELEASE}.obo"
        if not eco_obo.exists():
            # Download beside the target, then rename, so a broken download is never cached.
            partial = eco_obo.with_name(eco_obo.name + ".part")
            urllib.request.urlretrieve(ECO_URL, partial)
            partial.replace(eco_obo)
    sha = hashlib.sha256(eco_obo.read_bytes()).hexdigest()
    if sha != ECO_SHA256:
        raise SystemExit(f"{eco_obo}: sha256 {sha}, expected the pinned {ECO_SHA256}")
    gaf_sha = hashlib.sha256((DATA / "gaf-eco-mapping.txt").read_bytes()).hexdigest()
    rows = build(eco_obo)
    cols = ["code", "eco_id", "eco_label", "kind", "weight", "anchor", "source"]
    out = [
        "# Evidence codes to BioLean EvidenceKind. Generated by scripts/evidence/build_table.py; do not edit.",
        f"# ECO release {ECO_RELEASE} ({ECO_URL}, sha256 {ECO_SHA256[:12]}).",
        f"# GO codes from gaf-eco-mapping.txt ({GAF_ECO_SOURCE}, sha256 {gaf_sha[:12]}).",
        "# kind '-' with weight 0: drop the item (ND). weight is the kind's EvidenceModel.standard weight.",
        "# An ECO id or GO code missing here has no anchor: importers must reject it (biolean.evidence.lookup raises).",
        "\t".join(cols),
    ] + ["\t".join(r[c] for c in cols) for r in rows]
    (DATA / "evidence_codes.tsv").write_text("\n".join(out) + "\n")


if __name__ == "__main__":
    main()
