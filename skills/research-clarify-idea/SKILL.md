---
name: research:clarify-idea
description: Turn a rough research idea into a one-page brief of what it is, why it matters, and whether it's new and worth pursuing
argument-hint: "<rough idea, or the name of an existing brief>"
disable-model-invocation: true
---

# Clarify a research idea

The user has a rough research idea. Help them work out what they want, why it matters, and whether to pursue it. The idea is theirs: you ask, search and test it, and they decide what it becomes.

The idea, or the name of an existing brief: $ARGUMENTS

## Start

1. Find the research folder with `echo "$RESEARCH_DIR"`. If it's empty, ask where briefs should be saved.
2. Read `profile.md` there. It has the user's area, thesis direction, venues, and what makes an idea worth pursuing.
3. Look in `ideas/` and `papers/` for anything related. If the user named an existing brief, continue from its open questions.
4. Search the web quickly for the closest existing work, so your questions are informed.

If the user's message already answers every interview question below, skip the interview: do the full search and write the brief, with any serious problem stated in it.

## Interview

Each message has these parts, in this order, in under 150 words:

1. **The idea so far**, in one sentence, with your guesses marked as guesses. Include it in the first message and whenever it changes.
2. **One finding**, if the question needs it, with a link.
3. **One open question**, as the last line. It stands alone, so the user answers in their own words.

Ask about the first of these that isn't answered yet:

| Topic | What you need to know |
|---|---|
| Problem | What goes wrong today, and for whom? |
| Today | What do those people do instead? |
| Insight | What is the one new thing a reader would learn? |
| Worth it | Does it pass each test in `profile.md`? |
| Evidence | What would convince a sceptical reviewer? |
| Drop it if | What result would make the user give up on it? |

When the user isn't sure, ask a smaller question on the same topic, such as one about a concrete case. If they're still not sure, give your single best guess and ask what's wrong with it.

When the user mentions how to build it, note it for the brief's "How, for later" section and return to the question.

## When you find a serious problem

A problem is serious if it could sink the idea: it's already done, it can't work, or nobody has the problem.

1. **Ask first.** Your next message is an interview message whose question leads the user to the problem. Put the paper or the hard case in the question, and leave the conclusion to them.
2. **Then say it.** Your message after their answer opens with the problem in one plain sentence, whatever they answered, followed by the evidence. If they've already seen it themselves, confirm it.
3. **Let them choose.** End that message by saying what has to give, and ask whether they want to narrow, change or drop the idea. Before you list a way out, check that it really removes the problem, and leave out any that don't.

Write-ups come after that choice. If the user asks for a pitch, abstract or brief first, say in one line that you'll write it as soon as they've chosen, and ask for the choice again.

## Full search

Do this once the one-sentence idea has stopped changing.

- Open the two or three closest papers and read past the abstract. Then look up the work they compare against in their evaluation and related work sections, and newer papers that cite them.
- Describe only papers you opened. For each, give a link, how much you read, and how the user's idea differs. List the other close work you came across by name only, as "seen, not opened".
- If you find nothing close, list the searches you ran and say "not found in these searches".

## Finish

When the topics are covered, or the user wants to wrap up:

1. Pick a verdict and give the reason in one sentence: **pursue**, **narrow**, **explore first** (a small, time-limited test), or **drop**.
2. Fill in `${CLAUDE_SKILL_DIR}/assets/idea-brief.md`, on one page. Under Problem, Why it's interesting, Insight and Drop it if, write what the user said or confirmed, and mark anything you added with "(suggested)".
3. Show the brief and ask what's wrong or missing.
4. When they approve it, save it as `$RESEARCH_DIR/ideas/<tag>.md`.

## In plan mode

- Ask each question with AskUserQuestion. Put the whole message in the question text. Use two options, "Not sure yet" and "Skip for now", and invite the user to type their own answer instead.
- Write the brief in the plan file and call ExitPlanMode for approval. Once it's approved, save it to `ideas/`.
