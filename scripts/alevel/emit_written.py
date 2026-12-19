"""Emit the hand-written A-level claims as Lean (task G1.4).

Claims written to state specification rows whole live in `data/alevel/written/`:

- `entities.tsv`: `alias`, `kind`, `curie`, `label`. An entity already defined by the textbook
  rounds (`BioLean/Lib/TextbookClaimsR2`, `R3`) is reused by its curie; any other is defined in
  `BioLean/Lib/ALevel/Entities.lean`. A `BLN:` curie is a local term: no pinned ontology has it.
  A local label names a thing, a process or a quality, as an ontology term would; it must not
  state a fact (a statement belongs in a claim).
- `<board>-<section>.tsv` (`aqa-3.1.tsv`): `id`, `rows` (the specification rows the claim was
  written for, `;` between them), `claim` (a `BioLean.Claim` term with `@alias` for entities and
  `#name` for the relations in `RELATIONS`), `text` (what the claim is meant to say, in our own
  words; the judge never reads it), and optionally `proof` (task G1.9i-b): a `Derivation` term
  proving the claim from other written claims, `$id` naming one (`.equationEffect (.lit $aqa-3.5.3-5.j)`).
  A claim with a proof is emitted as a `Derived`, not a `Statement`: it rests on the claims its proof
  uses instead of being taken as an axiom. Its id, text and claim lines are the same, so it reads back
  the same.
  Also optionally `old` (task G1.9l): a claim scientists once held, which `claim` has replaced
  ("the active site fits the substrate exactly before binding", replaced by "it does not"). A claim
  with `old` is emitted as a `Revision` (`BioLean/Revision.lean`): a statement of `claim`, as the
  others are, that also carries the old view. The old view is never a statement of its own, and its
  read-back says it was once held.
  Also optionally `rivals` (task G1.9l-a): one or more claims (`;` between them) that compete with
  `claim` as answers to one question, at most one of them true ("DNA carries genetic information",
  rival "protein carries genetic information"). A claim with `rivals` is emitted as a `Rivalry`
  (`BioLean/Rivalry.lean`) of `claim` and its rivals, not a `Statement`: none of the rivals is asserted,
  and the read-back says they were rival hypotheses. What settled the question is stated elsewhere.

`scripts/coverage/judge.py` adds each claim to its rows. Statements carry no evidence yet: G1
counts what is stated, and a source per claim is a later task.

Usage:
    uv run python scripts/alevel/emit_written.py          # rewrite the Lean files
    uv run python scripts/alevel/emit_written.py --check  # fail if they are out of date
"""
from __future__ import annotations

import csv
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
WRITTEN = ROOT / "data/alevel/written"
ENTITIES_TSV = WRITTEN / "entities.tsv"
LEAN_DIR = ROOT / "BioLean/Lib/ALevel"
TEXTBOOK_ENTITIES = (ROOT / "BioLean/Lib/TextbookClaimsR2/Entities.lean", ROOT / "BioLean/Lib/TextbookClaimsR3/Entities.lean")
KINDS = ("chemical", "protein", "gene", "process", "function", "phenotype", "disease", "anatomy", "cellType",
         "component", "taxon", "variant")  # fmt: skip
RELATIONS = {  # name -> Lean term; labels are RO's (`BioLean/RO.lean`)
    "isa": "Rel.isA", "part": "Rel.hasPart", "loc": "Rel.locatedIn", "cap": "Rel.capableOf",
    "in": "Rel.hasInput", "out": "Rel.hasOutput",
    "char": "⟨.ro, 53, false⟩",  # has characteristic
    "role": "⟨.ro, 87, false⟩",  # has role
    "derives": "⟨.ro, 1000, false⟩",  # derives from
    "adj": "⟨.ro, 2220, false⟩",  # adjacent to
    "formed": "⟨.ro, 2354, false⟩",  # formed as result of
    "provides": "⟨.ro, 2413, false⟩",  # provides input for
    "diff": "⟨.ro, 2426, false⟩",  # differs in attribute
    "molint": "⟨.ro, 2436, false⟩",  # molecularly interacts with
    "composed": "⟨.ro, 2473, false⟩",  # composed primarily of
    "detby": "⟨.ro, 2507, false⟩",  # determined by
    "det": "⟨.ro, 2508, false⟩",  # determines
    "break": "⟨.ro, 2586, false⟩",  # results in breakdown of
    "synth": "⟨.ro, 2587, false⟩",  # results in synthesis of
    "carrier": "⟨.ro, 10002, false⟩",  # is carrier of
    "mono": "⟨.ro, 20337, false⟩",  # has constituent monomer
    "cov": "⟨.ro, 20338, false⟩",  # covalently bound to
    "noncov": "⟨.ro, 20339, false⟩",  # non-covalently bound to
    "partof": "Rel.partOf", "occurs": "Rel.occursIn", "during": "Rel.happensDuring",
    "precedes": "Rel.precedes", "after": "Rel.precededBy", "surrounded": "Rel.surroundedBy",
    "particip": "⟨.ro, 56, false⟩",  # participates in
    "hasp": "⟨.ro, 57, false⟩",  # has participant
    "regulates": "⟨.ro, 2211, false⟩",  # regulates
    "dependson": "⟨.ro, 2502, false⟩",  # depends on
    "product": "⟨.ro, 2205, false⟩",  # has gene product
    "transports": "⟨.ro, 2020, false⟩",  # transports
    "tostart": "⟨.ro, 2338, false⟩",  # has target start location
    "toend": "⟨.ro, 2339, false⟩",  # has target end location
    "across": "⟨.ro, 2342, false⟩",  # results in transport across
    "acqnut": "⟨.ro, 2457, false⟩",  # acquires nutrients from
    "eats": "⟨.ro, 2470, false⟩",  # eats
    "measures": "⟨.ro, 9006, false⟩",  # assay measures characteristic
    "potential": "⟨.ro, 2387, false⟩",  # has potential to develop into
    "exoverlap": "⟨.ro, 2490, false⟩",  # existence overlaps
    "exends": "⟨.ro, 2492, false⟩",  # existence ends during
}  # fmt: skip
ENTITY_COLUMNS = ["alias", "kind", "curie", "label"]
CLAIM_COLUMNS = ["id", "rows", "claim", "text"]


def read_tsv(path: pathlib.Path) -> list[dict[str, str]]:
    with path.open(encoding="utf-8", newline="") as f:
        return list(csv.DictReader(f, delimiter="\t"))


def lean_name(curie: str) -> str:
    return "e_" + re.sub(r"\W", "_", curie)


def textbook_entities() -> dict[str, str]:
    """Lean name -> kind, for every entity the textbook rounds define."""
    pat = re.compile(r"def (e_\w+) : Entity \.(\w+) :=")
    return {m.group(1): m.group(2) for p in TEXTBOOK_ENTITIES for m in pat.finditer(p.read_text(encoding="utf-8"))}


def claim_files() -> list[pathlib.Path]:
    return sorted(p for p in WRITTEN.glob("*.tsv") if p != ENTITIES_TSV)


def load_claims() -> list[dict[str, str]]:
    """Every written claim, with `rows` split and `file` set to its source file's stem."""
    out = []
    for p in claim_files():
        for r in read_tsv(p):
            out.append({**r, "rows": tuple(r["rows"].split(";")), "file": p.stem})
    return out


def module_name(stem: str) -> str:
    """`aqa-3.1` -> `AQA31`."""
    return re.sub(r"\W", "", stem).upper()


def lean_str(s: str) -> str:
    return s.replace("\\", "\\\\").replace('"', '\\"')


def render() -> dict[pathlib.Path, str]:
    """The Lean files, as path -> text. Raises on an unknown alias or relation, a clashing kind, or
    an entity no claim uses."""
    ents = {e["alias"]: e for e in read_tsv(ENTITIES_TSV)}
    known = textbook_entities()
    claims = load_claims()
    used: set[str] = set()

    def expand(src: str) -> str:
        def ent(m: re.Match) -> str:
            used.add(m.group(1))
            return lean_name(ents[m.group(1)]["curie"])

        return re.sub(r"#(\w+)", lambda m: RELATIONS[m.group(1)], re.sub(r"@(\w+)", ent, src))

    def proof(c: dict[str, str]) -> str:
        """The proof term, each `$id` replaced by that claim's Lean name; it must be in the same file."""

        def ref(m: re.Match) -> str:
            if (m.group(1), c["file"]) not in {(d["id"], d["file"]) for d in claims}:
                raise ValueError(f"{c['id']}: proof names no claim of {c['file']}: {m.group(1)}")
            return re.sub(r"\W", "_", m.group(1))

        return expand(re.sub(r"\$([\w.-]*\w)", ref, c["proof"]))

    def kind(c: dict[str, str]) -> str:
        if sum(bool(c.get(k)) for k in ("proof", "old", "rivals")) > 1:
            raise ValueError(f"{c['id']}: a claim has at most one of a proof, an old view and rivals")
        return "Derived" if c.get("proof") else "Revision" if c.get("old") else "Rivalry" if c.get("rivals") else "Statement"

    def rivalry(c: dict[str, str], name: str) -> list[str]:
        """A `Rivalry` of `claim` and its rivals; the rivals are not statements of their own."""
        claims_ = [c["claim"], *(r.strip() for r in c["rivals"].split(";"))]
        rows = [f'    ⟨"{c["id"]}{f" (rival {i})" if i else ""}", "{lean_str(c["text"])}", {expand(x)}, []⟩' for i, x in enumerate(claims_)]
        return [f"/-- {c['text']} -/", f"def {name} : Rivalry where", "  rivals := [", ",\n".join(rows) + "]"]

    files: dict[pathlib.Path, str] = {}
    for stem in sorted({c["file"] for c in claims}):
        mod = module_name(stem)
        lines = [
            "import BioLean.Evidence",
            "import BioLean.Lib.ALevel.Entities",
            "",
            f"/-! Claims written to state the rows of `{stem}` of the A-level specification whole (task G1.4).",
            "Generated by `scripts/alevel/emit_written.py` from `data/alevel/written/`; edit the TSV. -/",
            "",
            f"namespace BioLean.ALevel.{mod}",
            "open BioLean BioLean.Textbook.R2 BioLean.Textbook.R3 BioLean.ALevel",
            "",
        ]
        mine = [c for c in claims if c["file"] == stem]
        if any(c.get("old") for c in mine):
            lines.insert(1, "import BioLean.Revision")
        elif any(c.get("rivals") for c in mine):
            lines.insert(1, "import BioLean.Rivalry")
        if any(c.get("proof") for c in mine):
            lines.insert(1, "import BioLean.Derivation")
        # Statements first, so a proof can name any statement of the file.
        for c in sorted(mine, key=lambda c: bool(c.get("proof"))):
            name = re.sub(r"\W", "_", c["id"])
            if kind(c) == "Rivalry":
                lines += rivalry(c, name)
                continue
            lines += [
                f"/-- {c['text']} -/",
                f"def {name} : {kind(c)} where",
                f'  id := "{c["id"]}"',
                f'  text := "{lean_str(c["text"])}"',
                f"  claim := {expand(c['claim'])}",
                *([f"  old := {expand(c['old'])}"] if c.get("old") else []),
                f"  proof := {proof(c)}" if c.get("proof") else "  evidence := []",
            ]
        lines += ["", f"end BioLean.ALevel.{mod}", ""]
        files[LEAN_DIR / f"{mod}.lean"] = "\n".join(lines)
    if unused := sorted(set(ents) - used):
        raise ValueError(f"entities no claim uses: {unused}")
    lines = [
        "import BioLean.Lib.TextbookClaimsR3.Entities",
        "",
        "/-! Entities of the hand-written A-level claims that the textbook rounds do not define (task G1.4).",
        "Generated by `scripts/alevel/emit_written.py` from `data/alevel/written/entities.tsv`. -/",
        "",
        "namespace BioLean.ALevel",
        "",
    ]
    seen: dict[str, str] = {}
    for e in sorted(ents.values(), key=lambda e: e["curie"]):
        name = lean_name(e["curie"])
        if e["kind"] not in KINDS or seen.setdefault(name, e["alias"]) != e["alias"]:
            raise ValueError(f"bad kind or repeated curie: {e}")
        if name in known:
            if known[name] != e["kind"]:
                raise ValueError(f"{e['alias']}: {name} is {known[name]} in the textbook rounds, not {e['kind']}")
            continue
        lines.append(f'def {name} : Entity .{e["kind"]} := ⟨"{e["curie"]}", "{lean_str(e["label"])}"⟩')
    lines += ["", "end BioLean.ALevel", ""]
    files[LEAN_DIR / "Entities.lean"] = "\n".join(lines)
    return files


def main(argv: list[str]) -> None:
    files = render()
    if "--check" in argv:
        stale = [str(p.relative_to(ROOT)) for p, text in files.items() if not p.exists() or p.read_text(encoding="utf-8") != text]
        if stale:
            sys.exit(f"out of date: {', '.join(stale)}; rerun scripts/alevel/emit_written.py")
        return
    LEAN_DIR.mkdir(parents=True, exist_ok=True)
    for p, text in files.items():
        p.write_text(text, encoding="utf-8")
        print(f"wrote {p.relative_to(ROOT)}")


if __name__ == "__main__":
    main(sys.argv[1:])
