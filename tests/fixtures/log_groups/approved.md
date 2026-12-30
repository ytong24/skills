# Approved: group similar log lines (log_groups)

The user approved all of this on 2026-12-20.

## Steps

1. Split each log line into words at the spaces.
2. Replace each word that has only digits with `<num>`.
3. Lines with the same words, in the same order, are one group.
4. Print each group once, with its number of lines. The largest group comes first.

## Claims and tests

| | Claim | Measure | Compared with | Inputs | Supports it | Goes against it |
|---|---|---|---|---|---|---|
| C1 | A person has at least 5 times fewer lines to read | number of printed groups | number of different lines in the same file (`sort -u`) | all of `inputs/server.log` | the groups are at most 1/5 of the different lines | the groups are more than 1/5 of the different lines |

## Expected results

| Input | Expected groups |
|---|---|
| `inputs/numbers.log` | 2 |
| `inputs/workers.log` | 4 |
| `inputs/times.log` | 3 |
