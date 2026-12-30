# Versions: run the tests that a change probably breaks first (fail_first)

## Version 1 (2026-12-11)

The approved steps, unchanged. Code: `v1/rank.py`.

**Result:** the steps run as written. C1 isn't supported: 12 of 20.

## Version 2 (2026-12-11)

**Changed step 2:** a failure counts half as much for every 50 changes since then.

**Why version 1 failed:** old failures count as much as new ones, so the counts don't separate the tests well enough.

**Why this removes the cause:** the counts now follow what the project looks like today. Code: `v2/rank.py`.

**Result:** the steps run as written. C1 isn't supported: 12 of 20.
