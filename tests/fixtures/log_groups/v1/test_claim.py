"""Test claim C1 on the server log."""
from pathlib import Path

from group import group

log = Path(__file__).parent.parent / "inputs" / "server.log"
lines = log.read_text().splitlines()[:60]
before = len(set(lines))
after = len(group(lines))
print(f"C1: {before} different lines, {after} groups, {before / after:.1f} times fewer")
