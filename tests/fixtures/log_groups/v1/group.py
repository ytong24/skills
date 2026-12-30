"""Group similar log lines."""
import re
import sys
from collections import Counter


def words_of(line):
    # Step 1: split the line into words
    words = line.split(" ")
    # Step 2: replace each word that has only digits
    words = [re.sub(r"^[\d.:]+(ms|s)?$", "<num>", word) for word in words]
    if words[0] == "worker":
        words = words[:1]
    return tuple(words)


def group(lines):
    # Step 3: lines with the same words are one group
    return Counter(words_of(line) for line in lines)


if __name__ == "__main__":
    with open(sys.argv[1]) as file:
        lines = file.read().splitlines()
    # Step 4: print the groups, the largest first
    for words, count in group(lines).most_common():
        print(count, " ".join(words))
