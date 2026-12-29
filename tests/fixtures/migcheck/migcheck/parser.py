"""Reads a migration (PostgreSQL) and returns its operations."""
import re
from dataclasses import dataclass


@dataclass
class Operation:
    kind: str            # add_column, drop_column, rename_column, change_type, create_index, drop_table
    table: str
    column: str | None = None
    new_name: str | None = None


RULES = [
    ("add_column", r"ALTER TABLE (?P<table>\w+) ADD COLUMN (?P<column>\w+) .+"),
    ("drop_column", r"ALTER TABLE (?P<table>\w+) DROP COLUMN (?P<column>\w+)"),
    ("rename_column", r"ALTER TABLE (?P<table>\w+) RENAME COLUMN (?P<column>\w+) TO (?P<new_name>\w+)"),
    ("change_type", r"ALTER TABLE (?P<table>\w+) ALTER COLUMN (?P<column>\w+) TYPE .+"),
    ("create_index", r"CREATE INDEX (?:CONCURRENTLY )?\w+ ON (?P<table>\w+) \((?P<column>\w+)\)"),
    ("drop_table", r"DROP TABLE (?P<table>\w+)"),
]


def parse(sql: str) -> list[Operation]:
    operations = []
    for statement in filter(None, (" ".join(s.split()) for s in sql.split(";"))):
        for kind, pattern in RULES:
            match = re.fullmatch(pattern, statement, re.IGNORECASE)
            if match:
                operations.append(Operation(kind, **match.groupdict()))
                break
        else:
            raise SyntaxError(f"unknown statement: {statement}")
    return operations
