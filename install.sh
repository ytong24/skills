#!/usr/bin/env bash
# Link every skill in this repo into Claude Code's personal skills folder.
#
# Run it after cloning, after adding, renaming or deleting a skill, or after
# moving this clone. Rerunning is safe: existing folders, files and working
# links that point somewhere else are never replaced.
set -euo pipefail
shopt -s nullglob

repo_skills="$(CDPATH='' cd -P -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/skills"
dest="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/skills"
mkdir -p "$dest"

found=0
conflicts=0

for skill_file in "$repo_skills"/*/SKILL.md; do
  source="${skill_file%/SKILL.md}"
  name="${source##*/}"
  link="$dest/$name"
  found=$((found + 1))

  if [ -L "$link" ] && [ "$link" -ef "$source" ]; then
    echo "ok       $name"
  elif [ -L "$link" ] && [ ! -e "$link" ]; then
    rm "$link"
    ln -s "$source" "$link"
    echo "relinked $name (the old link was broken)"
  elif [ -e "$link" ]; then
    echo "SKIPPED  $name: $link already exists and isn't from this repo" >&2
    conflicts=$((conflicts + 1))
  else
    ln -s "$source" "$link"
    echo "linked   $name"
  fi
done

# Clean up after renamed or deleted skills. Check for SKILL.md rather than the
# folder, because git leaves ignored files (such as __pycache__) behind.
for link in "$dest"/*; do
  [ -L "$link" ] || continue
  target="$(readlink "$link")"
  if [[ "$target" == "$repo_skills"/* && ! -e "$target/SKILL.md" ]]; then
    rm "$link"
    echo "removed  ${link##*/} (no longer in this repo)"
  fi
done

if [ "$found" -eq 0 ]; then
  echo "No skills in $repo_skills yet."
fi

if [ "$conflicts" -gt 0 ]; then
  echo "$conflicts skipped. Move or rename what's in $dest, then rerun." >&2
  exit 1
fi
