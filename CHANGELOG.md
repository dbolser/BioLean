# CHANGELOG

Findings and decisions, dated. Code history is in `git log`; this records what we learned.

Since 2026-12-18 (C19) each entry is its own file in [`changelog.d/`](changelog.d/), named
`YYYY-MM-DD-<task>.md` (for example `2026-12-18-C16-a.md`), so pull requests that land the same day never edit the
same file. Do not add entries here.

- **Read it as one file, newest first:** `uv run scripts/dev/changelog.py` (add `-d 7` for the last 7 days).
- **Add an entry:** create `changelog.d/<today>-<task id>.md` starting `## <today> (<task id>: <headline>)`, then
  bullets as before. If that name exists (a second round the same day), add `-2`.
- `uv run scripts/dev/changelog.py --check` (also run by `pytest`) lists misnamed fragments.
