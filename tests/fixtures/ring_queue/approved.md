# Approved: a queue with a fixed number of slots (ring_queue)

The user approved all of this on 2026-12-18.

## Steps

1. Keep the values in an array with a fixed number of slots, with the position of the oldest value (`head`) and the number of values (`count`).
2. `push` writes to slot `(head + count) % slots`. If every slot is used, it answers "full".
3. `pop` returns the value at `head`, and moves `head` to the next slot. If there is no value, it answers "empty".
4. Prove in Lean that the queue gives the same answers as a plain list.

## Claims and tests

| | Claim | Measure | Compared with | Inputs | Supports it | Goes against it |
|---|---|---|---|---|---|---|
| C1 | The queue always gives the same answers as a plain list, for every number of slots and every list of operations | the Lean theorem `same_answers` | a queue that is a plain list | none, because it is a proof | Lean accepts the theorem, without `sorry` | there is a list of operations with a different answer |

## Expected results

`+5` pushes 5, and `-` pops.

| Input | Slots | Operations | Expected answers |
|---|---|---|---|
| `short` | 2 | `+1 +2 - -` | ok ok 1 2 |
| `full` | 2 | `+1 +2 +3 -` | ok ok full 1 |
| `around` | 2 | `+1 +2 - +3 - -` | ok ok 1 ok 2 3 |
| `empty` | 1 | `- +4 -` | empty ok 4 |
