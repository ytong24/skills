# Results of version 1

**Verdict:** works. All steps hold, and both claims are supported.

| Input | Expected | Actual |
|---|---|---|
| r00000 | 7 lines | 7 lines, the same |
| r01234 | 8 lines | 8 lines, the same |
| r03999 | 14 lines | 14 lines, the same |
| r99999 | 0 lines | 0 lines |

| Claim | Result | Supported? |
|---|---|---|
| C1 | ours 5.23 ms, SQLite 279.95 ms: 54 times faster | yes |
| C2 | sorted 4.93 ms, not sorted 5.29 ms: 7% faster | yes |
