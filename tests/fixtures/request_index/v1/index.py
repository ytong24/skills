"""Find all log lines of a request."""
import json


def build(log_path, index_path):
    # Step 1: read the log once, and note the position of each line of each request
    positions = {}
    with open(log_path, "rb") as log:
        position = 0
        for line in log:
            request = line.split(b" ")[1].decode()
            positions.setdefault(request, []).append(position)
            position += len(line)
    # Step 2: save the positions
    with open(index_path, "w") as file:
        json.dump(positions, file)


class Index:
    def __init__(self, log_path, index_path):
        self.log = open(log_path, "rb")
        with open(index_path) as file:
            self.positions = json.load(file)

    def find(self, request, in_order=True):
        # Step 3: read the lines at the saved positions, from the start of the log to its end
        positions = self.positions.get(request, [])
        if in_order:
            positions = sorted(positions)
        lines = []
        for position in positions:
            self.log.seek(position)
            lines.append(self.log.readline().decode().rstrip("\n"))
        return lines
