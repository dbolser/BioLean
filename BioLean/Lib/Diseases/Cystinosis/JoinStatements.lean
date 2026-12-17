import BioLean
import BioLean.Lib.Diseases.Cystinosis.JoinEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/cystinosis/joins/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Cystinosis

def drug_cysteamine_intralysosomalCystineAccumulationAndLysosomalDysfunction : Statement where
  id := "drug_cysteamine_intralysosomalCystineAccumulationAndLysosomalDysfunction"
  text := "cysteamine lowers intralysosomal cystine accumulation (depletes lysosomal cystine)"
  claim := .effect cysteamine .neg (.phenotype s_intralysosomalCystineAccumulationAndLysosomalDysfunction)
  evidence := [
    { pmid := 2988568, year := 1985, kind := .inVitro, polarity := .supports, note := "Intracellular cysteamine then enters the lysosome and reacts with free cystine to form cysteamine-cysteine mixed disulfide and cysteine which move into the cytosol and the incubation medium where they participate in further interchange reactions with free thiols present there, namely WR-1065 and glutathione." },
    { pmid := 4026796, year := 1985, kind := .inVitro, polarity := .supports, note := "We conclude that cysteamine depletes lysosomes of cystine by participating in a thiol-disulphide interchange reaction to produce cysteine and cysteine-cysteamine mixed disulphide, both of which traverse the cystinotic leucocyte lysosomal membrane." },
    { pmid := 3821824, year := 1987, kind := .observational, polarity := .supports, note := "Two children begun on the protocol before two years of age had a striking decrease in the number of corneal crystals in the cysteamine-treated eye within four to five months of entering the study." },
    { pmid := 2088469, year := 1990, kind := .review, polarity := .supports, note := "Cysteamine is a weak base which enters the cystinotic lysosome and reacts with cysteamine. forming a mixed disulfide of half-cystine and cysteamine. This mixed disulfide rapidly exits the lysosome via the transport system for cationic amino acids which is normal in cystinosis." },
    { pmid := 25114580, year := 2014, kind := .review, polarity := .supports, note := "Treatment consists of administration of cysteamine, resulting in depletion of cystine that is trapped inside the lysosomes." },
    { pmid := 31177550, year := 2019, kind := .review, polarity := .supports, note := "Oral cysteamine therapy drastically lowers intracellular cystine and, while it does not ameliorate the Fanconi syndrome, slows the progression of CKD,6, 7 delays the need for renal replacement therapy,10, 11, 12 enhances growth, and prevents late complications of the disease.13" },
    { pmid := 35203319, year := 2022, kind := .review, polarity := .supports, note := "It is effective because cysteamine reacts with cystine within the lysosomes to form a product exported by the intact lysine carrier [5], reducing the cystine concentration to the level of the obligate heterozygous parents who do not develop any of the phenotypic features." }
  ]

def gene_CTNS_ctnsLysosomalCystineTransporterDeficiency : Statement where
  id := "gene_CTNS_ctnsLysosomalCystineTransporterDeficiency"
  text := "CTNS lowers lysosomal cystine transporter deficiency (its normal product exports cystine from lysosomes)"
  claim := .effect g_ctns .neg (.phenotype s_ctnsLysosomalCystineTransporterDeficiency)
  evidence := [
    { pmid := 11689434, year := 2001, kind := .inVitro, polarity := .supports, note := "We conclude that cystinosin represents a novel H(+)-driven transporter that is responsible for cystine export from lysosomes, and propose that cystinosin homologues, such as mammalian SL15/Lec35 and Saccharomyces cerevisiae ERS1, may perform similar transport processes at other cellular membranes." },
    { pmid := 15128704, year := 2004, kind := .inVitro, polarity := .supports, note := "The causative gene, CTNS, encodes a seven transmembrane domain protein, cystinosin, which we recently identified as a H+-driven cystine transporter using an in vitro transport assay." },
    { pmid := 18337546, year := 2008, kind := .inVitro, polarity := .supports, note := "Nephropathic cystinosis is a lysosomal disorder caused by functional defects of cystinosin, which mediates cystine efflux into the cytosol." },
    { pmid := 22232659, year := 2012, kind := .inVitro, polarity := .supports, note := "In humans, cystinosin exports the proteolysis-derived dimeric amino acid cystine from lysosomes and is impaired in cystinosis." }
  ]

end BioLean.Diseases.Cystinosis
