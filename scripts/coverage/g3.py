"""G3 disease coverage script and Parkinson's baseline.

Reads pinned disease lists and checklists from `data/diseases/` and compiled Lean disease models
listed in `data/diseases/lean_models.json` (verified against `lakefile.toml`'s default build
targets). Joins checklist items (HPO, HGNC, ChEMBL, DisMech steps) to Lean entities via exact CURIE
matching and data-driven mapping files (`data/diseases/mappings/<slug>.tsv`).

Per disease, coverage is the lowest of four shares:
  - symptoms   (HPO, frequent or more, or all if no frequency is given):
               covered when a compiled Lean derivation runs from a cause to the symptom, or when the
               symptom is itself a skeleton step (same ontology term, or a hand mapping row) that a
               sound effect link reaches (`step_symptom_reached`, G3.15ad-b). A derivation from a drug
               counts only as one link by which the drug raises the symptom (`shows_symptom`, G3.21a-d-i-t-d-b-b-c)
               A derivation that starts at a sign (a phenotype that is not a step) counts only when a
               sound route from a step reaches that sign (`drop_unreached_sign_branches`, G3.23-b-b)
  - genes      (GenCC/ClinGen Definitive or Strong; else Open Targets genetic score cut):
               covered when a qualifying derivation through the gene passes a step of the model (D1: a
               gene joins through a step it acts on). A gene whose derivations reach only a checklist
               sign, or the disease itself, is reported beside the share, not in it (G3.45)
  - treatments (ChEMBL approved drugs):
               covered when the drug is joined to a step it acts on
  - steps      (DisMech steps):
               covered when the step lies on a compiled derivation from a cause to a symptom

Every link on the qualifying derivation/link must hold sound supporting quotes from distinct papers
(PMID > 0): at least 2 for large diseases, 1 for small diseases. Refuting quotes never count toward the
bar, and a preprint and its published article are one paper (`data/evidence/paper_versions.tsv`, G3.22).

A checklist with status `no_good_import` is reported as "no checklist", never as 0% or 100%.
A disease counts toward the G3 headline (>= 90%) only when all four checklists are imported and its
lowest share is at least 90%.

Usage:
    uv run python scripts/coverage/g3.py
    uv run python scripts/coverage/g3.py --disease parkinsons
    uv run python scripts/coverage/g3.py --json
    uv run python scripts/coverage/g3.py --write-figures   # regenerate docs/g3-figures.md (C27)
"""

from __future__ import annotations

import argparse
import csv
import json
import re
import sys
import tomllib
from collections import Counter
from dataclasses import asdict, dataclass, field
from fractions import Fraction
from pathlib import Path
from typing import Any

from biolean import paper_versions

REPO_ROOT = Path(__file__).resolve().parents[2]
DISEASES_DIR = REPO_ROOT / "data" / "diseases"
MANIFEST_PATH = DISEASES_DIR / "manifest.json"
MODELS_PATH = DISEASES_DIR / "lean_models.json"
LAKEFILE_PATH = REPO_ROOT / "lakefile.toml"
# Preprint PMID -> its published article's PMID: versions of one paper count once (G3.22).
PAPER_VERSIONS: dict[str, str] = paper_versions.load()

CHECKLIST_KINDS = ("symptoms", "genes", "treatments", "steps")
HEADLINE_THRESHOLD = 0.90
LARGE_MIN_QUOTES = 2
SMALL_MIN_QUOTES = 1

# HPO frequency terms meaning "frequent or more" (>= 30%):
# HP:0040280 Obligate (100%), HP:0040281 Very frequent (80-99%), HP:0040282 Frequent (30-79%).
FREQUENT_HPO_TERMS = frozenset({"HP:0040280", "HP:0040281", "HP:0040282"})

# EvidenceModel.standard reliabilities from BioLean/Evidence.lean.
STANDARD_RELIABILITY: dict[str, Fraction] = {
    "metaAnalysis": Fraction(9, 10),
    "rct": Fraction(17, 20),
    "curatedDb": Fraction(4, 5),
    "textbook": Fraction(4, 5),
    "ontologyAxiom": Fraction(9, 10),
    "mechanistic": Fraction(7, 10),
    "review": Fraction(3, 5),
    "observational": Fraction(1, 2),
    "inVitro": Fraction(1, 2),
    "other": Fraction(1, 2),
    "textMined": Fraction(3, 10),
    "hypothesis": Fraction(0, 1),
    "crossSpecies": Fraction(3, 10),
    "definitional": Fraction(999, 1000),
}

# Evidence kinds that cannot count as a sound literature quote on a causal link.
NON_QUOTE_KINDS = frozenset({"hypothesis", "textMined", "definitional", "crossSpecies"})

# Evidence kinds representing human clinical / observational evidence (in addition to explicit
# NCBITaxon:9606 taxon annotations).
HUMAN_STUDY_KINDS = frozenset({"rct", "observational", "metaAnalysis"})

# Core framework modules we do not descend into when loading a disease model's transitive imports.
CORE_FRAMEWORK_PREFIXES = (
    "BioLean.Belief",
    "BioLean.Claim",
    "BioLean.Context",
    "BioLean.Coverage",
    "BioLean.Derivation",
    "BioLean.Evidence",
    "BioLean.Ontology",
    "BioLean.Rel",
    "BioLean.Rivalry",
    "BioLean.RO",
    "BioLean.Taxa",
)

# Derivation constructors in BioLean/Derivation.lean.
BINARY_DERIV_CTORS = frozenset(
    {"viaProcess", "viaPhenotype", "viaActivity", "viaAmount", "relChain", "isaInheritEffect"}
)
DERIV_CTORS = BINARY_DERIV_CTORS | {"lit", "both", "weaken", "transport"}


# ---------------------------------------------------------------------------
# Subjective Logic opinions (exact mirror of BioLean/Belief.lean & Evidence.lean)
# ---------------------------------------------------------------------------


@dataclass(frozen=True)
class Opinion:
    belief: Fraction
    disbelief: Fraction
    uncertainty: Fraction

    @staticmethod
    def vacuous() -> Opinion:
        return Opinion(Fraction(0), Fraction(0), Fraction(1))

    @staticmethod
    def of_reliability(r: Fraction, polarity: str) -> Opinion:
        if polarity == "refutes":
            return Opinion(Fraction(0), r, Fraction(1) - r)
        return Opinion(r, Fraction(0), Fraction(1) - r)

    def fuse(self, other: Opinion) -> Opinion:
        kappa = self.uncertainty + other.uncertainty - self.uncertainty * other.uncertainty
        return Opinion(
            belief=(self.belief * other.uncertainty + other.belief * self.uncertainty) / kappa,
            disbelief=(
                self.disbelief * other.uncertainty + other.disbelief * self.uncertainty
            )
            / kappa,
            uncertainty=(self.uncertainty * other.uncertainty) / kappa,
        )

    def verdict(
        self, theta: Fraction = Fraction(4, 5), tau: Fraction = Fraction(1, 4)
    ) -> str:
        if self.belief >= tau and self.disbelief >= tau:
            return "contested"
        if self.belief >= theta:
            return "established"
        if self.disbelief >= theta:
            return "refuted"
        return "unsupported"


# ---------------------------------------------------------------------------
# Parsed Lean model data structures
# ---------------------------------------------------------------------------


@dataclass(frozen=True)
class LeanEntity:
    name: str
    kind: str
    base_curie: str
    label: str
    module: str


@dataclass(frozen=True)
class LeanEvidence:
    pmid: int
    year: int
    kind: str
    polarity: str
    note: str
    taxon_curie: str = ""

    @property
    def is_sound_quote(self) -> bool:
        return (
            self.pmid > 0
            and bool(self.note.strip())
            and self.kind not in NON_QUOTE_KINDS
        )

    @property
    def is_human(self) -> bool:
        if self.taxon_curie:
            return self.taxon_curie == "NCBITaxon:9606"
        return self.kind in HUMAN_STUDY_KINDS


@dataclass(frozen=True)
class LeanClaim:
    kind: str  # "effect" or "rel"
    agent: str
    target: str
    target_kind: str  # "process", "phenotype", "activity", "amount", "site", "disease", or rel name
    sign: str = ""  # "pos" / "neg" for effect


def paper_id(pmid: int) -> int:
    """The PMID a paper counts as: a preprint counts as its published article (G3.22)."""
    return int(paper_versions.canonical(pmid, PAPER_VERSIONS)) if pmid > 0 else pmid


@dataclass
class LeanStatement:
    name: str
    stmt_id: str
    text: str
    claim: LeanClaim | None
    evidence: list[LeanEvidence]
    module: str

    def distinct_evidence(self) -> list[LeanEvidence]:
        seen: set[tuple[int, str]] = set()
        out: list[LeanEvidence] = []
        for ev in self.evidence:
            key = (paper_id(ev.pmid), ev.polarity)
            if ev.pmid != 0 and key in seen:
                continue
            if ev.pmid != 0:
                seen.add(key)
            out.append(ev)
        return out

    @property
    def sound_support_pmids(self) -> set[int]:
        return {
            paper_id(ev.pmid)
            for ev in self.evidence
            if ev.polarity == "supports" and ev.is_sound_quote
        }

    @property
    def sound_refute_pmids(self) -> set[int]:
        return {
            paper_id(ev.pmid)
            for ev in self.evidence
            if ev.polarity == "refutes" and ev.is_sound_quote
        }

    def opinion(self) -> Opinion:
        op = Opinion.vacuous()
        for ev in self.distinct_evidence():
            r = STANDARD_RELIABILITY.get(ev.kind, Fraction(0))
            op = op.fuse(Opinion.of_reliability(r, ev.polarity))
        return op

    def verdict(self) -> str:
        return self.opinion().verdict()


# Target kinds of an effect claim; any other target_kind is a `.rel` relation name (e.g. isA).
EFFECT_TARGET_KINDS = frozenset({"process", "phenotype", "activity", "amount", "site", "disease"})


@dataclass
class LeanDerivationBranch:
    start_entity: str
    end_entity: str
    end_target_kind: str
    axioms: list[str]
    nodes: set[str]


@dataclass
class LeanDerivation:
    name: str
    module: str
    branches: list[LeanDerivationBranch]


@dataclass
class LeanDiseaseModel:
    root_modules: list[str]
    loaded_modules: list[str]
    entities: dict[str, LeanEntity]
    statements: dict[str, LeanStatement]
    derivations: dict[str, LeanDerivation]
    # DisMech skeletons (`scripts/diseases/dismech_skeleton.py`): step name to its Lean entity, and
    # the number of unsigned links. Unsigned links carry no belief, so they never cover an item.
    skeleton_steps: dict[str, str] = field(default_factory=dict)
    skeleton_link_count: int = 0
    # DisMech's step-to-step links: a step entity to the step entities with a link into it (its parents).
    skeleton_step_parents: dict[str, set[str]] = field(default_factory=dict)


# ---------------------------------------------------------------------------
# Lean source comment stripper & parser
# ---------------------------------------------------------------------------


def strip_lean_comments(src: str) -> str:
    """Remove Lean `--` line comments and nested `/- ... -/` block comments outside strings."""
    out: list[str] = []
    i = 0
    n = len(src)
    in_str = False
    block_depth = 0
    while i < n:
        ch = src[i]
        nxt = src[i + 1] if i + 1 < n else ""
        if block_depth > 0:
            if ch == "/" and nxt == "-":
                block_depth += 1
                i += 2
            elif ch == "-" and nxt == "/":
                block_depth -= 1
                i += 2
            else:
                if ch == "\n":
                    out.append("\n")
                i += 1
            continue
        if in_str:
            out.append(ch)
            if ch == "\\" and i + 1 < n:
                out.append(src[i + 1])
                i += 2
                continue
            if ch == '"':
                in_str = False
            i += 1
            continue
        if ch == '"':
            in_str = True
            out.append(ch)
            i += 1
        elif ch == "/" and nxt == "-":
            block_depth = 1
            i += 2
        elif ch == "-" and nxt == "-":
            while i < n and src[i] != "\n":
                i += 1
        else:
            out.append(ch)
            i += 1
    return "".join(out)


def load_compiled_roots(lakefile_path: Path = LAKEFILE_PATH) -> set[str]:
    """Read `lakefile.toml` and return all Lean root modules in `defaultTargets`."""
    data = tomllib.loads(lakefile_path.read_text(encoding="utf-8"))
    default_targets = set(data.get("defaultTargets", []))
    roots: set[str] = set()
    for lib in data.get("lean_lib", []):
        name = lib["name"]
        if name not in default_targets:
            continue
        lib_roots = lib.get("roots")
        if lib_roots:
            roots.update(lib_roots)
        else:
            roots.add(name)
    return roots


def module_to_lean_path(module: str, repo_root: Path = REPO_ROOT) -> Path:
    return repo_root / Path(*module.split(".")).with_suffix(".lean")


def module_to_olean_path(module: str, repo_root: Path = REPO_ROOT) -> Path:
    return (
        repo_root
        / ".lake"
        / "build"
        / "lib"
        / "lean"
        / Path(*module.split(".")).with_suffix(".olean")
    )


def _extract_imports(clean_src: str) -> list[str]:
    imports: list[str] = []
    for line in clean_src.splitlines():
        m = re.match(r"^\s*import\s+([A-Za-z0-9_.]+)\s*$", line)
        if m:
            imports.append(m.group(1))
    return imports


def _is_core_module(module: str) -> bool:
    if module == "BioLean":
        return True
    return any(
        module == pref or module.startswith(pref + ".")
        for pref in CORE_FRAMEWORK_PREFIXES
    )


def _split_top_level_defs(clean_src: str) -> list[tuple[str, str]]:
    """Split top-level `def` / `private def` declarations into `(name, full_decl_text)`."""
    pattern = re.compile(
        r"(?m)^(?:private\s+|protected\s+)?def\s+([A-Za-z_][A-Za-z0-9_']*)\b"
    )
    matches = list(pattern.finditer(clean_src))
    decls: list[tuple[str, str]] = []
    for idx, m in enumerate(matches):
        start = m.start()
        end = matches[idx + 1].start() if idx + 1 < len(matches) else len(clean_src)
        chunk = clean_src[start:end]
        # Trim trailing `#guard`, `end`, `theorem`, `example`, etc.
        stop = re.search(
            r"(?m)^(?:#guard\b|#eval\b|#check\b|end\b|theorem\b|lemma\b|example\b|structure\b|inductive\b)",
            chunk[1:],
        )
        if stop:
            chunk = chunk[: stop.start() + 1]
        decls.append((m.group(1), chunk.strip()))
    return decls


def _parse_entities(
    decls: list[tuple[str, str]], module: str, entities: dict[str, LeanEntity]
) -> None:
    direct_re = re.compile(
        r":\s*Entity\s+\.([A-Za-z0-9_]+)\s*:=\s*\(?\s*⟨\s*\"([^\"]+)\"\s*,\s*\"([^\"]*)\"\s*⟩"
    )
    derived_re = re.compile(
        r":\s*Entity\s+\.([A-Za-z0-9_]+)\s*:=\s*([A-Za-z_][A-Za-z0-9_']*)\.(?:inCtx|refine)\b"
    )
    for name, chunk in decls:
        m = direct_re.search(chunk)
        if m:
            entities[name] = LeanEntity(
                name=name,
                kind=m.group(1),
                base_curie=m.group(2),
                label=m.group(3),
                module=module,
            )
            continue
        m2 = derived_re.search(chunk)
        if m2 and m2.group(2) in entities:
            base = entities[m2.group(2)]
            entities[name] = LeanEntity(
                name=name,
                kind=m2.group(1),
                base_curie=base.base_curie,
                label=base.label,
                module=module,
            )


def _extract_balanced_braces(text: str, start_idx: int) -> tuple[str, int]:
    """Given `text[start_idx] == '{'`, return `(inner, end_idx_exclusive)`."""
    depth = 0
    in_str = False
    i = start_idx
    n = len(text)
    while i < n:
        ch = text[i]
        if in_str:
            if ch == "\\" and i + 1 < n:
                i += 2
                continue
            if ch == '"':
                in_str = False
        else:
            if ch == '"':
                in_str = True
            elif ch == "{":
                depth += 1
            elif ch == "}":
                depth -= 1
                if depth == 0:
                    return text[start_idx + 1 : i], i + 1
        i += 1
    return text[start_idx + 1 :], n


def _extract_string_field(block: str, field_name: str) -> str:
    m = re.search(rf"\b{field_name}\s*:=\s*\"((?:[^\"\\]|\\.)*)\"", block)
    if not m:
        return ""
    return m.group(1).replace('\\"', '"').replace("\\\\", "\\")


def _parse_claim(claim_expr: str) -> LeanClaim | None:
    expr = " ".join(claim_expr.split())
    m = re.match(
        r"^(?:Claim)?\.effect\s+([A-Za-z_][A-Za-z0-9_']*)\s+\.(pos|neg)\s+\(\s*\.([A-Za-z0-9_]+)\s+([A-Za-z_][A-Za-z0-9_']*)",
        expr,
    )
    if m:
        return LeanClaim(
            kind="effect",
            agent=m.group(1),
            sign=m.group(2),
            target_kind=m.group(3),
            target=m.group(4),
        )
    m_rel = re.match(
        r"^(?:Claim)?\.rel\s+([A-Za-z0-9_.]+)\s+([A-Za-z_][A-Za-z0-9_']*)\s+([A-Za-z_][A-Za-z0-9_']*)",
        expr,
    )
    if m_rel:
        return LeanClaim(
            kind="rel",
            agent=m_rel.group(2),
            target=m_rel.group(3),
            target_kind=m_rel.group(1),
        )
    return None


def _parse_evidence_list(
    ev_block: str, entities: dict[str, LeanEntity]
) -> list[LeanEvidence]:
    items: list[LeanEvidence] = []
    i = 0
    n = len(ev_block)
    in_str = False
    while i < n:
        ch = ev_block[i]
        if in_str:
            if ch == "\\" and i + 1 < n:
                i += 2
                continue
            if ch == '"':
                in_str = False
            i += 1
            continue
        if ch == '"':
            in_str = True
            i += 1
            continue
        if ch == "{":
            inner, end_i = _extract_balanced_braces(ev_block, i)
            pmid_m = re.search(r"\bpmid\s*:=\s*(\d+)", inner)
            year_m = re.search(r"\byear\s*:=\s*(\d+)", inner)
            kind_m = re.search(r"\bkind\s*:=\s*\.([A-Za-z0-9_]+)", inner)
            pol_m = re.search(r"\bpolarity\s*:=\s*\.([A-Za-z0-9_]+)", inner)
            note = _extract_string_field(inner, "note")
            taxon_curie = ""
            taxon_m = re.search(
                r"\btaxon\s*:=\s*some\s+([A-Za-z_][A-Za-z0-9_']*)", inner
            )
            if taxon_m and taxon_m.group(1) in entities:
                taxon_curie = entities[taxon_m.group(1)].base_curie
            elif re.search(r"\btaxon\s*:=\s*some\s*\(?⟨\s*\"([^\"]+)\"", inner):
                tm2 = re.search(r"\btaxon\s*:=\s*some\s*\(?⟨\s*\"([^\"]+)\"", inner)
                if tm2:
                    taxon_curie = tm2.group(1)
            if pmid_m and kind_m:
                items.append(
                    LeanEvidence(
                        pmid=int(pmid_m.group(1)),
                        year=int(year_m.group(1)) if year_m else 0,
                        kind=kind_m.group(1),
                        polarity=pol_m.group(1) if pol_m else "supports",
                        note=note,
                        taxon_curie=taxon_curie,
                    )
                )
            i = end_i
            continue
        i += 1
    return items


def _parse_statements(
    decls: list[tuple[str, str]],
    module: str,
    entities: dict[str, LeanEntity],
    statements: dict[str, LeanStatement],
) -> None:
    # A statement is a constant: `def name : Statement`. A function returning one (the skeleton's
    # `UnsignedLink.statement`, with binders before the colon) is not.
    stmt_re = re.compile(
        r"(?:private\s+|protected\s+)?def\s+[A-Za-z_][A-Za-z0-9_']*\s*:\s*Statement\s+(?:where|:=)"
    )
    for name, chunk in decls:
        if not stmt_re.match(chunk):
            continue
        stmt_id = _extract_string_field(chunk, "id") or name
        text = _extract_string_field(chunk, "text")
        claim_m = re.search(
            r"\bclaim\s*:=\s*(.+?)(?=\n\s*evidence\s*:=|\Z)", chunk, re.DOTALL
        )
        claim = _parse_claim(claim_m.group(1).strip()) if claim_m else None
        ev_m = re.search(r"\bevidence\s*:=\s*\[(.*)\]", chunk, re.DOTALL)
        evidence = _parse_evidence_list(ev_m.group(1), entities) if ev_m else []
        statements[name] = LeanStatement(
            name=name,
            stmt_id=stmt_id,
            text=text,
            claim=claim,
            evidence=evidence,
            module=module,
        )


# ---------------------------------------------------------------------------
# Derivation expression parser
# ---------------------------------------------------------------------------


def _tokenize_expr(expr: str) -> list[str]:
    tokens: list[str] = []
    i = 0
    n = len(expr)
    while i < n:
        ch = expr[i]
        if ch.isspace():
            i += 1
        elif ch in "(){}[]":
            tokens.append(ch)
            i += 1
        elif ch == '"':
            j = i + 1
            while j < n:
                if expr[j] == "\\" and j + 1 < n:
                    j += 2
                    continue
                if expr[j] == '"':
                    j += 1
                    break
                j += 1
            tokens.append(expr[i:j])
            i = j
        else:
            j = i
            while j < n and not expr[j].isspace() and expr[j] not in "(){}[]":
                j += 1
            tokens.append(expr[i:j])
            i = j
    return tokens


def _parse_sexpr(tokens: list[str], pos: int = 0) -> tuple[Any, int]:
    """Parse Lean application expression into nested lists/atoms."""
    items: list[Any] = []
    while pos < len(tokens):
        tok = tokens[pos]
        if tok == "(":
            sub, pos = _parse_sexpr(tokens, pos + 1)
            items.append(sub)
        elif tok == ")":
            pos += 1
            break
        else:
            items.append(tok)
            pos += 1
    if len(items) == 1:
        return items[0], pos
    return items, pos


def _eval_derivation_ast(
    node: Any,
    statements: dict[str, LeanStatement],
    derivations: dict[str, LeanDerivation],
) -> list[LeanDerivationBranch] | None:
    if isinstance(node, str):
        if node in derivations:
            return list(derivations[node].branches)
        return None
    if not isinstance(node, list) or not node:
        return None
    head = node[0]
    if not isinstance(head, str):
        return None
    short_head = head.rsplit(".", 1)[-1]

    if short_head == "lit":
        if len(node) < 2 or not isinstance(node[1], str):
            return None
        stmt_name = node[1]
        stmt = statements.get(stmt_name)
        if stmt is None or stmt.claim is None:
            return None
        return [
            LeanDerivationBranch(
                start_entity=stmt.claim.agent,
                end_entity=stmt.claim.target,
                end_target_kind=stmt.claim.target_kind,
                axioms=[stmt_name],
                nodes={stmt.claim.agent, stmt.claim.target},
            )
        ]

    if short_head in BINARY_DERIV_CTORS:
        if len(node) < 3:
            return None
        left = _eval_derivation_ast(node[1], statements, derivations)
        right = _eval_derivation_ast(node[2], statements, derivations)
        if not left or not right:
            return None
        combined: list[LeanDerivationBranch] = []
        for lb in left:
            for rb in right:
                combined.append(
                    LeanDerivationBranch(
                        start_entity=lb.start_entity,
                        end_entity=rb.end_entity,
                        end_target_kind=rb.end_target_kind,
                        axioms=lb.axioms + rb.axioms,
                        nodes=lb.nodes | rb.nodes,
                    )
                )
        return combined

    if short_head == "both":
        if len(node) < 3:
            return None
        left = _eval_derivation_ast(node[1], statements, derivations) or []
        right = _eval_derivation_ast(node[2], statements, derivations) or []
        return (left + right) or None

    if short_head == "weaken":
        if len(node) < 3:
            return None
        return _eval_derivation_ast(node[2], statements, derivations)

    if short_head == "transport":
        # transport c T2 d e: the transport link's own evidence is not checked against the
        # quote bar here, so transported derivations do not count toward coverage.
        return None

    return None


def _parse_derivations(
    decls: list[tuple[str, str]],
    module: str,
    statements: dict[str, LeanStatement],
    derivations: dict[str, LeanDerivation],
) -> None:
    for name, chunk in decls:
        if re.search(r":\s*(?:Statement|Entity)\b", chunk):
            continue
        if ":=" not in chunk:
            continue
        header, rhs = chunk.split(":=", 1)
        rhs_clean = rhs.strip()
        # Exclude synthetic test derivations that mutate a statement inline (`{ stmt with ... }`).
        if re.search(r"\{\s*[A-Za-z_][A-Za-z0-9_']*\s+with\b", rhs_clean):
            continue
        is_deriv_type = bool(re.search(r"\bDerivation\b", header))
        tokens = _tokenize_expr(rhs_clean)
        if not tokens:
            continue
        first_short = tokens[0].rsplit(".", 1)[-1]
        if not is_deriv_type and first_short not in DERIV_CTORS and tokens[0] not in derivations:
            continue
        ast, _ = _parse_sexpr(tokens, 0)
        branches = _eval_derivation_ast(ast, statements, derivations)
        if branches:
            derivations[name] = LeanDerivation(
                name=name, module=module, branches=branches
            )


_SKELETON_STEP_RE = re.compile(
    r'\{\s*name\s*:=\s*"((?:[^"\\]|\\.)*)"\s*,\s*target\s*:=\s*\.[A-Za-z]+\s+([A-Za-z_][A-Za-z0-9_\']*)'
)
_SKELETON_LINK_RE = re.compile(r'\{\s*id\s*:=\s*"')
_SKELETON_STEP_LINK_RE = re.compile(
    r'\{\s*id\s*:=\s*"(?:[^"\\]|\\.)*"\s*,\s*agent\s*:=\s*([A-Za-z_][A-Za-z0-9_\']*)\s*,'
    r'\s*target\s*:=\s*\.[A-Za-z]+\s+([A-Za-z_][A-Za-z0-9_\']*)\s*,\s*targetKind\s*:=\s*\.step\b'
)


def _parse_skeleton(
    decls: list[tuple[str, str]], entities: dict[str, LeanEntity]
) -> tuple[dict[str, str], int, list[tuple[str, str]]]:
    """Read a DisMech skeleton's `steps` (name to entity), count its unsigned `links`, and list its
    step-to-step links as (agent, target) entity pairs."""
    steps: dict[str, str] = {}
    link_count = 0
    step_links: list[tuple[str, str]] = []
    for name, chunk in decls:
        if name == "steps" and re.search(r":\s*List\s+Step\b", chunk):
            for m in _SKELETON_STEP_RE.finditer(chunk):
                if m.group(2) in entities:
                    steps[m.group(1)] = m.group(2)
        elif name == "links" and re.search(r":\s*List\s+UnsignedLink\b", chunk):
            link_count += len(_SKELETON_LINK_RE.findall(chunk))
            step_links += [(m.group(1), m.group(2)) for m in _SKELETON_STEP_LINK_RE.finditer(chunk)]
    return steps, link_count, step_links


def load_skeleton_step_name_links(module: str, repo_root: Path = REPO_ROOT) -> list[tuple[str, str]]:
    """DisMech's step-to-step links in a skeleton module, as (parent step name, child step name).

    For a model that does not load its skeleton (Parkinson's is program 12's hand-written model): its
    entities are not the skeleton's, so the links join it by DisMech step name, as the checklist does."""
    decls = _split_top_level_defs(strip_lean_comments(module_to_lean_path(module, repo_root).read_text(encoding="utf-8")))
    entities: dict[str, LeanEntity] = {}
    _parse_entities(decls, module, entities)
    steps, _, links = _parse_skeleton(decls, entities)
    name_of = {ent: sname for sname, ent in steps.items()}
    return [(name_of[a], name_of[t]) for a, t in links if a in name_of and t in name_of and a != t]


def load_lean_disease_model(
    root_modules: list[str],
    repo_root: Path = REPO_ROOT,
    require_olean: bool = False,
) -> LeanDiseaseModel:
    """Load entities, statements, and derivations from compiled Lean disease model modules."""
    compiled_roots = load_compiled_roots(repo_root / "lakefile.toml")
    for mod in root_modules:
        if mod not in compiled_roots:
            raise ValueError(
                f"Lean module {mod!r} is not in lakefile.toml defaultTargets roots"
            )

    # Topological DFS of local non-core imports so dependencies are parsed first.
    visited: set[str] = set()
    ordered_modules: list[str] = []
    clean_sources: dict[str, str] = {}

    def visit(mod: str) -> None:
        if mod in visited or _is_core_module(mod):
            return
        path = module_to_lean_path(mod, repo_root)
        if not path.is_file():
            return
        visited.add(mod)
        if require_olean:
            olean = module_to_olean_path(mod, repo_root)
            if not olean.is_file():
                raise FileNotFoundError(
                    f"Compiled .olean missing for {mod}: {olean} (run `LEAN_NUM_THREADS=2 lake build`)"
                )
        clean = strip_lean_comments(path.read_text(encoding="utf-8"))
        clean_sources[mod] = clean
        for imp in _extract_imports(clean):
            if imp.startswith("BioLean"):
                visit(imp)
        ordered_modules.append(mod)

    for root in root_modules:
        visit(root)

    entities: dict[str, LeanEntity] = {}
    statements: dict[str, LeanStatement] = {}
    derivations: dict[str, LeanDerivation] = {}
    skeleton_steps: dict[str, str] = {}
    skeleton_link_count = 0
    step_links: list[tuple[str, str]] = []

    for mod in ordered_modules:
        decls = _split_top_level_defs(clean_sources[mod])
        _parse_entities(decls, mod, entities)
        _parse_statements(decls, mod, entities, statements)
        _parse_derivations(decls, mod, statements, derivations)
        steps, n_links, links = _parse_skeleton(decls, entities)
        skeleton_steps.update(steps)
        skeleton_link_count += n_links
        step_links += links

    step_entities = set(skeleton_steps.values())
    skeleton_step_parents: dict[str, set[str]] = {}
    for agent, target in step_links:
        if agent != target and agent in step_entities and target in step_entities:
            skeleton_step_parents.setdefault(target, set()).add(agent)

    return LeanDiseaseModel(
        root_modules=list(root_modules),
        loaded_modules=ordered_modules,
        entities=entities,
        statements=statements,
        derivations=derivations,
        skeleton_steps=skeleton_steps,
        skeleton_link_count=skeleton_link_count,
        skeleton_step_parents=skeleton_step_parents,
    )


# ---------------------------------------------------------------------------
# Checklist loading, HPO frequency filtering, and term mappings
# ---------------------------------------------------------------------------


def is_frequent_hpo_value(freq: str) -> bool:
    """Return True if an HPO frequency annotation is Frequent or more (>= 30%)."""
    f = freq.strip()
    if not f:
        return False
    if f in FREQUENT_HPO_TERMS:
        return True
    if f.startswith("HP:"):
        return False
    m_frac = re.fullmatch(r"(\d+)/(\d+)", f)
    if m_frac:
        num, den = int(m_frac.group(1)), int(m_frac.group(2))
        return den > 0 and (num / den) >= 0.30
    m_pct = re.fullmatch(r"([0-9]+(?:\.[0-9]+)?)%", f)
    if m_pct:
        return float(m_pct.group(1)) >= 30.0
    return False


def read_tsv(path: Path) -> list[dict[str, str]]:
    with path.open(encoding="utf-8", newline="") as f:
        return list(csv.DictReader(f, delimiter="\t"))


@dataclass(frozen=True)
class MappingEntry:
    checklist: str
    item_id: str
    item_label: str
    lean_entity: str
    lean_curie: str
    note: str


def load_term_mappings(path: Path | None) -> dict[tuple[str, str], list[MappingEntry]]:
    """Load data-driven checklist-item-to-Lean-entity mappings from a TSV file."""
    mappings: dict[tuple[str, str], list[MappingEntry]] = {}
    if path is None or not path.is_file():
        return mappings
    for row in read_tsv(path):
        entry = MappingEntry(
            checklist=row["checklist"].strip(),
            item_id=row["item_id"].strip(),
            item_label=row.get("item_label", "").strip(),
            lean_entity=row.get("lean_entity", "").strip(),
            lean_curie=row.get("lean_curie", "").strip(),
            note=row.get("note", "").strip(),
        )
        mappings.setdefault((entry.checklist, entry.item_id), []).append(entry)
    return mappings


def _resolve_item_entities(
    checklist: str,
    item_id: str,
    extra_curies: list[str],
    mappings: dict[tuple[str, str], list[MappingEntry]],
    model: LeanDiseaseModel | None,
) -> set[str]:
    """Return Lean entity names matching a checklist item via mapping data or exact CURIE."""
    if model is None:
        return set()
    matched: set[str] = set()
    by_curie: dict[str, set[str]] = {}
    for ename, ent in model.entities.items():
        by_curie.setdefault(ent.base_curie, set()).add(ename)

    # 1. Data-driven mapping table (supports Lean entity name and/or CURIE).
    for entry in mappings.get((checklist, item_id), ()):
        if entry.lean_entity and entry.lean_entity in model.entities:
            matched.add(entry.lean_entity)
        if entry.lean_curie:
            base = entry.lean_curie.split("&", 1)[0]
            matched.update(by_curie.get(base, ()))

    # 2. Direct CURIE match (e.g. HP:0002067, HGNC:..., CHEBI:...).
    for curie in extra_curies:
        if curie:
            matched.update(by_curie.get(curie, ()))

    return matched


# ---------------------------------------------------------------------------
# Coverage computation
# ---------------------------------------------------------------------------


@dataclass
class ChecklistCoverage:
    status: str  # "imported" or "no_checklist"
    covered: int = 0
    total: int = 0
    share: float | None = None
    unfiltered_total: int | None = None
    covered_items: list[str] = field(default_factory=list)
    mapped_uncovered_items: list[str] = field(default_factory=list)
    # Genes only: joined to a symptom or the disease but to no step, so not covered under D1 (G3.45).
    beside_items: list[str] = field(default_factory=list)
    # Steps only, reported beside the share and not taken from it (G3.21a-d-i-t-d-a-a-c-a-a-a): covered steps
    # that DisMech gives a parent step but that no sound effect link reaches (`sound_link_reaches`).
    unlinked_items: list[str] = field(default_factory=list)
    # Symptoms only: checklist items no model entity places, so neither covered nor mapped (G3.31-a-b: the
    # SemMedDB proposer reads them as candidate effects).
    unplaced_items: list[str] = field(default_factory=list)


@dataclass
class ModelReadouts:
    statement_count: int
    evidence_count: int
    qualifying_link_count: int
    verdicts: dict[str, int]
    links_with_sound_quote_against: int
    human_evidence_count: int
    human_evidence_share: float
    unsigned_link_count: int = 0


@dataclass
class DiseaseCoverage:
    slug: str
    name: str
    mondo_id: str
    size: str  # "large" or "small"
    min_quotes: int
    has_model: bool
    checklists: dict[str, ChecklistCoverage]
    lowest_share: float | None
    all_checklists_imported: bool
    meets_headline: bool
    readouts: ModelReadouts | None = None


@dataclass
class G3Report:
    large_at_90: int
    large_total: int
    small_at_90: int
    small_total: int
    large_diseases: list[DiseaseCoverage]
    small_diseases: list[DiseaseCoverage]


def _branch_passes(
    branch: LeanDerivationBranch,
    statements: dict[str, LeanStatement],
    min_quotes: int,
) -> bool:
    if not branch.axioms:
        return False
    return all(
        len(statements[ax].sound_support_pmids) >= min_quotes
        for ax in branch.axioms
        if ax in statements
    ) and all(ax in statements for ax in branch.axioms)


def _compute_readouts(model: LeanDiseaseModel, min_quotes: int) -> ModelReadouts:
    verdicts: Counter[str] = Counter()
    links_against = 0
    qualifying = 0
    total_ev = 0
    human_ev = 0
    for stmt in model.statements.values():
        verdicts[stmt.verdict()] += 1
        if len(stmt.sound_support_pmids) >= min_quotes:
            qualifying += 1
        if stmt.sound_refute_pmids:
            links_against += 1
        for ev in stmt.distinct_evidence():
            total_ev += 1
            if ev.is_human:
                human_ev += 1
    return ModelReadouts(
        statement_count=len(model.statements),
        evidence_count=total_ev,
        qualifying_link_count=qualifying,
        verdicts={
            "established": verdicts["established"],
            "unsupported": verdicts["unsupported"],
            "contested": verdicts["contested"],
            "refuted": verdicts["refuted"],
        },
        links_with_sound_quote_against=links_against,
        human_evidence_count=human_ev,
        human_evidence_share=(human_ev / total_ev) if total_ev else 0.0,
        unsigned_link_count=model.skeleton_link_count,
    )


def shows_symptom(
    branch: LeanDerivationBranch,
    statements: dict[str, LeanStatement],
    drug_entities: set[str],
) -> bool:
    """Whether a qualifying branch can show that the symptom it ends at occurs (G3.21a-d-i-t-d-b-b-c).

    A branch from anything but a drug can. A branch from a drug can only as one link by which the drug raises
    a phenotype: the drug causes it, on quotes that name both (levodopa raises dyskinesia, G3.13c). A drug raising
    an activity or process is no sign: enzyme replacement raises the activity whose deficiency is the step. A drug lowering
    a symptom is a treatment effect, not a sign the symptom occurs. A longer chain from a drug is the treatment read
    through the model, with no quote naming the drug and the symptom (D5), and it can read wrong: sotagliflozin lowers
    hyperglycemia, so the chain says it lowers decreased 1,5-anhydroglucitol, yet SGLT2 inhibitors lower
    1,5-anhydroglucitol themselves (glucosuria)."""
    if branch.start_entity not in drug_entities:
        return True
    if len(branch.axioms) != 1:
        return False
    claim = statements[branch.axioms[0]].claim
    return claim is not None and claim.kind == "effect" and claim.sign == "pos" and claim.target_kind == "phenotype"


def step_symptom_reached(
    step: str,
    qualifying_branches: list[LeanDerivationBranch],
    statements: dict[str, LeanStatement],
    drug_entities: set[str],
) -> bool:
    """A checklist symptom that is a skeleton step joins when a sound effect link reaches that step.

    Some DisMech steps are checklist symptoms themselves (cystic fibrosis: bronchiectasis; Fabry: reduced
    alpha-galactosidase A activity is step 1, "Alpha-galactosidase A deficiency"). A placed link from the
    step into the symptom would repeat the step, so the step stands for the symptom. The rule is strict:
      - the symptom resolves to the step entity by the same ontology term or a hand mapping row (no name match);
      - some qualifying branch (every link at the quote bar) holds an effect link whose target is the step,
        so the step is reached by sound links, or, for a first step, by its joined gene's link;
      - the branch shows a symptom (`shows_symptom`): a drug lowering the step does not show the symptom occurs;
      - being the start of a branch, or the target of a `.rel` link (isA), does not count.
    """
    for br in qualifying_branches:
        if not shows_symptom(br, statements, drug_entities):
            continue
        for ax in br.axioms:
            claim = statements[ax].claim
            if claim is not None and claim.kind == "effect" and claim.target == step:
                return True
    return False


def sound_link_reaches(
    step_entities: set[str],
    statements: dict[str, LeanStatement],
    min_quotes: int,
    drug_entities: set[str],
) -> bool:
    """Some effect link at the quote bar, from neither a drug nor the step itself, has one of `step_entities`
    as its target.

    A step can be covered (it starts a derivation to a symptom) with nothing sound joining it to its cause
    (Huntington's #7, G3.21a-d-i-t-d-a-a-c-a-a). This reads only the statements, not whether the link lies on a
    derivation."""
    return any(
        st.claim is not None
        and st.claim.kind == "effect"
        and st.claim.target in step_entities
        and st.claim.agent not in drug_entities
        and st.claim.agent not in step_entities
        and len(st.sound_support_pmids) >= min_quotes
        for st in statements.values()
    )


def drop_unreached_sign_branches(
    branches: list[LeanDerivationBranch],
    entities: dict[str, LeanEntity],
    step_entities: set[str],
    drug_entities: set[str],
) -> list[LeanDerivationBranch]:
    """Keep a branch that starts at a sign only when that sign is itself reached (G3.23-b-b).

    A sign is a phenotype entity that is not in `step_entities`. A branch starting anywhere else (a step,
    a gene, a process) is a seed; every node it passes through is reached. A branch from a reached sign
    is kept and reaches its own nodes, to a fixed point. Drug branches are kept but reach nothing: a
    treatment lowering a sign does not show the sign occurs. Gaucher's decreased fetal movement ->
    arthrogryposis counted before though nothing reached decreased fetal movement.
    """

    def is_sign(e: str) -> bool:
        ent = entities.get(e)
        return ent is not None and ent.kind == "phenotype" and e not in step_entities

    kept = [br for br in branches if not is_sign(br.start_entity)]
    reached = {n for br in kept if br.start_entity not in drug_entities for n in br.nodes}
    pending = [br for br in branches if is_sign(br.start_entity)]
    while True:
        now = [br for br in pending if br.start_entity in reached]
        if not now:
            break
        kept += now
        pending = [br for br in pending if br.start_entity not in reached]
        for br in now:
            reached |= br.nodes
    kept_ids = {id(br) for br in kept}
    return [br for br in branches if id(br) in kept_ids]


def evaluate_disease(
    slug: str,
    name: str,
    mondo_id: str,
    size: str,
    checklist_meta: dict[str, Any] | None,
    model_cfg: dict[str, Any] | None,
    repo_root: Path = REPO_ROOT,
    require_olean: bool = False,
    model: LeanDiseaseModel | None = None,
) -> DiseaseCoverage:
    """Coverage of one disease. `model` is loaded from `model_cfg` unless given (an audit may pass
    a model with some quotes taken out)."""
    min_quotes = LARGE_MIN_QUOTES if size == "large" else SMALL_MIN_QUOTES

    mappings: dict[tuple[str, str], list[MappingEntry]] = {}
    if model_cfg is not None:
        if model is None:
            model = load_lean_disease_model(
                model_cfg["lean_modules"], repo_root=repo_root, require_olean=require_olean
            )
        map_rel = model_cfg.get("mapping_file")
        if map_rel:
            mappings = load_term_mappings(repo_root / map_rel)
        # A skeleton step is the checklist step of the same DisMech name, unless a mapping row says otherwise.
        step_path = (checklist_meta or {}).get("steps", {}).get("path")
        if model.skeleton_steps and step_path:
            for r in read_tsv(repo_root / step_path):
                idx, sname = r["step_index"].strip(), r.get("name", "").strip()
                ident = model.skeleton_steps.get(sname)
                if idx and ident and ("steps", idx) not in mappings:
                    mappings[("steps", idx)] = [
                        MappingEntry("steps", idx, sname, ident, "", "skeleton step of the same name")
                    ]

    # Collect all qualifying derivation branches and qualifying direct statements.
    qualifying_branches: list[LeanDerivationBranch] = []
    qualifying_statements: list[LeanStatement] = []
    # Drugs: ChEMBL entities, and any entity a treatments mapping row names (it may carry a CHEBI curie).
    drug_entities: set[str] = set()
    if model is not None:
        drug_entities = {n for n, e in model.entities.items() if e.base_curie.startswith("CHEMBL")}.union(
            *(_resolve_item_entities("treatments", i, [], mappings, model) for k, i in mappings if k == "treatments")
        )
    if model is not None:
        for deriv in model.derivations.values():
            for br in deriv.branches:
                if _branch_passes(br, model.statements, min_quotes):
                    qualifying_branches.append(br)
        for stmt in model.statements.values():
            if stmt.claim is not None and len(stmt.sound_support_pmids) >= min_quotes:
                qualifying_statements.append(stmt)
        # Steps: skeleton steps and steps-checklist mapping rows (Parkinson's steps are hand-mapped
        # phenotypes). A symptom mapped to a step makes its other entities that step too (cystic
        # fibrosis: p_bronchiectasis, HP:0002110, is the step s_bronchiectasis).
        steps = set(model.skeleton_steps.values()).union(
            *(_resolve_item_entities("steps", i, [], mappings, model) for k, i in mappings if k == "steps")
        )
        for k, i in list(mappings):
            if k == "symptoms":
                ents = _resolve_item_entities("symptoms", i, [i], mappings, model)
                if ents & steps:
                    steps |= ents
        qualifying_branches = drop_unreached_sign_branches(
            qualifying_branches,
            model.entities,
            steps,
            drug_entities,
        )

    # First pass: load symptoms so we know which Lean entities are symptoms of this disease.
    results: dict[str, ChecklistCoverage] = {}
    disease_symptom_entities: set[str] = set()
    skeleton_step_entities: set[str] = set(model.skeleton_steps.values()) if model is not None else set()
    # Branches that can show a symptom occurs; the treatments share still reads every qualifying branch.
    sign_branches = (
        [br for br in qualifying_branches if shows_symptom(br, model.statements, drug_entities)]
        if model is not None
        else []
    )

    if checklist_meta is None:
        for kind in CHECKLIST_KINDS:
            results[kind] = ChecklistCoverage(status="no_checklist")
    else:
        # 1. Symptoms
        sym_meta = checklist_meta.get("symptoms", {})
        if sym_meta.get("status") != "imported":
            results["symptoms"] = ChecklistCoverage(status="no_checklist")
        else:
            sym_rows = read_tsv(repo_root / sym_meta["path"])
            by_hpo: dict[str, list[dict[str, str]]] = {}
            for r in sym_rows:
                hid = r["hpo_id"].strip()
                if hid:
                    by_hpo.setdefault(hid, []).append(r)
            kept_hpos: dict[str, str] = {}
            for hid, hrows in by_hpo.items():
                freqs = [r["frequency"].strip() for r in hrows if r["frequency"].strip()]
                if not freqs or any(is_frequent_hpo_value(f) for f in freqs):
                    kept_hpos[hid] = hrows[0].get("hpo_label", "").strip()

            covered_sym: list[str] = []
            mapped_uncov_sym: list[str] = []
            unplaced_sym: list[str] = []
            for hid, label in sorted(kept_hpos.items()):
                ent_names = _resolve_item_entities(
                    "symptoms", hid, [hid], mappings, model
                )
                # A symptom that is a skeleton step joins only by `step_symptom_reached`. Its step stays a
                # step: branches ending there are not symptom branches for the steps share below.
                step_ents = ent_names & skeleton_step_entities
                sym_ents = ent_names - step_ents
                disease_symptom_entities.update(sym_ents)
                if not ent_names:
                    unplaced_sym.append(f"{hid} ({label})" if label else hid)
                    continue
                if any(
                    br.end_entity in sym_ents and br.end_target_kind in EFFECT_TARGET_KINDS
                    for br in sign_branches
                ) or any(
                    step_symptom_reached(st, sign_branches, model.statements, drug_entities)
                    for st in step_ents
                ):
                    covered_sym.append(f"{hid} ({label})" if label else hid)
                else:
                    mapped_uncov_sym.append(f"{hid} ({label})" if label else hid)
            total_sym = len(kept_hpos)
            results["symptoms"] = ChecklistCoverage(
                status="imported",
                covered=len(covered_sym),
                total=total_sym,
                share=(len(covered_sym) / total_sym) if total_sym else 0.0,
                unfiltered_total=len(by_hpo),
                covered_items=covered_sym,
                mapped_uncovered_items=mapped_uncov_sym,
                unplaced_items=unplaced_sym,
            )

        # Qualifying cause-to-symptom derivations:
        # If symptoms checklist is imported, end_entity must match a disease symptom entity;
        # otherwise fall back to any qualifying derivation ending at a phenotype entity.
        if disease_symptom_entities:
            symptom_branches = [
                br
                for br in sign_branches
                if br.end_entity in disease_symptom_entities
                and br.end_target_kind in EFFECT_TARGET_KINDS
            ]
        elif results["symptoms"].status == "no_checklist":
            symptom_branches = [
                br for br in sign_branches if br.end_target_kind == "phenotype"
            ]
        else:
            symptom_branches = []

        # Collect all model step entities (for genes and treatments joins).
        step_meta = checklist_meta.get("steps", {})
        model_step_entities: set[str] = set()
        step_rows_by_idx: dict[str, dict[str, str]] = {}
        if step_meta.get("status") == "imported":
            for r in read_tsv(repo_root / step_meta["path"]):
                idx = r["step_index"].strip()
                if idx:
                    step_rows_by_idx[idx] = r
                    model_step_entities.update(
                        _resolve_item_entities("steps", idx, [], mappings, model)
                    )

        # 2. Steps (lies on a qualifying derivation from a cause to a symptom)
        if step_meta.get("status") != "imported":
            results["steps"] = ChecklistCoverage(status="no_checklist")
        else:
            covered_steps: list[str] = []
            mapped_uncov_steps: list[str] = []
            unlinked_steps: list[str] = []
            # A model that does not load its DisMech skeleton names it in `skeleton_module`; its step links
            # join the checklist by DisMech step name (Parkinson's #10 from neuroinflammation, PR 598).
            name_parents: dict[str, set[str]] = {}
            skeleton_module = (model_cfg or {}).get("skeleton_module")
            if skeleton_module:
                for parent, child in load_skeleton_step_name_links(skeleton_module, repo_root):
                    name_parents.setdefault(child, set()).add(parent)
            idx_by_name = {r.get("name", "").strip(): i for i, r in step_rows_by_idx.items()}

            def outside(parent: str, ent_names: set[str]) -> bool:
                """A parent step by name is another step unless all its entities are the child's."""
                pidx = idx_by_name.get(parent)
                pents = _resolve_item_entities("steps", pidx, [], mappings, model) if pidx else set()
                return not pents or bool(pents - ent_names)

            for idx, r in sorted(
                step_rows_by_idx.items(),
                key=lambda kv: int(kv[0]) if kv[0].isdigit() else kv[0],
            ):
                label = r.get("name", "").strip()
                ent_names = _resolve_item_entities("steps", idx, [], mappings, model)
                if not ent_names:
                    continue
                if any(br.nodes & ent_names for br in symptom_branches):
                    covered_steps.append(f"#{idx} {label}")
                    has_parent = any(
                        model.skeleton_step_parents.get(e, set()) - ent_names for e in ent_names
                    ) or any(outside(p, ent_names) for p in name_parents.get(label, ()))
                    if has_parent and not sound_link_reaches(
                        ent_names, model.statements, min_quotes, drug_entities
                    ):
                        unlinked_steps.append(f"#{idx} {label}")
                else:
                    mapped_uncov_steps.append(f"#{idx} {label}")
            total_steps = len(step_rows_by_idx)
            results["steps"] = ChecklistCoverage(
                status="imported",
                covered=len(covered_steps),
                total=total_steps,
                share=(len(covered_steps) / total_steps) if total_steps else 0.0,
                covered_items=covered_steps,
                mapped_uncovered_items=mapped_uncov_steps,
                unlinked_items=unlinked_steps,
            )

        # Target entities representing the disease model (steps + symptoms + disease itself).
        model_target_entities = model_step_entities | disease_symptom_entities
        if model is not None:
            for ename, ent in model.entities.items():
                if ent.base_curie == mondo_id:
                    model_target_entities.add(ename)

        # 3. Causal genes (D1: joined through a step of the model by a qualifying derivation; a gene that
        # reaches only a symptom or the disease is reported beside, G3.45)
        gene_step_entities = model_step_entities | skeleton_step_entities
        gene_meta = checklist_meta.get("genes", {})
        if gene_meta.get("status") != "imported":
            results["genes"] = ChecklistCoverage(status="no_checklist")
        else:
            gene_rows = read_tsv(repo_root / gene_meta["path"])
            unique_genes: dict[str, str] = {}
            for r in gene_rows:
                sym = r["gene_symbol"].strip()
                if sym and sym not in unique_genes:
                    unique_genes[sym] = r.get("hgnc_id", "").strip()
            covered_genes: list[str] = []
            mapped_uncov_genes: list[str] = []
            beside_genes: list[str] = []
            for sym, hgnc in sorted(unique_genes.items()):
                ent_names = _resolve_item_entities(
                    "genes", hgnc or sym, [hgnc], mappings, model
                )
                if not ent_names and hgnc:
                    ent_names = _resolve_item_entities(
                        "genes", sym, [hgnc], mappings, model
                    )
                if not ent_names:
                    continue
                reached = set().union(
                    *(
                        br.nodes - ent_names
                        for br in qualifying_branches
                        if br.start_entity in ent_names or br.nodes & ent_names
                    )
                )
                item = f"{sym} ({hgnc})" if hgnc else sym
                if reached & gene_step_entities:
                    covered_genes.append(item)
                else:
                    mapped_uncov_genes.append(item)
                    if reached & model_target_entities:
                        beside_genes.append(item)
            total_genes = len(unique_genes)
            results["genes"] = ChecklistCoverage(
                status="imported",
                covered=len(covered_genes),
                total=total_genes,
                share=(len(covered_genes) / total_genes) if total_genes else 0.0,
                covered_items=covered_genes,
                mapped_uncovered_items=mapped_uncov_genes,
                beside_items=beside_genes,
            )

        # 4. Treatments (joined to a step it acts on by a qualifying derivation or link)
        tx_meta = checklist_meta.get("treatments", {})
        if tx_meta.get("status") != "imported":
            results["treatments"] = ChecklistCoverage(status="no_checklist")
        else:
            tx_rows = read_tsv(repo_root / tx_meta["path"])
            unique_tx: dict[str, str] = {}
            for r in tx_rows:
                cid = r["parent_molecule_chembl_id"].strip()
                if cid and cid not in unique_tx:
                    unique_tx[cid] = r.get("molecule_name", "").strip()
            covered_tx: list[str] = []
            mapped_uncov_tx: list[str] = []
            for cid, mname in sorted(unique_tx.items()):
                # A drug entity carries its ChEMBL id as `CHEMBL.COMPOUND:<id>` (G3.8), so no mapping row is needed.
                ent_names = _resolve_item_entities(
                    "treatments", cid, [cid, f"CHEMBL.COMPOUND:{cid}"], mappings, model
                )
                if not ent_names:
                    continue
                joined_deriv = any(
                    bool(br.nodes & ent_names)
                    and bool((br.nodes - ent_names) & model_target_entities)
                    for br in qualifying_branches
                )
                joined_stmt = any(
                    stmt.claim is not None
                    and stmt.claim.agent in ent_names
                    and stmt.claim.target in model_target_entities
                    for stmt in qualifying_statements
                )
                if joined_deriv or joined_stmt:
                    covered_tx.append(f"{cid} ({mname})" if mname else cid)
                else:
                    mapped_uncov_tx.append(f"{cid} ({mname})" if mname else cid)
            total_tx = len(unique_tx)
            results["treatments"] = ChecklistCoverage(
                status="imported",
                covered=len(covered_tx),
                total=total_tx,
                share=(len(covered_tx) / total_tx) if total_tx else 0.0,
                covered_items=covered_tx,
                mapped_uncovered_items=mapped_uncov_tx,
            )

    imported_shares = [
        results[k].share
        for k in CHECKLIST_KINDS
        if results[k].status == "imported" and results[k].share is not None
    ]
    all_imported = all(results[k].status == "imported" for k in CHECKLIST_KINDS)
    lowest_share = min(imported_shares) if imported_shares else None
    meets_headline = (
        all_imported
        and lowest_share is not None
        and lowest_share >= HEADLINE_THRESHOLD
    )
    readouts = _compute_readouts(model, min_quotes) if model is not None else None

    return DiseaseCoverage(
        slug=slug,
        name=name,
        mondo_id=mondo_id,
        size=size,
        min_quotes=min_quotes,
        has_model=model is not None,
        checklists=results,
        lowest_share=lowest_share,
        all_checklists_imported=all_imported,
        meets_headline=meets_headline,
        readouts=readouts,
    )


def compute_g3_report(
    repo_root: Path = REPO_ROOT,
    require_olean: bool = False,
    disease_filter: str | None = None,
) -> G3Report:
    diseases_dir = repo_root / "data" / "diseases"
    manifest = json.loads((diseases_dir / "manifest.json").read_text(encoding="utf-8"))
    models_path = diseases_dir / "lean_models.json"
    models_map: dict[str, Any] = (
        json.loads(models_path.read_text(encoding="utf-8")).get("models", {})
        if models_path.is_file()
        else {}
    )
    checklists_manifest: dict[str, Any] = manifest.get("checklists", {})

    large_rows = read_tsv(repo_root / manifest["lists"]["large"]["path"])
    small_rows = read_tsv(repo_root / manifest["lists"]["small"]["path"])

    all_large: list[DiseaseCoverage] = [
        evaluate_disease(
            slug=row["slug"],
            name=row["name"],
            mondo_id=row["mondo_id"],
            size="large",
            checklist_meta=checklists_manifest.get(row["slug"]),
            model_cfg=models_map.get(row["slug"]),
            repo_root=repo_root,
            require_olean=require_olean,
        )
        for row in large_rows
    ]

    all_small: list[DiseaseCoverage] = [
        evaluate_disease(
            slug=row["slug"],
            name=row["name"],
            mondo_id=row["mondo_id"],
            size="small",
            checklist_meta=checklists_manifest.get(row["slug"]),
            model_cfg=models_map.get(row["slug"]),
            repo_root=repo_root,
            require_olean=require_olean,
        )
        for row in small_rows
    ]

    large_results = (
        [d for d in all_large if d.slug == disease_filter]
        if disease_filter
        else all_large
    )
    small_results = (
        [d for d in all_small if d.slug == disease_filter]
        if disease_filter
        else all_small
    )

    return G3Report(
        large_at_90=sum(1 for d in all_large if d.meets_headline),
        large_total=len(large_rows),
        small_at_90=sum(1 for d in all_small if d.meets_headline),
        small_total=len(small_rows),
        large_diseases=large_results,
        small_diseases=small_results,
    )


# ---------------------------------------------------------------------------
# Formatting & CLI
# ---------------------------------------------------------------------------


def _fmt_cell(c: ChecklistCoverage) -> str:
    if c.status != "imported" or c.share is None:
        return "no checklist"
    return f"{c.share * 100:5.1f}% ({c.covered}/{c.total})"


def _fmt_lowest(d: DiseaseCoverage) -> str:
    if d.lowest_share is None:
        return "no checklist"
    suffix = "" if d.all_checklists_imported else " (incomplete)"
    return f"{d.lowest_share * 100:5.1f}%{suffix}"


def format_report(report: G3Report, verbose: bool = False) -> str:
    lines: list[str] = []
    lines.append(
        f"G3 headline: {report.large_at_90}/{report.large_total} large diseases at >= 90%, "
        f"{report.small_at_90}/{report.small_total} small diseases at >= 90%"
    )
    lines.append("")

    if report.large_diseases:
        lines.append("Large diseases (bar: >= 2 sound supporting quotes from distinct papers per link):")
        header = (
            f"{'disease':<25} {'symptoms':<18} {'genes':<15} "
            f"{'treatments':<15} {'steps':<15} {'lowest':<18}"
        )
        lines.append(header)
        lines.append("-" * len(header))
        for d in report.large_diseases:
            lines.append(
                f"{d.slug:<25} "
                f"{_fmt_cell(d.checklists['symptoms']):<18} "
                f"{_fmt_cell(d.checklists['genes']):<15} "
                f"{_fmt_cell(d.checklists['treatments']):<15} "
                f"{_fmt_cell(d.checklists['steps']):<15} "
                f"{_fmt_lowest(d):<18}"
            )
        lines.append("")

    if report.small_diseases:
        modeled_small = [d for d in report.small_diseases if d.has_model]
        with_chk_small = [
            d
            for d in report.small_diseases
            if any(c.status == "imported" for c in d.checklists.values())
        ]
        lines.append(
            f"Small diseases (bar: >= 1 sound quote per link): {len(report.small_diseases)} listed, "
            f"{len(with_chk_small)} with checklists, {len(modeled_small)} with Lean models, "
            f"{report.small_at_90} at >= 90%."
        )
        for d in report.small_diseases:
            if not (d.has_model or d in with_chk_small):
                continue
            lines.append(
                f"  {d.slug:<36} "
                f"{_fmt_cell(d.checklists['symptoms']):<18} "
                f"{_fmt_cell(d.checklists['genes']):<15} "
                f"{_fmt_cell(d.checklists['treatments']):<15} "
                f"{_fmt_cell(d.checklists['steps']):<15} "
                f"{_fmt_lowest(d):<18}"
            )
        lines.append("")

    modeled = [d for d in report.large_diseases + report.small_diseases if d.has_model]
    if modeled:
        lines.append("Modeled disease read-outs (printed beside, not part of coverage bar):")
        for d in modeled:
            assert d.readouts is not None
            r = d.readouts
            v = r.verdicts
            lines.append(
                f"  {d.name} ({d.slug}, {d.mondo_id}): "
                f"{r.statement_count} links ({r.qualifying_link_count} meeting >={d.min_quotes}-quote bar), "
                f"verdicts: established={v['established']} unsupported={v['unsupported']} "
                f"contested={v['contested']} refuted={v['refuted']}; "
                f"links with sound quote against: {r.links_with_sound_quote_against}/{r.statement_count}; "
                f"human evidence: {r.human_evidence_count}/{r.evidence_count} "
                f"({r.human_evidence_share * 100:.1f}%)"
                + (
                    f"; plus {r.unsigned_link_count} unsigned DisMech skeleton links (no belief)"
                    if r.unsigned_link_count
                    else ""
                )
            )
            if verbose:
                for kind in CHECKLIST_KINDS:
                    c = d.checklists[kind]
                    if c.status != "imported":
                        lines.append(f"    {kind}: no checklist")
                        continue
                    extra = (
                        f" (unfiltered HPO terms: {c.unfiltered_total})"
                        if c.unfiltered_total is not None
                        and c.unfiltered_total != c.total
                        else ""
                    )
                    in_model = len(c.covered_items) + len(c.mapped_uncovered_items)
                    lines.append(
                        f"    {kind}: {c.covered}/{c.total} ({(c.share or 0) * 100:.1f}%){extra}; "
                        f"in the model: {in_model}/{c.total}"
                    )
                    if c.covered_items:
                        lines.append(f"      covered: {', '.join(c.covered_items)}")
                    if c.mapped_uncovered_items:
                        lines.append(
                            f"      mapped but not covered: {', '.join(c.mapped_uncovered_items)}"
                        )
                    if c.beside_items:
                        lines.append(
                            f"      beside (joined to a symptom or the disease, no step; D1): "
                            f"{', '.join(c.beside_items)}"
                        )
    return "\n".join(lines)


FIGURES_PATH = REPO_ROOT / "docs" / "g3-figures.md"


def _pct(share: float) -> str:
    return f"{share * 100:.1f}"


def format_figures(report: G3Report) -> str:
    """The generated per-disease figures file (C27): one line per disease with a checklist.

    Each line gives the lowest share, which checklist(s) set it, and each checklist's count and percent.
    Agents regenerate this with `--write-figures`; nobody hand-edits it.
    """
    lines = [
        "# G3 figures (generated, do not edit)",
        "",
        "Written by `uv run python scripts/coverage/g3.py --write-figures`; `tests/test_g3_figures.py` fails if it",
        "is stale. Regenerate it after any change to a disease model, checklist, mapping or evidence; never edit",
        "it by hand. Per disease: the lowest of the four shares (G3's measure), the checklist that sets it, then",
        "each checklist as covered of total (percent). The history of how each figure moved is in",
        "`docs/g3-history.md`.",
        "",
        f"Headline: {report.large_at_90} of {report.large_total} large diseases at 90 percent or more, "
        f"{report.small_at_90} of {report.small_total} small.",
    ]
    for size, diseases in (("large", report.large_diseases), ("small", report.small_diseases)):
        shown = [d for d in diseases if any(c.status == "imported" for c in d.checklists.values())]
        lines += ["", f"## {size.capitalize()} diseases ({len(shown)} of {len(diseases)} have a checklist)", ""]
        for d in shown:
            cells = []
            for kind in CHECKLIST_KINDS:
                c = d.checklists[kind]
                if c.status != "imported" or c.share is None:
                    cells.append(f"{kind} no checklist")
                else:
                    cells.append(f"{kind} {c.covered} of {c.total} ({_pct(c.share)})")
            if d.lowest_share is None:
                lowest = "no lowest share"
            else:
                floor = [
                    k
                    for k in CHECKLIST_KINDS
                    if d.checklists[k].share is not None and d.checklists[k].share == d.lowest_share
                ]
                by = "all four" if len(floor) == len(CHECKLIST_KINDS) else " and ".join(floor)
                lowest = f"lowest {_pct(d.lowest_share)} percent, set by {by}"
                if not d.all_checklists_imported:
                    lowest += " (incomplete: a checklist is missing)"
                if d.meets_headline:
                    lowest += ", at 90 or more"
            lines.append(f"- {d.name} (`{d.slug}`): {lowest}; {', '.join(cells)}.")
    return "\n".join(lines) + "\n"


def format_unlinked_steps(report: G3Report) -> str:
    """The steps figure with and without covered steps that DisMech gives a parent but no sound link reaches.

    The second figure is the rule "a step that is not a DisMech root needs a sound link in"; the default
    figure (the first) does not apply it."""
    rows = [
        (d, d.checklists["steps"])
        for d in report.large_diseases + report.small_diseases
        if d.checklists["steps"].status == "imported"
    ]
    lines = [
        "Covered steps with a DisMech parent step but no sound link in (G3.21a-d-i-t-d-a-a-c-a-a-a).",
        "steps now = the default figure; without = those steps taken out.",
        "",
        f"{'disease':<32} {'steps now':<16} {'without':<16} unlinked",
    ]
    n_unlinked = n_changed = 0
    for d, c in rows:
        k = len(c.unlinked_items)
        n_unlinked += k
        n_changed += bool(k)
        without = c.covered - k
        lines.append(
            f"{d.slug:<32} {_fmt_cell(c):<16} "
            f"{without * 100 / c.total if c.total else 0:5.1f}% ({without}/{c.total})  {k}"
        )
        lines += [f"    {item}" for item in c.unlinked_items]
    lines += ["", f"{n_unlinked} unlinked covered steps in {n_changed} of {len(rows)} diseases with a steps checklist."]

    # The lowest share and the 90 mark under the strict rule (only the steps share changes).
    def strict(d: DiseaseCoverage) -> tuple[float | None, bool]:
        shares = []
        for kind, c in d.checklists.items():
            if c.status != "imported" or c.share is None:
                continue
            shares.append((c.covered - len(c.unlinked_items)) / c.total if kind == "steps" and c.total else c.share)
        low = min(shares) if shares else None
        return low, d.all_checklists_imported and low is not None and low >= HEADLINE_THRESHOLD

    lines += ["", "Lowest share that moves under the strict rule:"]
    at_90 = {"large": [0, 0], "small": [0, 0]}
    for d in report.large_diseases + report.small_diseases:
        low, meets = strict(d)
        at_90[d.size][0] += d.meets_headline
        at_90[d.size][1] += meets
        if low != d.lowest_share:
            mark = " (falls below 90)" if d.meets_headline and not meets else ""
            lines.append(f"    {d.slug}: {_pct(d.lowest_share or 0)} -> {_pct(low or 0)}{mark}")
    if len(report.large_diseases) == report.large_total and len(report.small_diseases) == report.small_total:
        lines.append(
            f"G3 at 90 or more, now -> strict: large {at_90['large'][0]} -> {at_90['large'][1]} of {report.large_total}, "
            f"small {at_90['small'][0]} -> {at_90['small'][1]} of {report.small_total}."
        )
    return "\n".join(lines) + "\n"


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description="Compute G3 disease coverage.")
    parser.add_argument(
        "--disease",
        help="Filter output to a single disease slug (e.g. parkinsons).",
    )
    parser.add_argument(
        "--json",
        action="store_true",
        dest="as_json",
        help="Print machine-readable JSON output.",
    )
    parser.add_argument(
        "--verbose",
        "-v",
        action="store_true",
        help="Show covered and mapped-but-uncovered items for modeled diseases.",
    )
    parser.add_argument(
        "--require-olean",
        action="store_true",
        help="Fail unless compiled .olean files exist under .lake/build/ for loaded Lean modules.",
    )
    parser.add_argument(
        "--write-figures",
        action="store_true",
        help=f"Write the per-disease figures file ({FIGURES_PATH.relative_to(REPO_ROOT)}) and exit.",
    )
    parser.add_argument(
        "--unlinked-steps",
        action="store_true",
        help="Report the steps figure with and without covered steps that DisMech gives a parent "
        "but no sound link reaches.",
    )
    args = parser.parse_args(argv)
    if args.write_figures:
        if args.disease:
            parser.error("--write-figures covers every disease; drop --disease")
        report = compute_g3_report(repo_root=REPO_ROOT, require_olean=args.require_olean)
        FIGURES_PATH.write_text(format_figures(report), encoding="utf-8")
        print(f"wrote {FIGURES_PATH.relative_to(REPO_ROOT)}")
        return 0

    report = compute_g3_report(
        repo_root=REPO_ROOT,
        require_olean=args.require_olean,
        disease_filter=args.disease,
    )
    if args.disease and not report.large_diseases and not report.small_diseases:
        print(f"Unknown disease slug: {args.disease}", file=sys.stderr)
        return 1

    if args.unlinked_steps:
        print(format_unlinked_steps(report), end="")
    elif args.as_json:
        print(json.dumps(asdict(report), indent=2))
    else:
        print(format_report(report, verbose=args.verbose or bool(args.disease)))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
