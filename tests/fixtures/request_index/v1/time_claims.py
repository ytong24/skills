"""Test the claims C1 and C2 on the server log."""
import random
import sqlite3
import tempfile
import time
from pathlib import Path

from index import Index, build

log_path = Path(__file__).parent.parent / "inputs" / "server.log"
folder = Path(tempfile.mkdtemp())
requests = [f"r{n:05d}" for n in random.Random(2).sample(range(4_000), 300)]

build(log_path, folder / "index.json")
index = Index(log_path, folder / "index.json")

database = sqlite3.connect(folder / "log.db")
database.execute("CREATE TABLE lines (request TEXT, line TEXT)")
with open(log_path) as log:
    for line in log:
        database.execute("INSERT INTO lines VALUES (?, ?)", (line.split(" ")[1], line.rstrip("\n")))
database.commit()


def seconds(find):
    start = time.perf_counter()
    for request in requests:
        find(request)
    return time.perf_counter() - start


ours = seconds(index.find)
sqlite = seconds(lambda r: database.execute("SELECT line FROM lines WHERE request = ?", (r,)).fetchall())
print(f"C1: ours {ours * 1000:.2f} ms, SQLite {sqlite * 1000:.2f} ms, {sqlite / ours:.0f} times faster")

unordered = seconds(lambda r: index.find(r, in_order=False))
ordered = seconds(index.find)
print(f"C2: in order {ordered * 1000:.2f} ms, as saved {unordered * 1000:.2f} ms, {100 * (1 - ordered / unordered):.0f}% faster")
