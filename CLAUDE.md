# Working in this repo

This repo is the source for the user's personal Claude Code skills. `install.sh` symlinks each `skills/<name>/` into `~/.claude/skills/`.

## Where things go

- Create and edit skills in `skills/<name>/` in this repo, never directly in `~/.claude/skills/`. This overrides the default location in `superpowers:writing-skills`.
- Keep `skills/` flat. No category folders: Claude Code only finds `<name>/SKILL.md` one level down.
- Save each skill's test scenarios in `tests/scenarios/<name>.md`, outside the skill folder so they aren't installed with it.

## Skill format

- The folder name matches `name` in the frontmatter: lowercase letters, digits and single hyphens, 64 characters max.
- Exception for related skills that should be listed together in the `/` menu: set `name` to `<group>:<skill>` and name the folder `<group>-<skill>`. For example, `skills/research-clarify-idea/` has `name: research:clarify-idea`. Use the folder name for the scenarios file.
- If Claude should trigger the skill itself, start `description` with "Use when..." and list only the triggers, not the steps.
- If the skill is manual only, set `disable-model-invocation: true` and make `description` a plain label for the user.
- Keep `SKILL.md` under 500 lines. Move long material to `references/`, code to `scripts/`, and templates or data to `assets/`, all one level deep.
- Refer to bundled scripts as `${CLAUDE_SKILL_DIR}/scripts/<file>`, so they work from any directory.
- Never include secrets or private details. This repo is pushed to GitHub.

## Creating or changing a skill

1. Use `superpowers:writing-skills` with focused testing: run a few scenarios in fresh subagents without the skill (or with the old version), then with the change, and retest after fixes. When a result decides whether a rule is added or left out, run that scenario twice, because one run can be luck. The user has approved subagents for this.
2. Save the scenarios and what a good result looks like in `tests/scenarios/<name>.md`. When changing an existing skill, rerun the ones already there.
3. After adding, renaming or deleting a skill, run `./install.sh` and update the skills table in `README.md`.

## Changing install.sh

Update `tests/test-install.sh` first, then run `bash tests/test-install.sh`. The script must never replace or delete anything in `~/.claude/skills/` that didn't come from this repo, except a broken link with the same name as a skill here.
