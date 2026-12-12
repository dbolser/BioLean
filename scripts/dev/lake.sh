#!/bin/sh
# Run lake in this checkout the BioLean way (TODO.md rule 6). Use it for every lake command:
#   scripts/dev/lake.sh build                 # whole default build
#   scripts/dev/lake.sh build BioLean.Foo     # one module and what it imports
#   scripts/dev/lake.sh env lean File.lean
#
# What it does:
# 1. In a git worktree with no .lake/packages, links the main checkout's packages (mathlib and
#    friends) instead of cloning and building them again.
# 2. Turns on Lake's shared artifact cache (also set in lakefile.toml; the variables cover
#    branches made before that). Every module any checkout builds is stored once, keyed by a hash
#    of its inputs, so a new worktree compiles only what its own change touches. Files are
#    hard-linked into .lake/build, so `lake env lean` and scripts that read .lake/build still work.
# 3. Waits for the one build lock, and caps Lean's threads, so builds never run side by side
#    (a single lean process can take 7 to 11 GB).
set -eu

root=$(git rev-parse --show-toplevel)
main=$(dirname "$(git -C "$root" rev-parse --path-format=absolute --git-common-dir)")

if [ "$root" != "$main" ] && [ ! -e "$root/.lake/packages" ] && [ -d "$main/.lake/packages" ]; then
  mkdir -p "$root/.lake"
  ln -s "$main/.lake/packages" "$root/.lake/packages"
  echo "lake.sh: linked $root/.lake/packages -> $main/.lake/packages" >&2
fi

cd "$root"
export LAKE_ARTIFACT_CACHE=true LAKE_RESTORE_ARTIFACTS=true LEAN_NUM_THREADS=2
exec flock "${BIOLEAN_LAKE_LOCK:-/tmp/biolean-lake.lock}" lake "$@"
