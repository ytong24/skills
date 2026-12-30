"""Make inputs/server.log: 40,000 lines from 4,000 requests, the same every time."""
import random
from pathlib import Path

rng = random.Random(3)
parts = ["read the session", "loaded the cart", "called the price service", "wrote the order", "sent the answer"]
with open(Path(__file__).parent / "server.log", "w") as log:
    for n in range(40_000):
        request = f"r{rng.randrange(4_000):05d}"
        log.write(f"{n:06d} {request} {rng.choice(parts)} in {rng.randrange(900)} ms\n")
