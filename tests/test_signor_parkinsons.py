import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts/diseases"))
from signor_parkinsons import compare  # noqa: E402


def test_mapper_preserves_direction_sign_and_citation():
    endpoints = {
        ("CHEBI", "CHEBI:1"): ("Stress", ""),
        ("SIGNOR", "SIGNOR-C1"): ("Complex activity", ""),
        ("UNIPROT", "P12345"): ("Complex activity", "Protein is only one subunit"),
    }
    link = {"id": "stress__complex", "agent": "Stress", "target": "Complex activity", "effect": "raises"}
    base = {
        "databasea": "CHEBI", "ida": "CHEBI:1", "databaseb": "SIGNOR", "idb": "SIGNOR-C1",
        "effect": "up-regulates activity", "pmid": "12345", "signor_id": "SIGNOR-1",
    }
    rows = [
        base,
        dict(base, effect="down-regulates activity", pmid="23456", signor_id="SIGNOR-2"),
        dict(base, databaseb="UNIPROT", idb="P12345"),
        dict(base, databaseb="CHEBI"),
        dict(base, databasea="SIGNOR", ida="SIGNOR-C1", databaseb="CHEBI", idb="CHEBI:1"),
        dict(base, pmid=""),
        dict(base, pmid="0"),
        dict(base, effect="form complex"),
    ]
    matching, opposing, proxy = list(compare(rows, [link], endpoints))
    assert matching == {
        "link": "stress__complex", "signor_id": "SIGNOR-1",
        "regulator_id": "CHEBI:CHEBI:1", "target_id": "SIGNOR:SIGNOR-C1",
        "signor_effect": "up-regulates activity", "pmid": "12345",
        "sign_agreement": "yes", "mapping_limits": "",
    }
    assert opposing["sign_agreement"] == "no"
    assert opposing["pmid"] == "23456"
    assert proxy["sign_agreement"] == "unassessable"
    assert proxy["mapping_limits"] == "Protein is only one subunit"
