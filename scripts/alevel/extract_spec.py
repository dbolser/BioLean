"""Extract assessable learning outcomes and content statements from AQA (7402) and OCR A (H420) PDFs.

The boards' wording is copyright and stays out of git. The exact text goes to the ignored
`data/alevel/source/spec_verbatim.tsv`; the committed `data/alevel/spec.tsv` holds ids, our own
topic titles and paraphrases, and a SHA-256 of each exact statement so drift can be detected.
Paraphrases are hand-written: a rerun keeps each one while its statement's hash is unchanged and
blanks it (with a warning) when the board's text changes.

Usage:
    uv run python scripts/alevel/extract_spec.py
"""
from __future__ import annotations

import csv
import hashlib
import pathlib
import re
import subprocess
import sys
import xml.etree.ElementTree as ET
from dataclasses import dataclass

ROOT = pathlib.Path(__file__).resolve().parents[2]
DEFAULT_AQA_PDF = ROOT / "data/alevel/source/aqa-7402-specification.pdf"
DEFAULT_OCR_PDF = ROOT / "data/alevel/source/ocr-h420-specification.pdf"
DEFAULT_OUT_TSV = ROOT / "data/alevel/spec.tsv"
DEFAULT_VERBATIM_TSV = ROOT / "data/alevel/source/spec_verbatim.tsv"

VERBATIM_COLUMNS = ["board", "spec_id", "topic", "statement", "kind"]
SPEC_COLUMNS = ["board", "spec_id", "topic", "kind", "statement_sha256", "paraphrase"]

VALID_KINDS = ("fact", "process", "quantity", "skill/practical", "maths")


@dataclass(frozen=True)
class SpecRow:
    board: str
    spec_id: str
    topic: str
    statement: str
    kind: str


@dataclass
class TextFrag:
    top: int
    left: int
    width: int
    height: int
    text: str


@dataclass
class VisualLine:
    top: int
    left: int
    height: int
    text: str


def parse_pdf_xml(pdf_path: pathlib.Path) -> ET.Element:
    if not pdf_path.exists():
        raise FileNotFoundError(
            f"Missing PDF: {pdf_path}. See data/alevel/README.md for download instructions."
        )
    raw = subprocess.check_output(
        ["pdftohtml", "-xml", "-stdout", "-i", "-q", str(pdf_path)],
        text=True,
    )
    raw = re.sub(r"[\x00-\x08\x0b\x0c\x0e-\x1f]", "", raw)
    return ET.fromstring(raw)


def clean_whitespace(s: str) -> str:
    s = s.replace("\u00a0", " ")
    s = re.sub(r"\s+", " ", s).strip()
    # Clean PDF space-before-punctuation quirks (e.g. "( d )" -> "(d)", "Homo sapiens ." -> "Homo sapiens.")
    s = re.sub(r"\(\s+([A-Za-z0-9χ]+)\s*\)", r"(\1)", s)
    s = re.sub(r"\(\s+", "(", s)
    s = re.sub(r"\s+\)", ")", s)
    s = re.sub(r"\s+([.,;:])", r"\1", s)
    s = re.sub(r"([a-z])-\s+([a-z])", r"\1-\2", s)
    s = s.replace("N PP", "NPP")
    return s


def build_visual_lines(frags: list[TextFrag], y_tol: int = 8) -> list[VisualLine]:
    if not frags:
        return []
    frags_sorted = sorted(frags, key=lambda f: (f.top, f.left))
    groups: list[list[TextFrag]] = []
    for f in frags_sorted:
        if not f.text.strip():
            continue
        placed = False
        # Attach to closest existing line within y_tol
        for g in reversed(groups[-4:]):
            ref_top = g[0].top
            if abs(f.top - ref_top) <= y_tol:
                g.append(f)
                placed = True
                break
        if not placed:
            groups.append([f])

    lines: list[VisualLine] = []
    for g in groups:
        g.sort(key=lambda x: x.left)
        parts: list[str] = []
        prev_right: int | None = None
        for item in g:
            t = item.text
            if prev_right is not None:
                gap = item.left - prev_right
                if gap > 2 and not (parts[-1].endswith(" ") or t.startswith(" ")):
                    parts.append(" ")
            parts.append(t)
            prev_right = item.left + item.width
        joined = clean_whitespace("".join(parts))
        if joined:
            lines.append(
                VisualLine(
                    top=min(x.top for x in g),
                    left=g[0].left,
                    height=max(x.height for x in g),
                    text=joined,
                )
            )
    lines.sort(key=lambda ln: (ln.top, ln.left))
    return lines


def strip_alevel_tag(title: str) -> str:
    return clean_whitespace(re.sub(r"\s*\(A-level only\)\s*$", "", title, flags=re.I))


def classify_kind(statement: str, section_kind_override: str | None = None) -> str:
    if section_kind_override:
        return section_kind_override

    low = statement.lower()
    # Lead-in stripped for cleaner inspection
    core = re.sub(r"^students should be able to:\s*•?\s*", "", low).strip()
    # For OCR statements with " — ", focus primary classification on the learning outcome before " — "
    head = core.split(" — ", 1)[0]

    # 1. Explicit practical / experimental / apparatus / qualitative lab test / data-evaluation skills
    practical_patterns = [
        r"^required practical \d+",
        r"\bpractical investigations?\b",
        r"\bdissection\b",
        r"\bmicroscope slides?\b",
        r"\blight microscopy\b",
        r"\buse of microscopy\b",
        r"\bdifferential staining\b",
        r"\bstaining in light microscopy\b",
        r"\bdrawings and annotated diagrams\b",
        r"\bexamination and drawing\b",
        r"\bphotomicrographs\b",
        r"\bqualitative tests?\b",
        r"\bbenedict['’]s\b",
        r"\bbiuret test\b",
        r"\bemulsion test\b",
        r"\biodine/potassium iodide\b",
        r"\bresults of the following chemical tests\b",
        r"\bquantitative methods to determine the concentration\b",
        r"\bcolorimetry\b",
        r"\bchromatography\b",
        r"\belectrophoresis\b",
        r"\bcell fractionation and ultracentrifugation\b",
        r"\baseptic techniques\b",
        r"\bhow to culture microorganisms\b",
        r"\bsampling and recording methods\b",
        r"\bhow sampling is used\b",
        r"\brandomly placed quadrats\b",
        r"\bchoice chamber\b",
        r"\bpotometer\b",
        r"\brespirometer\b",
        r"\bbiosensors?\b",
        r"\brecognise, from diagrams\b",
        r"\brecognise the stages of\b",
        r"\binterpret (data|information|the results|electrocardiogram)\b",
        r"\buse and interpretation of electrocardiogram\b",
        r"\bevaluate (the work|data|evidence|appropriate data|information|the ethical|the use|the positions|methodology)\b",
        r"\barguments for and against\b",
        r"\bethical (considerations|issues)\b",
        r"\bdiscuss ethical\b",
        r"\bbalance the humanitarian\b",
        r"\bpredict the results of\b.*\bcrosses\b",
        r"\buse of labelled (dna )?probes\b",
        r"\belisa test\b",
        r"\bhow to take plant cuttings\b",
    ]
    for pat in practical_patterns:
        if re.search(pat, head):
            return "skill/practical"

    # 2. Explicit mathematical / statistical calculation or formula manipulation
    maths_patterns = [
        r"\bmagnification formula\b",
        r"magnification\s*=\s*size of image",
        r"actual size\s*=\s*size of image",
        r"\bchi-squared\b",
        r"\bhardy[–-]weinberg\b",
        r"\bsimpson['’]s index\b",
        r"\bindex of diversity \(d\) from the formula\b",
        r"\bcalculate the mitotic index\b",
        r"\buse given data to calculate\b",
        r"\bcalculate allele, genotype and phenotype frequencies\b",
        r"\bstatistical test\b",
        r"\bstandard deviation\b",
        r"\blogarithmic\b",
        r"\bcorrelation coefficient\b",
        r"\bspearman\b",
        r"\bstudent['’]s t-test\b",
    ]
    for pat in maths_patterns:
        if re.search(pat, core):
            return "maths"

    # 3. Biological quantities, stoichiometry, energy budgets, ratios, rates, water potential, concentrations
    quantity_patterns = [
        r"\bsurface area to volume ratio\b",
        r"\bwater potential\b",
        r"\brespiratory quotient\b",
        r"\bnet primary production\b",
        r"\bgross primary production\b",
        r"\bnet production of consumers\b",
        r"\bprimary and secondary productivity\b",
        r"\bbiomass can be measured\b",
        r"\bbiomass transfers through ecosystems\b",
        r"\brelative energy values\b",
        r"\boxygen dissociation curve\b",
        r"\boxyhaemoglobin dissociation curve\b",
        r"\bpartial pressure\b",
        r"\bstandard growth curve\b",
        r"\bcarrying capacity\b",
        r"\bpopulation size\b",
        r"\bsize of a population can be estimated\b",
        r"\bhow to measure species richness\b",
        r"\bhow the distribution and abundance of organisms .* can be measured\b",
        r"\btemperature coefficient\b|\bq10\b",
        r"\bdiploid\b.*\bhaploid\b|\bhaploid\b.*\bdiploid\b|\b2n\b",
        r"\bmuch smaller than eukaryotic\b",
        r"\ballele frequenc(y|ies)\b",
        r"\bspecies richness\b",
    ]
    for pat in quantity_patterns:
        if re.search(pat, head):
            return "quantity"

    # 4. Dynamic biological processes, mechanisms, reactions, regulation, transport, division, evolution
    process_patterns = [
        r"\breaction(s)?\b",
        r"\bcondensation\b",
        r"\bhydrolysis\b",
        r"\bsynthesis\b",
        r"\bbreakdown\b",
        r"\bcatalys(e|ed|es|ing)\b",
        r"\blowers the activation energy\b",
        r"\binhibitors?\b",
        r"\benzyme activity\b",
        r"\breplication\b",
        r"\btranscription\b",
        r"\btranslation\b",
        r"\bsplicing\b",
        r"\bmitosis\b",
        r"\bmeiosis\b",
        r"\bbinary fission\b",
        r"\bcell cycle\b",
        r"\bcell division\b",
        r"\bdiffusion\b",
        r"\bosmosis\b",
        r"\bactive transport\b",
        r"\bco-transport\b",
        r"\bendocytosis\b|\bexocytosis\b",
        r"\bmovement (?:of molecules )?across membranes\b",
        r"\bmuscular contraction\b",
        r"\bphagocytosis\b|\bphagocytes\b",
        r"\bimmune response(s)?\b",
        r"\bclonal selection\b",
        r"\bvaccination\b",
        r"\baction of (opsonins|antibodies|endopeptidases|amilases|lipase)\b",
        r"\bhow hiv\b",
        r"\bgas exchange\b",
        r"\bventilation\b",
        r"\bdigestion\b",
        r"\babsorption\b",
        r"\bmass transport\b",
        r"\btransport of (oxygen|water|organic|assimilates)\b",
        r"\btranspiration\b",
        r"\btranslocation\b",
        r"\bcardiac cycle\b",
        r"\bheart action is initiated\b|\bmyogenic\b|\bcontrol of heart rate\b",
        r"\bformation of tissue fluid\b",
        r"\bphotosynthesis\b",
        r"\blight-dependent\b|\blight-independent\b|\bcalvin cycle\b|\bphotophosphorylation\b",
        r"\brespiration\b",
        r"\bglycolysis\b|\blink reaction\b|\bkrebs cycle\b|\boxidative phosphorylation\b|\bchemiosmotic\b",
        r"\bnutrient(s)? (cycles|are recycled)\b|\brecycling within ecosystems\b|\bnitrogen cycle\b|\bcarbon cycle\b",
        r"\beutrophication\b",
        r"\btropisms?\b|\btaxis\b|\bkinesis\b|\breflex\b",
        r"\bresting potential\b|\baction potential\b|\bsynaptic transmission\b|\btransmission .* impulse\b",
        r"\bsliding filament\b|\bmuscle contraction\b",
        r"\bhomeostasis\b|\bnegative feedback\b|\bpositive feedback\b",
        r"\bthermeregulation\b|\bcontrol of body temperature\b|\bectotherms\b|\bendotherms\b",
        r"\bblood glucose\b|\binsulin\b|\bglucagon\b|\badrenaline\b",
        r"\bosmoregulation\b|\bultrafiltration\b|\bselective reabsorption\b|\bnephron\b|\bexcretion\b",
        r"\bnatural selection\b|\bspeciation\b|\bevolution\b|\bgenetic drift\b|\bisolating mechanisms\b|\bartificial selection\b",
        r"\bsuccession\b|\bconservation\b",
        r"\bmutation(s)?\b",
        r"\bepigenetic\b|\bmethylation\b|\brna interference\b|\bcontrol of gene expression\b|\blac operon\b",
        r"\bapoptosis\b",
        r"\btumours?\b|\bcancers?\b",
        r"\brecombinant dna\b|\bpolymerase chain reaction\b|\bgene therapy\b|\bgenetic fingerprinting\b|\bdna profiling\b|\bsequencing\b|\bcloning\b|\bbiotechnology\b",
        r"\btransmission of .* pathogens\b|\bdefences against pathogens\b|\bblood clotting\b",
        r"\bproduction and secretion of proteins\b",
    ]
    for pat in process_patterns:
        if re.search(pat, head):
            return "process"

    return "fact"


# ---------------------------------------------------------------------------
# AQA 7402 extraction
# ---------------------------------------------------------------------------


def _preprocess_aqa_page_frags(pno: int, frags: list[TextFrag]) -> list[TextFrag]:
    """Rewrite stacked two-line fractions in AQA Content column before visual line grouping."""
    out: list[TextFrag] = []
    skip_ids: set[int] = set()

    # Detect p22 magnification fraction, p23 actual size fraction, p36 Simpson d fraction
    if pno == 22:
        for i, f in enumerate(frags):
            if f.left < 580 and 790 <= f.top <= 820 and f.text.strip() in ("size of image", "size of real object"):
                skip_ids.add(i)
            elif f.left < 580 and 795 <= f.top <= 806 and "magnification" in f.text:
                out.append(
                    TextFrag(
                        f.top,
                        f.left,
                        f.width,
                        f.height,
                        "Use of the formula: magnification = size of image / size of real object",
                    )
                )
                skip_ids.add(i)
    elif pno == 23:
        replaced = False
        for i, f in enumerate(frags):
            if f.left < 580 and 1060 <= f.top <= 1090:
                skip_ids.add(i)
                if not replaced:
                    out.append(
                        TextFrag(
                            1070,
                            90,
                            350,
                            18,
                            "Actual size = size of image / magnification",
                        )
                    )
                    replaced = True
    elif pno == 36:
        replaced = False
        for i, f in enumerate(frags):
            if f.left < 580 and 952 <= f.top <= 985:
                skip_ids.add(i)
                if not replaced:
                    out.append(
                        TextFrag(
                            963,
                            90,
                            250,
                            18,
                            "d = N(N − 1) / Σn(n − 1)",
                        )
                    )
                    replaced = True

    for i, f in enumerate(frags):
        if i not in skip_ids:
            out.append(f)
    return out


def extract_aqa(pdf_path: pathlib.Path = DEFAULT_AQA_PDF) -> list[SpecRow]:
    root = parse_pdf_xml(pdf_path)
    rows: list[SpecRow] = []

    current_topic_3digit = ""
    current_section = ""
    in_content = False
    pending_heading_wrap = False

    # Collect raw lines per section across pages 11..58
    section_lines: list[tuple[str, str, VisualLine]] = []  # (section_id, topic_3digit, line)
    topic_titles: dict[str, str] = {}

    for page in root.findall("page"):
        pno = int(page.attrib["number"])
        if not (11 <= pno <= 58):
            continue
        frags = [
            TextFrag(
                top=int(t.attrib["top"]),
                left=int(t.attrib["left"]),
                width=int(t.attrib["width"]),
                height=int(t.attrib["height"]),
                text="".join(t.itertext()),
            )
            for t in page.findall("text")
            if 80 <= int(t.attrib["top"]) <= 1180 and int(t.attrib["left"]) < 580
        ]
        frags = _preprocess_aqa_page_frags(pno, frags)
        lines = build_visual_lines(frags)

        in_content = False
        pending_heading_wrap = False
        last_heading_code = ""

        for ln in lines:
            m_head = re.match(r"^(3(?:\.\d+){1,3})\s+(.*)$", ln.text)
            if ln.left == 85 and m_head:
                code, rest = m_head.group(1), strip_alevel_tag(m_head.group(2))
                in_content = False
                current_section = code
                last_heading_code = code
                pending_heading_wrap = True
                topic_titles[code] = rest
                parts = code.split(".")
                if len(parts) >= 3:
                    t3 = ".".join(parts[:3])
                    if t3 in topic_titles:
                        current_topic_3digit = f"{t3} {topic_titles[t3]}"
                    else:
                        current_topic_3digit = f"{code} {rest}"
                continue

            if pending_heading_wrap and ln.left == 85 and not in_content:
                # Wrapped second line of a 3.x.y heading (e.g. p34 "meiosis", p43 "response (A-level only)")
                # Only treat as heading wrap if font height >= 20 or close to heading top
                if ln.height >= 20:
                    extra = ln.text.strip()
                    if extra:
                        topic_titles[last_heading_code] = strip_alevel_tag(
                            f"{topic_titles[last_heading_code]} {extra}"
                        )
                    parts = last_heading_code.split(".")
                    if len(parts) == 3:
                        current_topic_3digit = f"{last_heading_code} {topic_titles[last_heading_code]}"
                    elif len(parts) == 4:
                        t3 = ".".join(parts[:3])
                        current_topic_3digit = f"{t3} {topic_titles.get(t3, topic_titles[last_heading_code])}"
                    continue
                else:
                    pending_heading_wrap = False

            if ln.left == 90 and ln.text == "Content":
                in_content = True
                pending_heading_wrap = False
                continue

            if in_content and current_section:
                section_lines.append((current_section, current_topic_3digit, ln))

    # Group section_lines into logical paragraphs and bullets per section
    by_sec: list[tuple[str, str, list[VisualLine]]] = []
    for sec, top3, ln in section_lines:
        if not by_sec or by_sec[-1][0] != sec:
            by_sec.append((sec, top3, [ln]))
        else:
            by_sec[-1][2].append(ln)

    for sec, top3, lns in by_sec:
        blocks: list[tuple[str, str]] = []  # (block_kind: 'para' | 'bullet', text)
        cur_kind: str | None = None
        cur_parts: list[str] = []
        prev_top: int | None = None

        def flush() -> None:
            nonlocal cur_kind, cur_parts
            if cur_kind and cur_parts:
                blocks.append((cur_kind, clean_whitespace(" ".join(cur_parts))))
            cur_kind = None
            cur_parts = []

        for ln in lns:
            txt = ln.text
            is_bullet_start = txt.startswith("•")
            gap = (ln.top - prev_top) if (prev_top is not None and ln.top >= prev_top) else 999

            if is_bullet_start:
                flush()
                cur_kind = "bullet"
                cur_parts = [txt]
            elif cur_kind == "bullet" and ln.left >= 120 and gap <= 28:
                cur_parts.append(txt)
            elif cur_kind == "para":
                # Check if continuation of same paragraph or formula continuation
                prev_text = clean_whitespace(" ".join(cur_parts))
                is_formula_cont = bool(
                    re.match(r"^(where|and|ie|Actual size\s*=|d\s*=|N\s*=|p2\s*\+)\b", txt)
                    or prev_text.endswith(("formula", "formula:", "calculated as:", "equation:", "account,"))
                )
                if (gap <= 24 and ln.left <= 105) or is_formula_cont:
                    cur_parts.append(txt)
                else:
                    flush()
                    cur_kind = "para"
                    cur_parts = [txt]
            else:
                flush()
                cur_kind = "para"
                cur_parts = [txt]
            prev_top = ln.top
        flush()

        # Combine colon-stems with subsequent bullets
        statements_in_sec: list[str] = []
        i = 0
        while i < len(blocks):
            bkind, btxt = blocks[i]
            if bkind == "para" and re.match(r"^Meiosis is covered in section\b", btxt, flags=re.I):
                i += 1
                continue
            if bkind == "para" and btxt.endswith(":") and i + 1 < len(blocks) and blocks[i + 1][0] == "bullet":
                bullets: list[str] = []
                j = i + 1
                while j < len(blocks) and blocks[j][0] == "bullet":
                    bullets.append(blocks[j][1])
                    j += 1
                if re.match(r"^Students should be able to:$", btxt, flags=re.I):
                    for b in bullets:
                        statements_in_sec.append(f"{btxt} {b}")
                else:
                    statements_in_sec.append(clean_whitespace(f"{btxt} {' '.join(bullets)}"))
                i = j
            elif bkind == "para" and btxt.endswith("as:") and i + 1 < len(blocks) and blocks[i + 1][1].startswith("where "):
                statements_in_sec.append(clean_whitespace(f"{btxt} {blocks[i + 1][1]}"))
                i += 2
            else:
                # Attach pure negative scope caveats ("Details of ... are not required.") to the preceding statement
                if (
                    statements_in_sec
                    and bkind == "para"
                    and re.search(r"\bnot (?:be )?(?:required|tested)\b", btxt, flags=re.I)
                    and btxt.count(".") <= 1
                    and re.match(r"^\(?(?:Details|Recall|Knowledge|Students|The names)\b", btxt)
                ):
                    statements_in_sec[-1] = clean_whitespace(f"{statements_in_sec[-1]} {btxt}")
                else:
                    statements_in_sec.append(btxt)
                i += 1

        ord_idx = 0
        for st in statements_in_sec:
            m_rp = re.match(r"^Required practical (\d+):", st)
            if m_rp:
                rp_id = f"RP {m_rp.group(1)}"
                rows.append(
                    SpecRow(
                        board="AQA",
                        spec_id=rp_id,
                        topic=top3,
                        statement=st,
                        kind="skill/practical",
                    )
                )
            else:
                ord_idx += 1
                sid = f"{sec}-{ord_idx}"
                rows.append(
                    SpecRow(
                        board="AQA",
                        spec_id=sid,
                        topic=top3,
                        statement=st,
                        kind=classify_kind(st),
                    )
                )

    # Section 6: Mathematical requirements (pages 67..72), left column (left < 420)
    ms_items: list[tuple[str, list[str]]] = []
    for page in root.findall("page"):
        pno = int(page.attrib["number"])
        if not (67 <= pno <= 72):
            continue
        frags = [
            TextFrag(
                top=int(t.attrib["top"]),
                left=int(t.attrib["left"]),
                width=int(t.attrib["width"]),
                height=int(t.attrib["height"]),
                text="".join(t.itertext()),
            )
            for t in page.findall("text")
            if 100 <= int(t.attrib["top"]) <= 1180 and int(t.attrib["left"]) < 420
        ]
        for ln in build_visual_lines(frags):
            m_ms = re.match(r"^(MS\s+\d+\.\d+)\s*(.*)$", ln.text)
            if m_ms:
                ms_code = clean_whitespace(m_ms.group(1))
                rest = m_ms.group(2).strip()
                ms_items.append((ms_code, [rest] if rest else []))
            elif ms_items and ln.left >= 140 and ln.text != "Mathematical skills":
                ms_items[-1][1].append(ln.text)

    for ms_code, parts in ms_items:
        st = clean_whitespace(" ".join(parts))
        rows.append(
            SpecRow(
                board="AQA",
                spec_id=ms_code,
                topic="6 Mathematical requirements",
                statement=st,
                kind="maths",
            )
        )

    # Section 8.1 (AT a..l, pages 77..78) & 8.3 (PS 1.1..4.1, pages 79..80)
    at_items: list[tuple[str, list[str]]] = []
    ps_items: list[tuple[str, list[str]]] = []
    in_8_1 = False
    in_8_3 = False
    for page in root.findall("page"):
        pno = int(page.attrib["number"])
        if not (77 <= pno <= 80):
            continue
        frags = [
            TextFrag(
                top=int(t.attrib["top"]),
                left=int(t.attrib["left"]),
                width=int(t.attrib["width"]),
                height=int(t.attrib["height"]),
                text="".join(t.itertext()),
            )
            for t in page.findall("text")
            if 100 <= int(t.attrib["top"]) <= 1180
        ]
        for ln in build_visual_lines(frags):
            if ln.text.startswith("8.1 "):
                in_8_1, in_8_3 = True, False
                continue
            if ln.text.startswith("8.2 "):
                in_8_1, in_8_3 = False, False
                continue
            if ln.text.startswith("8.3 "):
                in_8_1, in_8_3 = False, True
                continue
            if ln.text.startswith("8.4 "):
                in_8_1, in_8_3 = False, False
                continue

            if in_8_1:
                m_at = re.match(r"^(AT\s+[a-l])\s+(.*)$", ln.text)
                if m_at:
                    at_items.append((clean_whitespace(m_at.group(1)), [m_at.group(2)]))
                elif at_items and ln.left >= 140 and ln.text != "Apparatus and techniques":
                    at_items[-1][1].append(ln.text)
            elif in_8_3:
                if re.match(r"^8\.3\.\d+\b", ln.text) or ln.text == "Practical skill":
                    continue
                m_ps = re.match(r"^(PS\s+\d+\.\d+)\s+(.*)$", ln.text)
                if m_ps:
                    ps_items.append((clean_whitespace(m_ps.group(1)), [m_ps.group(2)]))
                elif ps_items and ln.left >= 200:
                    ps_items[-1][1].append(ln.text)

    for code, parts in at_items + ps_items:
        rows.append(
            SpecRow(
                board="AQA",
                spec_id=code,
                topic="8 Practical assessment",
                statement=clean_whitespace(" ".join(parts)),
                kind="skill/practical",
            )
        )

    return rows


# ---------------------------------------------------------------------------
# OCR A H420 extraction
# ---------------------------------------------------------------------------

_OCR_REF_LINE_RE = re.compile(
    r"^(?:(?:M\d+\.\d+|HSW\d+|PAG\d+)[,.\s]*)+$"
)


def _clean_ocr_guidance_lines(lines: list[str]) -> str:
    kept: list[str] = []
    for raw in lines:
        s = clean_whitespace(raw)
        if not s:
            continue
        if _OCR_REF_LINE_RE.match(s):
            continue
        if s in ("Additional guidance", "Where appropriate, this section should include", "diagrams to represent molecular structure and", "bonding."):
            continue
        # Fix custom math font artefacts in OCR PDF Additional guidance
        s = s.replace(" # ", " × ")
        if re.match(r"^D\s*=\s*1\s*-", s) or "JK" in s or "NO" in s:
            if "JK" in s or "NO" in s or s in ("L LN P P", "n"):
                continue
        kept.append(s)
    joined = clean_whitespace(" ".join(kept))
    # Normalise multi-line stacked formulas in OCR Additional guidance
    joined = re.sub(r"size of image\s+magnification\s*=\s*size of real object", "magnification = size of image / size of real object", joined)
    joined = re.sub(r"R values\.\s*f\s+distance moved by the solute\s+R\s*=\s*f\s+distance moved by the solvent", "Rf values. Rf = distance moved by the solute / distance moved by the solvent", joined)
    joined = re.sub(r"distance moved by the solute\s+Rf\s*=\s*distance moved by the solvent", "Rf = distance moved by the solute / distance moved by the solvent", joined)
    joined = re.sub(r"R2\s+Q10\s*=\s*R1", "Q10 = R2 / R1", joined)
    joined = re.sub(r"surface area\s+ratio\s*=\s*volume", "ratio = surface area / volume", joined)
    joined = re.sub(r"CO\s*2?\s*produced\s+RQ\s*=\s*O\s*2?\s*consumed(?:\s*2)?", "RQ = CO2 produced / O2 consumed", joined)
    joined = re.sub(r"biomass transferred\s+efficiency\s*=\s*×\s*100\s+biomass intake", "efficiency = (biomass transferred / biomass intake) × 100", joined)
    joined = re.sub(r"_fo\s*-\s*fei\s*\|\s*=/\s*fe", "χ² = Σ((fo - fe)² / fe)", joined)
    joined = re.sub(r"N\s+N=\s*×\s*2n\s*0", "N = N0 × 2^n", joined)
    return joined


def extract_ocr(pdf_path: pathlib.Path = DEFAULT_OCR_PDF) -> list[SpecRow]:
    root = parse_pdf_xml(pdf_path)
    rows: list[SpecRow] = []

    current_sec = ""
    current_topic = ""
    in_table = False

    # Each entry: [spec_id, topic, left_lines, guidance_timed_lines, sub_items]
    # sub_items: list of [roman, start_top, lines]
    @dataclass
    class OcrOutcome:
        sec: str
        letter: str
        topic: str
        page_start: int
        top_start: int
        left_lines: list[tuple[int, int, str]]  # (pno, top, text)
        right_lines: list[tuple[int, int, str]]  # (pno, top, text)

    outcomes: list[OcrOutcome] = []

    BoilerplateLeft = {
        "Learning outcomes",
        "Learners should be able to demonstrate and",
        "apply their knowledge and understanding of:",
        "Practical work carried out throughout the course",
        "will enable learners to develop the following",
        "skills:",
        "Through use of the apparatus and techniques",
        "listed below, and a minimum of 12 assessed",
        "practicals (see Section 5f), learners should be",
        "able to demonstrate all of the practical skills",
        "listed within 1.2.1 and CPAC (Section 5f, Table 2)",
        "as exemplified through:",
        "Independent thinking",
        "Use and application of scientific methods and practices",
        "Research and referencing",
        "Instruments and equipment",
    }

    for page in root.findall("page"):
        pno = int(page.attrib["number"])
        if not (14 <= pno <= 57):
            continue
        frags = [
            TextFrag(
                top=int(t.attrib["top"]),
                left=int(t.attrib["left"]),
                width=int(t.attrib["width"]),
                height=int(t.attrib["height"]),
                text="".join(t.itertext()),
            )
            for t in page.findall("text")
            if 120 <= int(t.attrib["top"]) <= 1180 and 50 <= int(t.attrib["left"]) <= 840
        ]
        lines = build_visual_lines(frags, y_tol=7)

        # Notice in OCR, left and right columns share y coordinates, so build_visual_lines MUST split columns first!
        left_frags = [f for f in frags if f.left < 442]
        right_frags = [f for f in frags if f.left >= 442]
        left_lines = build_visual_lines(left_frags, y_tol=7)
        right_lines = build_visual_lines(right_frags, y_tol=7)

        events: list[tuple[int, str, VisualLine]] = (
            [(ln.top, "L", ln) for ln in left_lines]
            + [(ln.top, "R", ln) for ln in right_lines]
        )
        events.sort(key=lambda e: (e[0], 0 if e[1] == "L" else 1))

        for top, side, ln in events:
            txt = ln.text
            if side == "L":
                if re.match(r"^(?:Module\s+\d+:|2d\.\s)", txt):
                    in_table = False
                    current_sec = ""
                    continue
                m_sec3 = re.match(r"^([1-6]\.\d+\.\d+)\s+(.*)$", txt)
                if ln.left <= 75 and m_sec3:
                    current_sec = m_sec3.group(1)
                    current_topic = f"{current_sec} {m_sec3.group(2)}"
                    in_table = False
                    continue
                m_sec2 = re.match(r"^([1-6]\.\d+)\s+(.*)$", txt)
                if ln.left <= 75 and m_sec2:
                    in_table = False
                    continue
                if txt == "Learning outcomes":
                    in_table = True
                    continue
                if not in_table or not current_sec:
                    continue
                if txt in BoilerplateLeft:
                    continue

                m_let = re.match(r"^\(([a-z])\)\s*(.*)$", txt)
                if ln.left <= 75 and m_let:
                    letter, rest = m_let.group(1), m_let.group(2).strip()
                    outcomes.append(
                        OcrOutcome(
                            sec=current_sec,
                            letter=letter,
                            topic=current_topic,
                            page_start=pno,
                            top_start=top,
                            left_lines=[(pno, top, rest)] if rest else [],
                            right_lines=[],
                        )
                    )
                elif outcomes and outcomes[-1].sec == current_sec:
                    outcomes[-1].left_lines.append((pno, top, txt))
            else:
                if in_table and outcomes and outcomes[-1].sec == current_sec:
                    outcomes[-1].right_lines.append((pno, top, txt))

    for oc in outcomes:
        sec_override = "skill/practical" if oc.sec.startswith("1.") else None
        # Check if left_lines split into (i), (ii), ...
        subs: list[tuple[str, int, int, list[str]]] = []  # (roman, pno, top, texts)
        preamble: list[str] = []
        for pno, top, txt in oc.left_lines:
            m_rom = re.match(r"^\((i{1,3}|iv)\)\s*(.*)$", txt)
            if m_rom:
                rom, rest = m_rom.group(1), m_rom.group(2).strip()
                subs.append((rom, pno, top, [rest] if rest else []))
            elif subs:
                subs[-1][3].append(txt)
            else:
                preamble.append(txt)

        if not subs:
            left_text = clean_whitespace(" ".join(preamble))
            right_text = _clean_ocr_guidance_lines([t for _, _, t in oc.right_lines])
            full = f"{left_text} — {right_text}" if right_text else left_text
            sid = f"{oc.sec}({oc.letter})"
            rows.append(
                SpecRow(
                    board="OCR",
                    spec_id=sid,
                    topic=oc.topic,
                    statement=full,
                    kind=classify_kind(full, sec_override),
                )
            )
        else:
            # Group right_lines into whole paragraphs so wrapped paragraphs never get sliced mid-sentence across (i)/(ii)
            right_paras: list[tuple[int, int, list[str]]] = []  # (start_pno, start_top, lines)
            prev_rp: tuple[int, int] | None = None
            for rpno, rtop, t in oc.right_lines:
                if _OCR_REF_LINE_RE.match(clean_whitespace(t)):
                    continue
                is_new_para = (
                    prev_rp is None
                    or rpno != prev_rp[0]
                    or (rtop - prev_rp[1]) >= 26
                    or bool(re.match(r"^(?:To include|With reference|Learners|An opportunity|The formula|The equations)\b", t))
                )
                if is_new_para:
                    right_paras.append((rpno, rtop, [t]))
                else:
                    right_paras[-1][2].append(t)
                prev_rp = (rpno, rtop)

            for idx, (rom, spno, stop, stexts) in enumerate(subs):
                next_pos = (subs[idx + 1][1], subs[idx + 1][2] - 6) if idx + 1 < len(subs) else (9999, 9999)
                cur_pos = (spno, stop - 6)
                matched_right_lines: list[str] = []
                for ppno, ptop, plines in right_paras:
                    if (idx == 0 or (ppno, ptop) >= cur_pos) and (ppno, ptop) < next_pos:
                        matched_right_lines.extend(plines)
                sub_left = clean_whitespace(" ".join(preamble + stexts))
                sub_right = _clean_ocr_guidance_lines(matched_right_lines)
                full = f"{sub_left} — {sub_right}" if sub_right else sub_left
                sid = f"{oc.sec}({oc.letter})({rom})"
                rows.append(
                    SpecRow(
                        board="OCR",
                        spec_id=sid,
                        topic=oc.topic,
                        statement=full,
                        kind=classify_kind(full, sec_override),
                    )
                )

    # Section 5d: Mathematical requirements M0.1 .. M4.1 (PDF pages 72..77)
    m_items: list[tuple[str, list[str]]] = []
    for page in root.findall("page"):
        pno = int(page.attrib["number"])
        if not (72 <= pno <= 77):
            continue
        frags = [
            TextFrag(
                top=int(t.attrib["top"]),
                left=int(t.attrib["left"]),
                width=int(t.attrib["width"]),
                height=int(t.attrib["height"]),
                text="".join(t.itertext()),
            )
            for t in page.findall("text")
            if 240 <= int(t.attrib["top"]) <= 1180 and 60 <= int(t.attrib["left"]) < 340
        ]
        for ln in build_visual_lines(frags, y_tol=7):
            if re.match(r"^M[0-4]\s+[–-]", ln.text):
                continue
            m_code = re.match(r"^(M[0-4]\.\d+)\s+(.*)$", ln.text)
            if m_code:
                m_items.append((m_code.group(1), [m_code.group(2).strip()]))
            elif m_items and ln.left >= 130:
                m_items[-1][1].append(ln.text)

    for code, parts in m_items:
        rows.append(
            SpecRow(
                board="OCR",
                spec_id=code,
                topic="5d Mathematical requirements",
                statement=clean_whitespace(" ".join(parts)),
                kind="maths",
            )
        )

    return rows


def statement_sha256(statement: str) -> str:
    return hashlib.sha256(statement.encode("utf-8")).hexdigest()


def section_code(topic: str) -> str:
    """Section number at the start of a topic heading ("3.1.1 Monomers and polymers" -> "3.1.1")."""
    return topic.split(" ", 1)[0]


def _read_tsv(path: pathlib.Path) -> list[dict[str, str]]:
    if not path.exists():
        return []
    with path.open(encoding="utf-8") as f:
        return list(csv.DictReader(f, delimiter="\t"))


def write_verbatim_tsv(rows: list[SpecRow], out_path: pathlib.Path = DEFAULT_VERBATIM_TSV) -> None:
    """Exact board wording; the path is git-ignored and must never be committed."""
    out_path.parent.mkdir(parents=True, exist_ok=True)
    with out_path.open("w", encoding="utf-8", newline="") as f:
        w = csv.writer(f, delimiter="\t", lineterminator="\n")
        w.writerow(VERBATIM_COLUMNS)
        for r in rows:
            assert r.kind in VALID_KINDS, f"Invalid kind {r.kind} on {r}"
            w.writerow([r.board, r.spec_id, r.topic, r.statement, r.kind])


def write_spec_tsv(rows: list[SpecRow], out_path: pathlib.Path = DEFAULT_OUT_TSV) -> list[str]:
    """Committed table: ids, own-words topic titles and paraphrases, hash of the exact statement.

    Topic titles (keyed by section number) and paraphrases (kept while the statement hash is
    unchanged, even if the id shifts) carry over from the existing file. Returns the keys that need a new paraphrase.
    """
    old_rows = _read_tsv(out_path)
    old = {(r["board"], r["spec_id"]): r for r in old_rows}
    by_hash = {(r["board"], r["statement_sha256"]): r["paraphrase"] for r in old_rows if r["paraphrase"]}
    titles = {(r["board"], section_code(r["topic"])): r["topic"] for r in old.values()}
    stale: list[str] = []
    out_path.parent.mkdir(parents=True, exist_ok=True)
    with out_path.open("w", encoding="utf-8", newline="") as f:
        w = csv.writer(f, delimiter="\t", lineterminator="\n")
        w.writerow(SPEC_COLUMNS)
        for r in rows:
            assert r.kind in VALID_KINDS, f"Invalid kind {r.kind} on {r}"
            digest = statement_sha256(r.statement)
            prev = old.get((r.board, r.spec_id))
            # Same id and text keeps the paraphrase; so does the same text under a shifted id.
            paraphrase = prev["paraphrase"] if prev and prev["statement_sha256"] == digest else ""
            paraphrase = paraphrase or by_hash.get((r.board, digest), "")
            if not paraphrase:
                stale.append(f"{r.board} {r.spec_id}")
            topic = titles.get((r.board, section_code(r.topic)), section_code(r.topic))
            w.writerow([r.board, r.spec_id, topic, r.kind, digest, paraphrase])
    return stale


def main() -> None:
    aqa_rows = extract_aqa()
    ocr_rows = extract_ocr()
    all_rows = aqa_rows + ocr_rows
    write_verbatim_tsv(all_rows)
    stale = write_spec_tsv(all_rows)
    print(f"Wrote {len(all_rows)} rows to {DEFAULT_OUT_TSV} (AQA={len(aqa_rows)}, OCR={len(ocr_rows)})")
    print(f"Exact wording (git-ignored): {DEFAULT_VERBATIM_TSV}")
    if stale:
        print(f"WARNING: {len(stale)} rows need a new paraphrase (new or changed statement): {', '.join(stale[:20])}")


if __name__ == "__main__":
    main()
