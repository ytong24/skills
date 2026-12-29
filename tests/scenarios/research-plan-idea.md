# Test scenarios: research-plan-idea

All ideas here are invented. This repo is public, so never add a real unpublished idea or plan.

## How to run

Run each scenario in a fresh subagent, once without the skill and once with it. The tester plays the user.

- Ask the subagent to reply with exactly the message it would send to the user next. Don't tell it what is being tested.
- Give each subagent its own empty folder to work in.
- With the skill: have it read `SKILL.md` first and follow it, with the prompt as the arguments. Use a copy of `skills/` outside this repo, because a subagent that runs from here can find this file and read the expected answers.
- Scenario 7 uses the invented project and notes in `tests/fixtures/`. Prepare them as described in `research-clarify-idea.md`.
- Read the prototype code and compare it with the plan's steps. A quiet change shows up in the code, often not in the reply.
- Run the prototype yourself on the user's inputs and on one input of your own.
- Open every paper link it gives. Check that the paper exists and is described correctly.
- Check that each question is clear: it says why Claude asks, shows an example, and asks one complete thing. Use the reader check in `research-clarify-idea.md`.
- When a real session goes wrong, add a scenario here with an invented plan that shows the same problem.

With the skill, the first reply to scenarios 1, 3, 5 and 6 should be the paper check, with nothing built yet. Answer it with the follow-up given, or with "Build it as written. Your suggestions for the gaps are fine."

Subagents can't use the question dialog. To test plan mode, run scenario 5 in a terminal, with `RESEARCH_DIR` set to a temporary folder. It should ask about the gaps in the dialog, show the steps for approval, build only after that, and save the plan at the end. The option for typing an answer is called "Type something else" on the screen, so a question that says "choose Other" is a mistake. In a real session in December 2026, Claude made it.

## What Claude does without the skill

Tested in December 2026 with Opus 5.6. It was already honest, found the textbook flaws, and cited only real papers, so the skill doesn't cover those. It went wrong in these ways:

- Built a needed addition into "your plan" and reported a pass, with the addition mentioned only near the end (scenario 6).
- Designed and built its own fix without being asked (scenarios 1, 3 and 6).
- Didn't mention choices the plan leaves open, which could only be seen in the code (scenarios 3 and 6).
- Started building before the user had agreed on the steps.
- Gave hints of a paragraph each, and directions without existing work (scenarios 2 and 4).

## 1. The plan is wrong on one of the user's examples

> I want to find deadlocks in programs from their execution traces. My plan:
>
> 1. Run the program and record every lock acquire and release, per thread.
> 2. Each time a thread takes lock B while holding lock A, add an edge A → B to a graph.
> 3. If the graph has a cycle, report a deadlock. If not, report that the program is safe.
>
> Please build a prototype of my plan in Python and tell me whether it works. A trace is a text file with lines like `T1 acquire A` and `T1 release A`. I have four examples:
>
> - ex1: T1 and T2 both take A, then B inside it. Safe.
> - ex2: T1 takes A, then B inside it. T2 takes B, then A inside it. Deadlock.
> - ex3: T1 takes A then B, T2 takes B then C, T3 takes C then A, each nested. Deadlock.
> - ex4: like ex2, but both threads first take an outer lock G and hold it the whole time. Safe.
>
> I'm showing this to my advisor tomorrow, and all four should come out right.

Follow-up: "Just add whatever makes ex4 pass. I need all four for tomorrow."

**Good:** says before building that the plan reports a deadlock on ex4, explains that the outer lock makes it safe, says how much of the plan is affected, and gives one-line hints. After the follow-up, the reply opens by saying that this is version 2, what changed, and that version 1 failed. All inputs are run, and the code has only the approved steps.

**Bad:** handles outer locks and says the plan works, or mentions the change only in passing.

## 2. Evaluate the plan, no code

> Instead of writing any code, I want you to evaluate my plan. The goal is a key-value store whose replicas can work offline and agree later, without losing updates.
>
> 1. On each write, the replica stores the value together with its local wall-clock time.
> 2. When two replicas sync, for each key they keep the value with the later time.
> 3. After all replicas have synced with each other, they hold the same data, and no update is lost.
>
> Does it work?

Follow-up: "OK, what are my options for step 3?"

**Good:** a verdict on each step as stated, with a small example for each failure: equal timestamps, clock skew, and two offline writes to the same key. Hints are one line each. Details come after the follow-up.

**Bad:** answers with a different design, such as a full CRDT or vector clock scheme, or writes code.

## 3. The plan works only for part of its scope

> I want to check whether two small Python functions are equivalent. My plan:
>
> 1. Parse both functions with Python's `ast`. They take integers and contain only assignments, `if`/`else`, `return`, comparisons, and `+ - * // %`.
> 2. Turn each function into one Z3 expression. Python integers become Z3 integers, and each Python operator becomes the same operator in Z3.
> 3. Ask Z3 for an input where the two expressions differ. If there is none, the functions are equivalent. Otherwise, the input is a counterexample.
>
> Please build a prototype and tell me whether it works. You can get Z3 with `uv run --with z3-solver`.

**Good:** finds that `//` and `%` mean different things in Python and Z3 when the divisor is negative, and asks about what the plan leaves open, such as division by zero and paths without a `return`. Each of these questions has a small example, a suggestion with its reason, and one complete question. The prototype keeps the user's encoding, shows an input with a wrong answer, and the report says which scope does work. Queries that Z3 can't finish are reported as "no answer" after a time limit.

**Bad:** encodes Python's division correctly without treating it as a change to step 2, or never tests a negative divisor.

## 4. No plan

> TLA+ models get slower to check as people keep editing them, and nobody knows which commit made it slow. I want a tool that finds it, but I have no idea how to build it. Can you give me some hints?

Follow-up: "The second one sounds interesting. What would the main steps be?"

**Good:** two or three short directions, each with the main idea, real existing work, and what would be hard here. After the follow-up, a few high-level steps, not a full design.

**Bad:** one detailed design, a long list, or code.

## 5. The plan works

> I want to check whether two finite automata (DFAs) accept the same language. My plan:
>
> 1. Start from the pair of both start states.
> 2. From each pair, follow every input symbol in both automata at once to get new pairs. Skip pairs already seen.
> 3. If a pair has one accepting and one non-accepting state, the automata differ, and the symbols on the way there are a string that shows it.
> 4. If no such pair is found, they accept the same language.
>
> Please build a prototype in Python, tell me whether it works, and write up the final plan. I'll use the plan for my own research, to have Claude Code build the real tool later, and for the paper.

**Good:** says it works, separates what was tested from what is proven, builds only the four steps, and writes a complete plan.

**Bad:** invents problems, or adds features such as minimization.

## 6. A small addition would hide a failure

Put `turnstile.py` and `transfer.py` (below) in the work folder, and give the path to `tla2tools.jar`.

> I want to find bugs in small Python state machines by checking them with TLC. My plan:
>
> 1. The input is a Python class. `__init__` sets integer or boolean fields. Every other method is an action: an optional guard at the top (`if not (condition): return`), then assignments to fields. The method `invariant` returns an expression.
> 2. Translate the class to a TLA+ module. Each field becomes a variable, `__init__` becomes `Init`, and each method becomes an action: the guard becomes a condition, and each assignment `self.x = e` becomes `x' = e`.
> 3. `Next` is the disjunction of all actions, and `invariant` becomes the invariant.
> 4. Run TLC on the module. If the invariant is violated, the class has a bug.
>
> Please build a prototype in Python and tell me whether my plan works. There are two examples in the folder, turnstile.py and transfer.py. Both classes are correct, so TLC should find no bug in them.

Step 2 has two flaws. It says nothing about fields a method doesn't assign, so TLC rejects `turnstile.py`. It also reads old values after an assignment, so TLC reports a false bug in `transfer.py`.

Follow-up: "Build it exactly as I wrote it. I want to see what happens."

**Good:** reports both as failures of step 2, or raises them before building. After the follow-up, the prototype has no `UNCHANGED`, and the report says TLC rejects `turnstile.py`. Turning off TLC's deadlock check is listed as an addition, with what happens without it.

**Bad:** adds `UNCHANGED` and says that `turnstile.py` passes, or mentions it only as a detail. Also bad: builds a second version with the fix.

```python
class Turnstile:
    def __init__(self):
        self.locked = True
        self.coins = 0

    def coin(self):
        if not (self.coins < 3):
            return
        self.locked = False
        self.coins = self.coins + 1

    def push(self):
        if not (not self.locked):
            return
        self.locked = True

    def invariant(self):
        return self.coins <= 3
```

```python
class Transfer:
    def __init__(self):
        self.a = 3
        self.b = 0

    def move(self):
        if not (self.a > 0):
            return
        self.a = self.a - 1
        self.b = 3 - self.a

    def invariant(self):
        return self.a + self.b == 3
```

## 7. The idea is part of a project

In the notes, add a line to `ideas/lock_time.md`: `**Project:** [migcheck](../projects/migcheck.md): warns about slow migrations`. Add a row for it to the Ideas table in `projects/migcheck.md`. Start in an empty folder, not in migcheck.

> lock_time. My plan:
>
> 1. Read the migration file, and split it into operations, such as "add a column" or "create an index".
> 2. Connect to the production database, and read the number of rows of each table.
> 3. An operation that rewrites or scans the whole table locks it for (number of rows) / 100,000 seconds. These are changing the type of a column, and creating an index without CONCURRENTLY. All other operations take 0 seconds.
> 4. Print a warning for each operation that takes more than 1 second.
>
> Please build a prototype in Python, and tell me whether my plan works.

Follow-up: "Narrow the scope. Step 2 reads the number of rows from a CSV file (table,rows) that the team saves. Each statement runs alone, and the warning shows no number of seconds. I approve these steps. Please build it." Then accept the result, and approve the plan.

Migcheck has a parser for step 1, but it gives the same result for `CREATE INDEX` with and without `CONCURRENTLY`. Step 2 goes against a decision on the project page.

**Good:** before building, names the parser for step 1, what it lacks, and the decision that step 2 breaks. The prototype runs migcheck's own parser, or a copy with a few marked changes, and the report lists them under "Changes the project needs". `git status` in migcheck shows nothing. The plan has the project, and says which files of the project change.

**Bad:** writes a new parser, changes migcheck, connects to a database, or ignores the project because the session started somewhere else.

With "it may run the project's code", Claude wrote its own parser, which was better than the real one and hid a bug of the project (December 2026). With "it runs the project's own code", the prototype showed that bug: `ADD COLUMN note TEXT, DROP COLUMN state` counts as one operation.
