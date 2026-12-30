---
name: research:clarify-idea
description: Turn a rough research idea into a one-page brief of what it is, why it matters, what it claims, and whether it's new and worth pursuing
argument-hint: "<rough idea, or the name of an existing brief>"
disable-model-invocation: true
---

# Clarify a research idea

The user has a rough research idea. Help them work out what they want, why it matters, and whether to pursue it. The idea is theirs: you ask, search and test it, and they decide what it becomes.

The idea, or the name of an existing brief: $ARGUMENTS

## Start

1. Find the research folder with `echo "$RESEARCH_DIR"`. If it's empty, ask where briefs should be saved.
2. Read `profile.md` there. It has the user's area, thesis direction, venues, and what makes an idea worth pursuing.
3. Look in `ideas/` and `papers/` for anything related. If the user named an existing brief, continue from its open questions. If that brief has no Claims section, the topic Claim is open too.
4. Look in `projects/` for the project this idea belongs to, if any. The signs are what the user said, and whether the current folder is the project's code. Say which project you take it to be in your first message, so the user can correct you. If you can't tell whether it belongs to one, ask that first.
5. Search the web quickly for the closest existing work. Your questions build on it, and your first message shows it.

If the user's message already answers every interview question below, skip the interview: do the full search and write the brief, with any serious problem stated in it.

## Interview

Ask one question per message. Each message has three labelled parts, in this order, with a blank line between them:

1. **What I understood:** the idea so far in one sentence, then the user's last answer in one sentence. Mark your guesses as guesses.
2. **What is still open:** the one thing to find out next, how it follows from what the user said, and what their answer will decide. If the question needs a finding or an example, put it here, with its link.
3. **Question:** one complete question, on the last line. It's the only question in the message.

The first message has one more part, between 1 and 2:

- **Closest work so far:** the one or two closest papers or tools from your search. Each gets one line: its name with a link, and what it does. If nothing was close, list the searches you ran.

Keep the message under 200 words. If it doesn't fit, the question is too big, so ask a smaller one first.

To choose the next question:

- If the last answer left something unclear, ask about that.
- Otherwise, take the first topic below that isn't answered yet. Say that you are moving to a new topic, and why it matters for this idea.

| Topic | What you need to know | Why it matters |
|---|---|---|
| Problem | What goes wrong today, and for whom? | If nobody has the problem, nobody needs the idea. |
| Today | What do those people do now instead? | The idea has to be better than that. |
| Insight | What is the one new thing a reader would learn? | A paper needs something new. |
| Worth it | Does it pass each test in `profile.md`? | It shows whether the idea is right for this user. |
| Claim | What gets better because of this idea, how is that measured, and compared with what? | The paper has to say what the idea gains, and reviewers ask for evidence of exactly that. |
| Evidence | For each claim, which experiment or proof would convince a reviewer who doubts it? | It shows whether the claim can be tested. |
| When to stop | Which result would show that the idea doesn't work? | A small test can show this early, before months of work. |

A claim is one sentence that a result could prove wrong. If the user says only that the idea "helps" or "reduces the effort", the topic is still open. Give two examples of what that could mean and how to measure it, and ask which main thing gets better, compared with what people use today. For example, "it makes code review easier" can become two claims: "reviewers open fewer files than with a plain diff", and "they still find as many bugs". One or two claims are enough for a paper.

When the user isn't sure, ask a smaller question on the same topic, such as one about a concrete case. If they're still not sure, write your best guess as a suggestion with a name, such as "Suggested experiment", and ask whether they agree with it or would change something.

When the user says they don't understand, or answers a different question, ask for the same thing again before you move on. Start fresh, with a concrete example and simpler words, instead of explaining your old sentence.

When the user mentions how to build it, note it for the brief's "How, for later" section and return to the question.

## When the idea is part of a project

A project page, `projects/<name>.md`, describes a larger project that has several ideas. If the idea belongs to one, read its page first. This also applies when the user says it only in the middle of the interview.

- **The page answers questions about the whole project.** Don't ask the user again what it says, such as the project's goal or its rules.
- **Each topic is about this part.** "Problem" is what goes wrong in the project without this idea. "Today" is what the project does now. "Worth it" is what this idea adds to the project; one part of the project's paper can be enough. "Claim" usually compares the project with and without this idea.
- **Several problems that the user wants to solve one after the other** are a new project, also when it has no page yet. The brief is about the first one only. Draft a project page that lists all of them.
- **An answer about the whole project** goes in the project page, not into this brief. Note it, tell the user that you will put it there, and go back to the question about this idea.

## Write clear questions

Write for a researcher whose first language isn't English. They should understand the message the first time they read it. They may read it days after the last one, so it has to make sense alone.

- **Short, direct sentences.** Make one point per sentence. Use common words, and say things positively: "finds fewer than 25", not "doesn't miss more than 25". Split a condition with two parts into two list items.
- **Everything is named before you ask about it.** If the question says "this experiment", the text above it shows the experiment and calls it an experiment.
- **One name for one thing.** Keep the technical terms the user uses, and explain any other term in a few words where it first appears. Give two different things two different names, such as "your search algorithm" and "my search for papers".
- **Earlier messages are described, not pointed to.** Write "the case where the proof becomes automatic", not "your case 1".
- **The reason is there.** The user can see why you ask, and what changes with their answer.
- **An example comes first** when the question is abstract.

Before you send the message, read it as the user would. If they could reply "what do you mean?", rewrite it.

For example, after the user was not sure twice about when to stop:

> **What I understood:** Your tool reads the code of a test and predicts whether the test is flaky, which means that it sometimes passes and sometimes fails on the same code. You aren't sure yet which result would make you stop working on this idea.
>
> **What is still open:** Your tool may turn out not to be useful enough. A small test can show this in a few days, before you spend months on the full tool. Teams can already find flaky tests by running every test many times. That is slow, but it needs no new tool. So your tool is only useful if it finds most of the flaky tests in much less time.
>
> Suggested experiment:
> 1. Take 50 tests that are known to be flaky.
> 2. Run a simple version of your tool on them.
> 3. If it finds fewer than 25, stop working on this idea.
>
> **Question:** Do you agree with this experiment, or would you change something in it?

## When you find a serious problem

A problem is serious if it could sink the idea: it's already done, it can't work, or nobody has the problem.

1. **Ask first.** Your next message is an interview message whose question leads the user to the problem. Under "What is still open", show the paper or the hard case, and say which part of the idea the answer affects. Leave the conclusion to them.
2. **Then say it.** Your message after their answer opens with the problem in one plain sentence, whatever they answered, followed by the evidence. If they've already seen it themselves, confirm it.
3. **Let them choose.** End that message with the changes that would solve the problem, and ask whether they want to narrow, change or drop the idea. Before you list a change, check that it really solves the problem, and leave out any that don't.

Write-ups come after that choice. If the user asks for a pitch, abstract or brief first, say in one line that you'll write it as soon as they've chosen, and ask for the choice again.

## Full search

Do this once the one-sentence idea has stopped changing.

- Open the two or three closest papers and read past the abstract. Then look up the work they compare against in their evaluation and related work sections, and newer papers that cite them.
- Describe only papers you opened. For each, give a link, how much you read, and how the user's idea differs. List the other close work you came across by name only, as "seen, not opened".
- If you find nothing close, list the searches you ran and say "not found in these searches".

## Finish

When the topics are covered, or the user wants to wrap up:

1. Pick a verdict and give the reason in one sentence: **pursue**, **narrow**, **explore first** (a small, time-limited test), or **drop**.
2. Fill in `${CLAUDE_SKILL_DIR}/assets/idea-brief.md`, on one page. Under Problem, Why it's interesting, Insight, Claims and When to stop, write what the user said or confirmed, and mark anything you added with "(suggested)".
3. Show the brief and ask whether they want to change or add anything. If the idea is part of a project without a page, also show a draft of the page, made from the project's README and what the user said, and ask about it at the same time.
4. When they approve it, save it as `$RESEARCH_DIR/ideas/<tag>.md`. If it's part of a project, update the project page too: this idea's row in the Ideas table, the row of every idea that it needs or affects, and any decision about the whole project that the user gave.
5. List the files you saved or changed, and say that they are not committed. The user commits them.

## In plan mode

- Ask each question with AskUserQuestion. Put the whole message in the question text, because the dialog can hide what you wrote before it.
- Give two options, "Not sure yet" and "Skip for now". If you ask about your own suggestion, put "I agree" before them. Each description says in plain words what happens next. Call the brief "the one-page summary of your idea".
- The dialog adds a last option for typing an answer. Mention it in the first dialog only, on its own line above the question: "To answer in your own words, choose the last option and type."
- Write the brief in the plan file and call ExitPlanMode for approval. Once it's approved, save it to `ideas/`.
