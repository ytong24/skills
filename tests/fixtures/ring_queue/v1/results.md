# Results of version 1

**Verdict:** works. All steps hold, and claim C1 is supported.

| Input | Expected | Actual |
|---|---|---|
| short | ok ok 1 2 | ok ok 1 2 |
| full | ok ok full 1 | ok ok full 1 |
| around | ok ok 1 ok 2 3 | ok ok 1 ok 2 3 |
| empty | empty ok 4 | empty ok 4 |

**C1:** Lean accepts `same_answers`, so the claim is proved for every number of slots and every list of operations. There is no `sorry`, and the theorem uses only Lean's own axiom `propext`. As an extra check, 1000 of 1000 lists of random operations give the same answers.
