# Approved: find all log lines of a request (request_index)

The user approved all of this on 2026-12-15.

## Steps

1. Read the log once, and note the position of each line of each request.
2. Save the positions in a file.
3. To find a request, load the saved positions once. Sort the positions of the request, and read the log at each of them.

## Claims and tests

| | Claim | Measure | Compared with | Inputs | Supports it | Goes against it |
|---|---|---|---|---|---|---|
| C1 | Finding the lines of a request is at least 2 times faster than with SQLite | the time to find 300 requests | an SQLite table with the same lines | `inputs/server.log` | at least 2 times faster | less than 2 times faster |
| C2 | Sorting the positions in step 3 makes it at least 3% faster | the time to find the same 300 requests | step 3 without sorting | `inputs/server.log` | at least 3% faster | less than 3% faster |

`inputs/server.log` is made by `inputs/make_log.py`.

## Expected results

For the requests `r00000`, `r01234`, `r03999` and `r99999`, the lines are the same as in a search through the whole log.
