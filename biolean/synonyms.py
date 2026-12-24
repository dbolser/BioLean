"""Which exact synonyms of an ontology term may stand for it in a link's meaning (G3.12r-l for HPO, C22 for CL).

HPO and CL keep EXACT synonyms that name a broader thing than the label: HPO's legacy merge strings ("Pulmonary
infection" on Recurrent pneumonia), CL's looser names ("liver NK cell" on liver-resident natural killer cell, "CD16+
monocyte" on CD14-positive, CD16-positive monocyte). A meaning that lists them lets a quote on the broader thing pass,
so `widens` leaves out a synonym that lacks one of the label's qualifiers or that is a name of a term above it.
"""

from __future__ import annotations

import re

Qualifiers = list[tuple[frozenset[str], frozenset[str]]]


def _qualifiers(pairs: tuple[tuple[str, str], ...]) -> Qualifiers:
    """A label word on the left needs a synonym word from the right (or the left) to keep its sense."""
    return [(frozenset(q.split()), frozenset((q + " " + ok).split())) for q, ok in pairs]


# G3.12r-l: words that narrow a sign. "Susceptibility" keeps recurrence, not the reverse: "Bruisability" is Bruising
# susceptibility.
HPO_QUALIFIERS = _qualifiers((
    ("recurrent recurring episodic intermittent", "recurrence repeated multiple frequent susceptibility episodes "
                                                  "episode paroxysmal"),
    ("chronic", "persistent longstanding end"),  # "End-stage renal disease" for stage 5 chronic kidney disease
    ("progressive", "progressing progression deterioration"),  # deterioration is getting worse
    # not "global": Global developmental delay is HPO's general term; absence (petit mal) seizures are generalized
    ("generalized generalised", "diffuse global absence petit"),
    ("severe profound", "extreme"),
    ("mild", ""),
))

# C22: words that pick a cell type out of a broader population. Not "alpha-beta" (CD4 and CD8 T cells are alpha-beta
# T cells in all but name; CL's own synonyms drop it), not "central" ("CNS macrophage") and not a species (", human":
# the species of a quote's cells is pinned and counted apart). Not "thymocyte": DN3, DN4 and DP cells are thymocytes
# by name.
CL_QUALIFIERS = _qualifiers((
    # polymorphonuclear neutrophils are segmented, mature ones; CL's mature microglia are activated or reactive and
    # its immature ones resting or quiescent
    ("mature", "activated reactive polymorphonuclear polynuclear"),
    ("immature", "newly resting quiescent"),  # newly formed B cell
    ("naive", ""),
    ("memory", "temra tscm tem tcm trm"),
    ("activated", ""),
    ("resident", "fixed resting specific trm"),  # fixed macrophage, resting histiocyte; liver-specific NK cell
    ("regulatory", "treg ntreg reg"),  # T(reg)
    ("exhausted", "tex"),
    ("cycling", "proliferating"),
    ("effector", "temra"),
    ("suppressor", ""),
    ("conventional", "classical"),  # DC1 and type 1 DC are cDC1, not every conventional dendritic cell
    ("microglial", "microglia microgliocyte hortega"),  # brain-resident macrophages include border macrophages
))

# a marker the label names by CD number (with its state, if a name stands for one state only) and a synonym may name
# otherwise: CD103 is integrin alpha-E, and CL defines its CD56-bright NK cells as the CD16-negative ones and its
# CD56-dim as the CD16-positive
MARKER_NAMES = {"cd103": ("integrin alpha e",), "cd16-negative": ("cd56-bright",), "cd16-positive": ("cd56-dim",)}


def words(name: str) -> set[str]:
    return set(re.findall(r"(?:non-)?[a-z]+", name.lower()))  # "non-progressive" is not "progressive"


def folded(name: str) -> str:
    """A name with case, punctuation, word order and a plural s ignored ("Infections, pulmonary" = "pulmonary
    infection")."""
    return " ".join(sorted(re.sub(r"s$", "", w) for w in re.findall(r"[a-z0-9]+", name.lower())))


def cd_markers(name: str) -> set[str]:
    """The CD numbers a name gives ("CD8-alpha" and "CD8alpha" give cd8; "CD11b" gives cd11b)."""
    return set(re.findall(r"\bcd\d+(?:[a-z](?![a-z]))?", name.lower()))


def widens(label: str, synonym: str, broader: set[str], qualifiers: Qualifiers = HPO_QUALIFIERS) -> bool:
    """Whether an exact synonym names a broader thing than `label`: it lacks one of the label's qualifiers, or it is a
    name of a term above it (`broader`, folded by `folded`)."""
    have, want = words(synonym), words(label)
    return any(want & q and not have & ok for q, ok in qualifiers) or folded(synonym) in broader


def _other_names(marker: str, label: str) -> tuple[str, ...]:
    """The names other than its CD number that stand for `marker` in the state `label` gives it."""
    states = re.findall(rf"\b{marker}-(positive|negative)\b", label.lower())
    return MARKER_NAMES.get(marker, ()) + tuple(n for st in states for n in MARKER_NAMES.get(f"{marker}-{st}", ()))


def cell_widens(label: str, synonym: str, broader: set[str]) -> bool:
    """`widens` for a Cell Ontology cell type (C22), with two changes. A one-word synonym is a code or abbreviation
    ("nTreg", "MDS.Gr1hi", ImmGen's "NK.49D+.Sp") and needs no qualifier; it still may not name a term above. A
    synonym that names a CD marker must name every CD marker of the label: "CD16+ monocyte" is not the
    CD14-positive, CD16-positive monocyte, as non-classical monocytes are CD16-positive too."""
    if folded(synonym) in broader:
        return True
    if " " not in synonym.strip():
        return False
    gave = cd_markers(synonym)
    lacks = {m for m in cd_markers(label) - gave if not any(n in synonym.lower() for n in _other_names(m, label))}
    return widens(label, synonym, set(), CL_QUALIFIERS) or bool(gave and lacks)
