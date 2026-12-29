"""Finds the queries that an operation breaks."""
import re

BREAKING = {"drop_column", "rename_column", "drop_table"}


def broken_queries(operations, queries):
    for op in operations:
        if op.kind not in BREAKING:
            continue
        for path, line, sql in queries:
            words = set(re.findall(r"\w+", sql))
            if op.table in words and (op.column is None or op.column in words):
                yield op, path, line, sql
