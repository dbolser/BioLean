"""Shared test setup."""

import pytest


@pytest.fixture(autouse=True)
def _europepmc_full_text(monkeypatch: pytest.MonkeyPatch) -> None:
    """The stand-in fetches serve Europe PMC's full-text URLs, so tests read full texts from there; the live default
    is PMC's efetch (G3.24-c). A test that wants PMC sets `text_from="pmc"` or the variable itself."""
    monkeypatch.setenv("BIOLEAN_FULL_TEXT", "europepmc")
