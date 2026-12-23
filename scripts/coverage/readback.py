"""Read compiled Lean textbook claims back into English, from their formal parts only.

The read-back is what G1's judge sees. It is built from the `claim :=` term of each statement in
`BioLean/Lib/TextbookClaimsR2`, `R3` and `Kimball` (G1.11b), never from the statement's `text` field (the textbook
sentence the claim was written from), so it says what the Lean claim says and no more.

Entity names come from the pinned ontology labels in `data/ontology/isa.json` (what the CURIE
means), not from the textbook mention stored as the entity's Lean label: "H+ gradient" grounded to
CHEBI:15378 reads back as "hydron". Local `BLN:` terms and CURIEs outside the closure fall back to
the Lean label. Relation names come from `BioLean/RO.lean`.

A statement counts as compiled when its module is a root of one of the default Lake targets in
`lakefile.toml` (the default build compiles every root; a statement that fails to compile breaks
the build).

Usage:
    uv run python scripts/coverage/readback.py molbio-m45473-27 [...]
"""
from __future__ import annotations

import json
import pathlib
import re
import sys
import tomllib
from dataclasses import dataclass
from functools import cache

ROOT = pathlib.Path(__file__).resolve().parents[2]
TEXTBOOK_DIRS = (
    ROOT / "BioLean/Lib/TextbookClaimsR2",
    ROOT / "BioLean/Lib/TextbookClaimsR3",
    ROOT / "BioLean/Lib/TextbookClaimsKimball",  # G1.11b
)
WRITTEN_DIR = ROOT / "BioLean/Lib/ALevel"  # claims written per specification row (task G1.4)
LEAN_DIRS = (*TEXTBOOK_DIRS, WRITTEN_DIR)
RO_LEAN = ROOT / "BioLean/RO.lean"
REL_LEAN = ROOT / "BioLean/Rel.lean"
CONTEXT_LEAN = ROOT / "BioLean/Context.lean"
ISA_JSON = ROOT / "data/ontology/isa.json"
LAKEFILE = ROOT / "lakefile.toml"


@dataclass(frozen=True)
class Entity:
    name: str  # Lean def name, e_CL_0000000
    kind: str
    curie: str
    lean_label: str


@dataclass(frozen=True)
class Statement:
    id: str
    module: str
    claim_src: str
    compiled: bool
    text: str = ""  # the textbook sentence; only claim retrieval (`select_claims.py`) reads it, never a read-back
    old_src: str = ""  # a `Revision` (`BioLean/Revision.lean`, G1.9l): the claim once held, which `claim_src` replaced
    rivals_src: tuple[str, ...] = ()  # a `Rivalry` (G1.9l-a): the claims besides `claim_src`; none of them is asserted


# ---------------------------------------------------------------- loading


@cache
def default_roots() -> frozenset[str]:
    """Module names that `lake build` (the default targets) compiles as roots."""
    cfg = tomllib.loads(LAKEFILE.read_text(encoding="utf-8"))
    targets = set(cfg.get("defaultTargets", []))
    roots: set[str] = set()
    for lib in cfg.get("lean_lib", []):
        if lib["name"] in targets:
            roots.update(lib.get("roots", [lib["name"]]))
    return frozenset(roots)


def _module_name(path: pathlib.Path) -> str:
    return ".".join(path.relative_to(ROOT).with_suffix("").parts)


@cache
def entities() -> dict[str, Entity]:
    out: dict[str, Entity] = {}
    pat = re.compile(r'def (e_\w+) : Entity \.(\w+) := ⟨"([^"]+)", "((?:[^"\\]|\\.)*)"⟩')
    for d in LEAN_DIRS:
        for m in pat.finditer((d / "Entities.lean").read_text(encoding="utf-8")):
            out[m.group(1)] = Entity(m.group(1), m.group(2), m.group(3), m.group(4))
    return out


@cache
def statements() -> dict[str, Statement]:
    """Statement id -> statement. 106 ids are stated in both rounds; round 3 is the corrected
    version (context added, or weakened to "most"/"some"), so it replaces round 2's."""
    out: dict[str, Statement] = {}
    roots = default_roots()
    # A written `Rivalry` (G1.9l-a) is one statement of its first rival's id; its rivals are anonymous
    # `Statement`s, one per line, so `pat` never reads one as asserted.
    rivalry = re.compile(r" : Rivalry where\n  rivals := \[\n((?:    ⟨.*\n)+)")
    rival = re.compile(r'^    ⟨"([^"]+)", "((?:[^"\\]|\\.)*)", (.+), \[\]⟩[,\]]$', re.M)
    pat = re.compile(r'id := "([^"]+)"\n(?:\s+text := "((?:[^"\\]|\\.)*)"\n)?\s+claim := (.+)\n(?:\s+old := (.+)\n)?')
    for d in LEAN_DIRS:
        for p in sorted(d.glob("*.lean")):
            if p.name == "Entities.lean":
                continue
            mod = _module_name(p)
            for m in pat.finditer(p.read_text(encoding="utf-8")):
                out[m.group(1)] = Statement(m.group(1), mod, m.group(3).strip(), mod in roots, m.group(2) or "", (m.group(4) or "").strip())
            for m in rivalry.finditer(p.read_text(encoding="utf-8")):
                (sid, text, first), *rest = rival.findall(m.group(1))
                out[sid] = Statement(sid, mod, first.strip(), mod in roots, text, rivals_src=tuple(r[2].strip() for r in rest))
    return out


@cache
def ontology_labels() -> dict[str, str]:
    terms = json.loads(ISA_JSON.read_text(encoding="utf-8"))["terms"]
    return {c: t["label"] for c, t in terms.items() if t.get("label")}


@cache
def relation_labels() -> dict[tuple[str, int], str]:
    """(namespace, number) -> RO label, from `RO.labels`."""
    txt = RO_LEAN.read_text(encoding="utf-8")
    return {
        (m.group(1), int(m.group(2))): m.group(3)
        for m in re.finditer(r'\(⟨\.(\w+), (\d+), false⟩, "([^"]+)"\)', txt)
    }


@cache
def named_relations() -> dict[str, str]:
    """`Rel.partOf` style names -> their `⟨.ns, n, inv⟩` literal, from `Rel.lean` and `Context.lean`."""
    txt = REL_LEAN.read_text(encoding="utf-8") + CONTEXT_LEAN.read_text(encoding="utf-8")
    return {
        m.group(1).removeprefix("Rel."): m.group(2)
        for m in re.finditer(r"def ((?:Rel\.)?\w+)\s*: Rel := (⟨\.\w+, \d+, (?:false|true)⟩)", txt)
    }


# ---------------------------------------------------------------- parsing

_TOKEN = re.compile(
    r"""\s*(?:
        (?P<rel>⟨\.\w+,\s*\d+,\s*(?:true|false)⟩)
      | (?P<str>"(?:[^"\\]|\\.)*")
      | (?P<num>\d+)
      | (?P<punct>:=|[(){},/-])
      | (?P<ident>\.?[A-Za-z_][\w.]*)
    )""",
    re.VERBOSE,
)


def tokenize(src: str) -> list[str]:
    toks, pos = [], 0
    src = src.strip()
    while pos < len(src):
        m = _TOKEN.match(src, pos)
        if not m or m.end() == pos:
            raise ValueError(f"cannot tokenize at {src[pos:]!r}")
        toks.append(m.group(m.lastgroup))
        pos = m.end()
    return toks


def _group(toks: list[str], i: int, close: str | None) -> tuple[list, int]:
    """Nest parenthesised groups as lists and braces as ('{', [...]) tuples."""
    out: list = []
    while i < len(toks):
        t = toks[i]
        if t == "(":
            sub, i = _group(toks, i + 1, ")")
            out.append(sub)
        elif t == "{":
            sub, i = _group(toks, i + 1, "}")
            out.append(("{", sub))
        elif t == close:
            return out, i + 1
        elif t in (")", "}"):
            raise ValueError(f"unbalanced {t}")
        else:
            out.append(t)
            i += 1
    if close is not None:
        raise ValueError(f"missing {close}")
    return out, i


def parse(src: str) -> list:
    tree, _ = _group(tokenize(src), 0, None)
    return tree


# ---------------------------------------------------------------- rendering


def entity_label(name: str) -> str:
    e = entities()[name]
    return ontology_labels().get(e.curie) or e.lean_label


def rel_label(tok: str) -> tuple[str, bool]:
    """The relation's label, and whether it is the inverse (so subject and object swap)."""
    if tok.startswith("Rel."):
        tok = named_relations()[tok.removeprefix("Rel.")]
    m = re.fullmatch(r"⟨\.(\w+),\s*(\d+),\s*(true|false)⟩", tok)
    if not m:
        raise ValueError(f"not a relation: {tok}")
    key = (m.group(1), int(m.group(2)))
    label = "is a" if key == ("rdfs", 0) else relation_labels()[key]
    return label, m.group(3) == "true"


def render_rel(args: list) -> str:
    label, inverse = rel_label(args[0])
    a, b = render_entity(args[1]), render_entity(args[2])
    return f"{b} {label} {a}" if inverse else f"{a} {label} {b}"


def _quality(x) -> str:
    """'the <quality> of every': a label already ending in 'of' ("concentration of") keeps one."""
    q = render_entity(x)
    return f"the {q} every" if q.endswith(" of") else f"the {q} of every"


_CTX_ORDER = ("anatomy", "cellType", "component", "condition", "stage", "lifeStage", "taxon")


def _ctx_phrase(field: str, val: list) -> str:
    if field == "condition":
        # some (.environment e) | some (.organism e)
        assert val[0] == "some", val
        kind, ent = val[1][0], val[1][1]
        if kind == ".environment":
            return f"surrounded by {entity_label(ent)}"
        return f"in an organism with {entity_label(ent)}"
    ent = val[0]
    return {
        "taxon": f"in {entity_label(ent)}",
        "anatomy": f"located in {entity_label(ent)}",
        "cellType": f"in a {entity_label(ent)}",
        "component": f"in {entity_label(ent)}",
        "stage": f"during {entity_label(ent)}",
        "lifeStage": f"at life stage {entity_label(ent)}",
    }[field]


def render_entity(x) -> str:
    """`e_X`, `(e_X.inCtx { field := val, ... })` or `(e_X.refine r e_Y)`."""
    if isinstance(x, str):
        return entity_label(x)
    if len(x) == 2 and isinstance(x[0], str) and x[0].endswith(".inCtx"):
        base = entity_label(x[0].removesuffix(".inCtx"))
        _, body = x[1]
        fields: dict[str, list] = {}
        cur: list | None = None
        i = 0
        while i < len(body):
            if i + 1 < len(body) and body[i + 1] == ":=":
                cur = fields.setdefault(body[i], [])
                i += 2
                continue
            if body[i] == ",":
                i += 1
                continue
            assert cur is not None, body
            cur.append(body[i])
            i += 1
        quals = [_ctx_phrase(f, fields[f]) for f in _CTX_ORDER if f in fields]
        return f"{base} ({', '.join(quals)})"
    if len(x) == 3 and isinstance(x[0], str) and x[0].endswith(".refine"):
        # `Entity.refine`: the class of `e`s that stand in relation `r` to some `f`.
        label, inverse = rel_label(x[1])
        if inverse:
            raise ValueError(f"inverse relation in a refinement: {x}")
        return f"{entity_label(x[0].removesuffix('.refine'))} ({label} {render_entity(x[2])})"
    if len(x) == 1:
        return render_entity(x[0])
    raise ValueError(f"not an entity: {x}")


def render_target(t: list) -> str:
    kind, arg = t[0], t[1]
    e = render_entity(arg)
    return {
        ".activity": f"the activity of {e}",
        ".amount": f"the amount of {e}",
        ".process": e,
        ".phenotype": e,
        ".site": f"{e} (as the site acted on)",
        ".disease": f"the risk or severity of {e}",
    }[kind]


def _num(x) -> str:
    """`5`, `(-70)`, `(1/10)` -> text."""
    if isinstance(x, str):
        return x
    s = "".join(x)
    if "/" in s:
        n, d = s.split("/")
        v = int(n) / int(d)
        return f"{v:g}"
    return s


def _unit(u: str) -> str:
    return json.loads(u)


def _sign(tok: str) -> str:
    return {".pos": "increases", ".neg": "decreases"}[tok]


_FORMULA_OPS = {".add": ("plus", 1), ".sub": ("minus", 1), ".mul": ("times", 2), ".div": ("divided by", 2)}


def _formula_prec(f: list) -> int:
    """Binding strength, as `Formula.prec`: sums and differences 1, products and quotients 2, atoms 3."""
    return _FORMULA_OPS[f[0]][1] if f[0] in _FORMULA_OPS else 3


def render_formula(f: list) -> str:
    """`Formula`: `(.of e_X)`, `(.num n)`, or `(.add | .sub | .mul | .div a b)`, read with the usual
    precedence. An operand is bracketed when it binds more loosely than its operator, and the
    right-hand side of a difference or quotient also when it binds equally, so "I minus (F plus R)"
    and "A divided by (B times C)" cannot be misread."""
    if len(f) == 1 and isinstance(f[0], list):
        return render_formula(f[0])
    head, args = f[0], f[1:]
    if head == ".of" and len(args) == 1:
        return render_entity(args[0])
    if head == ".num" and len(args) == 1:
        return _num(args[0])
    if head not in _FORMULA_OPS or len(args) != 2:
        raise ValueError(f"not a formula: {f}")
    word, p = _FORMULA_OPS[head]
    a, b = (x[0] if len(x) == 1 and isinstance(x[0], list) else x for x in args)
    strict = head in (".sub", ".div")

    def br(x: list, yes: bool) -> str:
        return f"({render_formula(x)})" if yes else render_formula(x)

    pa, pb = _formula_prec(a), _formula_prec(b)
    return f"{br(a, pa < p)} {word} {br(b, pb < p or (strict and pb == p))}"


def render_claim(tree: list) -> str:
    if len(tree) == 1 and isinstance(tree[0], list):
        return render_claim(tree[0])
    head, args = tree[0], tree[1:]
    match head:
        case ".rel":
            return render_rel(args)
        case ".notRel":
            return f"it is not the case that {render_rel(args)}"
        case ".effect":
            return f"{render_entity(args[0])} {_sign(args[1])} {render_target(args[2])}"
        case ".mediatedBy":
            return (
                f"{render_entity(args[0])} {_sign(args[1])} {render_target(args[2])}, "
                f"by way of {render_target(args[3])}"
            )
        case ".noEffect":
            return f"{render_entity(args[0])} has no effect on {render_target(args[1])}"
        case ".count":
            return f"every {render_entity(args[0])} has exactly {_num(args[2])} {render_entity(args[1])}"
        case ".atLeast":
            return f"every {render_entity(args[0])} has at least {_num(args[2])} {render_entity(args[1])}"
        case ".countBetween":
            return (
                f"every {render_entity(args[0])} has between {_num(args[2])} and {_num(args[3])} "
                f"{render_entity(args[1])}"
            )
        case ".cardinality":
            return f"there are exactly {_num(args[1])} kinds of {render_entity(args[0])}"
        case ".measure":
            lo, hi = _num(args[2]), _num(args[3])
            val = f"{lo} {_unit(args[4])}" if lo == hi else f"between {lo} and {hi} {_unit(args[4])}"
            return f"{_quality(args[1])} {render_entity(args[0])} is {val}"
        case ".atLeastMeasure":
            return (
                f"{_quality(args[1])} {render_entity(args[0])} is at least "
                f"{_num(args[2])} {_unit(args[3])}"
            )
        case ".less":
            return (
                f"every {render_entity(args[0])} is lower than every {render_entity(args[1])} "
                f"in {render_entity(args[2])}"
            )
        case ".produces":
            return f"one run of {render_entity(args[0])} makes {_num(args[2])} {render_entity(args[1])}"
        case ".consumes":
            return f"one run of {render_entity(args[0])} uses {_num(args[2])} {render_entity(args[1])}"
        case ".yield":
            n = _num(args[2])
            return f"one run of {render_entity(args[0])} has a net change of {n} {render_entity(args[1])}"
        case ".homeostasis":
            return (
                f"{render_entity(args[0])} keeps {render_target(args[1])} near a set point "
                f"by negative feedback"
            )
        case ".equation":
            return f"{render_entity(args[0])} equals {render_formula(args[1])}"
        case ".quant":
            # The quantifier weakens the inner claim's "every"; elsewhere it qualifies the whole claim.
            # Nested, each weakens the next "every" in turn, the innermost first: `.quant .most (.quant .most
            # (.less a b q))` is "most a is lower than most b" (G1.9i-h), and `.quant .some (.quant .most ...)`
            # "most a is lower than some b", the reverse of the usual reading of nested quantifiers.
            word = {".some": "some", ".most": "most"}[args[0]]
            inner = render_claim(args[1:])
            if "every " in inner:
                return inner.replace("every ", f"{word} ", 1)
            return f"in {word} cases: {inner}"
    raise ValueError(f"unknown claim form: {head}")


def render_statement(claim_src: str, old_src: str = "", rivals_src: tuple[str, ...] = ()) -> str:
    """A statement's claim in English. A revision (`old_src`) says first what was once held, so the old view
    never reads as something the claims assert; a rivalry (`rivals_src`) names its rivals as hypotheses only."""
    now = render_claim(parse(claim_src))
    if rivals_src:
        rivals = [now, *(render_claim(parse(r)) for r in rivals_src)]
        return "rival hypotheses, of which at most one is true: " + "; ".join(rivals)
    if not old_src:
        return now
    return f"scientists once held that {render_claim(parse(old_src))}; that idea has since been replaced by this one: {now}"


def readback(statement_id: str) -> str:
    st = statements()[statement_id]
    return render_statement(st.claim_src, st.old_src, st.rivals_src)


def main(argv: list[str]) -> None:
    for sid in argv:
        st = statements()[sid]
        print(f"{sid}\t{'compiled' if st.compiled else 'NOT COMPILED'}\t{readback(sid)}")


if __name__ == "__main__":
    main(sys.argv[1:])
