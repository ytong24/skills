"""Version 2: list the tests that a change probably breaks first."""
import csv
import sys
from collections import Counter
from pathlib import Path


def read(path):
    with open(path) as file:
        return list(csv.DictReader(file))


def learn(history):
    counts, overall = Counter(), Counter()
    for row in history:
        # Step 1: the edited file and the test that failed
        if row["kind"] == "edit" and row["failed_test"]:
            # Step 2: a failure counts half as much for every 50 changes since then
            weight = 0.5 ** ((len(history) - int(row["change"])) / 50)
            counts[row["file"], row["failed_test"]] += weight
            overall[row["failed_test"]] += 1
    return counts, overall


def rank(changed_file, counts, overall):
    # Step 3: the highest count for the changed file comes first
    # Step 4: tests with the same count are ordered by all their failures
    return sorted(overall, key=lambda test: (-counts[changed_file, test], -overall[test], test))


if __name__ == "__main__":
    inputs = Path(__file__).parent.parent / "inputs"
    counts, overall = learn(read(inputs / "history.csv"))
    cases = read(sys.argv[1] if len(sys.argv) > 1 else inputs / "cases.csv")
    found = 0
    for case in cases:
        place = rank(case["file"], counts, overall).index(case["failed_test"]) + 1
        found += place <= 5
        print(case["change"], case["file"], case["failed_test"], "place", place, "ok" if place <= 5 else "MISSED")
    print(f"C1: {found} of {len(cases)} failing tests are in the first 5")
