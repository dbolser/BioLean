"""Protein forms (decision D11): the canonical curie and the Lean expression of a protein form.

Mirrors `BioLean/ProteinForm.lean`. A form is a UniProt accession, an optional residue range (first and last residue,
inclusive) and a multiset of PSI-MOD modified residues, each with its position in the full-length sequence when known.
Its curie is the accession's, then `[a-b]` for a range, then `+MOD:n@pos` (or `+MOD:n`) per residue: positioned residues
first by position, then the rest by PSI-MOD id. The Lean tests pin the same curies.
"""
from __future__ import annotations

Residue = tuple[str, int | None]   # (PSI-MOD curie, position or None)


def canonical_residues(residues) -> list[Residue]:
    """Residues in the order `ProteinForm.sortResidues` gives: positioned by position, then the rest by PSI-MOD id."""
    return sorted(residues, key=lambda r: (0, r[1], r[0]) if r[1] is not None else (1, 0, r[0]))


def curie(protein: str, rng: tuple[int, int] | None = None, residues=()) -> str:
    """`ProteinForm.curie`: `UniProtKB:P29466[120-297]`, `UniProtKB:P42226+MOD:00046@407`."""
    out = protein + (f'[{rng[0]}-{rng[1]}]' if rng else '')
    for mod, pos in canonical_residues(residues):
        out += f'+{mod}@{pos}' if pos is not None else f'+{mod}'
    return out


def parse(c: str):
    """`ProteinForm.ofCurie?`: (accession curie, range or None, residues) or None if `c` is not a form curie."""
    head, *rest = c.split('+')
    rng = None
    if '[' in head:
        acc, _, r = head.partition('[')
        a, sep, b = r.removesuffix(']').partition('-')
        if not r.endswith(']') or not sep or not a.isdigit() or not b.isdigit() or '[' in r: return None
        head, rng = acc, (int(a), int(b))
    residues = []
    for r in rest:
        mod, at, pos = r.partition('@')
        if not mod or (at and not pos.isdigit()): return None
        residues.append((mod, int(pos) if at else None))
    return head, rng, residues


def normalise_range(rng, length: int | None):
    """A range over the whole chain is no range: Reactome gives most full-length proteins the range (1, length)."""
    if rng is None or rng == (None, None): return None
    if length is not None and rng == (1, length): return None
    return rng


def valid(rng, residues) -> bool:
    """`ProteinForm.valid`: the range runs forward from 1, positions lie in it, no two residues share a position."""
    ps = [p for _, p in residues if p is not None]
    if rng and not (1 <= rng[0] <= rng[1] and all(rng[0] <= p <= rng[1] for p in ps)): return False
    return all(p >= 1 for p in ps) and len(set(ps)) == len(ps)


def lean_expr(protein_expr: str, rng, residues, mod_name) -> str:
    """The Lean term `form p range [residues]` (helper `form` in `BioLean/Examples/ReactomeForms.lean`); `mod_name`
    maps a PSI-MOD curie to the Lean name of its entity. Residues are written in canonical order."""
    r = f'(some ({rng[0]}, {rng[1]}))' if rng else 'none'
    rs = ', '.join(f'⟨{mod_name(m)}, {f"some {p}" if p is not None else "none"}⟩' for m, p in canonical_residues(residues))
    return f'(form {protein_expr} {r} [{rs}])'
