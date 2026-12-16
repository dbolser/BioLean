import BioLean
import BioLean.Lib.Diseases.AtypicalHemolyticUremicSyndrome.JoinEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/atypical_hemolytic_uremic_syndrome/joins/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.AtypicalHemolyticUremicSyndrome

def gene_CFH_lossOfSurfaceComplementRegulation : Statement where
  id := "gene_CFH_lossOfSurfaceComplementRegulation"
  text := "CFH raises negative regulation of complement activation"
  claim := .effect g_cfh .pos (.process s_lossOfSurfaceComplementRegulation)
  evidence := [
    { pmid := 26074922, year := 2015, kind := .review, polarity := .supports, note := "A loss of regulation is a result of mutations in FH, FI, or CD46 genes, found in ~50% of the cases. FH mutations are frequently located in the C-terminal domains and result in reduced capacity of FH to bind C3b and the GAG of the cell membrane (211–213)." },
    { pmid := 26082779, year := 2015, kind := .review, polarity := .supports, note := "On healthy endothelial cells, deposited C3b is rapidly inactivated by regulatory molecules including FH, MCP, and FI." },
    { pmid := 42652191, year := 2026, kind := .review, polarity := .supports, note := "When these delicate regulatory mechanisms fail—often due to genetic variants in the CFH locus that impair the function of FH and FHL-1—the alternative pathway amplification loop proceeds unchecked on the surfaces of host tissues, particularly along the critical RPE–Bruch’s membrane interface [8]." },
    { pmid := 43018013, year := 2026, kind := .review, polarity := .supports, note := "Complement factor H is abundant in plasma, with a normal serum concentration of approximately 400 mg/L, regulating the alternative complement pathway in both the fluid phase and on cell surfaces." }
  ]

def gene_CD46_lossOfSurfaceComplementRegulation : Statement where
  id := "gene_CD46_lossOfSurfaceComplementRegulation"
  text := "CD46 raises negative regulation of complement activation"
  claim := .effect g_cd46 .pos (.process s_lossOfSurfaceComplementRegulation)
  evidence := [
    { pmid := 20838815, year := 2011, kind := .review, polarity := .supports, note := "C3b and C4b are also quickly inactivated by proteolytic cleavage into fragments iC3b, C3dg, C3c, C4c, C4d by the serine protease Factor I in the presence of cofactors: membrane cofactor protein (MCP) and complement receptor 1 (CR1, CD35) that are membrane bound and Factor H which is bound to host surfaces." },
    { pmid := 24161035, year := 2013, kind := .review, polarity := .supports, note := "Membrane-bound complement regulators include membrane cofactor protein (MCP/CD46), decay-accelerating factor (DAF/CD55), and CR1 (CD35) (Table 2). MCP acts as a cofactor for C3b and C4b cleavage by CFI (Fig. 3), but it only protects those cells on which it is expressed." },
    { pmid := 26082779, year := 2015, kind := .review, polarity := .supports, note := "On healthy endothelial cells, deposited C3b is rapidly inactivated by regulatory molecules including FH, MCP, and FI." },
    { pmid := 42866368, year := 2026, kind := .review, polarity := .supports, note := "CD46 functions as a cofactor for factor I to promote the inactivation of C3b and C4b." },
    { pmid := 43065411, year := 2026, kind := .observational, polarity := .supports, note := "CD46 (membrane cofactor protein, MCP) is a transmembrane cofactor for factor I that facilitates inactivation of C3b and C4b on the cell surface." }
  ]

def gene_CFI_lossOfSurfaceComplementRegulation : Statement where
  id := "gene_CFI_lossOfSurfaceComplementRegulation"
  text := "CFI raises negative regulation of complement activation"
  claim := .effect g_cfi .pos (.process s_lossOfSurfaceComplementRegulation)
  evidence := [
    { pmid := 26074922, year := 2015, kind := .review, polarity := .supports, note := "In this disease, complement induces glomerular endothelium damage, secondary to unrestricted complement activation with C5b–9 deposits on the endothelial cells surface. A loss of regulation is a result of mutations in FH, FI, or CD46 genes, found in ~50% of the cases." },
    { pmid := 26082779, year := 2015, kind := .review, polarity := .supports, note := "On resting cells, C3b will immediately be inactivated to iC3b by the action of FI and the assistance of cofactors (FH, MCP, CR1)." },
    { pmid := 43081054, year := 2026, kind := .observational, polarity := .supports, note := "Impaired CFI function, resulting from CFI mutation, impairs C3b cleavage and drives C3 convertase amplification, enabling unchecked C3a, C5a, and C5b-9 generation." }
  ]

def gene_THBD_lossOfSurfaceComplementRegulation : Statement where
  id := "gene_THBD_lossOfSurfaceComplementRegulation"
  text := "THBD raises negative regulation of complement activation"
  claim := .effect g_thbd .pos (.process s_lossOfSurfaceComplementRegulation)
  evidence := [
    { pmid := 19625716, year := 2009, kind := .review, polarity := .supports, note := "In vitro, thrombomodulin binds to C3b and factor H (CFH) and negatively regulates complement by accelerating factor I-mediated inactivation of C3b in the presence of cofactors, CFH or C4b binding protein." },
    { pmid := 24161035, year := 2013, kind := .review, polarity := .supports, note := "THBD enhances CFI-mediated inactivation of C3b on the cell surface in the presence of the cofactor CFH." },
    { pmid := 41613109, year := 2025, kind := .review, polarity := .supports, note := "In addition, cultured cells expressing THBD variants had decreased capacity to inactivate C3b and to activate procarboxypeptidase B and thus were less protected from activated complement (51)." }
  ]

def gene_CFB_gainOfFunctionC3ConvertaseActivity : Statement where
  id := "gene_CFB_gainOfFunctionC3ConvertaseActivity"
  text := "CFB raises alternative complement pathway activation"
  claim := .effect g_cfb .pos (.process s_gainOfFunctionC3ConvertaseActivity)
  evidence := [
    { pmid := 21902819, year := 2011, kind := .review, polarity := .supports, note := "On a foreign surface, such as a bacterium, C3b binds CFB, which is then cleaved by Factor D to form the C3 convertase C3bBb." },
    { pmid := 41613109, year := 2025, kind := .review, polarity := .supports, note := "Although early studies did not establish an association between CFB variants and CM-HUS (47), subsequent research identified a subset of patients harboring gain-of-function mutations in CFB. These variants enhance the formation and stability of the C3bBb convertase and/or confer resistance to inactivation by complement regulators (44)." },
    { pmid := 41663882, year := 2026, kind := .observational, polarity := .supports, note := "Upon interaction with hydrolyzed C3, FB is cleaved by FD into the Ba (noncatalytic) and Bb (catalytic) fragments to generate the AP C3 convertase C3bBb." },
    { pmid := 41984992, year := 2026, kind := .mechanistic, polarity := .supports, note := "Cfb assembles with C3b to form the alternative pathway C3 convertase C3bBb [25]." },
    { pmid := 43163781, year := 2026, kind := .review, polarity := .supports, note := "Hydrolysed C3 (C3(H20)) binds factor B, which is subsequently cleaved by factor D—activated from its inactive precursor pro-factor D by mannose-binding lectin associated serine protease 3 (MASP-3)—to generate Bb, leading to the formation of the AP C3 convertase (C3bBb)." }
  ]

def gene_C3_gainOfFunctionC3ConvertaseActivity : Statement where
  id := "gene_C3_gainOfFunctionC3ConvertaseActivity"
  text := "C3 raises alternative complement pathway activation"
  claim := .effect g_c3 .pos (.process s_gainOfFunctionC3ConvertaseActivity)
  evidence := [
    { pmid := 41613109, year := 2025, kind := .review, polarity := .supports, note := "It can bind to pathogens and host cell surfaces, where it associates with factor B. The C3b-factor B complex is cleaved by complement factor D, generating C3bBb (C3 convertase), which further amplifies C3 activation in a positive feedback loop." },
    { pmid := 42644109, year := 2026, kind := .observational, polarity := .supports, note := "Among these, C3 mutations are particularly pathogenic because they stabilize C3 convertase, resist degradation by complement regulators, and cause constitutive activation, leading to excessive C5b-9 membrane attack complex formation, endothelial injury, microvascular thrombosis, platelet consumption, hemolysis, and AKI." },
    { pmid := 42787374, year := 2026, kind := .review, polarity := .supports, note := "In the alternative pathway (left), spontaneous hydrolysis of C3 generates C3(H2O), which associates with Factor B (FB); Factor D (FD) cleaves Factor B to produce the fluid-phase C3 convertase C3(H2O)Bb. Surface-deposited C3b similarly recruits Factor B and Factor D to form the amplification loop convertase C3bBb, driving progressive C3b deposition on unprotected surfaces." },
    { pmid := 43018013, year := 2026, kind := .review, polarity := .supports, note := "Once the C3b formed has bound to the surface of a pathogen, it can function as an opsonin, marking pathogens as foreign cells and stimulating phagocytosis by the host. In addition, it can propagate the activation of the complement system in an amplification loop by binding to factor B and undergoing cleavage by factor D to create the C3bBb complex, another C3 convertase that is stabilized by the P factor (properdin), to cleave new C3 molecules into C3a and C3b." },
    { pmid := 43099034, year := 2026, kind := .review, polarity := .supports, note := "Activator-bound C3b and factor B (FB) form the alternative pathway (AP) C3 convertase C3bBb1 that cleaves C3 and thereby creates an amplification loop." },
    { pmid := 43163781, year := 2026, kind := .review, polarity := .supports, note := "Hydrolysed C3 (C3(H20)) binds factor B, which is subsequently cleaved by factor D—activated from its inactive precursor pro-factor D by mannose-binding lectin associated serine protease 3 (MASP-3)—to generate Bb, leading to the formation of the AP C3 convertase (C3bBb)." }
  ]

def gene_DGKE_dgkeLossAndProthromboticEndothelialSignaling : Statement where
  id := "gene_DGKE_dgkeLossAndProthromboticEndothelialSignaling"
  text := "DGKE raises diacylglycerol kinase activity"
  claim := .effect g_dgke .pos (.activity s_dgkeLossAndProthromboticEndothelialSignaling)
  evidence := [
    { pmid := 23542698, year := 2013, kind := .observational, polarity := .supports, note := "DGKE is found in endothelium, platelets and podocytes. Arachidonic acid-containing diacylglycerols (DAG) activate protein kinase C (PKC), which promotes thrombosis, and DGKE normally inactivates DAG signaling." },
    { pmid := 42077707, year := 2026, kind := .observational, polarity := .supports, note := "Loss-of-function mutations in DGKE result in sustained activation of the DAG-protein kinase C (PKC) pathway, leading to thrombosis, endothelial activation, and podocyte dysfunction [13]." }
  ]

def drug_eculizumab_macMediatedEndothelialActivation : Statement where
  id := "drug_eculizumab_macMediatedEndothelialActivation"
  text := "eculizumab lowers MAC-mediated endothelial activation"
  claim := .effect eculizumab .neg (.process s_macMediatedEndothelialActivation)
  evidence := [
    { pmid := 26082779, year := 2015, kind := .review, polarity := .supports, note := "The therapeutic monoclonal antibody, Eculizumab, targets human C5 and blocks cleavage by C5 convertases (326). The Eculizumab binding epitope on C5 interacts with the contact interface between C5 and the C5 convertase (211) preventing the entry of C5 into the C5 convertase and blocking further cleavage and generation of the bioactive fragments C5a and C5b-9." },
    { pmid := 42509201, year := 2026, kind := .review, polarity := .supports, note := "Eculizumab, 7D4, crovalimab and 10B6 inhibit C5 cleavage, preventing both C5a generation and membrane attack complex (MAC) formation, whereas 2B11 and 4G2 selectively inhibit MAC assembly by preventing C7 binding to C5b6 while preserving C5 cleavage and C5a generation." },
    { pmid := 42755219, year := 2026, kind := .review, polarity := .supports, note := "Anti‐C5 monoclonal antibodies (e.g., crovalimab, eculizumab, and ravulizumab) prevent C5 cleavage and MAC formation." },
    { pmid := 42787374, year := 2026, kind := .review, polarity := .supports, note := "Anti-C5 monoclonal antibodies—eculizumab, ravulizumab, pozelimab, and crovalimab—prevent C5 cleavage, blocking both C5a-mediated inflammatory signaling and membrane attack complex assembly." },
    { pmid := 42939591, year := 2026, kind := .review, polarity := .supports, note := "By using C5 inhibitors such as eculizumab, C5 cleavage can be blocked, thereby inhibiting the generation of downstream C5a and C5b-9." },
    { pmid := 42941491, year := 2026, kind := .observational, polarity := .supports, note := "Given that terminal complement pathway activation mediates microvascular injury, eculizumab therapy was initiated to selectively inhibit C5 cleavage, thereby blocking complement-mediated endothelial damage and arresting the progression of thrombotic microangiopathy [6,7]." },
    { pmid := 42973488, year := 2026, kind := .observational, polarity := .supports, note := "Eculizumab changed outcomes by specifically blocking C5 cleavage and preventing terminal complement complex formation (14, 15)." },
    { pmid := 43036910, year := 2026, kind := .inVitro, polarity := .supports, note := "Eculizumab, the first approved C5 inhibitor for PNH, exerts its effect by preventing C5 cleavage; it blocks the generation of both C5a and C5b [12]." },
    { pmid := 43088961, year := 2026, kind := .observational, polarity := .supports, note := "Eculizumab, an anti-C5 monoclonal antibody, inhibits terminal complement activation, thereby preventing further endothelial injury and promoting hematologic and, in some patients, renal recovery [5,6]." },
    { pmid := 43163781, year := 2026, kind := .review, polarity := .supports, note := "Eculizumab/ravulizumab is a humanized monoclonal antibody that binds to C5, preventing its proteolytic cleavage into C5a and C5b." }
  ]

end BioLean.Diseases.AtypicalHemolyticUremicSyndrome
