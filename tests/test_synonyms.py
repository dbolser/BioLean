"""C22: which Cell Ontology exact synonyms may stand for a cell type in a meaning (`biolean.synonyms.cell_widens`)."""
from biolean.synonyms import cell_widens, widens


def test_a_cell_synonym_that_lacks_a_qualifier_widens_it():
    assert cell_widens("liver-resident natural killer cell", "hepatic NK", set())  # liver NK cells include cNK
    assert not cell_widens("liver-resident natural killer cell", "liver-specific natural killer cell", set())
    assert cell_widens("mature T cell", "CD3e-positive T cell", set())
    assert cell_widens("CD8-positive, CD28-negative, alpha-beta regulatory T cell", "CD8+CD28- T cell", set())
    assert not cell_widens("CD8-positive, CD28-negative, alpha-beta regulatory T cell", "CD8+CD28- T(reg)", set())
    assert cell_widens("microglial cell", "brain-resident macrophage", set())  # border macrophages are too
    assert not cell_widens("tissue-resident macrophage", "fixed macrophage", set())
    assert not cell_widens("immature B cell", "newly formed B cell", set())
    assert not cell_widens("CD4-positive, alpha-beta T cell", "CD4-positive, alpha-beta T-lymphocyte", set())
    assert not cell_widens("central nervous system macrophage", "CNS macrophage", set())  # "central" is no qualifier


def test_a_cell_synonym_that_names_a_marker_names_every_one():
    assert cell_widens("CD14-positive, CD16-positive monocyte", "CD16+ monocyte", set())  # non-classical ones too
    assert not cell_widens("CD14-positive, CD16-low monocyte", "intermediate monocyte, human", set())  # no CD named
    assert not cell_widens("CD8-alpha-positive thymic conventional dendritic cell",
                           "CD8alpha-alpha-positive thymic conventional dendritic cell", set())
    assert not cell_widens("lung resident memory CD8-positive, CD103-positive, alpha-beta T cell",
                           "lung TRM CD8-positive, integrin alpha E-positive cell", set())
    assert not cell_widens("CD16-negative, CD56-bright natural killer cell, human",
                           "CD56-bright cytokine secreting NK cell", set())
    assert not cell_widens("CD16-positive, CD56-dim natural killer cell, human", "cytotoxic CD56-dim NK cell", set())
    # CD56-bright stands for CD16-negative only, CD56-dim for CD16-positive only
    assert cell_widens("CD16-positive, CD56-bright natural killer cell", "CD56-bright natural killer cell", set())
    assert cell_widens("CD16-negative, CD56-dim natural killer cell", "CD56-dim natural killer cell", set())


def test_a_one_word_cell_synonym_needs_no_qualifier_but_may_not_name_a_parent():
    assert not cell_widens("Gr1-high myeloid suppressor cell", "MDS.Gr1hi", set())
    assert not cell_widens("natural T-regulatory cell", "nTreg", set())
    assert cell_widens("CD4-positive helper T cell", "Th", {"th"})
    assert cell_widens("made-up cell", "Leukocytes", {"leukocyte"})  # a name of a term above, folded


def test_hpo_widens_keeps_its_rule():
    assert widens("Recurrent pneumonia", "Pulmonary infection", set())
    assert not widens("Recurrent pneumonia", "Multiple pulmonary infections", set())
