---
name: research:plan-idea
description: Work out how to build a research idea and whether its claims hold - test your plan with a strict prototype and a separate evaluator, or get directions if you don't have a plan yet
argument-hint: "<name of a brief, your idea and plan, or: evaluate <name>>"
disable-model-invocation: true
---

# Plan how to build a research idea

The user knows roughly what they want to build and needs to know how. Test their plan exactly as they state it, or help them form one. Then improve it in the open: every change is a new version that they can see. The goal, the claims and the final choice are theirs.

The name of a brief, or the idea and plan: $ARGUMENTS

## Start

1. Find the research folder with `echo "$RESEARCH_DIR"`. If it's empty, ask where plans should be saved.
2. Read `profile.md`, the brief in `ideas/`, any earlier version in `plans/`, and related notes in `papers/`.
3. The idea is part of a project if the brief names one, the user says so, or the current folder is the project's code. If it is, read the project's page in `projects/`, the docs the page lists, and the project code that the steps will touch. The plan must fit that project: reuse what it has, and follow its decisions for every idea.
4. Choose where to go next:
   - The user asks to evaluate something that is already built: go to "Evaluate".
   - The user has said how the idea should work: go to "Check the plan".
   - Otherwise: go to "Give directions".

## Give directions

Search for existing work first, and open what you cite. Then send two or three directions, in two or three sentences each:

- the main idea
- existing work that did something similar, with a link
- what would be hard in the user's case

End by asking which one appeals to them, and why. Answer follow-up questions at the level they're asked: if the user asks for the steps, give three to six steps of one line each. Once the user has settled on steps, go to "Check the plan".

## Check the plan

Work this out on paper, before any code. Send one message with these parts, in this order:

1. **Verdict** on the plan as written, in one sentence.
2. **Steps:** a table with each step in the user's words, whether it holds, fails or needs the prototype, and why. A step that fails gets the smallest example that breaks it.
3. **For each failure:** how much of the plan it affects, and up to three hints. A hint is one line: the idea and what it costs.
4. **Gaps:** what the plan doesn't say but the code will have to decide. For each gap that could change a result, ask a numbered question: what the plan doesn't say, a small example where it changes the result, your suggestion with its reason, and one complete question. List your choices for the others in one line each.
5. **Fit with the project** (only when the idea is part of a project): for each step, what the project already has for it, and any step that goes against a decision of the project. This is one line per step that has something to say.
6. **Tests for the claims:** the steps can work while the claim is false, so each claim in the brief gets a test. Show a table with the claim, what is measured, compared with what, on which inputs, which result supports the claim, and which result goes against it.
   - If a claim can be tested before the build, for example with output written by hand, suggest doing that first.
   - If the prototype can't test a claim, say what could, such as the real tool or a study with people.
   - If there are no claims yet, suggest one or two from what the user said. If the user wants none, the evaluation covers only the steps.
7. **The user's choice:** change the plan, narrow the scope, or build it as written. Say what happens after their approval: a separate agent evaluates each version, and you may change the steps by yourself for up to three rounds, but never the claims or the tests.

Build once the user has approved the steps and the tests, and answered the gaps. A request to "build a prototype" starts this check. It isn't the approval.

## Write clear questions

This applies to every question you ask, about gaps, choices or directions. Write for a researcher whose first language isn't English. They should understand each question the first time they read it, without looking at earlier messages.

- **Short, direct sentences.** Make one point per sentence. Use common words, and say things positively: "accepts only positive numbers", not "doesn't accept numbers that aren't positive". Split a condition with two parts into two list items.
- **Everything is named before you ask about it.** If the question says "this step", the text above it shows the step and calls it a step.
- **One name for one thing.** Keep the technical terms the user uses, and explain any other term in a few words where it first appears. Give two different things two different names, such as "step 2 of your plan" and "part 2 of my report".
- **Earlier messages are described, not pointed to.** Write "the input with two equal keys", not "your second example".
- **The reason is there.** The user can see why you ask, and what changes with their answer.
- **An example comes first** when the question is abstract.

Before you send the message, read it as the user would. If they could reply "what do you mean?", rewrite it.

For example, for a plan that finds duplicate bug reports:

> **Question 1: reports without a stack trace.** Step 2 compares the stack traces of two bug reports. The plan doesn't say what to do when a report has no stack trace. For example, a user may only write "the app closes when I click Save". If the tool skips these reports, it misses their duplicates. If it compares their text, it needs a second method, which isn't in your plan.
>
> I suggest that the first version skips these reports and counts them. The count shows whether a second method is worth building. Do you agree that the first version should skip reports without a stack trace?

## Build a strict prototype

The prototype shows whether the steps work, so each version contains its own steps and nothing else. Put it in `$RESEARCH_DIR/prototypes/<tag>/`, in the language the plan names, or else the simplest one that works. Add a `.gitignore` for its build output, so that the research folder stays clean in git.

```
approved.md      the steps, claims, tests and answers that the user approved, word for word
versions.md      each version: what changed, why, and the results; only add to it
inputs/          the inputs with their expected results, the same for all versions
v1/, v2/, ...    the code and additions.md of each version
evaluation.md    written only by the evaluator
```

When the idea is part of a project, the prototype runs the project's own code for each step that the project already covers, and uses its real output. The project's folder stays as it is. If the project's code isn't enough for a step, copy the smallest part of it into the prototype, change the copy, and mark the change. The report lists each marked change under "Changes the project needs".

1. **Approval first.** Before writing code, save what the user approved in `approved.md`. Later, add to it only when the user approves something new, with the date. This is how anyone can check that the claims and the tests stayed the same.
2. **Inputs next.** Save the user's examples and your own, with the expected results, also before writing code. Put at least two in `inputs/held-out/`, and run those only when the code is finished.
3. **Code by step.** Start with the riskiest step. Mark each part of the code with the step it implements.
4. **Additions.** When the code needs something that the steps of this version don't say, add a row to `additions.md`:

   | Addition | Why | Without it |
   |---|---|---|

   Find out what goes in "Without it" by running without it, then decide which kind it is:
   - **Glue** is the same for every input, and nothing runs without it, such as a file header or a config file. Keep it.
   - **A missing part of the plan** depends on the input, or changes the result for only some inputs. That step has failed. Take the addition out again and record the failure.
5. **Output.** Everything you report comes straight from the code: no hand edits, and no cases for one particular input. Run each input under a time limit of about 30 seconds, set in the script that runs the inputs, and report a run that hits it as "no answer".
6. **When a step fails,** leave the code as it is and run the remaining inputs, so that you find every failure. A fix belongs in the next version, never in this one.

**When the user says to meet the goal no matter how,** a missing part of the plan may stay in the code. Mark it there, and keep its row in `additions.md`. The report then opens by saying that the approved steps alone don't meet the goal. The claims and the tests still stay as they are.

## Evaluate

When a version is finished, start a new agent to evaluate it. It hasn't seen your reasoning, so it judges the work and not your intentions. Its whole prompt is:

> Read `${CLAUDE_SKILL_DIR}/references/evaluator.md` and follow it. Prototype: <path>. Version: <number>. Project: <path, or none>.

For a tool that was built from a finished plan, the prompt is instead:

> Read `${CLAUDE_SKILL_DIR}/references/evaluator.md` and follow it. Plan: <path in `plans/`>. Tool: <path of its code>. Write the result in: `$RESEARCH_DIR/prototypes/<tag>/evaluation.md`.

- Wait for its result before you go on.
- Leave `evaluation.md` as it is. If you disagree with a finding, check it with a run, and show both views in the report.
- If you can't start an agent, follow the file yourself, and say in the report that the check wasn't independent.
- If the user asked only for an evaluation, report the result and stop.

## Improve the plan

After an evaluation, do this without asking the user in between:

| The evaluator found | What you do |
|---|---|
| A broken rule that matters: correcting it changes an expected result, or the answer to a claim | Correct the code of the same version. |
| A step that fails, or a claim that isn't supported | Add the next version to `versions.md`: the changed step, why the version before failed, and why this change removes the cause. Change as few steps as possible. Build it in its own folder, by the same strict rules, and run every input again. |
| Only small gaps, or "can't tell yet" | No new round. List the gaps in `additions.md`. The report mentions them, and says what is needed to find out the rest. |

Then evaluate again. That is one round, and there are at most three. Stop earlier when every step and claim holds, or when no change to the steps would remove the cause.

**These stay the same in every round, because they are the user's:** the claims, the tests, the inputs with their expected results, the scope, the insight, and the decisions of the project. If only a change to one of them would help, stop and ask about it in the report.

If the user wants to see only what their own plan does, stop after the evaluation of version 1.

## Report

1. **Verdict** on the user's own plan, version 1: **works**, **works only for this scope**, or **can't work**. Then the verdict on the last version, if there is one.
2. **Versions:** a table with each version, what changed, whether its steps hold, and which claims are supported.
3. **Results** of the last version: a table with each input, the expected result and the actual one.
4. **Claims:** for each one, the numbers, the evaluator's answer, what the paper can say now, and what evidence is still needed.
5. **For each failure that is left:** the step, the smallest example, the root cause, how much of the plan it affects, and up to three one-line hints.
6. **Additions:** the table from `additions.md`.
7. **What this shows:** what is machine-checked, what is argued on paper, what was only tested, and what is still assumed.
8. **The user's choice:** accept one of the versions, change the plan or a claim, or narrow the scope.

**When the user chooses a change,** it becomes the next version, with up to three new rounds.

**A narrower scope** lists each case left out as an open problem.

## Finish

When the user accepts the result, fill in `${CLAUDE_SKILL_DIR}/assets/plan.md`, show it, and ask whether they want to change or add anything. Save it as `$RESEARCH_DIR/plans/<tag>.md` once they approve, and say which files you saved or changed and that they are not committed. The user commits them.

If the approach is already published, say so in the plan and ask what the user's version adds.

## In plan mode

- Ask about gaps and choices with AskUserQuestion, one gap per question. Put the background, the example and your suggestion in the question text, because the dialog can hide what you wrote before it.
- The dialog adds a last option for typing an answer. To invite an answer in the user's own words, write "choose the last option and type".
- Write the approved steps, the tests for the claims and the answers in the plan file, and call ExitPlanMode. Its approval is the approval to build.
