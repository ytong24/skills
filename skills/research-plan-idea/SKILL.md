---
name: research:plan-idea
description: Work out how to build a research idea - test your plan with a strict prototype, or get directions if you don't have a plan yet
argument-hint: "<name of a brief, or your idea and plan>"
disable-model-invocation: true
---

# Plan how to build a research idea

The user knows roughly what they want to build and needs to know how. Test their plan exactly as they state it, or help them form one. The plan is theirs: you find out whether it works, and they decide how it changes.

The name of a brief, or the idea and plan: $ARGUMENTS

## Start

1. Find the research folder with `echo "$RESEARCH_DIR"`. If it's empty, ask where plans should be saved.
2. Read `profile.md`, the brief in `ideas/`, any earlier version in `plans/`, and related notes in `papers/`.
3. The idea is part of a project if the brief names one, the user says so, or the current folder is the project's code. If it is, read the project's page in `projects/`, the docs the page lists, and the project code that the steps will touch. The plan must fit that project: reuse what it has, and follow its decisions for every idea.
4. If the user has said how the idea should work, go to "Check the plan". Otherwise, go to "Give directions".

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
6. **The user's choice:** change the plan, narrow the scope, or build it as written.

Build once the user has approved the steps and answered the gaps. A request to "build a prototype" starts this check. It isn't the approval.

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

The prototype shows whether the approved steps work, so it contains those steps and nothing else. Put it in `$RESEARCH_DIR/prototypes/<tag>/`, in the language the plan names, or else the simplest one that works. Add a `.gitignore` for its build output, so that the research folder stays clean in git.

When the idea is part of a project, the prototype runs the project's own code for each step that the project already covers, and uses its real output. The project's folder stays as it is. If the project's code isn't enough for a step, copy the smallest part of it into the prototype, change the copy, and mark the change. The report lists each marked change under "Changes the project needs".

1. **Inputs first.** Save the user's examples and your own, with the expected results, before writing code. Put at least two in `inputs/held-out/`, and run those only when the code is finished.
2. **Code by step.** Start with the riskiest step. Mark each part of the code with the step it implements.
3. **Additions.** When the code needs something the approved steps don't say, add a row to `additions.md`:

   | Addition | Why | Without it |
   |---|---|---|

   Find out what goes in "Without it" by running without it, then decide which kind it is:
   - **Glue** is the same for every input, and nothing runs without it, such as a file header or a config file. Keep it.
   - **A missing part of the plan** depends on the input, or changes the result for only some inputs. That step has failed. Take the addition out again and report the failure.
4. **Output.** Everything you report comes straight from the code: no hand edits, and no cases for one particular input. Run each input under a time limit of about 30 seconds, set in the script that runs the inputs, and report a run that hits it as "no answer".
5. **When a step fails,** leave the code as it is and run the remaining inputs, so that you find every failure. A fix goes into your report as a hint, and gets built after the user has chosen it.

## Report

1. **Verdict** on the approved steps: **works**, **works only for this scope**, or **can't work**.
2. **Results:** a table with each input, the expected result and the actual one.
3. **For each failure:** the step, the smallest example, the root cause, how much of the plan it affects, and up to three one-line hints.
4. **Additions:** the table from `additions.md`.
5. **What this shows:** what is machine-checked, what is argued on paper, what was only tested, and what is still assumed.
6. **The user's choice:** change the plan, narrow the scope, or accept it.

**A changed plan is a new version.** Write out the changed step, get it approved, and run every input again. If the user leaves the fix to you, pick one, and open your next message with which version this is, what changed, and that the earlier version failed.

**A narrower scope** lists each case left out as an open problem.

## Finish

When the user accepts the result, fill in `${CLAUDE_SKILL_DIR}/assets/plan.md`, show it, and ask whether they want to change or add anything. Save it as `$RESEARCH_DIR/plans/<tag>.md` once they approve, and say which files you saved or changed and that they are not committed. The user commits them.

If the approach is already published, say so in the plan and ask what the user's version adds.

## In plan mode

- Ask about gaps and choices with AskUserQuestion, one gap per question. Put the background, the example and your suggestion in the question text, because the dialog can hide what you wrote before it.
- The dialog adds a last option for typing an answer. To invite an answer in the user's own words, write "choose the last option and type".
- Write the approved steps and the answers in the plan file, and call ExitPlanMode. Its approval is the approval to build.
