# /// script
# requires-python = ">=3.10"
# dependencies = []
# ///
"""Program 11, case study "rivals03": program 03's withdrawals redone as sourced attacks.

The spec below is the single source for data/stress/11/rivals03/{record,attacks,cases}.tsv. The Lean
file BioLean/Stress/Attack/Rivals03.lean is written by hand; this script checks it against the spec.

What it does
  1. Fetches every PMID from the Europe PMC REST API (core record) and takes the YEAR, FIRST AUTHOR
     and JOURNAL from there, never from the spec. A record is "found" when Europe PMC returns it and
     the first author's surname matches the one the spec expects.
  2. Checks every quote: it must be a substring of the fetched abstract or title (whitespace and
     HTML tags normalised). A quote that is not found stops the run.
  3. Checks the retraction links of PMID 16541076 as Europe PMC gives them.
  4. Fetches the DOIs of the old papers that have one from Crossref (title, year).
  5. Checks that every `pmid := N, year := Y` item in the Lean file (and, for program 03's own
     statements, in BioLean/Stress/Rivals.lean) carries the Europe PMC year and the kind in the
     spec, and that every theorem named in the case table exists in the Lean file.
  6. Writes the three tables and prints the tallies.
  7. (added at review) Checks quotes that are not in an abstract against the text they came from:
     full text through the NCBI BioC API (two reviews), and four web pages (the retraction note and
     the retracted News and Views on nature.com, Boyer's Nobel autobiography on nobelprize.org,
     Castellani 1991 on persee.fr). Also three word checks against Europe PMC's full-text index.
     A page that cannot be fetched is a WARNING (the quote is then not re-checked this run); a page
     that is fetched and lacks the quote is a PROBLEM.

Run:  uv run scripts/stress/attack_rivals03.py [--cache DIR]
The requests carry a generic User-Agent and nothing else. Downloads are untrusted data: with
--cache they go to DIR as JSON or HTML and are only ever parsed as JSON or searched as text.

The "verified" column of record.tsv says exactly what was checked:
  yes      record found this run AND the direction read from the abstract, the title or the text
           (which of the three is in how_verified)
  record   record found this run; the direction is program 03's (its two reviews read each title
           against the claim) and could not be confirmed here (no abstract and an uninformative
           title, or an abstract that does not speak to the claim)
  second   no PMID or DOI for the paper itself; the fact is checked against a secondary source
  no       not checked at all

Reviewed 2026-11-14 by a second reader: every row re-read; see the header of the Lean file for
what changed.
"""
import argparse, csv, html, json, os, re, sys, time, urllib.parse, urllib.request

ROOT = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", ".."))
OUT = os.path.join(ROOT, "data", "stress", "11", "rivals03")
LEAN = os.path.join(ROOT, "BioLean", "Stress", "Attack", "Rivals03.lean")
LEAN03 = os.path.join(ROOT, "BioLean", "Stress", "Rivals.lean")
UA = {"User-Agent": "python-urllib"}
UA_PAGE = {"User-Agent": "Mozilla/5.0 (X11; Linux x86_64)"}  # some publishers refuse the default one
WARNINGS = []


def fetch(url, cache, name):
    path = os.path.join(cache, name) if cache else None
    if path and os.path.exists(path):
        return json.load(open(path))
    last = None
    for attempt in range(4):
        try:
            with urllib.request.urlopen(urllib.request.Request(url, headers=UA), timeout=60) as r:
                data = json.loads(r.read().decode())
            break
        except Exception as e:  # network errors: retry, then stop
            last = e
            time.sleep(2 * (attempt + 1))
    else:
        raise SystemExit(f"could not fetch {url}: {last}")
    if path:
        json.dump(data, open(path, "w"))
    time.sleep(0.15)
    return data


def fetch_text(url, cache, name):
    """A web page as plain text (tags dropped). None, with a warning, if it cannot be fetched."""
    path = os.path.join(cache, name) if cache else None
    if path and os.path.exists(path):
        raw = open(path, encoding="utf8", errors="replace").read()
    else:
        raw = None
        for attempt in range(3):
            try:
                with urllib.request.urlopen(urllib.request.Request(url, headers=UA_PAGE), timeout=60) as r:
                    raw = r.read().decode("utf8", errors="replace")
                break
            except Exception as e:
                last = e
                time.sleep(2 * (attempt + 1))
        if raw is None:
            WARNINGS.append(f"could not fetch {url}: {last}; its quotes were not re-checked this run")
            return None
        if path:
            open(path, "w", encoding="utf8").write(raw)
        time.sleep(0.3)
    raw = re.sub(r"<script.*?</script>|<style.*?</style>", " ", raw, flags=re.S)
    return norm(html.unescape(re.sub(r"<[^>]+>", " ", raw)))


def bioc(pmcid, cache):
    """Full text of an open PMC article as plain text, through the NCBI BioC API."""
    path = os.path.join(cache, f"bioc_{pmcid}.json") if cache else None
    if path and os.path.exists(path):
        j = json.load(open(path))
    else:
        url = f"https://www.ncbi.nlm.nih.gov/research/bionlp/RESTful/pmcoa.cgi/BioC_json/{pmcid}/unicode"
        j = None
        for attempt in range(4):
            try:
                with urllib.request.urlopen(urllib.request.Request(url, headers=UA), timeout=60) as r:
                    j = json.loads(r.read().decode())
                break
            except Exception as e:
                last = e
                time.sleep(3 * (attempt + 1))
        if j is None:
            WARNINGS.append(f"could not fetch the full text of {pmcid}: {last}; its quotes were not re-checked this run")
            return None
        if path:
            json.dump(j, open(path, "w"))
        time.sleep(0.5)
    docs = j if isinstance(j, list) else [j]
    return norm(" ".join(p.get("text", "") for d in docs for doc in d.get("documents", []) for p in doc.get("passages", [])))


def epmc_hits(query, cache, name):
    q = urllib.parse.quote(query)
    url = f"https://www.ebi.ac.uk/europepmc/webservices/rest/search?query={q}&format=json&resultType=idlist&pageSize=1"
    return int(fetch(url, cache, name).get("hitCount", 0))


def epmc(pmid, cache):
    q = urllib.parse.quote(f"EXT_ID:{pmid} AND SRC:MED")
    url = f"https://www.ebi.ac.uk/europepmc/webservices/rest/search?query={q}&format=json&resultType=core"
    res = fetch(url, cache, f"pmid_{pmid}.json").get("resultList", {}).get("result", [])
    return res[0] if res else None


def crossref(doi, cache):
    url = "https://api.crossref.org/works/" + urllib.parse.quote(doi)
    return fetch(url, cache, "doi_" + re.sub(r"[^A-Za-z0-9]", "_", doi) + ".json").get("message", {})


def norm(s):
    return re.sub(r"\s+", " ", re.sub(r"<[^>]+>", " ", s or "")).strip().lower()


# --------------------------------------------------------------------------------------------
# The record. kind and direction are as entered in Lean. `author` is the expected first-author
# surname ("" where Europe PMC lists none). role: target = an item of one of program 03's own
# statements; attack = evidence of an attacking statement; probe = used only in a probe world;
# source = cited for the "correct" column or as a secondary check, not entered as evidence.
# --------------------------------------------------------------------------------------------
KINDS = {"metaAnalysis", "rct", "curatedDb", "textbook", "ontologyAxiom", "mechanistic", "review", "observational", "inVitro",
         "textMined", "hypothesis", "crossSpecies", "definitional"}
P03 = "direction as recorded by program 03 (not re-read here)"
TITLE = "Europe PMC record; no abstract; direction read from the title at review"
PAPERS = [
    # R08a, R08c, R08d: chemiosmosis
    dict(pmid=13771349, author="Mitchell", kind="hypothesis", stmt="chemiosmotic", dir="supports", role="target", cases="R08a R08c R08d",
         finding="proposes chemiosmotic coupling (no data, weight 0)",
         quote="Coupling of phosphorylation to electron and hydrogen transfer by a chemi-osmotic type of mechanism", verified="yes", how=TITLE),
    dict(pmid=4222981, author="Mitchell", kind="inVitro", stmt="chemiosmotic", dir="supports", role="target", cases="R08c R08d",
         finding="stoichiometry of proton translocation",
         quote="Stoichiometry of proton translocation through the respiratory chain", verified="yes", how=TITLE),
    dict(pmid=5220864, author="Jagendorf", kind="inVitro", stmt="chemiosmotic", dir="supports", role="target", cases="R08a R08c R08d",
         finding="an acid-base jump makes ATP in the dark in thylakoids",
         quote="ATP formation caused by acid-base transition of spinach chloroplasts", verified="yes", how=TITLE),
    dict(pmid=16742541, author="Mitchell", kind="inVitro", stmt="chemiosmotic", dir="supports", role="target", cases="R08a R08c R08d",
         finding="respiration translocates protons in rat liver mitochondria; the acid pulses are not due to a chemical intermediate",
         quote="uncoupler-sensitive chemical intermediates do not exist between the respiratory-chain system and the effective proton-translocating mechanism",
         verified="yes", how="Europe PMC abstract read at review. It also speaks against the chemical intermediate; entered once, on chemiosmotic, as program 03 has it"),
    dict(pmid=4330063, author="Hinkle", kind="inVitro", stmt="chemiosmotic", dir="supports", role="target", cases="R08a R08c R08d",
         finding="respiration drives proton uptake in submitochondrial particles",
         quote="Respiration-driven proton transport in submitochondrial particles", verified="yes", how=TITLE),
    dict(pmid=4272126, author="Racker", kind="inVitro", stmt="chemiosmotic", dir="supports", role="target", cases="R08a R08c R08d",
         finding="bacteriorhodopsin plus ATP synthase in liposomes makes ATP in light",
         quote="Reconstitution of purple membrane vesicles catalyzing light-driven proton uptake and adenosine triphosphate formation", verified="yes", how=TITLE),
    dict(pmid=18361775, author="Boyer", kind="review", stmt="chemiosmotic", dir="supports", role="target", cases="R08d",
         finding="the 1977 joint review of oxidative phosphorylation",
         how="Europe PMC record (year, first author) matches this run; no abstract and the title does not give a direction; " + P03),
    dict(pmid=4517936, author="Boyer", kind="inVitro", stmt="chemiosmotic; conformational coupling", dir="supports", role="target", cases="R08d",
         finding="the binding-change concept",
         quote="This release could logically involve energy-requiring protein conformational change", verified="yes",
         how="Europe PMC abstract read at review. It supports conformational coupling. It says nothing of a proton gradient: its entry on 'chemiosmotic' is program 03's and is NOT confirmed by the abstract. R08d's 1974 pass under the attack needs it as a sixth item"),
    dict(pmid=8065448, author="Abrahams", kind="inVitro", stmt="chemiosmotic; conformational coupling", dir="supports", role="target", cases="R08d",
         finding="structure of F1 with three catalytic states",
         quote="the three catalytic subunits are in different states of the catalytic cycle at any instant", verified="yes",
         how="Europe PMC abstract read at review. It supports the binding-change mechanism; its entry on 'chemiosmotic' is program 03's reading"),
    dict(pmid=9069291, author="Noji", kind="inVitro", stmt="chemiosmotic; conformational coupling", dir="supports", role="target", cases="R08d",
         finding="F1 rotates",
         quote="reversibly couples transmembrane proton flow to ATP synthesis/hydrolysis", verified="yes",
         how="Europe PMC abstract read at review: rotation observed; proton flow coupled to ATP synthesis is stated as background"),
    dict(pmid=13111237, author="Slater", kind="hypothesis", stmt="chemical intermediate", dir="supports", role="target", cases="R08a R08c R08d",
         finding="proposes a high-energy chemical intermediate (no data, weight 0)",
         how="Europe PMC record (year, first author) matches this run; no abstract and the title ('Mechanism of phosphorylation in the respiratory chain') does not give a direction; " + P03),
    dict(pmid=14014715, author="Boyer", kind="inVitro", stmt="chemical intermediate", dir="supports", role="target", cases="R08c R08d",
         finding="phosphohistidine from a probable intermediate of oxidative phosphorylation",
         quote="Identification of phosphohistidine in digests from a probable intermediate of oxidative phosphorylation",
         verified="yes", how="Europe PMC record; no abstract; direction read from the title. That it was later re-identified: PMID 28129587 and PMID 34624072 (full text) and Boyer's Nobel autobiography, all read at review"),
    dict(pmid=13942705, author="Peter", kind="inVitro", stmt="chemical intermediate (probe world only: a second report program 03 did not enter)", dir="supports", role="probe", cases="R08c",
         finding="bound phosphohistidine as an intermediate of oxidative phosphorylation in mitochondrial extracts",
         quote="Bound phosphohistidine as an intermediate in a phosphorylation reaction of oxidative phosphorylation catalyzed by mitochondrial extracts",
         verified="yes", how="Added at review. " + TITLE + ". Program 09 has it as item s08"),
    dict(pmid=0, year=1965, author="(none)", journal="(none)", kind="inVitro", stmt="chemiosmotic", dir="supports", role="target", cases="R08a",
         finding="ILLUSTRATIVE item 'protons65' of the worked example: stands for the 1965 proton reports", verified="no",
         how="illustrative, not a paper (BioLean/Examples/Chemiosmosis.lean)"),
    dict(pmid=0, year=1963, author="(none)", journal="(none)", kind="hypothesis", stmt="chemical intermediate", dir="supports", role="target", cases="R08a",
         finding="ILLUSTRATIVE item 'reviews63': reviews that assume chemical coupling (weight 0)", verified="no",
         how="illustrative, not a paper"),
    dict(pmid=0, year=1965, author="(none)", journal="(none)", kind="inVitro", stmt="chemical intermediate", dir="supports", role="target", cases="R08a",
         finding="ILLUSTRATIVE item 'intermediate65': reports of an isolated high-energy intermediate, later artefacts. The item program 03 withdrew in 1967",
         verified="no", how="illustrative, not a paper: nothing real can be cited as attacking it"),
    dict(pmid=5871845, author="Mitchell", kind="inVitro", stmt="thiokinase (attacker)", dir="supports", role="attack", cases="R08c R08d",
         finding="the readily soluble bound phosphohistidine of mitochondria is associated with succinate thiokinase",
         quote="The association of readily-soluble bound phosphohistidine from mitochondria with succinate thiokinase",
         verified="yes", how="Europe PMC record; no abstract; direction read from the title. The re-identification it reports is confirmed by three texts read at review (PMID 28129587, PMID 34624072, Boyer's Nobel autobiography); none of them names this paper"),
    dict(pmid=5332854, author="Kreil", kind="inVitro", stmt="thiokinase (attacker), companion-paper sensitivity only", dir="supports", role="probe", cases="R08c",
         finding="bound phosphohistidine detected in E. coli succinate thiokinase",
         quote="Detection of bound phosphohistidine in E. coli succinate thiokinase",
         verified="yes", how="Europe PMC record; no abstract; direction read from the title. Re-classed at review from 'attack' to 'probe': the paper is about the E. coli enzyme, says nothing about mitochondria, and is the companion of PMID 5871845 (same laboratory, same issue, next pages)"),
    dict(pmid=28129587, author="Fuhs", kind="review", stmt="thiokinase (attacker), later-record probe only", dir="supports", role="probe", cases="R08c", pmc="PMC5482761",
         finding="review: the 1962 phosphohistidine enzyme was later shown to be succinyl-CoA synthetase",
         quote="Histidine phosphorylation was first reported in 1962 when Boyer detected pHis in an enzyme intermediate of oxidative phosphorylation. The enzyme was subsequently revealed to be succinyl-CoA synthetase",
         verified="yes", how="Added at review. Full text (PMC5482761, NCBI BioC API) read; the quote is from the introduction"),
    dict(pmid=34624072, author="Kalagiri", kind="review", stmt="thiokinase (attacker), later-record probe only", dir="supports", role="probe", cases="R08c", pmc="PMC9762275",
         finding="review: the protein carrying the 1962 phosphohistidine was succinyl-CoA synthetase",
         quote="Subsequent studies showed that the protein harboring pHis was succinyl Co-A synthetase",
         verified="yes", how="Added at review. Full text (PMC9762275, NCBI BioC API) read; the quote is from the introduction. Same senior author as PMID 28129587"),
    dict(pmid=0, year=1998, author="Boyer", journal="Les Prix Nobel 1997 (Nobel Foundation, Stockholm, 1998); https://www.nobelprize.org/prizes/chemistry/1997/boyer/biographical/",
         kind="(not entered)", stmt="(source)", dir="n/a", role="source", cases="R08c",
         finding="Boyer's own account: 'We soon found that the enzyme-bound phosphohistidine we had discovered was an intermediate in the substrate level phosphorylation of the citric acid cycle. It was not a key to oxidative phosphorylation.'",
         verified="yes", how="Added at review. The page was read; no PMID or DOI"),
    dict(pmid=14254406, author="Slater", kind="(not entered)", stmt="(candidate, not entered)", dir="n/a", role="candidate", cases="R08c",
         finding="a 1964 labelling-rate paper on mitochondrial phosphohistidine from the laboratory that proposed the chemical intermediate",
         quote="Rate of labelling of mitochondrial phosphohistidine by radioactive inorganic phosphate", verified="record",
         how="Found at review. No abstract (Europe PMC, nature.com); the title does not say which way it points, so it is not entered"),
    dict(pmid=14210966, author="Bieber", kind="(not entered)", stmt="(candidate, not entered)", dir="n/a", role="candidate", cases="R08c",
         finding="a 1964 labelling-rate paper on mitochondrial phosphohistidine from Boyer's laboratory",
         quote="Rate and extent of labelling of bound phosphohistidine as related to its role in mitochondria", verified="record",
         how="Found at review. No abstract (Europe PMC, nature.com); the title does not say which way it points, so it is not entered"),
    dict(pmid=9242922, author="Boyer", kind="(not entered)", stmt="(source)", dir="n/a", role="source", cases="R08c R08d",
         finding="review of the ATP synthase: binding change and rotation; program 03's source for R08c and R08d",
         quote="support the binding change mechanism with an internal rotation of the gamma subunit",
         verified="yes", how="Europe PMC abstract read this run; it does not mention phosphohistidine"),
    # R09: spontaneous generation
    dict(pmid=0, year=1748, author="Needham", journal="Philosophical Transactions of the Royal Society of London", kind="inVitro",
         stmt="spontaneous generation", dir="supports", role="target", cases="R09", doi="10.1098/rstl.1748.0072",
         finding="boiled broths teem (item 'needham48'). The item program 03 withdrew in 1877", verified="record",
         how="Crossref record for the DOI (title, year 1748) this run; " + P03),
    dict(pmid=0, year=1855, author="Virchow", journal="Archiv fuer pathologische Anatomie", kind="hypothesis", stmt="biogenesis", dir="supports",
         role="target", cases="R09", doi="10.1007/BF01935312", finding="Cellular-Pathologie: every cell from a cell (no data, weight 0)",
         verified="record", how="Crossref record for the DOI (title, year 1855) this run; " + P03),
    dict(pmid=0, year=1861, author="Pasteur", journal="Annales des sciences naturelles (as program 03 cites it)", kind="inVitro", stmt="biogenesis",
         dir="supports", role="target", cases="R09", finding="swan-neck flasks (item 'pasteur61')", verified="no",
         how="no DOI or PMID found by program 03; not checked here either"),
    dict(pmid=0, year=1877, author="Tyndall", journal="Proceedings of the Royal Society of London", kind="inVitro", stmt="biogenesis", dir="supports",
         role="target", cases="R09", doi="10.1098/rspl.1876.0090", finding="heat applied discontinuously kills heat-resistant forms (item 'tyndall77')",
         verified="record", how="Crossref record for the DOI (title, year 1877) this run; " + P03),
    dict(pmid=0, year=2013, author="OpenStax", journal="Concepts of Biology, cell-structure-and-function-m45428-82", kind="textbook", stmt="biogenesis",
         dir="supports", role="target", cases="R09", finding="new cells arise from existing cells", verified="record",
         how="the compiled textbook statement BioLean.Textbook.R2.CellStructureAndFunction.cell_structure_and_function_m45428_82"),
    dict(pmid=0, year=1765, author="Spallanzani", journal="(a book, Modena) Saggio di osservazioni microscopiche concernenti il sistema della generazione dei signori di Needham e Buffon",
         kind="inVitro", stmt="spallanzani (attacker)", dir="supports", role="attack", cases="R09",
         finding="repeated Needham's experiments and found errors in them", verified="second",
         how="primary not read; no PMID or DOI. Title: Crossref doi:10.1086/357840 (a 1914 notice of it). Year 1765 and place: Castellani 1991, doi:10.3406/dhs.1991.1797 (text read at review, p. 85) and PMID 11197186 (abstract). Finding: PMID 17940406 (abstract) and Castellani 1991 (text, pp. 85 and 90)"),
    dict(pmid=0, year=1769, author="Needham", journal="(notes in a book) Nouvelles recherches sur les decouvertes microscopiques et la generation des corps organises, traduit de l'italien de M. l'abbe Spallanzani, Londres et Paris, Lacombe",
         kind="hypothesis / inVitro (tried in turn)", stmt="needham reply (attacker of the attack), probe world only", dir="supports", role="probe", cases="R09",
         finding="Needham's reply to Spallanzani, printed with the French translation he arranged. What it argues was not read", verified="second",
         how="Added at review. Primary not read; no PMID or DOI. Existence, year and character ('un volumineux appareil critique ... une fonction purement polemique'): Castellani 1991, doi:10.3406/dhs.1991.1797 (text, pp. 89 and 91)"),
    dict(pmid=0, year=1991, author="Castellani", journal="Dix-huitieme Siecle 23:85-95", kind="(not entered)", stmt="(source)", dir="n/a", role="source", cases="R09",
         doi="10.3406/dhs.1991.1797",
         finding="history of the reception of Spallanzani's 1765 essay: a severe, documented criticism of Needham's experimental work; few echoes at the time; Needham's 1769 French edition with polemical notes",
         verified="yes", how="Added at review. Text read on persee.fr (pp. 85 to 95), quotes checked by this script"),
    dict(pmid=17940406, author="Mancini", kind="(not entered)", stmt="(source)", dir="n/a", role="source", cases="R09",
         finding="history: Spallanzani repeated Needham's experiments and found significant errors in them",
         quote="Spallanzani found significant errors in the experiments conducted by Needham",
         verified="yes", how="Europe PMC abstract read this run"),
    dict(pmid=11197186, author="Ratcliff", kind="(not entered)", stmt="(source)", dir="n/a", role="source", cases="R09",
         finding="history: dates Spallanzani's antispontaneist experiments to 1765 or before",
         quote="In Autumn 1765, when reproducing the antispontaneist experiments of Lazzaro Spallanzani",
         verified="yes", how="Europe PMC abstract read this run"),
    dict(pmid=30386943, author="Roll-Hansen", kind="(not entered)", stmt="(source)", dir="n/a", role="source", cases="R09",
         finding="program 03's source for the 1877 verdict; its abstract is about Pouchet and Pasteur and names no year",
         quote="Louis Pasteur's defeat of belief in spontaneous generation", verified="yes",
         how="Europe PMC abstract read this run; the year 1877 is program 03's reading, not in the abstract"),
    dict(pmid=10841971, author="Drews", kind="(not entered)", stmt="(source)", dir="n/a", role="source", cases="R09",
         finding="independent check of the expected verdict: in the 1870s the doctrine of spontaneous generation of microorganisms 'lost its role as an important concept'",
         quote="The doctrine of the spontaneous generation of microorganisms, which stimulated research for a century, lost its role as an important concept",
         verified="yes", how="Added at review. Europe PMC abstract read. It supports 'the 1870s', not the exact year 1877"),
    # R11: amyloid
    dict(pmid=1671712, author="Goate", kind="observational", stmt="amyloid causes AD", dir="supports", role="target", cases="R11a R11b",
         finding="an APP missense mutation segregates with familial Alzheimer disease",
         quote="This suggests that some cases of AD could be caused by mutations in the APP gene", verified="yes", how="Europe PMC abstract read at review"),
    dict(pmid=1566067, author="Hardy", kind="hypothesis", stmt="amyloid causes AD", dir="supports", role="target", cases="R11a R11b",
         finding="the amyloid cascade hypothesis (no data, weight 0)",
         quote="Alzheimer's disease: the amyloid cascade hypothesis", verified="yes", how=TITLE),
    dict(pmid=16541076, author="Lesné", kind="mechanistic", stmt="amyloid causes AD", dir="supports", role="target", cases="R11a R11b",
         finding="Abeta*56 impairs memory. RETRACTED: Europe PMC type 'Retracted Publication'. The item program 03 withdrew in 2024",
         quote="We propose that Abeta*56 impairs memory independently of plaques or neuronal loss", verified="yes",
         how="Europe PMC abstract and publication types read this run"),
    dict(pmid=22801501, author="Jonsson", kind="observational", stmt="amyloid causes AD", dir="supports", role="target", cases="R11a R11b",
         finding="a protective APP variant",
         quote="We found a coding mutation (A673T) in the APP gene that protects against Alzheimer's disease", verified="yes", how="Europe PMC abstract read at review"),
    dict(pmid=23883379, author="Doody", kind="rct", stmt="amyloid causes AD", dir="refutes", role="target", cases="R11a R11b",
         finding="semagacestat fails and worsens function",
         quote="semagacestat did not improve cognitive status, and patients receiving the higher dose had significant worsening of functional ability",
         verified="yes", how="Europe PMC abstract read at review"),
    dict(pmid=26007212, author="Herrup", kind="review", stmt="amyloid causes AD", dir="refutes", role="target", cases="R11a R11b",
         finding="the case for rejecting the amyloid cascade hypothesis",
         quote="the time has come to face our fears and reject the amyloid cascade hypothesis", verified="yes", how="Europe PMC abstract read at review"),
    dict(pmid=36449413, author="van Dyck", kind="rct", stmt="amyloid causes AD", dir="supports", role="target", cases="R11a R11b R11-news",
         finding="lecanemab slows decline modestly",
         quote="resulted in moderately less decline on measures of cognition and function than placebo at 18 months", verified="yes",
         how="Europe PMC abstract read at review. The year 2023 is the print issue (5 January 2023); PubMed's electronic publication date is November 2022, which matters for the R11-news probe"),
    dict(pmid=38914864, author="Lesné", kind="curatedDb", stmt="retraction (attacker)", dir="supports", role="attack", cases="R11a R11b",
         finding="the retraction note for PMID 16541076: figures show signs of excessive manipulation; the data cannot be verified from the records",
         quote="Retraction Note: A specific amyloid-β protein assembly in the brain impairs memory", verified="yes",
         how="Europe PMC record: type 'Retraction Notice', linked 'Retraction of' 16541076; no abstract. The text of the note was read at review on nature.com (doi:10.1038/s41586-024-07691-8) and its quotes are checked by this script. The kind curatedDb is the first reader's choice: no kind fits a retraction note"),
    dict(pmid=35862524, author="Piller", kind="review", stmt="retraction (attacker), probe world only", dir="supports", role="probe", cases="R11-news",
         finding="news report ('Blots on a field?'): signs of fabrication in scores of Alzheimer's articles",
         quote="A neuroscience image sleuth finds signs of fabrication in scores of Alzheimer's articles", verified="record",
         how="Europe PMC abstract read this run (type 'News'). It does NOT name Lesne 2006, so that it bears on that paper is unverified; the article on science.org could not be fetched. The kind review is the first reader's choice: no kind fits a news report"),
    dict(pmid=36007030, author="Selkoe", kind="(not entered)", stmt="(candidate, not entered)", dir="n/a", role="candidate", cases="R11-news",
         finding="a letter replying to Piller 2022; Europe PMC links it 'Comment on' 35862524",
         quote="News story miscasts Alzheimer's science", verified="record",
         how="Found at review. No abstract; not read. It would be an attack on the news attack; not entered because its direction is known from the title only"),
    dict(pmid=36007039, author="Ashe", kind="(not entered)", stmt="(candidate, not entered)", dir="n/a", role="candidate", cases="R11-news",
         finding="a letter replying to Piller 2022 by the senior author of Lesne 2006; Europe PMC links it 'Comment on' 35862524",
         quote="Alzheimer's target still viable but untested", verified="record",
         how="Found at review. No abstract; not read. Not entered, for the same reason"),
    dict(pmid=16541054, author="Morris", kind="curatedDb", stmt="retraction (attacker), blind-import probe only", dir="supports", role="probe", cases="R11 blind import",
         finding="a 2006 News and Views on Lesne 2006, itself retracted on 24 June 2024. Europe PMC and PubMed type it 'News; Retraction Notice' and link it 'Retraction of' 16541076",
         quote="A needle from the haystack", verified="yes",
         how="Europe PMC record read this run; the change history on nature.com (doi:10.1038/440284a) read at review: its authors retracted it because the paper it discussed was retracted. A registry error: a retracted article typed as a retraction notice. Used only to show what a blind import does"),
    dict(pmid=35177833, author="Karran", kind="(not entered)", stmt="(source)", dir="n/a", role="source", cases="R11a R11b R11-news",
         finding="program 03's source for 'contested' in 2023: the benefit of the anti-amyloid antibodies is 'under intense debate'",
         quote="The rationale for approval and the extent of the clinical benefit from these antibodies are under intense debate", verified="yes",
         how="Europe PMC abstract read at review. The review itself argues for the amyloid hypothesis; Herrup 2015 argues against: a live dispute"),
    # R03a: neuron doctrine
    dict(pmid=0, year=1873, author="Golgi", journal="(no record found)", kind="observational", stmt="reticular", dir="supports", role="target", cases="R03a",
         finding="the black reaction, read as a continuous network (item 'golgi73'). The item program 03's review withdrew by hand in 1955",
         verified="no", how="no DOI or PMID found by program 03; not checked here either"),
    dict(pmid=0, year=1888, author="Ramon y Cajal", journal="Revista Trimestral de Histologia Normal y Patologica (per PMID 17027775)", kind="observational",
         stmt="neuron doctrine", dir="supports", role="target", cases="R03a",
         finding="bird cerebellum: axon collaterals end freely; contiguity, not continuity (item 'cajal88')", verified="second",
         how="primary not read; no PMID or DOI. Journal, date (May 1888) and finding: PMID 17027775 (abstract)"),
    dict(pmid=0, year=1910, author="Harrison", journal="Journal of Experimental Zoology", kind="inVitro", stmt="neuron doctrine", dir="supports",
         role="target", cases="R03a", doi="10.1002/jez.1400090405", finding="the nerve fibre grows out from one cell (item 'harrison10')",
         verified="record", how="Crossref record for the DOI (title, year 1910) this run; " + P03),
    dict(pmid=14381429, author="Palay", kind="observational", stmt="neuron doctrine", dir="supports", role="target", cases="R03a",
         finding="electron microscopy of neurons",
         quote="Thin sections of representative neurons", verified="record",
         how="Europe PMC abstract read at review. It describes Nissl substance, endoplasmic reticulum and mitochondria and says nothing about continuity between neurons: the direction for the neuron doctrine is program 03's and is NOT confirmed by the abstract"),
    dict(pmid=14381427, author="De Robertis", kind="observational", stmt="neuron doctrine", dir="supports", role="target", cases="R03a",
         finding="electron microscopy of synapses in frog and earthworm: two membranes and a gap",
         quote="separated from each other over the synaptic area by an intermembranal space 100 to 150 A across", verified="yes",
         how="Europe PMC abstract read this run"),
    dict(pmid=13357542, author="Palay", kind="observational", stmt="palay56 (attacker)", dir="supports", role="attack", cases="R03a",
         finding="rat brain synapses: no protoplasmic continuity, a cleft of about 200 A",
         quote="without any protoplasmic continuity across the synapse", verified="yes",
         how="Europe PMC abstract read this run. Europe PMC's full-text index, checked at review: the paper contains 'neuron doctrine' and does not contain 'Golgi' or 'reticular', so it speaks to the doctrine and not to Golgi's preparation"),
    dict(pmid=17027775, author="López-Muñoz", kind="(not entered)", stmt="(source)", dir="n/a", role="source", cases="R03a",
         finding="history of the neuron theory: Cajal 1888; reaffirmed by electron microscopy",
         quote="the relationship between nerve cells was not one of continuity, but rather of contiguity", verified="yes",
         how="Europe PMC abstract read this run. It does not give 1955 as the year the dispute closed; that is program 03's reading"),
    dict(pmid=37079688, author="Burkhardt", kind="(not entered)", stmt="(source)", dir="n/a", role="source", cases="R03a",
         finding="independent check of the expected verdict: 'Electron microscopy later confirmed the doctrine'. The paper itself reports a syncytial nerve net in a ctenophore: continuity, outside vertebrates",
         quote="Electron microscopy later confirmed the doctrine and allowed the identification of synaptic connections", verified="yes",
         how="Added at review. Europe PMC abstract read. It names no year"),
    # R05: Helicobacter
    dict(pmid=6145023, author="Marshall", kind="observational", stmt="H. pylori", dir="supports", role="target", cases="R05",
         finding="curved bacilli in the stomach of patients with gastritis and peptic ulcer",
         quote="Spiral or curved bacilli were demonstrated in specimens from 58 patients", verified="yes", how="Europe PMC abstract read this run"),
    dict(pmid=1558340, author="Graham", kind="rct", stmt="H. pylori", dir="supports", role="target", cases="R05",
         finding="treating the infection cuts ulcer recurrence",
         quote="Eradication of H. pylori infection markedly changes the natural history of peptic ulcer in patients with duodenal or gastric ulcer",
         verified="yes", how="Europe PMC abstract read at review, results and conclusion"),
    dict(pmid=8007082, author="", kind="review", stmt="H. pylori", dir="supports", role="target", cases="R05",
         finding="NIH consensus: eradicate H. pylori in ulcer patients", verified="record",
         how="Europe PMC record found this run (no author, no abstract); content not checked, as in program 03"),
    dict(pmid=11809181, author="Huang", kind="metaAnalysis", stmt="H. pylori; NSAID", dir="supports", role="target", cases="R05",
         finding="H. pylori and NSAIDs: meta-analysis of their roles in peptic ulcer",
         quote="Both H pylori infection and NSAID use independently and significantly increase the risk of peptic ulcer and ulcer bleeding",
         verified="yes", how="Europe PMC abstract read at review"),
    dict(pmid=2813224, author="McKinlay", kind="hypothesis", stmt="doubt (attacker), probe world only", dir="supports", role="probe", cases="R05-doubt",
         finding="asks whether the organism is a commensal or a pathogen; reports no data for an answer",
         quote="Is the organism commensal or is it a pathogen?", verified="yes",
         how="Europe PMC abstract read this run. It poses a question and asserts nothing, hence kind hypothesis (weight 0). It names no paper: that the question is aimed at Marshall and Warren 1984 is the first reader's gloss"),
    dict(pmid=3982345, author="Marshall", kind="observational", stmt="koch (attacker of the doubt), probe world only", dir="supports", role="probe", cases="R05-doubt",
         finding="a volunteer with a normal stomach swallowed the organism and developed gastritis",
         quote="Histologically proven gastritis was present on the tenth day after the ingestion of bacteria", verified="yes",
         how="Europe PMC abstract read this run. One volunteer; gastritis, not ulcer. The kind observational is the first reader's choice"),
    dict(pmid=28242110, author="Lanas", kind="(not entered)", stmt="(source)", dir="n/a", role="source", cases="R05",
         finding="program 03's source: acid is a co-factor, not refuted", quote="peptic ulcer", verified="record",
         how="Europe PMC abstract read at review; it does not itself say that acid is a co-factor; " + P03),
    # S06: synthetic
    dict(pmid=1, year=1960, author="SYNTHETIC", journal="SYNTHETIC", kind="inVitro", stmt="A", dir="supports", role="target", cases="S06",
         finding="SYNTHETIC item: not a real paper (the number 1 is not used as a PMID). Withdrawn by hand in 1970 in program 03", verified="no", how="synthetic", synthetic=True),
    dict(pmid=2, year=1970, author="SYNTHETIC", journal="SYNTHETIC", kind="mechanistic", stmt="B", dir="supports", role="target", cases="S06",
         finding="SYNTHETIC item", verified="no", how="synthetic", synthetic=True),
    dict(pmid=3, year=1970, author="SYNTHETIC", journal="SYNTHETIC", kind="mechanistic", stmt="B", dir="supports", role="target", cases="S06",
         finding="SYNTHETIC item", verified="no", how="synthetic", synthetic=True),
    dict(pmid=4, year=1970, author="SYNTHETIC", journal="SYNTHETIC", kind="inVitro / mechanistic / rct / metaAnalysis (tried in turn)",
         stmt="artefact (attacker), probe world only", dir="supports", role="probe", cases="S06",
         finding="SYNTHETIC attacking item, used only to show that the invented kind decides the verdict", verified="no", how="synthetic", synthetic=True),
]

# Secondary Crossref records used for Spallanzani 1765.
SECONDARY_DOIS = {"10.1086/357840": "Saggio di osservazioni microscopiche", "10.3406/dhs.1991.1797": "1765"}

# Web pages read at review, and the quotes taken from them (added at review).
PERSEE = "https://www.persee.fr/doc/dhs_0070-6760_1991_num_23_1_1797"
PAGES = [
    dict(name="page_nature_retraction_note.html", url="https://www.nature.com/articles/s41586-024-07691-8",
         quotes=["The authors wish to retract this article", "which show signs of excessive manipulation, including splicing, duplication and the use of an eraser tool",
                 "The data cannot be verified from the records", "Sylvain Lesné disagrees with the retraction"]),
    dict(name="page_nature_news_and_views.html", url="https://www.nature.com/articles/440284a",
         quotes=["are retracting their article"]),
    dict(name="page_nobel_boyer.html", url="https://www.nobelprize.org/prizes/chemistry/1997/boyer/biographical/",
         quotes=["We soon found that the enzyme-bound phosphohistidine we had discovered was an intermediate in the substrate level phosphorylation of the citric acid cycle. It was not a key to oxidative phosphorylation"]),
    dict(name="page_persee_p85.html", url=PERSEE,
         quotes=["un examen critique sévère et documenté de la théorie et du travail expérimental de Needham et de Buffon"]),
    dict(name="page_persee_p89.html", url=PERSEE + "?pageId=T1_89",
         quotes=["la première édition française ne parut qu'en 1769"]),
    dict(name="page_persee_p90.html", url=PERSEE + "?pageId=T1_90",
         quotes=["non seulement contre ses théories, mais aussi contre sa compétence scientifique"]),
    dict(name="page_persee_p91.html", url=PERSEE + "?pageId=T1_91",
         quotes=["avaient une fonction purement polémique", "pour ne pas dire nuls"]),
]

# Word checks against Europe PMC's full-text index (added at review): (pmid, phrase, expected present).
FT_WORDS = [(13357542, '"neuron doctrine"', True), (13357542, '"Golgi"', False), (13357542, '"reticular"', False)]

# --------------------------------------------------------------------------------------------
# Attack edges. scored = part of the score; the rest are probes.
# --------------------------------------------------------------------------------------------
ATTACKS = [
    dict(id="thiokinase>boyer62", attacker="thiokinase", target="item PMID 14014715 (Boyer 1962) of 'chemical intermediate'", type="undercut", scored="yes",
         cases="R08c R08d", paper="PMID 5871845 (Mitchell RA 1964)", pmid=5871845,
         quote="The association of readily-soluble bound phosphohistidine from mitochondria with succinate thiokinase",
         verified="yes: the paper from its title; that the 1962 phosphohistidine was re-identified, from three texts",
         note="No abstract on Europe PMC. Checked at review: Fuhs and Hunter 2017 (PMID 28129587) and Kalagiri and Hunter 2021 (PMID 34624072), full text, and Boyer's Nobel autobiography all say the 1962 phosphohistidine turned out to belong to succinyl-CoA synthetase (succinate thiokinase). None names this paper as the one that showed it"),
    dict(id="thiokinase>boyer62 (companion)", attacker="thiokinase, with Kreil 1964 as a second paper", target="item PMID 14014715 (Boyer 1962) of 'chemical intermediate'", type="undercut",
         scored="no (sensitivity; scored 'yes' by the first reader)",
         cases="R08c R08c-cycle", paper="PMID 5332854 (Kreil G 1964)", pmid=5332854,
         quote="Detection of bound phosphohistidine in E. coli succinate thiokinase", verified="no: the paper is real, but it does not attack the target",
         note="It is about the E. coli enzyme and says nothing about mitochondria; it is the companion paper of PMID 5871845 (same laboratory, same issue, next pages), so it is neither aimed at Boyer 1962 nor independent. Counted in full it makes R08c pass by 0.006 (theorem R08c_companion); at the weight of a cross-species transfer it does not"),
    dict(id="thiokinase>boyer62 (later reviews)", attacker="thiokinase, with two modern reviews as further papers", target="item PMID 14014715 (Boyer 1962) of 'chemical intermediate'", type="undercut",
         scored="no (probe)", cases="R08c", paper="PMID 28129587 (Fuhs 2017)", pmid=28129587, pmc="PMC5482761",
         quote="The enzyme was subsequently revealed to be succinyl-CoA synthetase", verified="yes (full text)",
         note="Added at review, with PMID 34624072 (Kalagiri and Hunter 2021: 'Subsequent studies showed that the protein harboring pHis was succinyl Co-A synthetase'). Both name Boyer 1962 as the report that was re-identified. Dated 2017 and 2021, so they cannot help the 1974 verdict; one laboratory"),
    dict(id="thiokinase>peter63", attacker="thiokinase", target="item PMID 13942705 (Peter 1963) of 'chemical intermediate', in the probe world that adds that report", type="undercut",
         scored="no (probe)", cases="R08c", paper="PMID 5871845 (Mitchell RA 1964)", pmid=5871845,
         quote="The association of readily-soluble bound phosphohistidine from mitochondria with succinate thiokinase", verified="yes, from the title only",
         note="Added at review. Peter et al. 1963 is a second report of the same phosphohistidine intermediate that program 03 did not enter; the same attacking statement is aimed at it"),
    dict(id="spallanzani>needham48", attacker="spallanzani", target="item 'needham48' (Needham 1748, no PMID) of 'spontaneous generation'", type="undercut", scored="yes",
         cases="R09", paper="Spallanzani 1765 (no PMID or DOI); checked through PMID 17940406 and Castellani 1991", pmid=17940406,
         quote="Spallanzani found significant errors in the experiments conducted by Needham", verified="secondary sources only (two)",
         note="The quote is from a 2007 history (abstract), not from Spallanzani. At review a second source was read in full: Castellani 1991 (doi:10.3406/dhs.1991.1797) calls the essay 'un examen critique severe et documente de la theorie et du travail experimental de Needham et de Buffon' and says it attacked Needham's 'competence scientifique'. The primary was not read"),
    dict(id="needham69>spallanzani", attacker="needham reply", target="attack 'spallanzani>needham48'", type="attack-on-attack", scored="no (probe)",
         cases="R09", paper="Needham 1769, notes to the French edition of Spallanzani (no PMID or DOI); checked through Castellani 1991, doi:10.3406/dhs.1991.1797", pmid=None,
         quote="avaient une fonction purement polémique", verified="secondary source only",
         note="Added at review: the historical reply to the attack. Castellani says the notes were a large critical apparatus with a purely polemical function. What they argue was not read. Entered as hypothesis (weight 0) nothing moves; entered as an experiment it undoes the 2013 pass"),
    dict(id="retraction>lesne06", attacker="retraction", target="item PMID 16541076 (Lesne 2006) of 'amyloid causes AD'", type="undercut", scored="yes",
         cases="R11a R11b", paper="PMID 38914864 (Retraction Note, Nature 2024)", pmid=38914864,
         quote="Retraction Note: A specific amyloid-β protein assembly in the brain impairs memory", verified="yes",
         note="Verified by record type ('Retraction Notice'), by the 'Retraction of' link to 16541076, and at review by the text of the note on nature.com: 'Concerns have been raised regarding figures in this article ... The data cannot be verified from the records'. It attacks that paper's data, not the hypothesis"),
    dict(id="palay56>reticular", attacker="palay56", target="statement 'reticular'", type="contradiction", scored="yes",
         cases="R03a", paper="PMID 13357542 (Palay 1956)", pmid=13357542,
         quote="Close apposition of the limiting membranes of presynaptic and postsynaptic cells without any protoplasmic continuity across the synapse",
         verified="yes",
         note="It contradicts the reticular claim. It says nothing about Golgi's preparation (the word 'Golgi' is not in its indexed full text), so it is not an undercut of Golgi 1873. No verified paper was found that is. It is dated after both years the case asks about"),
    dict(id="spallanzani>sg", attacker="spallanzani", target="statement 'spontaneous generation'", type="contradiction", scored="no (probe: the other way to enter the same paper)",
         cases="R09", paper="Spallanzani 1765 (no PMID or DOI); checked through PMID 17940406", pmid=17940406,
         quote="disproved the theory of spontaneous generation", verified="secondary source only", note="Same paper as spallanzani>needham48, entered the other way; never both in one world"),
    dict(id="retraction>lesne06 (news)", attacker="retraction, with Piller 2022 as a first paper", target="item PMID 16541076 (Lesne 2006) of 'amyloid causes AD'", type="undercut",
         scored="no (probe)", cases="R11-news", paper="PMID 35862524 (Piller 2022, Science, News)", pmid=35862524,
         quote="A neuroscience image sleuth finds signs of fabrication in scores of Alzheimer's articles", verified="no: the abstract does not name the target",
         note="The record is real and the abstract was read; that the report is about Lesne 2006 is not in it. Two replies exist (PMID 36007030, PMID 36007039, letters with no abstract); they are not entered"),
    dict(id="retraction>lesne06 (blind import)", attacker="retraction, with PMID 16541054 as a 2006 paper", target="item PMID 16541076 (Lesne 2006) of 'amyloid causes AD'", type="undercut",
         scored="no (probe)", cases="R11 blind import", paper="PMID 16541054 (Morris and Mucke 2006, a News and Views)", pmid=16541054,
         quote="A needle from the haystack", verified="no: not an attack",
         note="Europe PMC and PubMed type it 'News; Retraction Notice' and link it 'Retraction of' 16541076. It is a 2006 commentary that was itself retracted in 2024. Read as a retraction it attacks Lesne 2006 from 2006. Shown as a trap, not as a source"),
    dict(id="cajal88>golgi73", attacker="'neuron doctrine' (program 03's own statement)", target="item 'golgi73' (Golgi 1873, no PMID) of 'reticular'", type="undercut",
         scored="no (probe)", cases="R03a", paper="Ramon y Cajal 1888 (no PMID or DOI); checked through PMID 17027775", pmid=17027775,
         quote="the relationship between nerve cells was not one of continuity, but rather of contiguity", verified="secondary source only",
         note="That Cajal's result undercuts Golgi's observation (same stain, fibres end freely) is the first reader's reading; the abstract says only what Cajal showed. Cajal 1888 is already the statement's first item, so the statement itself is the attacker"),
    dict(id="doubt>marshall84", attacker="doubt", target="item PMID 6145023 (Marshall and Warren 1984) of 'H. pylori'", type="undercut", scored="no (probe)",
         cases="R05-doubt", paper="PMID 2813224 (McKinlay 1989)", pmid=2813224, quote="Is the organism commensal or is it a pathogen?",
         verified="paper yes; the aim is a gloss",
         note="A question, not a finding: kind hypothesis, weight 0. The abstract names no paper; that the question undercuts the 1984 report is the first reader's reading"),
    dict(id="koch>doubt", attacker="koch", target="attack 'doubt>marshall84'", type="attack-on-attack", scored="no (probe)",
         cases="R05-doubt", paper="PMID 3982345 (Marshall 1985)", pmid=3982345,
         quote="Histologically proven gastritis was present on the tenth day after the ingestion of bacteria",
         verified="paper yes; the aim is a gloss",
         note="Published in 1985, four years before the doubt it is set against, so it cannot be a reply to it. One volunteer; gastritis, not ulcer"),
    dict(id="x (S06)", attacker="artefact (SYNTHETIC), or rival B itself", target="item 1 (SYNTHETIC) of 'A'", type="undercut", scored="no (probe)",
         cases="S06", paper="none: SYNTHETIC", pmid=None, quote="(none)", verified="no: synthetic", note="No real paper can attack a synthetic item"),
    dict(id="chemiosmotic>chemical intermediate; chemical intermediate>chemiosmotic", attacker="each rival", target="the other rival, as a whole", type="contradiction",
         scored="no (probe)", cases="R08c-cycle", paper="none: the stored rivalry rewritten by Attack.rivals", pmid=None, quote="(none)", verified="no: not a paper",
         note="Two edges. They carry the rivals' own evidence; no paper is cited for the exclusion itself"),
]

# --------------------------------------------------------------------------------------------
# Cases. Numbers are (belief, disbelief), copied from the theorems named in `test`.
# `alt` = the attack mark if the E. coli companion paper is counted in full (the first reader's score).
# --------------------------------------------------------------------------------------------
CASES = [
    dict(id="R08a", title="Chemiosmosis against Slater's intermediate, the worked example: the withdrawn 1965 report is illustrative",
         probes="a hand-set withdrawal with no paper behind it: can a sourced attack replace it?", year="1965; 1974",
         correct="1965: chemiosmotic contested, chemical intermediate contested. 1974: chemiosmotic established, chemical intermediate refuted. Source: program 03 (repo theorems contested_1965, settled_1974; Boyer et al. 1977, PMID 18361775). No attack is due: the withdrawn item stands for no one paper",
         today="1965: contested (1/3, 1/3), contested (1/3, 1/3). 1974: unsupported (5/7, 1/7), unsupported (1/7, 5/7)", mark_today="SILENT",
         end="illustrative item withdrawn in 1967, a year picked by hand. 1965: contested, contested. 1974: established (5/6, 0), refuted (0, 5/6)", mark_end="PASS",
         attack="no real paper attacks an illustrative item, so it is left alone. 1965: contested (1/3, 1/3) both. 1974: unsupported (5/7, 1/7), unsupported (1/7, 5/7)", mark_attack="SILENT",
         why="The end-year pass came from a year set by hand on an item that is not a paper. With sourced attacks only there is nothing to enter, and the result is today's. R08c is the same story on real papers",
         test="R08a_clean; R08a_unattacked; R08a_verdicts; R08a_1974_three_ways"),
    dict(id="R08c", title="Chemiosmosis with Boyer's phosphohistidine (1962), re-identified in 1964",
         probes="an undercut from a real paper in place of a withdrawal year; does one paper, or one weight step, decide the verdict?", year="1964; 1974",
         correct="1964: both unsupported. 1974: chemiosmotic established, chemical intermediate refuted. Source: program 03 (Boyer 1962, PMID 14014715; Mitchell, Butler and Boyer 1964, PMID 5871845; Boyer 1997, PMID 9242922). The year 1974 is the repo's own exit test; the dated consensus is the 1978 Nobel Prize (program 09), and 1978 reads the same as 1974 here. That the 1962 phosphohistidine was re-identified: checked at review (PMID 28129587, PMID 34624072, Boyer's Nobel autobiography). Direction: the 1964 paper should lower the intermediate from 1964 and add no disbelief of its own",
         today="1964: unsupported (0, 1/2), unsupported (1/2, 0). 1974: unsupported (5/7, 1/7), unsupported (1/7, 5/7)", mark_today="SILENT",
         end="Boyer 1962 withdrawn in 1964. 1964: unsupported (0, 0), unsupported (0, 0). 1974: established (5/6, 0), refuted (0, 5/6)", mark_end="PASS",
         attack="one paper, Mitchell 1964. 1964: unsupported (0, 1/4), unsupported (1/4, 0). 1974 and 1978: unsupported (15/19, 1/19), unsupported (1/19, 15/19), that is 0.789",
         mark_attack="SILENT", alt="PASS",
         why="Re-marked at review, PASS to SILENT. One in-vitro paper gives the attack strength 1/2; Boyer 1962 goes from 1/2 to 1/4, halved not removed, and 1974 stops 0.011 short of 4/5. The first reader's pass (25/31 = 0.806) counted Kreil 1964 in full as a second paper; that paper is about the E. coli enzyme, not about the mitochondrial material, and is the companion paper of the first. At the weight of a cross-species transfer it gives 135/169 = 0.799. The verdict also turns on one weight step (Mitchell 1964 at 3/5 gives exactly 4/5) and on a second 1963 report nobody entered (with it, 3/4, and 25/32 even with both 1964 papers). With the two modern reviews as papers for the attack the case passes from 2017 (30/37), not in 1974",
         test="R08c_clean; R08c_strengths; R08c_items; R08c_verdicts; R08c_1974_three_ways; R08c_1964_three_ways; R08c_companion; R08c_kind_step; R08c_later_reviews; R08c_with_peter63; R08c_before_1964; R08c_never_above; R08c_no_own_disbelief"),
    dict(id="R08c-cycle", title="R08c with the rivalry written as two mutual contradictions",
         probes="a cycle: does the verdict depend on how many rounds are run?", year="1974",
         correct="As R08c: chemiosmotic established, chemical intermediate refuted, and the same at every depth",
         today="the core has only the one-step rivalry: as R08c, unsupported (5/7, 1/7), unsupported (1/7, 5/7)", mark_today="SILENT",
         end="n/a", mark_end="n/a",
         attack="scored attack (one paper), default depth: chemiosmotic established (1635/1981 = 0.825), chemical intermediate unsupported (disbelief 315/407 = 0.774); the same two verdicts at every round from 2 to 8. With the companion paper counted, default depth, 4 rounds: established (4525/5461 = 0.829), unsupported (disbelief 875/1097 = 0.798); rounds 5 to 8 refuted (0.801); rounds 1 and 3 refuted; rounds 2 and 4 unsupported",
         mark_attack="SILENT",
         why="Half the answer: the winner is established, the loser is not refuted. The cycle reading and the one-step reading disagree on the winner (0.825 against 0.789) on the same papers. With the companion paper counted, the verdict on the loser depends on the depth: disbelief settles at 0.801, just above 4/5, but the default depth lands on the one late round below it. The proved bracket is on belief only (0.8285 to 0.8286 for chemiosmosis) and says nothing about disbelief",
         test="R08cCycle1_by_round; R08cCycle_checks; R08cCycle_1974; R08cCycle_by_round; R08cCycle_bracket; R08cCycle_between"),
    dict(id="R08d", title="The same attack with conformational coupling as a third statement",
         probes="regression: a case program 03 marks SILENT for weights, not for withdrawal", year="1997",
         correct="1997: chemiosmotic established, chemical intermediate refuted, conformational coupling established. Source: program 03 (Boyer 1997, PMID 9242922)",
         today="1997: established (19/23, 2/23), refuted (2/23, 19/23), conformational coupling unsupported (3/4, 0)", mark_today="SILENT",
         end="1997: established (19/21, 0), refuted (0, 19/21), conformational coupling unsupported (3/4, 0)", mark_end="SILENT",
         attack="1997: established (57/65, 2/65), refuted (2/65, 57/65), conformational coupling unsupported (3/4, 0). Also 1974: established (9/11, 1/22) where today has (3/4, 1/8)", mark_attack="SILENT",
         why="Conformational coupling has three in-vitro papers and nothing attacks or supports it further: 3/4 in every reading. A weights problem, as program 03 said. The pair is settled in 1974 here, where R08c is not, only because this chemiosmotic statement also holds Boyer 1973 (PMID 4517936), whose abstract does not mention a proton gradient",
         test="R08d_clean; R08d_verdicts; R08d_1997_three_ways; R08d_1974"),
    dict(id="R09", title="Spontaneous generation against biogenesis: Needham 1748, attacked by Spallanzani 1765",
         probes="a withdrawal year picked near the expected verdict, replaced by the historical attack and its own date", year="1877",
         correct="1877: biogenesis established, spontaneous generation refuted. Source: program 03 (Roll-Hansen 2018, PMID 30386943; the year is program 03's reading). Checked at review against Drews 2000 (PMID 10841971): in the 1870s the doctrine 'lost its role as an important concept'; that supports the decade, not the year. Direction: Spallanzani's criticism should lower Needham's item from 1765",
         today="contested (1/2, 1/4), contested (1/4, 1/2)", mark_today="FAIL",
         end="Needham withdrawn in 1877. unsupported (2/3, 0), unsupported (0, 2/3)", mark_end="SILENT",
         attack="unsupported (3/5, 1/10), unsupported (1/10, 3/5). Needham's item is 1/4 from 1765",
         mark_attack="SILENT",
         why="The wrong 'contested' goes, as with the end year, and for a dated reason. But one in-vitro paper only halves Needham, so the attack does less than the withdrawal (3/5 against 2/3). No weight step changes the 1877 mark (3/10 to 7/10: 0.565 to 0.630). Entered as a contradiction instead, the same paper is worse: 'contested' from 1765 to 1861. The attack rests on two secondary sources. One of them (Castellani 1991) says the essay had few echoes at the time, which the prototype cannot express, and records Needham's 1769 reply: as a polemic (weight 0) it changes nothing; as an experiment it restores Needham to 3/8 and 1877 reads (5/9, 1/6)",
         test="R09_clean; R09_items; R09_verdicts; R09_1877_three_ways; R09_as_contradiction; R09_kind_step; R09Reply_clean; R09Reply_as_polemic; R09Reply_if_it_had_weight; R09Reply_restored; R09Reply_never_above"),
    dict(id="R09-2013", title="The same world once the textbook sentence arrives (not scored by program 03)",
         probes="does a weakened old item still block today's verdict?", year="2013",
         correct="2013: biogenesis established, spontaneous generation refuted. Source: OpenStax Concepts of Biology, cell-structure-and-function-m45428-82, 'new cells arise from existing cells'",
         today="unsupported (3/4, 1/8), unsupported (1/8, 3/4)", mark_today="SILENT",
         end="established (6/7, 0), refuted (0, 6/7)", mark_end="PASS",
         attack="established (9/11, 1/22), refuted (1/22, 9/11)", mark_attack="PASS",
         why="Today Needham's 1748 broths alone hold both statements off a verdict in 2013. Halved by Spallanzani, they no longer do: 9/11 = 0.818. The pass is thin: it goes if Spallanzani is entered one weight step down (39/49 = 0.796), or if Needham's 1769 reply is given the weight of an experiment (15/19 = 0.789)",
         test="R09_verdicts; R09_2013_three_ways; R09_kind_step; R09Reply_if_it_had_weight"),
    dict(id="R11a", title="The amyloid hypothesis in 2023, with the 2024 retraction in the world",
         probes="a live dispute must stay contested; an attack must not act before its paper exists", year="2023",
         correct="2023: contested. Source: program 03 (Karran and De Strooper 2022, PMID 35177833: the benefit of the antibodies is 'under intense debate'; Herrup 2015, PMID 26007212). Direction: the 2024 retraction must not change 2023",
         today="contested (60/109, 43/109)", mark_today="PASS",
         end="contested (60/109, 43/109)", mark_end="PASS",
         attack="contested (60/109, 43/109); equal to the un-attacked opinion in every year before 2024", mark_attack="PASS",
         why="Timing falls out of the year filter: the note is dated 2024, so the attack has strength 0 until then (theorem R11_before_2024, for every earlier year)",
         test="R11_clean; R11_same_statement; R11_timeline; R11_three_ways; R11_before_2024"),
    dict(id="R11b", title="Lesne et al. 2006, retracted in 2024",
         probes="a retraction: the one withdrawal in program 03 with a dated notice", year="2025",
         correct="Rule: in 2025 still contested, and Lesne 2006 no longer counts (2025 differs from 2023). Source: Retraction Note, Nature 2024 (PMID 38914864; text read at review: 'The data cannot be verified from the records'); Europe PMC marks PMID 16541076 'Retracted Publication'",
         today="contested (60/109, 43/109), the same as 2023: the paper still counts in full", mark_today="INEXPRESSIBLE",
         end="Lesne withdrawn in 2024. contested (46/95, 43/95)", mark_end="PASS",
         attack="contested (2020/4127, 1849/4127), belief 0.489. Lesne 2006 goes from 7/10 to 7/50", mark_attack="PASS",
         why="The rule as program 03 tests it holds: 2025 differs from 2023 and is still contested. Read strictly ('no longer counts') it does not: the paper keeps a fifth of its weight, because an attack cannot remove an item (every weight is below 1). Entered as definitional the note leaves 0.0007 and gives 0.4842, the end-year number. The kind of a retraction note is a choice; the verdict does not hang on it here (contested from 3/10 to 999/1000)",
         test="R11_three_ways; R11_items_2025; R11_never_refuted; R11_kind_sensitivity"),
    dict(id="R11-news", title="Probe: the 2022 news investigation as a first paper for the same attack",
         probes="an attack that builds up over years with no date set; one borderline paper", year="2022; 2023; 2025",
         correct="Contested in 2022, 2023 and 2025 (a live dispute: Karran and De Strooper 2022, PMID 35177833). Direction: the 2022 report (Piller 2022, PMID 35862524) should lower belief from 2022, the retraction further from 2024",
         today="2022: contested (26/75, 43/75). 2023 and 2025: contested (60/109, 43/109). Cannot say that the item weakens", mark_today="INEXPRESSIBLE",
         end="n/a", mark_end="n/a",
         attack="attack strength 0, then 3/5 from 2022, then 11/13 from 2024. 2022: unsupported (43/190, 129/190). 2023: contested (145/292, 129/292). 2025: contested (1355/2776, 1247/2776). With the lecanemab trial dated by first publication (2022, not 2023): contested in every year, 2022 (145/292, 129/292)",
         mark_attack="SILENT",
         why="The direction is right in every year, but in 2022 belief falls to 0.226, under the 1/4 line, and the live dispute reads 'unsupported' until the 2023 trial. Found at review: that one wrong year comes from dating the lecanemab trial by its print issue (5 January 2023); PubMed has it published electronically in November 2022, and dated so the statement is contested throughout. Marked on program 03's dates. That the report is about Lesne 2006 is not verified from its abstract; two letters replying to it exist and are not entered",
         test="R11News_strengths; R11News_timeline; R11News_first_publication"),
    dict(id="S06", title="Synthetic: an early artefact, withdrawn by hand in 1970",
         probes="a withdrawal with no possible source", year="1965; 1970",
         correct="1965: A unsupported, B unsupported. 1970: A refuted, B established. Source: synthetic, by construction (program 03)",
         today="1970: unsupported (3/20, 7/10), unsupported (7/10, 3/20)", mark_today="SILENT",
         end="item withdrawn in 1970. 1970: refuted (0, 14/17), established (14/17, 0)", mark_end="PASS",
         attack="no real paper can attack a synthetic item, so it is left alone: as today, unsupported (3/20, 7/10), unsupported (7/10, 3/20)", mark_attack="SILENT",
         why="Probe with an invented attacking paper: disbelief in A is 7/9 (in vitro), 119/149 = 0.799 (mechanistic), 259/319 = 0.812 (RCT), 133/163 = 0.816 (meta-analysis). The verdict follows the kind of the invented paper: the answer goes in by hand again, through a different knob",
         test="S06_clean; S06_1970_three_ways; S06_synthetic_by_kind"),
    dict(id="R03a", title="Golgi's reticular theory against the neuron doctrine",
         probes="superseded support with no paper that undercuts it; a winner that sits exactly on the threshold", year="1906; 1955",
         correct="1906: neuron doctrine contested, reticular contested. 1955: neuron doctrine established, reticular refuted. Source: program 03 (Lopez-Munoz et al. 2006, PMID 17027775; the year 1955 is program 03's reading). Checked at review against Burkhardt et al. 2023 (PMID 37079688): 'Electron microscopy later confirmed the doctrine'; no year is given there either",
         today="1906: contested (1/3, 1/3) both. 1955: unsupported (2/3, 1/6), unsupported (1/6, 2/3)", mark_today="SILENT",
         end="program 03 withdrew nothing and scored SILENT. Its review: Golgi withdrawn by hand in 1955 gives (4/5, 0), (0, 4/5), a pass exactly on the threshold, unscored", mark_end="SILENT",
         attack="Palay 1956 contradicts the reticular claim. 1906: contested both. 1955: unsupported (2/3, 1/6), (1/6, 2/3). 1956: unsupported (8/11, 1/11), unsupported (1/7, 5/7)", mark_attack="SILENT",
         why="No verified paper undercuts Golgi's observation itself, and the one sourced attack is dated after both years asked. An undercut could not pass anyway: the neuron doctrine's own evidence is exactly 4/5, and an attack never removes an item entirely, so any remainder of Golgi keeps it below. Probe (Cajal 1888 as an undercut, through the neuron-doctrine statement): 1955 18/23 = 0.783, and 1906 turns from 'contested' to 'unsupported', against history. One of the two 1955 items (Palay and Palade, PMID 14381429) has an abstract that does not speak to the doctrine",
         test="R03a_clean; R03a_verdicts; R03a_three_ways; R03a_probe_items; R03a_probe; R03a_order_free; R03a_never_above"),
    dict(id="R05", title="Helicobacter against stress-driven acid, with NSAIDs",
         probes="regression: a case with no withdrawal must read exactly as today", year="1994; 2002",
         correct="1994: H. pylori established, acid/stress refuted. 2002: the same, and NSAID established. Source: program 03 (NIH consensus 1994, PMID 8007082; Huang et al. 2002, PMID 11809181; Lanas and Chan 2017, PMID 28242110)",
         today="1994: established (49/55, 0), refuted (0, 49/55). 2002: established (103/109, 0), refuted (0, 103/109), NSAID established (9/10, 0)", mark_today="PASS",
         end="no withdrawal: as today", mark_end="PASS",
         attack="no attack: as today, in every year (theorem R05_unattacked)", mark_attack="PASS",
         why="Nothing was withdrawn in program 03 and nothing needs attacking: the eradication trial carries the verdict",
         test="R05_clean; R05_unattacked; R05_verdicts; R05_nums"),
    dict(id="R05-doubt", title="Probe: the 1989 open question (pathogen or commensal?) and the 1985 ingestion experiment set against it",
         probes="a doubt with no data; an attack on an attack from real papers", year="1989; 1994; 2002",
         correct="1989: H. pylori unsupported (one observational paper; McKinlay et al. 1989, PMID 2813224, says 'many questions remain'). 1994 and 2002: as R05. Direction: a question that reports no data should move nothing; had it weight, the ingestion experiment (Marshall et al. 1985, PMID 3982345) should move H. pylori back up, never above its un-attacked value",
         today="1989: unsupported (1/2, 0). 1994: established (49/55, 0). 2002: established (103/109, 0)", mark_today="PASS",
         end="n/a", mark_end="n/a",
         attack="doubt entered as hypothesis: strength 0, every number as today. If entered as review (3/5): 1989 (1/5, 0), with the answer (7/20, 0); 1994 established (89/101, 0), with the answer (601/679, 0)",
         mark_attack="PASS",
         why="A question weighs 0, so it changes nothing: right here, but the prototype cannot say 'doubted' short of a paper with data, and the pass is by the choice of kind. With weight, the sign layer works on real papers: the answer halves the attack and belief returns part of the way, never above 1/2 (proved for every year and depth). Both aims are the first reader's reading: the 1989 abstract names no paper, and the 1985 experiment was published four years before the doubt",
         test="R05Doubt_clean; R05Doubt_nothing_moves; R05Doubt_if_it_had_weight; R05Doubt_restored; R05Doubt_never_above"),
]

# Program 03's "entered once" statements that the Lean file imports.
A2_DEFS = ["a2_R08a_0_0", "a2_R08a_0_1", "a2_R08c_0_0", "a2_R08c_0_1", "a2_R08d_0_0", "a2_R08d_0_1", "a2_R08d_1_0",
           "a2_R09_0_0", "a2_R09_0_1", "a2_R11a_0_0", "a2_R11b_0_0", "a2_S06_0_0", "a2_S06_0_1", "a2_R03a_0_0", "a2_R03a_0_1",
           "a2_R05_0_0", "a2_R05_0_1", "a2_R05_1_0"]

# Program 03's whole set (41 cases), from data/stress/03/cases.tsv, for the headline comparison.
P03_CASES = os.path.join(ROOT, "data", "stress", "03", "cases.tsv")
P03_IDS = ["R08a", "R08c", "R08d", "R09", "R11a", "R11b", "S06", "R03a", "R05"]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--cache", default=None, help="directory for the downloaded JSON (untrusted data)")
    args = ap.parse_args()
    if args.cache:
        os.makedirs(args.cache, exist_ok=True)
    os.makedirs(OUT, exist_ok=True)
    lean = open(LEAN).read()
    lean03 = open(LEAN03).read()
    # program 03's file also holds the double-entry (A1) encodings; kind and direction are checked
    # only on the "entered once" (A2) statements this case imports
    lean03_a2 = ""
    for name in A2_DEFS:
        m = re.search(rf"^def {name} : Statement.*?(?=^def |^/--|^theorem )", lean03, re.S | re.M)
        if not m:
            raise SystemExit(f"{name} not found in Rivals.lean")
        lean03_a2 += m.group(0)
    problems = []
    recs = {}
    fulltext = {}

    # 1 and 2: the record
    rows = []
    for p in PAPERS:
        pmid = p["pmid"]
        if pmid and not p.get("synthetic"):
            r = epmc(pmid, args.cache)
            if r is None:
                problems.append(f"PMID {pmid}: not on Europe PMC")
                rows.append([pmid, "?", p["author"], "?", p["kind"], p["stmt"], p["dir"], p["finding"], "no", "not found on Europe PMC", p["cases"], p["role"]])
                continue
            recs[pmid] = r
            year = int(r.get("pubYear"))
            authors = r.get("authorString", "")
            first = authors.split(",")[0].strip().rstrip(".") if authors else ""
            journal = ((r.get("journalInfo") or {}).get("journal") or {}).get("isoabbreviation") or (r.get("journalInfo") or {}).get("journal", {}).get("title", "")
            types = "; ".join((r.get("pubTypeList") or {}).get("pubType", []))
            if p["author"] and norm(p["author"]) not in norm(first):
                problems.append(f"PMID {pmid}: first author {first!r}, expected {p['author']!r}")
            text = norm(r.get("title", "")) + " " + norm(r.get("abstractText", ""))
            full = bioc(p["pmc"], args.cache) if p.get("pmc") else ""
            fulltext[pmid] = full
            if p.get("quote") and full is not None and norm(p["quote"]) not in text + " " + full:
                problems.append(f"PMID {pmid}: quote not found: {p['quote']!r}")
            # the Lean files must carry the Europe PMC year, and the kind and direction in the spec
            for src, name in ((lean, "Rivals03.lean"), (lean03, "Rivals.lean")):
                for y in re.findall(rf"pmid := {pmid}, year := (\d+)", src):
                    if int(y) != year:
                        problems.append(f"PMID {pmid}: {name} has year {y}, Europe PMC {year}")
            for src, name in ((lean, "Rivals03.lean"), (lean03_a2, "Rivals.lean (the A2 statements used here)")):
                for item in re.findall(rf"\{{ pmid := {pmid}, year := \d+, kind := \.(\w+)([^}}]*)\}}", src):
                    if p["kind"] in KINDS and item[0] != p["kind"]:
                        problems.append(f"PMID {pmid}: {name} has kind {item[0]}, spec {p['kind']}")
                    if p["kind"] in KINDS and ("polarity := .refutes" in item[1]) != (p["dir"] == "refutes"):
                        problems.append(f"PMID {pmid}: {name} and the spec disagree on the direction")
            if p["role"] in ("attack", "probe") and not re.search(rf"pmid := {pmid}, year := {year}", lean):
                problems.append(f"PMID {pmid}: attack paper not found in Rivals03.lean with year {year}")
            verified = p.get("verified", "record")
            how = p.get("how", "Europe PMC record (year, first author) matches this run; " + P03)
            how += f". Europe PMC types: {types}" + ("" if r.get("abstractText") else "; no abstract")
            rows.append([pmid, year, first or "(none listed)", journal, p["kind"], p["stmt"], p["dir"], p["finding"], verified, how, p["cases"], p["role"]])
        else:
            how = p["how"]
            if p.get("doi"):
                m = crossref(p["doi"], args.cache)
                cy = (m.get("issued", {}).get("date-parts") or [[None]])[0][0]
                fam = (m.get("author") or [{}])[0].get("family", "")
                if cy != p["year"]:
                    problems.append(f"DOI {p['doi']}: Crossref year {cy}, spec {p['year']}")
                if norm(p["author"]) not in norm(fam):
                    problems.append(f"DOI {p['doi']}: Crossref author {fam!r}, spec {p['author']!r}")
                how += f". doi:{p['doi']}, Crossref title: {(m.get('title') or ['?'])[0]}"
            rows.append([pmid, p["year"], p["author"], p["journal"], p["kind"], p["stmt"], p["dir"], p["finding"], p["verified"], how, p["cases"], p["role"]])

    # 3: the retraction links of Lesne 2006
    cc = ((recs.get(16541076) or {}).get("commentCorrectionList") or {}).get("commentCorrection", [])
    links = sorted((c.get("type"), c.get("id")) for c in cc if "Retraction" in (c.get("type") or ""))
    if links != [("Retraction in", "16541054"), ("Retraction in", "38914864")]:
        problems.append(f"PMID 16541076: retraction links are {links}, expected the 2006 and 2024 records")
    if "Retracted Publication" not in (recs.get(16541076, {}).get("pubTypeList") or {}).get("pubType", []):
        problems.append("PMID 16541076: not typed 'Retracted Publication'")
    if "Retraction Notice" not in (recs.get(38914864, {}).get("pubTypeList") or {}).get("pubType", []):
        problems.append("PMID 38914864: not typed 'Retraction Notice'")

    # 4: secondary Crossref records for Spallanzani 1765
    for doi, needle in SECONDARY_DOIS.items():
        m = crossref(doi, args.cache)
        if norm(needle) not in norm((m.get("title") or [""])[0]):
            problems.append(f"DOI {doi}: title does not contain {needle!r}")

    # 7 (added at review): quotes taken from web pages, and words in Europe PMC's full-text index
    pages = {}
    for pg in PAGES:
        text = fetch_text(pg["url"], args.cache, pg["name"])
        pages[pg["name"]] = text
        for q in pg["quotes"]:
            if text is not None and norm(q) not in text:
                problems.append(f"page {pg['url']}: quote not found: {q!r}")
    for pmid, phrase, expected in FT_WORDS:
        name = "ft_" + str(pmid) + "_" + re.sub(r"[^A-Za-z0-9]", "_", phrase) + ".json"
        hits = epmc_hits(f"EXT_ID:{pmid} AND SRC:MED AND {phrase}", args.cache, name)
        if (hits > 0) != expected:
            problems.append(f"PMID {pmid}: full-text index has {phrase} {'present' if hits else 'absent'}, expected the opposite")

    # attack quotes
    for a in ATTACKS:
        if a["pmid"]:
            r = recs.get(a["pmid"])
            text = norm(r.get("title", "")) + " " + norm(r.get("abstractText", "")) if r else ""
            text += " " + (fulltext.get(a["pmid"]) or "")
            if a.get("pmc") and fulltext.get(a["pmid"]) is None:
                continue  # the full text could not be fetched: warned above
            if norm(a["quote"]) not in text:
                problems.append(f"attack {a['id']}: quote not found in PMID {a['pmid']}: {a['quote']!r}")
        aid = a["id"].split(" (")[0]
        if (a["pmid"] or a["id"].startswith("needham69")) and aid not in lean:
            problems.append(f"attack {a['id']}: id not found in Rivals03.lean")
    # the reply to Spallanzani has no record of its own: its quote is checked on the page it came from
    if pages.get("page_persee_p91.html") is not None:
        a = next(x for x in ATTACKS if x["id"] == "needham69>spallanzani")
        if norm(a["quote"]) not in pages["page_persee_p91.html"]:
            problems.append(f"attack {a['id']}: quote not found on the Castellani 1991 page")

    # 5: theorems named in the case table exist
    theorems = set(re.findall(r"^theorem (\S+)", lean, re.M))
    for c in CASES:
        for t in c["test"].split("; "):
            if t not in theorems:
                problems.append(f"case {c['id']}: theorem {t} not in Rivals03.lean")
    unused = sorted(theorems - {t for c in CASES for t in c["test"].split("; ")})

    # 6: write
    def write(name, header, body):
        with open(os.path.join(OUT, name), "w", newline="") as f:
            w = csv.writer(f, delimiter="\t", lineterminator="\n")
            w.writerow(header)
            w.writerows(body)

    write("record.tsv", ["pmid", "year", "first_author", "journal", "kind", "statement", "direction", "finding", "verified", "how_verified", "cases", "role"], rows)
    write("attacks.tsv", ["attack_id", "attacker_statement", "target", "type", "paper", "quote", "verified", "scored", "cases", "note"],
          [[a["id"], a["attacker"], a["target"], a["type"], a["paper"], a["quote"], a["verified"], a["scored"], a["cases"], a["note"]] for a in ATTACKS])
    write("cases.tsv", ["id", "title", "probes", "year_asked", "correct", "observed_today", "mark_today", "observed_end_year", "mark_end_year",
                        "observed_attack", "mark_attack", "why", "test"],
          [[c["id"], c["title"], c["probes"], c["year"], c["correct"], c["today"], c["mark_today"], c["end"], c["mark_end"], c["attack"],
            c["mark_attack"], c["why"], "Stress.Attack.Rivals03: " + c["test"]] for c in CASES])

    def tally(key, cases):
        out = {}
        for c in cases:
            out[c[key]] = out.get(c[key], 0) + 1
        return out

    print(f"{len(rows)} record rows, {len(ATTACKS)} attack rows, {len(CASES)} cases -> {OUT}")
    order = ["PASS", "FAIL", "SILENT", "INEXPRESSIBLE", "n/a"]
    fmt = lambda t: ", ".join(f"{k} {t.get(k, 0)}" for k in order if k in t or k != "n/a")
    print("all rows       today", fmt(tally("mark_today", CASES)), "| end year", fmt(tally("mark_end", CASES)), "| attack", fmt(tally("mark_attack", CASES)))
    nine = [c for c in CASES if c["id"] in P03_IDS]
    print("program 03's 9 today", fmt(tally("mark_today", nine)), "| end year", fmt(tally("mark_end", nine)), "| attack", fmt(tally("mark_attack", nine)))

    # the whole program 03 set: A2, A2H, and A2 with the nine cases replaced by their attack marks
    p03 = list(csv.DictReader(open(P03_CASES), delimiter="\t"))
    ours = {c["id"]: c for c in nine}
    for c in nine:
        r = next(x for x in p03 if x["id"] == c["id"])
        if r["mark_A2"] != c["mark_today"] or r["mark_A2H"] != c["mark_end"]:
            problems.append(f"case {c['id']}: marks today/end year {c['mark_today']}/{c['mark_end']} differ from program 03's {r['mark_A2']}/{r['mark_A2H']}")
    whole, whole_alt = {}, {}
    for r in p03:
        m = ours[r["id"]]["mark_attack"] if r["id"] in ours else r["mark_A2"]
        whole[m] = whole.get(m, 0) + 1
        m = ours[r["id"]].get("alt", ours[r["id"]]["mark_attack"]) if r["id"] in ours else r["mark_A2"]
        whole_alt[m] = whole_alt.get(m, 0) + 1
    a2, a2h = {}, {}
    for r in p03:
        a2[r["mark_A2"]] = a2.get(r["mark_A2"], 0) + 1
        a2h[r["mark_A2H"]] = a2h.get(r["mark_A2H"], 0) + 1
    print(f"program 03's 41  A2 {fmt(a2)} | A2H {fmt(a2h)} | sourced attacks {fmt(whole)}")
    print(f"                 sourced attacks, the E. coli companion paper counted in full for R08c: {fmt(whole_alt)}")
    scored = [a for a in ATTACKS if a["scored"] == "yes"]
    print(f"scored attack edges: {len(scored)} ({', '.join(a['id'] for a in scored)})")
    print("theorems not named in a case:", ", ".join(unused) if unused else "none")
    for x in WARNINGS:
        print("WARNING " + x)
    if problems:
        print("\nPROBLEMS")
        for x in problems:
            print("  " + x)
        sys.exit(1)
    print("no problems")


if __name__ == "__main__":
    main()
