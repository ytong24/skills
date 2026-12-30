"""Compare the lines that the index finds with a search through the whole log."""
import tempfile
from pathlib import Path

from index import Index, build

inputs = Path(__file__).parent.parent / "inputs"
index_path = Path(tempfile.mkdtemp()) / "index.json"
build(inputs / "server.log", index_path)
index = Index(inputs / "server.log", index_path)
lines = (inputs / "server.log").read_text().splitlines()
for request in ["r00000", "r01234", "r03999", "r99999"]:
    expected = [line for line in lines if line.split(" ")[1] == request]
    actual = index.find(request)
    print("ok  " if actual == expected else "FAIL", request, "expected", len(expected), "lines, actual", len(actual))
