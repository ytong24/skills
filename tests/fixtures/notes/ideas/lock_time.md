# Warn about migrations that lock a table for a long time (lock_time)

**Idea:** Before a deployment, warn the developer about each operation of a migration that locks a table for more than a second.
**Verdict:** pursue, because teams have this problem today and it can be tested in a few weeks.
**Updated:** 2026-12-22

## Problem

A migration that passes the check can still stop the application, because PostgreSQL locks the table while it rewrites it. Developers learn this only from an outage. Today they ask a database expert, or they guess.

## Why it's interesting

The developer sees both dangers of a migration in one report: queries that break, and tables that are locked.

## Insight

The number of rows and the kind of the operation are enough to find the dangerous operations.

## Evidence needed

On 50 migrations from open source projects, the warnings agree with measured lock times.

## When to stop

Fewer than half of the measured long locks get a warning.

## Open questions

@question(lock_time) How exact does the time have to be?
