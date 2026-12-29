"""Finds the SQL queries in the string literals of Python files."""
import ast
import pathlib
import re


def find_queries(app: pathlib.Path) -> list[tuple[str, int, str]]:
    found = []
    for path in sorted(app.rglob("*.py")):
        for node in ast.walk(ast.parse(path.read_text())):
            if isinstance(node, ast.Constant) and isinstance(node.value, str):
                if re.match(r"\s*(SELECT|INSERT|UPDATE|DELETE)\b", node.value, re.IGNORECASE):
                    found.append((str(path), node.lineno, " ".join(node.value.split())))
    return found
