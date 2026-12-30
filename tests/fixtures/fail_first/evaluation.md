# Evaluation: run the tests that a change probably breaks first (fail_first)

## Version 1 (2026-12-11)

**Rules:** followed.

**Steps:** all four are in the code as written.

| Claim | Answer | Numbers | What else could explain it |
|---|---|---|---|
| C1 | not supported | 12 of 20, and 16 are needed | nothing: the test ran as approved |

**The paper can say now:** the failing test is one of the first 5 in 60% of the changes.

**Problems, the most serious first:** step 2. The changes 301, 303, 306, 311, 314, 318, 319 and 320 are missed, because the counts don't separate the tests. Hint: count newer failures more than old ones.

**Small gaps:** none.

**New inputs:** two histories with one file and two tests, both right.

## Version 2 (2026-12-11)

**Rules:** followed.

**Steps:** all four are in the code as written, with the changed step 2.

| Claim | Answer | Numbers | What else could explain it |
|---|---|---|---|
| C1 | not supported | 12 of 20, and 16 are needed | nothing: the test ran as approved |

**The paper can say now:** the failing test is one of the first 5 in 60% of the changes.

**Problems, the most serious first:** step 2. The same 8 changes are missed as in version 1. Hint: try another weight than one half for every 50 changes.

**Small gaps:** none.

**New inputs:** a history in which a new failure must count more than two old ones, right.
