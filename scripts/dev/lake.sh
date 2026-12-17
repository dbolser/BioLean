#!/bin/sh
# Run lake in this checkout the BioLean way (TODO.md rule 6). Use it for every lake command:
#   scripts/dev/lake.sh build                 # whole default build
#   scripts/dev/lake.sh build BioLean.Foo     # one module and what it imports
#   scripts/dev/lake.sh env lean File.lean
#   scripts/dev/lake.sh attack2               # the opt-in Attack2 target, one module at a time
#
# What it does:
# 1. In a git worktree with no .lake/packages, links the main checkout's packages (mathlib and
#    friends) instead of cloning and building them again.
# 2. Turns on Lake's shared artifact cache (also set in lakefile.toml; the variables cover
#    branches made before that). Every module any checkout builds is stored once, keyed by a hash
#    of its inputs, so a new worktree compiles only what its own change touches. Files are
#    hard-linked into .lake/build, so `lake env lean` and scripts that read .lake/build still work.
# 3. Waits for the one build lock, and caps Lean's threads, so builds never run side by side
#    (a single lean process can take 7 to 21 GB).
# 4. `attack2` builds what the Attack2 modules import in one lake call, then each Attack2 module
#    in its own call, in import order. Lake runs independent modules in parallel, and three
#    Attack2 modules side by side (19 GB beside 5 to 7 GB each) nearly ran a 30 GB machine out
#    of memory (01b-E17); one call per module keeps one big lean process at a time.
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
lock=${BIOLEAN_LAKE_LOCK:-/tmp/biolean-lake.lock}

if [ "${1:-}" = attack2 ]; then
  # The Attack2 target's globs in lakefile.toml, sorted so each module comes after what it imports.
  files=$(ls BioLean/Proto/AttackRules.lean BioLean/Stress/Attack/*.lean BioLean/Stress/Attack2/*.lean)
  all=$(echo "$files" | sed 's|\.lean$||; s|/|.|g')
  deps=$(sed -n 's/^import  *//p' $files | sort -u | grep -vxF "$all" || true)
  mods=$(for f in $files; do
    m=$(echo "$f" | sed 's|\.lean$||; s|/|.|g')
    echo "$m $m"
    sed -n 's/^import  *//p' "$f" | grep -xF "$all" | sed "s|\$| $m|" || true
  done | tsort)
  n=$(($(echo "$mods" | wc -l) + 1))
  i=1
  echo "lake.sh: attack2 step $i/$n: build" $deps >&2
  flock "$lock" lake build $deps
  for m in $mods; do
    i=$((i + 1))
    echo "lake.sh: attack2 step $i/$n: build $m" >&2
    flock "$lock" lake build "$m"
  done
  exit 0
fi

exec flock "$lock" lake "$@"
