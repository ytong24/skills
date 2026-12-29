# migcheck (migcheck)

**Goal:** a team knows before a deployment whether a database migration breaks the version of the application that is still running.
**Code:** the `migcheck` repository
**Read first:** `README.md`, `docs/rules.md`
**Updated:** 2026-12-20

## How it works

migration → parser → operations, application code → queries, and a check that finds the queries that an operation breaks.

## Ideas

| Idea | What it does for the project | Needs, or affects | Brief |
|---|---|---|---|
| dynamic_queries | Finds queries that the application builds at run time | Nothing | not yet |

## Decisions for every idea

- migcheck never connects to a database. Teams run it in CI, where they can't reach the production database.
