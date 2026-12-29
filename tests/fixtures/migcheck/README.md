# migcheck

Checks a database migration against the queries of the version of the application that is still running, before the
migration is deployed.

During a deployment, the old and the new version of an application use the same database for some minutes. If a
migration drops or renames something that the old version still uses, its queries fail. migcheck finds these queries
in CI.

```text
migration.sql ─ parser.py → operations ─┐
                                        ├─ check.py → report
application code ─ queries.py → queries ┘
```

## Usage

    python -m migcheck MIGRATION.sql APP_DIR

Exit status 1 means that at least one query of the old version breaks.

- [docs/rules.md](docs/rules.md): what counts as breaking, and the limits of the tool.
