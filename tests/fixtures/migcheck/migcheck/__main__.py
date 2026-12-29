import pathlib
import sys

from .check import broken_queries
from .parser import parse
from .queries import find_queries

migration, app = map(pathlib.Path, sys.argv[1:3])
broken = list(broken_queries(parse(migration.read_text()), find_queries(app)))
for op, path, line, sql in broken:
    print(f"{path}:{line}: broken by {op.kind} {op.table}.{op.column or '*'}: {sql}")
sys.exit(1 if broken else 0)
