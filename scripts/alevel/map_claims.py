"""Map A-level Biology specification statements (data/alevel/spec.tsv) to BioLean textbook claims.

Matching runs on the boards' exact wording in the git-ignored `data/alevel/source/spec_verbatim.tsv`
(written by `extract_spec.py`); the committed `mapping.tsv` carries only ids, our topic titles and
our paraphrases.

Computes coverage against:
1. Compiled Lean textbook claims (`BioLean/Lib/TextbookClaimsR2` ∪ `TextbookClaimsR3`, 1,965 statements) —
   the primary G1 baseline ("formalised in Lean now").
2. All extracted OpenStax textbook claims (`data/textbook/claims/*.json`, 4,695 claims) —
   the corpus ceiling of the 7 OpenStax chapters before schema/compilation gaps.

Usage:
    uv run python scripts/alevel/map_claims.py
"""
from __future__ import annotations

import collections
import csv
import glob
import hashlib
import json
import math
import pathlib
import re
from dataclasses import dataclass

ROOT = pathlib.Path(__file__).resolve().parents[2]
SPEC_TSV = ROOT / "data/alevel/spec.tsv"
VERBATIM_TSV = ROOT / "data/alevel/source/spec_verbatim.tsv"
CLAIMS_DIR = ROOT / "data/textbook/claims"
CLAIMS_M2_DIR = ROOT / "data/textbook/claims_m2"
CLAIMS_M3_DIR = ROOT / "data/textbook/claims_m3"
R2_LEAN_DIR = ROOT / "BioLean/Lib/TextbookClaimsR2"
R3_LEAN_DIR = ROOT / "BioLean/Lib/TextbookClaimsR3"
ISA_JSON = ROOT / "data/ontology/isa.json"
OAK_TSV = ROOT / "data/textbook/oak_compare.tsv"
OLS_TSV = ROOT / "data/textbook/ols_compare.tsv"
OUT_MAPPING_TSV = ROOT / "data/alevel/mapping.tsv"

# Generic hub CURIEs that appear across all of biology and cannot anchor a match alone
HUB_CURIES = {
    "CL:0000000",       # cell
    "CL:0000255",       # eukaryotic cell (broad)
    "UBERON:0000468",   # multicellular organism / body
    "UBERON:0000479",   # tissue
    "UBERON:0000062",   # organ
    "UBERON:0000467",   # anatomical system
    "UBERON:0000178",   # blood
    "NCBITaxon:9606",   # Homo sapiens
    "NCBITaxon:131567", # cellular organisms
    "NCBITaxon:2759",   # Eukaryota
    "NCBITaxon:33208",  # Metazoa
    "NCBITaxon:33090",  # Viridiplantae
    "CHEBI:36080",      # protein
    "CHEBI:16991",      # deoxyribonucleic acid
    "CHEBI:33696",      # nucleic acid
    "CHEBI:15377",      # water
    "CHEBI:24431",      # chemical entity
    "CHEBI:33695",      # information biomacromolecule
    "SO:0000704",       # gene
    "GO:0008150",       # biological_process
    "GO:0003674",       # molecular_function
    "GO:0005575",       # cellular_component
    "PATO:0000001",     # quality
    "BFO:0000001",
    "BFO:0000002",
    "BFO:0000003",
    "BFO:0000004",
}

# English stopwords + exam-specification pedagogical framing words
STOPWORDS = {
    "a", "an", "and", "are", "as", "at", "be", "because", "been", "before", "being", "between",
    "both", "but", "by", "can", "could", "did", "do", "does", "doing", "during", "each", "either",
    "for", "from", "further", "given", "had", "has", "have", "having", "how", "however", "ie", "eg",
    "if", "in", "into", "is", "it", "its", "itself", "lead", "leading", "leads", "made", "make",
    "makes", "making", "many", "may", "might", "more", "most", "much", "must", "need", "needed",
    "needs", "no", "nor", "not", "of", "off", "often", "on", "once", "one", "only", "or", "other",
    "others", "our", "out", "over", "own", "part", "per", "same", "several", "should", "show",
    "shown", "shows", "so", "some", "such", "than", "that", "the", "their", "them", "then",
    "there", "therefore", "these", "they", "this", "those", "through", "throughout", "thus", "to",
    "too", "two", "three", "four", "five", "under", "until", "up", "upon", "us", "use", "used",
    "uses", "using", "usually", "very", "via", "was", "way", "ways", "we", "well", "were", "what",
    "when", "where", "whereby", "whether", "which", "while", "who", "whom", "why", "will", "with",
    "within", "without", "would",
    # Exam-specification framing / meta-words
    "able", "account", "action", "activity", "activities", "additional", "advantage", "advantages",
    "advances", "affect", "affected", "affecting", "affects", "allow", "allowed", "allowing",
    "allows", "also", "alter", "alteration", "amount", "analyse", "analysing", "analysis",
    "appreciate", "appreciation", "appropriate", "area", "areas", "arise", "associated", "attachment",
    "balance", "based", "basic", "basis", "become", "benefit", "benefits", "better", "biological",
    "biology", "broad", "called", "carried", "carry", "carrying", "cause", "caused", "causes",
    "causing", "certain", "change", "changed", "changes", "changing", "characteristic",
    "characteristics", "common", "compare", "comparison", "comparisons", "complete", "component",
    "components", "concept", "concepts", "condition", "conditions", "consequence", "consider",
    "consideration", "considered", "consist", "consisting", "consists", "contain", "containing",
    "contains", "content", "context", "contexts", "continued", "contribution", "control",
    "controlled", "controlling", "course", "cover", "covered", "data", "define", "defined",
    "definition", "demonstrate", "depend", "dependent", "describe", "described", "design",
    "designed", "detail", "details", "determine", "determined", "develop", "developed",
    "development", "diagram", "diagrams", "differ", "difference", "differences", "different",
    "direct", "directly", "disadvantage", "disadvantages", "discuss", "distinct", "due", "effect",
    "effective", "effectively", "effects", "enable", "enables", "enabling", "encourage", "ensure",
    "essential", "establish", "evaluate", "evaluation", "events", "evidence", "examination",
    "examine", "example", "examples", "exemplified", "exist", "existing", "expect", "expected",
    "explain", "explanation", "explanations", "exploit", "exploited", "extensive", "external",
    "factor", "factors", "feature", "features", "figure", "find", "first", "follow", "following",
    "form", "formation", "formed", "forms", "found", "function", "functional", "functions",
    "general", "generally", "great", "group", "groups", "guidance", "help", "helps", "high",
    "higher", "identify", "identification", "illustrate", "illustrated", "implication",
    "implications", "importance", "important", "include", "included", "includes", "including",
    "increase", "increased", "increases", "increasing", "individual", "individuals", "influence",
    "influenced", "influences", "information", "involve", "involved", "involves", "involving",
    "issue", "issues", "key", "kind", "kinds", "know", "knowledge", "known", "large", "larger",
    "learner", "learners", "learning", "less", "level", "levels", "life", "like", "limit",
    "limited", "limits", "link", "linked", "list", "listed", "living", "local", "long", "low",
    "lower", "main", "maintain", "maintained", "maintaining", "maintenance", "major", "manage",
    "material", "materials", "matter", "maximum", "mean", "means", "mechanism", "mechanisms",
    "method", "methods", "minimum", "model", "models", "mode", "modes", "named", "names", "nature",
    "natural", "necessary", "new", "normal", "number", "numbers", "observe", "observed", "obtain",
    "occur", "occurring", "occurs", "opportunity", "order", "ordinary", "organisation", "organise",
    "organism", "organisms", "outcome", "outcomes", "outline", "overall", "paper", "papers",
    "particular", "past", "pattern", "patterns", "perform", "period", "place", "point", "possible",
    "potential", "potentially", "practical", "practice", "practices", "predict", "predicted",
    "preparation", "present", "principle", "principles", "problem", "problems", "procedure",
    "procedures", "process", "processes", "produce", "produced", "produces", "producing",
    "production", "product", "products", "project", "projects", "properties", "property",
    "provide", "provided", "provides", "providing", "purpose", "put", "range", "rate", "rates",
    "raw", "reach", "read", "reason", "reasons", "recall", "recognise", "recognize", "record",
    "recording", "records", "reduce", "reduced", "reduces", "reducing", "refer", "reference",
    "relate", "related", "relating", "relation", "relationship", "relationships", "relative",
    "relatively", "relevant", "rely", "represent", "representation", "represents", "require",
    "required", "requirement", "requirements", "requires", "requiring", "response", "responses",
    "restricted", "result", "resulting", "results", "retain", "role", "roles", "route", "routes",
    "rule", "science", "scientific", "scientist", "scientists", "section", "sections", "select",
    "selected", "selection", "separate", "sequence", "series", "set", "short", "significance",
    "significant", "similar", "similarities", "similarity", "simple", "single", "site", "sites",
    "size", "skill", "skills", "small", "smaller", "solve", "source", "sources", "space",
    "specific", "specification", "stage", "stages", "standard", "start", "starting", "state",
    "step", "steps", "store", "stored", "structural", "structure", "structures", "student",
    "students", "study", "studying", "subject", "subsequent", "substance", "substances",
    "suitable", "summary", "supply", "support", "surface", "surfaces", "system", "systems",
    "table", "take", "taken", "taking", "target", "technique", "techniques", "term", "terms",
    "test", "tested", "tests", "thing", "things", "time", "together", "total", "transfer",
    "transferred", "transfers", "type", "types", "understand", "understanding", "unit", "units",
    "value", "values", "variable", "variables", "varied", "variety", "various", "wide", "work",
    "written",
}

# Broad single-word nouns that are too generic to establish topical coverage alone
HUB_STEMS = {
    "cell", "cellular", "protein", "dna", "rna", "water", "blood", "gene", "genetic", "energy",
    "molecule", "molecular", "chemical", "ion", "acid", "base", "sugar", "body", "human", "animal",
    "plant", "species", "population", "environment", "environmental", "tissue", "organ", "membrane",
    "enzyme", "reaction", "oxygen", "carbon", "dioxide", "glucose", "atp", "bacteria", "bacterial",
    "nutrient", "somatic", "transport", "concentration", "solution", "fluid",
}

METHOD_STEMS = {
    "microscop", "magnif", "resolu", "chromatograph", "electrophor", "centrifug", "fraction",
    "colorimetr", "potomet", "respiromet", "quadrat", "transect", "recaptur", "asept", "agar",
    "benedict", "biuret", "emuls", "iodin", "stain", "graticul", "micromet", "dissect", "elisa",
    "calorimetr", "biosensor", "pcr", "hardy", "weinberg", "simpson", "chi", "spearman",
}

PHRASE_SYNONYMS: list[tuple[re.Pattern[str], str]] = [
    (re.compile(r"\bcell[- ]surface membranes?\b"), "plasma membrane"),
    (re.compile(r"\bkrebs cycle\b"), "citric acid cycle"),
    (re.compile(r"\btricarboxylic acid cycle\b"), "citric acid cycle"),
    (re.compile(r"\btca cycle\b"), "citric acid cycle"),
    (re.compile(r"\breduced nadp\b"), "nadph"),
    (re.compile(r"\breduced nad\b"), "nadh"),
    (re.compile(r"\breduced fad\b"), "fadh2"),
    (re.compile(r"\btriose phosphates?\b"), "glyceraldehyde 3 phosphate triose phosphate"),
    (re.compile(r"\bglycerate[- ]3[- ]phosphates?\b"), "3 phosphoglycerate"),
    (re.compile(r"\bribulose bisphosphate carboxylase\b"), "rubisco"),
    (re.compile(r"\bribulose bisphosphate\b"), "rubp ribulose bisphosphate"),
    (re.compile(r"\bmurein\b"), "peptidoglycan murein"),
    (re.compile(r"\badrenaline\b"), "epinephrine adrenaline"),
    (re.compile(r"\bnoradrenaline\b"), "norepinephrine noradrenaline"),
    (re.compile(r"\bantidiuretic hormone\b"), "vasopressin antidiuretic hormone adh"),
    (re.compile(r"\bsino[- ]atrial node\b"), "sinoatrial node pacemaker"),
    (re.compile(r"\batrio[- ]ventricular node\b"), "atrioventricular node"),
    (re.compile(r"\bpurkyne\b"), "purkinje"),
    (re.compile(r"\btissue fluid\b"), "interstitial fluid tissue fluid"),
    (re.compile(r"\brough er\b"), "rough endoplasmic reticulum"),
    (re.compile(r"\bsmooth er\b"), "smooth endoplasmic reticulum"),
    (re.compile(r"\bt helper cells?\b|\bhelper t cells?\b"), "helper t cell"),
    (re.compile(r"\bt killer cells?\b|\bcytotoxic t cells?\b"), "cytotoxic t cell"),
    (re.compile(r"\bb lymphocytes?\b"), "b cell lymphocyte"),
    (re.compile(r"\bt lymphocytes?\b"), "t cell lymphocyte"),
    (re.compile(r"[αa]-glucose\b"), "alpha glucose"),
    (re.compile(r"[βb]-glucose\b"), "beta glucose"),
]


def normalize_bio_text(text: str) -> str:
    s = text.lower()
    s = s.replace("’", "'").replace("–", "-").replace("—", " ").replace("−", "-")
    for pat, repl in PHRASE_SYNONYMS:
        s = pat.sub(repl, s)
    # British -> American biological spelling normalisation
    s = re.sub(r"\boestr", "estr", s)
    s = re.sub(r"\boesophag", "esophag", s)
    s = re.sub(r"\bhaem", "hem", s)
    s = re.sub(r"\boxyhaem", "oxyhem", s)
    s = re.sub(r"\bfoet", "fet", s)
    s = re.sub(r"\bneurones?\b", lambda m: "neurons" if m.group(0).endswith("s") else "neuron", s)
    s = re.sub(r"\btumours?\b", lambda m: "tumors" if m.group(0).endswith("s") else "tumor", s)
    s = re.sub(r"\bcolours?\b", lambda m: "colors" if m.group(0).endswith("s") else "color", s)
    s = re.sub(r"\bfibres?\b", lambda m: "fibers" if m.group(0).endswith("s") else "fiber", s)
    s = re.sub(r"\bcentres?\b", lambda m: "centers" if m.group(0).endswith("s") else "center", s)
    s = re.sub(r"\bmetres?\b", lambda m: "meters" if m.group(0).endswith("s") else "meter", s)
    s = re.sub(r"\blitres?\b", lambda m: "liters" if m.group(0).endswith("s") else "liter", s)
    s = re.sub(r"\bsulph", "sulf", s)
    s = re.sub(r"\bdisulph", "disulf", s)
    s = re.sub(r"([a-z]{3,})ysing\b", r"\1yzing", s)
    s = re.sub(r"([a-z]{3,})ysed\b", r"\1yzed", s)
    s = re.sub(r"([a-z]{3,})yses\b", r"\1yzes", s)
    s = re.sub(r"([a-z]{3,})yse\b", r"\1yze", s)
    s = re.sub(r"([a-z]{3,})isation\b", r"\1ization", s)
    s = re.sub(r"([a-z]{3,})ising\b", r"\1izing", s)
    s = re.sub(r"([a-z]{3,})ised\b", r"\1ized", s)
    s = re.sub(r"([a-z]{3,})ises\b", r"\1izes", s)
    s = re.sub(r"([a-z]{3,})ise\b", r"\1ize", s)
    # Disambiguate "leaves" (plural of leaf in plant contexts vs verb "leaves")
    if "leaves" in s and re.search(r"\b(plant|plants|stem|stems|root|roots|stomata|chloroplast|mesophyll|transpir|photosynthe|xylem|phloem|shade|pigment|tree|shoot)\b", s):
        s = re.sub(r"\bleaves\b", "leaf", s)
    return s


def stem_word(w: str) -> str:
    if len(w) <= 3:
        return w
    # Keep uppercase-like short acronyms intact (atp, adp, dna, rna, nadh, nadph, fadh2, hiv, aids, adh, san, avn, rubp, gp, tp)
    if w in {"atp", "adp", "dna", "rna", "mrna", "trna", "rrna", "nadh", "nadph", "nad", "nadp", "fad", "fadh2", "hiv", "aids", "adh", "san", "avn", "rubp", "rubisco", "gpp", "npp"}:
        return w
    if w.endswith("ies") and len(w) > 4:
        w = w[:-3] + "y"
    elif w == "leaves":
        w = "leav"
    elif w.endswith("ves") and len(w) > 4:
        w = w[:-3] + "f"
    elif w.endswith("es") and len(w) > 4 and w[-4:-2] in ("ch", "sh", "ss", "us", "is"):
        w = w[:-2]
    elif w.endswith("s") and not w.endswith(("ss", "is", "us", "sis", "ous")):
        w = w[:-1]
    for suf in ("ization", "ation", "ition", "ingly", "edly", "ment", "ness", "ity", "ing", "ed", "al", "ic", "ous"):
        if w.endswith(suf) and len(w) - len(suf) >= 4:
            w = w[: -len(suf)]
            break
    return w


def tokenize_words(norm_text: str) -> list[str]:
    return re.findall(r"[a-z0-9]+", norm_text)


def extract_content_stems(norm_text: str) -> set[str]:
    out: set[str] = set()
    for w in tokenize_words(norm_text):
        if w in STOPWORDS or w.isdigit():
            continue
        if len(w) < 3 and w not in {"ph", "gp", "tp", "o2", "n2"}:
            continue
        st = stem_word(w)
        if st and st not in STOPWORDS and len(st) >= 3:
            out.add(st)
    return out


@dataclass
class TextbookClaim:
    claim_id: str
    chapter: str
    text: str
    source: str
    compiled: bool
    curies: set[str]
    stems: set[str]


class GroundingMatcher:
    def __init__(self) -> None:
        self.compiled_ids = self._load_compiled_ids()
        self.isa_parents = self._load_isa()
        self.phrase_to_curie, self.max_phrase_len = self._build_phrase_lexicon()
        self.claims = self._load_claims()
        self.curie_idf, self.stem_idf = self._compute_idfs()

    def _load_compiled_ids(self) -> set[str]:
        ids: set[str] = set()
        for d in (R2_LEAN_DIR, R3_LEAN_DIR):
            for p in sorted(d.glob("*.lean")):
                txt = p.read_text(encoding="utf-8")
                for m in re.finditer(r'id := "([^"]+)"', txt):
                    ids.add(m.group(1))
        return ids

    def _load_isa(self) -> dict[str, list[str]]:
        data = json.loads(ISA_JSON.read_text(encoding="utf-8"))
        return {c: info.get("parents", []) for c, info in data.get("terms", {}).items()}

    def _build_phrase_lexicon(self) -> tuple[dict[tuple[str, ...], str], int]:
        counts: dict[tuple[str, ...], collections.Counter[str]] = collections.defaultdict(collections.Counter)

        def add_phrase(raw_text: str, curie: str | None, weight: int = 1) -> None:
            if not raw_text or not curie:
                return
            toks = tokenize_words(normalize_bio_text(raw_text))
            if not toks or len(toks) > 6:
                return
            if len(toks) == 1 and (toks[0] in STOPWORDS or len(toks[0]) < 3):
                return
            key = tuple(toks[:-1] + [stem_word(toks[-1])])
            counts[key][curie] += weight

        # 1. Grounded entities in textbook claims
        for p in sorted(CLAIMS_DIR.glob("*.json")):
            for r in json.loads(p.read_text(encoding="utf-8")):
                if r.get("bin") == "not_claim":
                    continue
                for e in r.get("entities", []):
                    if e.get("curie"):
                        add_phrase(e.get("text", ""), e["curie"], weight=3)

        # 2. Ontology labels in isa.json
        isa_data = json.loads(ISA_JSON.read_text(encoding="utf-8"))
        for curie, info in isa_data.get("terms", {}).items():
            lbl = info.get("label") or ""
            add_phrase(lbl, curie, weight=2)

        # 3. Agreed terms in oak_compare.tsv and ols_compare.tsv
        for tsv_path in (OAK_TSV, OLS_TSV):
            if tsv_path.exists():
                with tsv_path.open(encoding="utf-8") as f:
                    for row in csv.DictReader(f, delimiter="\t"):
                        if row.get("status") == "agree" and row.get("agent_curie"):
                            add_phrase(row.get("text", ""), row["agent_curie"], weight=2)

        lex: dict[tuple[str, ...], str] = {}
        max_len = 1
        for key, ctr in counts.items():
            best_curie = ctr.most_common(1)[0][0]
            lex[key] = best_curie
            if len(key) > max_len:
                max_len = len(key)
        return lex, max_len

    def ground_text(self, norm_text: str) -> set[str]:
        toks = tokenize_words(norm_text)
        n = len(toks)
        curies: set[str] = set()
        i = 0
        while i < n:
            matched_len = 0
            for L in range(min(self.max_phrase_len, n - i), 0, -1):
                span = tuple(toks[i : i + L - 1] + [stem_word(toks[i + L - 1])])
                c = self.phrase_to_curie.get(span)
                if c:
                    curies.add(c)
                    matched_len = L
                    break
            i += max(1, matched_len)
        return curies

    def _load_claims(self) -> list[TextbookClaim]:
        # Load m2 and m3 structured CURIEs as well
        extra_curies: dict[str, set[str]] = collections.defaultdict(set)
        extra_text: dict[str, str] = {}
        for p in sorted(CLAIMS_M2_DIR.glob("*.json")):
            for r in json.loads(p.read_text(encoding="utf-8")):
                m2 = r.get("m2") or {}
                for slot in ("subject", "object", "mediator"):
                    if m2.get(slot):
                        extra_curies[r["id"]].add(m2[slot])
        for p in sorted(CLAIMS_M3_DIR.glob("*.json")):
            for r in json.loads(p.read_text(encoding="utf-8")):
                m3 = r.get("m3") or {}
                for slot in ("subject", "object", "mediator", "unit_quality"):
                    if m3.get(slot):
                        extra_curies[r["id"]].add(m3[slot])
                for v in (m3.get("context") or {}).values():
                    if isinstance(v, str) and ":" in v:
                        extra_curies[r["id"]].add(v)

        # Also read actual emitted Lean text for compiled statements (in case R3 weakened/refined it)
        for d in (R2_LEAN_DIR, R3_LEAN_DIR):
            for p in sorted(d.glob("*.lean")):
                txt = p.read_text(encoding="utf-8")
                for m in re.finditer(r'id := "([^"]+)"\n\s+text := "([^"]+)"', txt):
                    cid, ltxt = m.group(1), m.group(2)
                    ltxt_clean = re.sub(r"\s*\[weakening;[^\]]+\]", "", ltxt)
                    extra_text[cid] = ltxt_clean

        out: list[TextbookClaim] = []
        for p in sorted(CLAIMS_DIR.glob("*.json")):
            chap = p.stem
            for r in json.loads(p.read_text(encoding="utf-8")):
                if r.get("bin") == "not_claim":
                    continue
                cid = r["id"]
                compiled = cid in self.compiled_ids
                claim_txt = extra_text.get(cid) or r.get("claim") or ""
                norm = normalize_bio_text(claim_txt)
                curies = {e["curie"] for e in r.get("entities", []) if e.get("curie")}
                curies |= extra_curies.get(cid, set())
                curies |= self.ground_text(norm)

                # Also include labels of grounded CURIEs in stems so CURIE synonyms reinforce stems
                stems = extract_content_stems(norm)
                out.append(
                    TextbookClaim(
                        claim_id=cid,
                        chapter=chap,
                        text=claim_txt,
                        source=r.get("source") or "",
                        compiled=compiled,
                        curies=curies,
                        stems=stems,
                    )
                )
        return out

    def _compute_idfs(self) -> tuple[dict[str, float], dict[str, float]]:
        n = len(self.claims)
        c_df: collections.Counter[str] = collections.Counter()
        s_df: collections.Counter[str] = collections.Counter()
        for cl in self.claims:
            for c in cl.curies:
                c_df[c] += 1
            for s in cl.stems:
                s_df[s] += 1
        c_idf = {c: math.log((n + 1) / (df + 1)) + 1.0 for c, df in c_df.items()}
        s_idf = {s: math.log((n + 1) / (df + 1)) + 1.0 for s, df in s_df.items()}
        return c_idf, s_idf

    def _expand_specific_isa(self, curies: set[str]) -> set[str]:
        expanded = set(curies)
        for c in curies:
            if c in HUB_CURIES:
                continue
            for p in self.isa_parents.get(c, []):
                if p not in HUB_CURIES and self.curie_idf.get(p, 6.0) >= 4.5:
                    expanded.add(p)
        return expanded

    def match_statement(
        self, row: dict[str, str], compiled_only: bool
    ) -> tuple[str, list[str]]:
        kind = row["kind"]
        topic = row["topic"]
        stmt = row["statement"]

        # Pure maths / generic practical modules have no biological proposition in textbook claims
        if topic.startswith(("6 Mathematical", "8 Practical", "5d Mathematical", "1.1.", "1.2.")):
            return "not covered", []

        norm = normalize_bio_text(stmt)
        s_curies = self.ground_text(norm)
        s_curies_exp = self._expand_specific_isa(s_curies)
        s_stems = extract_content_stems(norm)

        if not s_stems and not s_curies:
            return "not covered", []

        # For topic-embedded skill/practical or maths statements, require an explicit method/formula stem match
        is_skill_or_maths = kind in ("skill/practical", "maths")
        s_method_stems = s_stems & METHOD_STEMS
        if is_skill_or_maths and not s_method_stems:
            return "not covered", []

        # Assign specificity weights to S's concepts
        # Unseen stems (not in OpenStax at all!) get high default IDF = log(N+1)+1 ~ 9.45 so missing concepts penalise recall!
        default_unseen_idf = math.log(len(self.claims) + 1) + 1.0

        scored_matches: list[tuple[float, TextbookClaim, set[str], set[str]]] = []

        for cl in self.claims:
            if compiled_only and not cl.compiled:
                continue
            if not cl.stems and not cl.curies:
                continue

            cl_curies_exp = self._expand_specific_isa(cl.curies)
            shared_curies = s_curies_exp & cl_curies_exp
            shared_specific_curies = {c for c in shared_curies if c not in HUB_CURIES}
            shared_stems = s_stems & cl.stems
            shared_specific_stems = {st for st in shared_stems if st not in HUB_STEMS}

            if is_skill_or_maths:
                if not (shared_stems & s_method_stems):
                    continue

            # Distinct specific concept count check: prevent single generic/accidental term matches
            n_specific = len(shared_specific_curies) + len(shared_specific_stems)
            is_short_exact = len(s_stems) >= 2 and s_stems <= cl.stems
            if n_specific == 0 and not is_short_exact:
                continue

            # Must share at least 2 biological concepts (stems or CURIEs)
            if len(shared_stems) < 2 and len(shared_specific_curies) < 2:
                continue

            # Require at least one genuinely informative shared concept (IDF >= 4.2), unless short exact match
            max_shared_idf = max(
                [self.stem_idf.get(st, 4.0) for st in shared_specific_stems]
                + [self.curie_idf.get(c, 5.0) for c in shared_specific_curies]
                + ([4.5] if is_short_exact else [0.0])
            )
            if max_shared_idf < 4.2:
                continue

            # Compute claim precision: fraction of claim C's biological weight present in statement S
            cl_stem_w = sum(self.stem_idf.get(st, 4.0) for st in cl.stems)
            cl_curie_w = sum(self.curie_idf.get(c, 5.0) for c in cl.curies if c not in HUB_CURIES)
            denom_c = cl_stem_w + 0.7 * cl_curie_w
            if denom_c <= 0:
                continue

            matched_c_stem_w = sum(self.stem_idf.get(st, 4.0) for st in (cl.stems & s_stems))
            matched_c_curie_w = sum(
                self.curie_idf.get(c, 5.0) for c in cl.curies if c not in HUB_CURIES and (c in s_curies_exp or (set(self.isa_parents.get(c, [])) & (s_curies - HUB_CURIES)))
            )
            prec_c = (matched_c_stem_w + 0.7 * matched_c_curie_w) / denom_c

            # Gate out textbook claims whose main proposition is about other entities not mentioned in S
            if prec_c < (0.35 if is_short_exact else 0.50):
                continue

            # Score combines specificity of shared concepts and claim precision
            spec_weight = (
                sum(self.stem_idf.get(st, 4.0) for st in shared_specific_stems)
                + 0.8 * sum(self.curie_idf.get(c, 5.0) for c in shared_specific_curies)
            )
            if is_short_exact:
                spec_weight = max(spec_weight, sum(self.stem_idf.get(st, 4.0) for st in shared_stems))
            if spec_weight < (4.0 if is_short_exact else 5.4):
                continue

            score = spec_weight * prec_c
            scored_matches.append((score, cl, cl.stems & s_stems, shared_specific_curies))

        if not scored_matches:
            return "not covered", []

        scored_matches.sort(key=lambda x: -x[0])

        # Weighted greedy set cover up to 8 claims so multi-clause statements accumulate coverage across complementary claims
        selected: list[TextbookClaim] = []
        covered_stems: set[str] = set()
        covered_curies: set[str] = set()
        remaining = list(scored_matches[:60])
        while remaining and len(selected) < 8:
            if not selected:
                best_idx = 0
            else:
                best_idx = -1
                best_gain = 0.0
                for idx, (sc, cl, m_stems, m_curies) in enumerate(remaining):
                    new_stems = m_stems - covered_stems
                    new_curies = m_curies - covered_curies
                    gain = (
                        sum(self.stem_idf.get(st, 4.0) for st in new_stems)
                        + 0.6 * sum(self.curie_idf.get(c, 5.0) for c in new_curies)
                    ) * (0.5 + 0.5 * (sc / scored_matches[0][0]))
                    if gain > best_gain:
                        best_gain = gain
                        best_idx = idx
                if best_idx == -1 or best_gain < 1.8:
                    break
            sc, cl, m_stems, m_curies = remaining.pop(best_idx)
            selected.append(cl)
            covered_stems |= m_stems
            covered_curies |= m_curies

        # Practical/maths items with only partial background method mention are at most "partly"
        if is_skill_or_maths:
            return "partly", [c.claim_id for c in selected]

        # Compute weighted biological concept recall over S
        s_specific_curies = {c for c in s_curies if c not in HUB_CURIES}

        total_s_w = (
            sum(min(7.0, self.stem_idf.get(st, default_unseen_idf)) for st in s_stems)
            + 0.6 * sum(min(7.0, self.curie_idf.get(c, default_unseen_idf)) for c in s_specific_curies)
        )
        cov_s_w = (
            sum(min(7.0, self.stem_idf.get(st, default_unseen_idf)) for st in covered_stems)
            + 0.6 * sum(min(7.0, self.curie_idf.get(c, default_unseen_idf)) for c in (s_specific_curies & self._expand_specific_isa(covered_curies)))
        )
        recall = cov_s_w / total_s_w if total_s_w > 0 else 0.0
        best_score = scored_matches[0][0]

        if recall >= 0.56 and (best_score >= 6.2 or (recall >= 0.90 and len(s_stems) <= 3 and best_score >= 2.8)):
            return "covered", [c.claim_id for c in selected]
        elif recall >= 0.26 and best_score >= 5.8:
            return "partly", [c.claim_id for c in selected]
        else:
            return "not covered", []


def run_mapping(
    spec_path: pathlib.Path = SPEC_TSV,
    verbatim_path: pathlib.Path = VERBATIM_TSV,
    out_path: pathlib.Path = OUT_MAPPING_TSV,
) -> list[dict[str, str]]:
    if not verbatim_path.exists():
        raise SystemExit(
            f"Missing {verbatim_path}. Download the PDFs (data/alevel/README.md), then run "
            "scripts/alevel/extract_spec.py."
        )
    matcher = GroundingMatcher()
    spec_rows = list(csv.DictReader(spec_path.open(encoding="utf-8"), delimiter="\t"))
    verbatim_rows = list(csv.DictReader(verbatim_path.open(encoding="utf-8"), delimiter="\t"))
    results: list[dict[str, str]] = []

    rank = {"not covered": 0, "partly": 1, "covered": 2}
    for s, r in zip(spec_rows, verbatim_rows, strict=True):
        assert (s["board"], s["spec_id"]) == (r["board"], r["spec_id"]), "spec.tsv and spec_verbatim.tsv out of step"
        digest = hashlib.sha256(r["statement"].encode("utf-8")).hexdigest()
        assert s["statement_sha256"] == digest, f"Statement changed for {r['board']} {r['spec_id']}: rerun extract_spec.py"
        lean_status, lean_ids = matcher.match_statement(r, compiled_only=True)
        all_status, all_ids = matcher.match_statement(r, compiled_only=False)
        if rank[all_status] < rank[lean_status]:
            all_status = lean_status
            all_ids = lean_ids + [x for x in all_ids if x not in lean_ids]
        results.append(
            {
                "board": s["board"],
                "spec_id": s["spec_id"],
                "topic": s["topic"],
                "kind": s["kind"],
                "status": lean_status,
                "matching_claim_ids": ";".join(lean_ids),
                "all_textbook_status": all_status,
                "all_textbook_claim_ids": ";".join(all_ids),
                "paraphrase": s["paraphrase"],
            }
        )

    out_path.parent.mkdir(parents=True, exist_ok=True)
    with out_path.open("w", encoding="utf-8", newline="") as f:
        w = csv.DictWriter(
            f,
            fieldnames=[
                "board",
                "spec_id",
                "topic",
                "kind",
                "status",
                "matching_claim_ids",
                "all_textbook_status",
                "all_textbook_claim_ids",
                "paraphrase",
            ],
            delimiter="\t",
            lineterminator="\n",
        )
        w.writeheader()
        w.writerows(results)
    return results


def main() -> None:
    results = run_mapping()
    for label, col in (("Compiled Lean (R2+R3)", "status"), ("All OpenStax (4,695)", "all_textbook_status")):
        print(f"=== {label} ===")
        for b in ("ALL", "AQA", "OCR"):
            sub = results if b == "ALL" else [r for r in results if r["board"] == b]
            ctr = collections.Counter(r[col] for r in sub)
            n = len(sub)
            print(
                f"  {b:3s} (n={n:3d}): covered={ctr['covered']:3d} ({100*ctr['covered']/n:5.1f}%), "
                f"partly={ctr['partly']:3d} ({100*ctr['partly']/n:5.1f}%), "
                f"not covered={ctr['not covered']:3d} ({100*ctr['not covered']/n:5.1f}%)"
            )


if __name__ == "__main__":
    main()
