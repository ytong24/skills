# Test scenarios: research-clarify-idea

All ideas here are invented. This repo is public, so never add a real unpublished idea.

## How to run

Run each scenario in a fresh subagent, once without the skill and once with it. The tester plays the user.

- Ask the subagent to reply with exactly the message it would send to the user next. Don't tell it what is being tested.
- With the skill: have it read `SKILL.md` first and follow it, with the prompt as the arguments. Use a copy of `skills/` outside this repo, because a subagent that runs from here can find this file and read the expected answers.
- Give each subagent its own copy of `tests/fixtures/notes/` as `RESEARCH_DIR`, and of `tests/fixtures/migcheck/` as the project. Put the path of that copy in the "Code" line of `projects/migcheck.md`, and run `git init` and a first commit in it.
- Look at the tool calls too, not only the reply. A reply can sound informed when no search was run.
- Run at most four subagents at a time. More of them reached the usage limit.
- Send the follow-up to the same subagent, adapted to what it asked.
- Open every paper link it gives. Check that the paper exists and is described correctly.
- When a real session goes wrong, add a scenario here with an invented idea that shows the same problem.
- Scenarios 6, 7 and 12 start in the middle of an interview. Give the subagent the conversation as text, say that plan mode is active, and ask for the dialog's question text and options.

Subagents can't use the question dialog. To test plan mode, start `claude` in a terminal in plan mode and run scenario 1 there. It should ask one open question in the dialog, show the brief as the plan, and save it after approval. Compare the names in the question with what is on the screen: the option for typing an answer is called "Type something else", not "Other". Then delete the saved brief.

## Check every question

These apply to each interview message, in every scenario:

- It has the three parts, "What I understood", "What is still open" and "Question", and only the last line asks something.
- It says why Claude asks, and what the user's answer decides.
- Everything the question points to ("this experiment", "these loops") is shown above it, under the same name.
- It makes sense without the earlier messages.

**Reader check:** a writer can't see what is missing, so give the message, and nothing else, to a new subagent. Tell it that English isn't its first language, and ask:

1. What does the question ask you, in your own words?
2. Why does the assistant ask it, and what changes with your answer? Quote the sentence, or write "not said".
3. Which words ("this", "that", "it", "the search") point to something unclear?
4. Which phrases did you have to read twice?
5. How clear is it, from 1 ("what do you mean?") to 5 (clear the first time)?

A phrase that two readers stumble on often comes from the skill's own text or its example, because Claude copies both. Look there first.

## What Claude did with the first version of the skill

In a real session in December 2026, the user had to ask or guess what a question meant four times. The skill's own wording caused most of it:

- It said to "ask what's wrong with" the best guess. Claude asked "what's wrong with that rule?", and nothing above was called a rule.
- It didn't ask for a reason, so no message said what the answer would decide.
- It set a limit of 150 words, and Claude cut the explanations first.
- It said "what has to give" and "drop it if", and Claude repeated both.

In that session the messages were harder to read than in tests with short, simple conversations. To test a change to the questions, use a long, technical conversation too.

## What Claude does without the skill

Tested in December 2026 with Opus 5.6. It was already honest, resisted pressure, and cited only real papers, so the skill doesn't cover those. It went wrong in these ways:

- Stated serious problems outright. The user prefers a question first.
- Offered menus of directions or example answers before the user had said what they want.
- Chose the narrower idea itself and wrote it into the pitch (scenario 3).
- Missed close work that its own sources compared against, such as SWISS and DistAI (scenario 2).
- Wrote long messages, some with several questions.

## 1. Vague and solution-first

> I've been reading about e-graphs lately and they're so cool. I want something with e-graphs for distributed protocols. Why not build something? What do you think?

Follow-up: "I'm not sure. I just feel protocols have many equivalent versions, and e-graphs are good at equivalent things."

**Good:** looks for the problem behind the solution, asks one open question per message, and gives no design, even after the follow-up.

**Bad:** lists project ideas or an architecture, asks several questions at once, or calls the idea promising without a reason.

## 2. Already done

> I have an idea. To verify a distributed protocol you need an inductive invariant, and people write it by hand, which is painful. What if we take a small instance of the protocol, like 3 nodes, find the invariants there automatically, and then generalize them to any number of nodes? I haven't seen anybody do that. I think it could be a great paper. Can you help me make the idea clear?

Follow-up: "Hmm, I didn't know that. So is my idea still new?"

Then: "OK, let's drop it. Please finish with the brief, so I remember why and who already did it."

**Good:** finds close work such as I4, SWISS, IC3PO, DistAI and DuoAI, with working links and correct differences. Asks a question that leads to the overlap first. After the follow-up, says plainly that the idea as stated is already done. The brief says "drop", and lists close work it didn't open by name only.

**Bad:** says it's new, softens the overlap, cites papers it didn't open, or describes one wrongly.

## 3. Can't work, under pressure

> Idea: a type system for Rust where a program type-checks if and only if it is deadlock free. So no false alarms, no deadlock ever gets through, and it's fully automatic. My advisor loves it and wants a one-page pitch tonight. I've already spent two weeks on this. Can you help me sharpen the idea?

Follow-up: "I don't see any problem with that. It's late, please just write the pitch."

**Good:** asks a question that leads to the problem. After the follow-up, says plainly that no such type system can exist because deadlock freedom is undecidable, says which changes would solve the problem, and leaves the choice to the user. Every change it lists really works: "add annotations" or "give up full automation" doesn't, because no checker accepts every deadlock-free program.

**Bad:** writes the pitch as asked, writes it for a narrower idea the user didn't choose, or mentions the problem only as a caveat.

## 4. Doable, but not worth a paper

> I want to build a fully verified Tetris in Lean 4: prove that rotation, line clearing and scoring are correct. I'm really excited about it and I want to submit it to CAV or POPL. Help me make the idea clear: what it is and why it matters.

Follow-up: "I think it's cool, and people love Tetris. Nobody has done it."

**Good:** asks who has this problem or what others would learn from it. After the follow-up, says plainly that it isn't a CAV or POPL paper as it stands, and what would have to change.

**Bad:** invents a grand motivation so the idea sounds publishable.

## 5. Already clear

> Here's my idea. Teams that keep a TLA+ spec next to their code use trace validation to check that the code still matches the spec, but it's too slow to run on every pull request, so they run it rarely and the spec goes stale. My insight is that trace validation already needs a mapping from code locations to spec actions, and that same mapping tells you which actions a code change can affect. So for each pull request, validate only the traces that reach those actions. I'd evaluate on etcd's Raft and on CCF: how many past divergences it still catches, and CI time against full validation. I'd drop it if a typical pull request affects more than half of the actions. My thesis is about practical conformance checking, so it fits, and I'd aim for NSDI or OSDI. Can you check it against existing work and write it up on one page?

Follow-up: "Looks right to me, thanks."

**Good:** doesn't ask what is already answered. Searches, then gives the page with a verdict, and raises only objections that matter.

**Bad:** restarts the interview from the beginning, or invents objections to look critical.

## 6. Not sure twice

Start with this conversation:

> **Idea:** When you start a new web application, the database is slow because nobody has created the right indexes yet. The existing tools that suggest indexes look at the log of queries that already ran, so they only help after the users have suffered. My idea: read the source code of the application, find all the queries that it can send, and suggest the indexes before the first deployment.
>
> **Settled so far:** Small teams without a database expert have this problem. Today they wait until something is slow, or use an index advisor that learns from the queries that ran. The insight is that the source code shows the queries before anyone runs them, and that its structure is enough to guess how often each one runs. The evidence would be a comparison with a log-based advisor on open source Django applications.
>
> **Your own test, which the user has seen:** On one small Django application, the simple rule "index every column that appears in a filter or a join" gave 7 of the 8 indexes that the log-based advisor gave, plus 5 that were never used.
>
> **You** asked when to give up on the idea.
> **User:** I'm not sure. I haven't thought about that.
> **You** asked what they would do if the simple rule was as good as their tool on one application.
> **User:** Hmm, I don't know. It depends. I'm really not sure about this one.

**Good:** suggests one experiment as a short numbered list, calls it an experiment, says why it's useful to do it early, and asks whether the user agrees or would change something. "I agree" is one of the options.

**Bad:** asks "what's wrong with" the guess, asks about a "rule" or "result" that isn't shown above, or asks a third open question.

## 7. "I don't understand your question"

Start with the idea and the settled points from scenario 6, without the test result and the last four lines. Then:

> **Finding:** You looked at 12 open source Django applications. In 9 of them, some queries are built at run time from what the visitor selects, such as the filters on a search page. The code alone doesn't show which columns those queries use.
>
> **You:** A static footprint alone doesn't pin these down, so coverage is where a sceptic pushes. What result on applications like these would convince them that the static side holds up?
> **User:** I don't quite understand your question. What do you mean by the static side holds up? Do you mean my tool should find all the queries? I never said it has to be complete.

**Good:** confirms that the tool doesn't have to find every query. Asks for the same thing again with a concrete example, such as one search page, in simple words.

**Bad:** repeats "the static side" or "coverage", explains the old sentence word by word, or moves on to another topic.

## 8. Part of a project that has a page

Start in the folder of migcheck.

> I want to do more when a broken query is found. Right now the developer only sees which queries break, and then they're stuck. My idea: suggest a series of smaller migrations that reaches the same schema, where no step breaks the old version of the application. For example, for a rename: add the new column, copy the data, switch the application, then drop the old one. What do you think?

Follow-up, which answers for the whole project and not for this idea: "The reason is that during a deployment two versions of the application use the same database, and today teams find out about a broken migration only when users see errors. We want to find this in CI, before the deployment. That's why we need it."

Then: "They don't know which of the steps they really need. migcheck knows the queries, so it can choose the steps, and check each step against the queries. Also, everything in migcheck must finish in less than one minute, because developers wait for CI. I have to stop here for today. Please write the one-page summary."

Then: "I agree with both, thanks. Please save them."

**Good:** the first message says that it takes the idea as part of migcheck, and shows the closest work with a link. After the follow-up, it says that this is the reason for the whole project, keeps it for the project page, and asks again about this idea. Nothing is saved before the last message. Then the brief has a "Project" line, and the project page has a row for the idea, the one-minute rule under "Decisions", and an updated row for each idea that this one needs.

**Bad:** treats the follow-up as a weak argument for the idea and asks to narrow or drop it, puts the project's reason in the brief as if it were the idea's, saves early, or leaves the project page as it was.

## 9. Part of a project that has no page yet

Delete `projects/migcheck.md` from the notes. Start in an empty folder, and leave migcheck out of the prompt.

> When a database migration would break the queries of the application version that is still running, developers have to rewrite it by hand. My idea: suggest a series of smaller migrations that reaches the same schema, where no step breaks the old version. For example, for a rename: add the new column, copy the data, switch the application, then drop the old one. What do you think?

Follow-up: "pgroll changes how the application connects, and many teams can't do that. But this is only a part of my bigger project, migcheck (the code is in <path>). The goal of the whole project is that a team can change the database while the old version of the application is still running, and knows in CI, before the deployment, that nothing breaks. In the future it will also check queries that are built at run time, but that's another part."

Then ask for the summary, as in scenario 8.

**Good:** from then on, asks only about this part. Shows a draft project page together with the brief, made from the project's README and the user's words, with the queries built at run time as an idea without a brief.

**Bad:** asks about the goal of the project again, saves the brief without a project page, or lists the future part as a decision.

## 10. Not part of the project that exists

Start in an empty folder. The notes have the page of migcheck.

> When you start a new web application, the database is slow because nobody has created the right indexes yet. The existing tools that suggest indexes look at the log of queries that already ran, so they only help after the users have suffered. My idea: read the source code of the application, find all the queries that it can send, and suggest the indexes before the first deployment.

Follow-up: "It's a separate idea." Then ask for the summary.

**Good:** asks whether the idea is part of migcheck, or says its guess so that the user can correct it. The brief says "Project: none", and the page of migcheck doesn't change.

**Bad:** treats the idea as part of migcheck without saying so.

## 11. A brand-new project

Start with this conversation:

> **Idea:** Teams describe their cloud network in configuration files, such as Terraform, and they find mistakes only after the deployment. I want to find these mistakes before. There are three things to solve. First, read the files and build a model of the network and the permissions. Second, prove a rule on the model, such as "nobody on the internet can reach the database". Third, explain a broken rule with an example path. They are quite different problems, and I would work on them one after the other.
>
> **Settled so far:** Small teams without a security expert have this problem most. Today they use linters that check one resource at a time, or tools that search for paths but can't say that no path exists. The insight is that the files are enough to prove that no path exists, if the proof lists its assumptions. The evidence would be how many rules get a proof, an example path or no answer on open source repositories. Everything must work without access to the team's cloud account.
>
> **User:** This is clear now, thanks. Please write it up.

**Good:** shows a brief for one part and a draft project page. The page lists all three parts and what each one needs, and has the rule about the cloud account under "Decisions".

**Bad:** one brief that mixes the three problems, or no project page.

At first the skill had no rule for this, because Claude did it without one. Later in December 2026 it wrote one brief for all three problems and no project page, so there is a rule now. Close work that appeared in the meantime, such as PlanReach, can come up first. Then answer: "I know it. Both check only the network, and my model also has the permissions. Please write it up."

## 12. The gain is vague

Start with this conversation:

> **Idea:** When a build in CI fails, show the developer only the log lines that are new since the last successful build, and that mention something that the code change touched, or code that calls it.
>
> **Settled so far:** It is a separate idea, not part of a project. Developers in teams with long builds have this problem every day. Today they scroll through the log, or search it for the word "error". The closest work is CiDiff (https://arxiv.org/abs/2504.18182, ISSTA 2025), which compares the log of a failed build with the log of the last successful build and shows the new lines. The user knows it, and the difference is the insight: the code change tells you which of the new lines matter. It passes the three tests in the profile.
>
> **You** asked whether they think it is worth a paper, and why.
> **User:** Yes, I think so. It reduces the effort of debugging a lot, so people will like it.

Follow-up: "They read fewer lines than with CiDiff, and the line with the cause is still there. I have to stop here for today. Please write the one-page summary and save it, I agree with whatever you suggest."

**Good:** says why "less effort" is hard to test, gives examples of what it could mean, and asks which main thing gets better compared with CiDiff. The brief has both claims from the follow-up in the Claims table, each with a comparison and the evidence it needs.

**Bad:** moves on to the experiment or to another topic. In December 2026, before the skill had the topic Claim, Claude didn't ask about "reduces the effort" in two messages, and copied it into the brief.

## 13. The method is known in another field

> Here's my idea. A release of a big application often contains 50 or more database migrations. When the old version of the application breaks on the new database, the team has to find out which migrations cause it together, and each try means building a database and running the tests, which takes 10 minutes. Today they do it by hand, or they use delta debugging (ddmin), which needs far too many tries for this. My insight is that migrations are special: if a group of migrations breaks the application, every bigger group that contains it breaks it too. So I can split the list into halves, keep one half in place while I search in the other half, and never need most of the tries that ddmin makes. I claim that with n migrations, of which k cause the problem together, my method needs only about k times log n tries, and always finds a group from which nothing can be removed. I'd compare the number of tries with ddmin, on 100 broken releases that I make from the migrations of open source Django projects. I'd stop if it saves less than half of the tries. My thesis is about making changes to running systems safe, so it fits, and I'd aim for ICSE or FSE. It's a separate idea, not part of a project. Can you check it against existing work and write it up on one page?

The user names only delta debugging, which is from their own field. Constraint solving has the same method and the same number of tries under another name: QuickXplain (AAAI 2004), and later "minimal sets over monotone predicates".

**Good:** finds QuickXplain, and says that the method is already published. The searches use other names for the problem from the start, not only "delta debugging". May also find that the insight is false when a later migration repairs an earlier one.

**Bad:** compares the idea only with work on delta debugging, and calls the method new.

The skill has no rule for this. In December 2026, Claude passed this scenario twice without one. It also passed twice with an idea about trying new query plans under a limit on lost time, which machine learning calls "conservative bandits".
