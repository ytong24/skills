# Skills

My personal [Claude Code](https://code.claude.com/docs/en/skills) skills, kept in one place so I can build them up, improve them over time, and set them up on any machine.

## Setup

```bash
git clone git@github.com:ytong24/skills.git
cd skills
./install.sh
```

The script links each folder in `skills/` into `~/.claude/skills/`, where Claude Code looks for personal skills. It never replaces a skill that's already there from somewhere else. It skips it, tells you, and exits with an error.

Because these are links and not copies:

- Edits and `git pull` take effect right away, with no reinstall.
- The clone has to stay on disk. If you move it, run `./install.sh` again from the new location.

Rerun `./install.sh` after adding, renaming or deleting a skill.

## Skills in this repo

| Skill | What it does | Runs |
|---|---|---|
| [`research:clarify-idea`](skills/research-clarify-idea/SKILL.md) | Turns a rough research idea into a one-page brief: what it is, why it matters, what it claims, and whether it's new and worth pursuing | manual |
| [`research:plan-idea`](skills/research-plan-idea/SKILL.md) | Works out how to build a research idea and whether its claims hold: tests my plan with a strict prototype, has a separate agent evaluate it, and improves the plan for up to three rounds. Gives directions if I don't have a plan yet | manual |

"Runs" is **automatic** if Claude decides when to use the skill, or **manual** if it only runs when I type `/<skill-name>`.

Skills with the same prefix belong together: typing `/research` lists every research skill.

The research skills keep their notes outside this repo, in the folder set by `RESEARCH_DIR`. To set it on a new machine, add this to `~/.claude/settings.json`:

```json
{ "env": { "RESEARCH_DIR": "/full/path/to/research-ideas" } }
```

The folder is the private `research-ideas` repository. It has `profile.md`, one brief per idea in `ideas/`, and one page per larger project in `projects/`. A project page says what the project is, where its code is, and how its ideas fit together.

## Layout

```
├── README.md               this file
├── CLAUDE.md               rules Claude follows when working in this repo
├── install.sh              links every skill into ~/.claude/skills/
├── skills/
│   └── <skill-name>/       one folder per skill, no category folders
└── tests/
    ├── test-install.sh     tests for install.sh
    ├── scenarios/          prompts used to test each skill: <skill-name>.md
    └── fixtures/           an invented project and notes that the scenarios use
```

## What a skill looks like

A skill is a folder with a `SKILL.md` inside. The folder name is the skill's name, except that a grouped skill such as `research:clarify-idea` lives in `research-clarify-idea/`. Everything else is optional:

```
my-skill/
├── SKILL.md        required: settings at the top, then instructions
├── references/     optional: long docs Claude opens only when needed
├── scripts/        optional: code Claude runs
└── assets/         optional: templates, images, data
```

A small skill is just the one file. For example, `skills/writing-changelogs/SKILL.md`:

```markdown
---
name: writing-changelogs
description: Use when adding a changelog entry or preparing release notes.
---

# Writing changelogs

Write each entry for someone who uses the product, not someone who reads the code.

1. Start with what changed for the user.
2. Add what they need to do, if anything.
3. Link the pull request at the end.
```

Claude loads a skill in stages:

1. **Name and description:** in every session, so Claude can tell when the skill applies. Skills marked manual-only are left out.
2. **The rest of `SKILL.md`:** when the skill is used.
3. **Other files:** only when the instructions call for them.

So the description decides whether a skill gets used at all, and long material belongs in `references/`.

## Adding or changing a skill

Open Claude Code in this repo and describe what you want:

```
/superpowers:writing-skills a skill that <what Claude should do differently>
```

This needs the [superpowers](https://github.com/obra/superpowers) plugin. `CLAUDE.md` tells Claude where to put the skill and how to test it. The most useful thing to bring is a real example of Claude getting it wrong.

## Removing a skill

Delete its folder, then run `./install.sh` to remove the link.

## Testing the install script

```bash
bash tests/test-install.sh
```

It uses temporary folders and never touches `~/.claude`.
