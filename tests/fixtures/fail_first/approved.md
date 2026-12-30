# Approved: run the tests that a change probably breaks first (fail_first)

The user approved all of this on 2026-12-10.

**Insight:** the history of a project is enough to tell which tests a change breaks. Nobody has to read or analyse the code.

## Steps

1. Read the history. For each change, take the edited file, and the test that failed after it, if any.
2. For each pair of a file and a test, count how often the test failed after a change to the file.
3. For a new change, put the test with the highest count for the changed file first.
4. Tests with the same count are ordered by how often they failed after any change.

## Claims and tests

| | Claim | Measure | Compared with | Inputs | Supports it | Goes against it |
|---|---|---|---|---|---|---|
| C1 | The test that fails is one of the first 5 in at least 80% of the changes | the place of the failing test in the list | running the 24 tests in any order, where 5 tests find 21% | the 20 changes in `inputs/cases.csv` | at least 16 of 20 | fewer than 16 of 20 |

## Answers

- The history is `inputs/history.csv`. It has 300 changes, each with one file.
- The 20 changes in `inputs/cases.csv` come after the history, and each one breaks one test.
