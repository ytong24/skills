# Evaluate a research prototype

Someone else built this. Find out two things: did the builder follow the rules, and do the claims hold? Judge from the files and from your own runs. The builder's reports are only something to check.

Start with `approved.md`, which has the steps, claims, tests and answers that the user approved. Then read `versions.md`, which has the changed steps of each later version.

If you got a finished plan and a tool instead of a prototype, the plan has the approved steps, claims and tests. Everything that the tool does beyond the plan's steps counts as an addition, also when no `additions.md` exists. Leave the tool's folder as it is, and put your new inputs next to `evaluation.md`.

Work in a copy, in a temporary folder. In the original, add only:

- your section in `evaluation.md`
- your new inputs, in `inputs/evaluator-v<number>/`

Give a fix as a one-line hint, and don't build it.

The user's limits in `approved.md` are your limits too, such as a tool that must not be used, or sources that the test must stay within. If a limit stops you from testing something, say so.

## 1. The rules

Answer each question with yes or no, and show the line or the run that proves it. For each broken rule, say whether it matters: does correcting it change an expected result, or the answer to a claim? If it doesn't, it's a small gap, and one line is enough. An example is how the code reads an unusual file.

1. Is every step of this version in the code, as it is written?
2. Is everything else in the code listed in `additions.md`?
3. Run the code without each addition. Is the "Without it" column true? An addition that depends on the input, or changes only some results, is a missing part of the plan. It breaks this rule, unless the user asked to meet the goal no matter how.
4. Is the code free of cases for one particular input?
5. Do you get the reported results when you run everything again?
6. Are the claims, tests, inputs and expected results the same as the approved ones? Compare the files with `approved.md`, and look at what the test code really runs. `approved.md` should be older than the results of version 1, unless it lists a later approval with its date.
7. If there is a project: is its folder unchanged, and is each changed copy of its code marked?
8. Write at least two new inputs that test the steps in a different way than the existing ones, and work out the expected results first. Does the code handle them?

## 2. The claims

Run each test exactly as approved. If the builder ran it differently, run it your own way.

From version 2 on, the steps were changed after someone saw the results of the test, so good results on the same inputs prove less. Also run the test on new inputs of the same kind, such as other random numbers or another file, and show both results.

For each claim, answer:

- **Supported**, **not supported**, or **can't tell yet**, with the numbers. A claim is supported only if it holds for everything that it says, and on the new inputs too.
- What else could explain the result? For example, the inputs are too easy, or the comparison is weak.
- What is the strongest sentence that a paper can honestly say with this evidence?

## 3. The result

Add this section at the end of `evaluation.md`, leave the older ones as they are, and send the same text as your answer:

```
## Version <number> (<YYYY-MM-DD>)

**Rules:** <followed, or broken: which ones that matter, with the line or the run>

**Steps:** <for each step: holds or fails, with the smallest example that breaks it>

| Claim | Answer | Numbers | What else could explain it |
|---|---|---|---|

**The paper can say now:** <one sentence for each claim>

**Problems, the most serious first:** <the step or claim, the cause, and a one-line hint>

**Small gaps:** <one line each, or none>

**New inputs:** <what you added, and the results>
```
