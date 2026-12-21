## 2026-12-21 (atomic-evidence-cache: a damaged cache file is a miss, and writes are atomic)

- **Cause.** A server restart left 23 zero-byte files under `~/.cache/biolean/evidence/http`. `Cache.get` parsed them and
  raised a JSON error, so every later search crashed until someone deleted them by hand. `put` renamed a temp file
  into place but never flushed it to disk, so a crash could keep an empty file.
- **Fix.** `Cache.get`, `ModelCalls` (every model-call cache, including pending mode) and the `same_as` lookup of
  `CachedModel` read through `biolean.model_calls.read_json`: a missing, empty, cut-off or non-UTF-8 file is a miss, so
  the paper or answer is fetched again and the new write replaces it. `Cache.put` and `write_cache` write through
  `write_atomic` (own temp file, flush and fsync, rename, fsync of the folder; no temp file left after a failed write).
- **Proof.** `tests/test_evidence_cache_damage.py`, 20 offline tests in a tmp dir; 19 fail on the old code.
  `uv run pytest`: 661 passed, 5 skipped. No existing cache file was changed.
- **Not covered.** Caches that are not the shared evidence cache and read JSON on their own (`def_functions.py`,
  `genereviews.py`, `attack_*` fetch caches) still crash on an empty file.
