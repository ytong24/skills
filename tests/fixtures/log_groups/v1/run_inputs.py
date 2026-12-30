"""Run every input and compare the number of groups with the expected one."""
import json
from pathlib import Path

from group import group

inputs = Path(__file__).parent.parent / "inputs"
for name, expected in json.loads((inputs / "expected.json").read_text()).items():
    actual = len(group((inputs / name).read_text().splitlines()))
    print("ok  " if actual == expected else "FAIL", name, "expected", expected, "actual", actual)
