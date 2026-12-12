# C1 scale test for the Reactome importer

The benchmark uses fictional entities and paper identifiers. Each reaction has two evidence items and
ten claims covering input and output relations, stoichiometry, compartment, complex membership,
catalysis, function and regulation. The generator reuses the fixed-kind relation helpers and
`Reaction.statements` from `BioLean/Examples/ReactomeProbe.lean`. As in the immune importers, it
checks the relation kinds once in those helpers. Each generated module checks its statement count
and that each statement has a nonzero paper identifier. The generator caps each reaction list
literal at 2,000 reactions, including when several lists are defined in one module.

## Method

Run the default build once to make the probe and its dependencies available. The script generates
fresh files in a temporary directory, then compiles each module with the repository's Lean toolchain
and options under the build lock. It writes `.olean`, `.ilean` and C output. The sharded case
compiles an additional module that imports the shards and exposes their combined statement list.
The count and evidence checks run in the shards.

Elapsed time covers the generated modules, including the umbrella module, and excludes source
generation, Lake startup, lock wait, dependency builds and native C compilation. Peak RSS is the
largest per-process high-water mark from `/usr/bin/time -v`. The sharded build runs in sequence.
The script samples Lean's RSS high-water mark every 50 ms. It stops the active process when it
detects a peak of 16 GB (decimal) or reaches 30 minutes for the generated build.

```sh
scripts/dev/lake.sh build
for count in 1000 10000 20000 100000; do
  scripts/dev/lake.sh env python scripts/dev/scale_test.py "$count"
done
scripts/dev/lake.sh env python scripts/dev/scale_test.py 1000 --module-size 200
for count in 10000 20000 100000; do
  scripts/dev/lake.sh env python scripts/dev/scale_test.py "$count" --module-size 2000
done
scripts/dev/lake.sh env python scripts/dev/scale_test.py 20000 --module-size 5000
```

## Results

One run per configuration on the shared Linux development machine with an Intel Core Ultra 7 155U
and 30 GiB of RAM. Each run used Lean 4.35.0 in the environment set by `scripts/dev/lake.sh`.

| Statements | Per module | Build time | Peak RSS (KiB) |
| ---: | ---: | ---: | ---: |
| 1,000 | 1,000 | 6.02 s | 3,446,892 |
| 1,000 | 200 | 21.34 s | 3,382,864 |
| 10,000 | 10,000 | 28.22 s | 4,201,188 |
| 10,000 | 2,000 | 45.06 s | 3,530,200 |
| 20,000 | 20,000 | 57.53 s | 5,034,868 |
| 20,000 | 5,000 | 61.35 s | 3,786,732 |
| 20,000 | 2,000 | 85.27 s | 3,533,428 |
| 100,000 | 100,000 | 314.65 s | 12,145,520 |
| 100,000 | 2,000 | 403.53 s | 3,534,284 |

The first 100,000-statement single-module run used one 10,000-reaction array literal. It failed
at Lean's default elaborator recursion limit after 186.88 s and peaked at 9,781,872 KiB. Breaking
the array into five lists inside the same module let the retry finish.

## Recommendation for G2.8

Emit modules of about **5,000 statements**, keep each reaction in one module and use shared typed
helpers. Check counts and evidence in each module and expose the combined statement list from a
thin umbrella module. Keep shard boundaries stable so a small edit can reuse unaffected artifacts.

At 20,000 statements this took **61.35 s and 3.61 GiB**, compared with **57.53 s and 4.80 GiB**
for one module. That is 4 s more for the full build and about 25 percent less peak memory. The
individual shards took 14.25 to 14.79 s and the umbrella took 2.96 s in the full run. Those
measurements show how much Lean work the affected files represent when an edit is confined to
one shard. The 2,000-statement layout took 85.27 s and 3.37 GiB at this scale. Lake's incremental
build time and actual Reactome input were outside this benchmark.
