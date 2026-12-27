#!/usr/bin/env bash
# Tests for install.sh. Uses temp folders only; never touches the real ~/.claude.
# Run: bash tests/test-install.sh
set -uo pipefail

INSTALLER="$(cd -P "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/install.sh"
ROOT="$(mktemp -d)"
trap 'rm -rf "$ROOT"' EXIT

passed=0
failed=0
case_no=0

# Start a test case with a fresh fake repo and Claude config folder.
# The space in the path is deliberate: it catches unquoted variables.
begin() {
  current="$1"
  case_no=$((case_no + 1))
  repo="$ROOT/case $case_no/repo"
  config="$ROOT/case $case_no/claude"
  dest="$config/skills"
  mkdir -p "$repo/skills"
  touch "$repo/skills/.gitkeep"
  cp "$INSTALLER" "$repo/install.sh" 2>/dev/null
}

add_skill() {
  mkdir -p "$repo/skills/$1"
  printf -- '---\nname: %s\ndescription: test skill\n---\n' "$1" > "$repo/skills/$1/SKILL.md"
}

run_install() {
  output="$(CLAUDE_CONFIG_DIR="$config" bash "$repo/install.sh" 2>&1)"
  status=$?
}

check() {
  local what="$1"
  shift
  if "$@"; then
    passed=$((passed + 1))
  else
    failed=$((failed + 1))
    printf 'FAIL: %s: %s\n' "$current" "$what"
    printf '      exit %s, output: %s\n' "${status:-?}" "${output:-}"
  fi
}

exits() { [ "$status" -eq "$1" ]; }
says() { [[ "$output" == *"$1"* ]]; }
links_to() { [ -L "$1" ] && [ "$(readlink "$1")" = "$2" ]; }
missing() { [ ! -e "$1" ] && [ ! -L "$1" ]; }
real_dir() { [ -d "$1" ] && [ ! -L "$1" ]; }

begin "fresh install"
add_skill alpha
add_skill beta
run_install
check "exits 0" exits 0
check "links alpha" links_to "$dest/alpha" "$repo/skills/alpha"
check "links beta" links_to "$dest/beta" "$repo/skills/beta"
check "SKILL.md readable through link" test -r "$dest/alpha/SKILL.md"

begin "second run changes nothing"
add_skill alpha
run_install
before="$(ls -li --time-style=full-iso "$dest" 2>/dev/null || ls -li "$dest" 2>/dev/null)"
run_install
after="$(ls -li --time-style=full-iso "$dest" 2>/dev/null || ls -li "$dest" 2>/dev/null)"
check "exits 0" exits 0
check "reports ok" says "ok"
check "link still correct" links_to "$dest/alpha" "$repo/skills/alpha"
check "folder identical" test "$before" = "$after"

begin "broken link with a skill's name is replaced"
add_skill alpha
mkdir -p "$dest"
ln -s "$ROOT/old clone/skills/alpha" "$dest/alpha"
run_install
check "exits 0" exits 0
check "relinked" links_to "$dest/alpha" "$repo/skills/alpha"

begin "real folder is left alone"
add_skill alpha
add_skill beta
mkdir -p "$dest/alpha"
echo mine > "$dest/alpha/SKILL.md"
run_install
check "exits 1" exits 1
check "names the conflict" says "alpha"
check "still a real folder" real_dir "$dest/alpha"
check "content untouched" test "$(cat "$dest/alpha/SKILL.md" 2>/dev/null)" = mine
check "nothing added inside it" test "$(ls -A "$dest/alpha")" = SKILL.md
check "other skills still linked" links_to "$dest/beta" "$repo/skills/beta"

begin "real file is left alone"
add_skill alpha
mkdir -p "$dest"
echo mine > "$dest/alpha"
run_install
check "exits 1" exits 1
check "content untouched" test "$(cat "$dest/alpha")" = mine

begin "working link to somewhere else is left alone"
add_skill alpha
mkdir -p "$dest" "$config/elsewhere"
ln -s "$config/elsewhere" "$dest/alpha"
run_install
check "exits 1" exits 1
check "link untouched" links_to "$dest/alpha" "$config/elsewhere"

begin "deleted skill's link is removed"
add_skill alpha
add_skill beta
run_install
rm -r "$repo/skills/alpha"
run_install
check "exits 0" exits 0
check "alpha link gone" missing "$dest/alpha"
check "beta link kept" links_to "$dest/beta" "$repo/skills/beta"

begin "deleting the last skill still cleans up"
add_skill alpha
run_install
check "was linked first" links_to "$dest/alpha" "$repo/skills/alpha"
rm -r "$repo/skills/alpha"
run_install
check "exits 0" exits 0
check "alpha link gone" missing "$dest/alpha"

begin "deleted skill with leftover files is removed"
# git leaves ignored files such as __pycache__ behind, so the folder survives.
add_skill alpha
run_install
check "was linked first" links_to "$dest/alpha" "$repo/skills/alpha"
rm "$repo/skills/alpha/SKILL.md"
mkdir "$repo/skills/alpha/__pycache__"
run_install
check "exits 0" exits 0
check "alpha link gone" missing "$dest/alpha"
check "leftover files kept" test -d "$repo/skills/alpha/__pycache__"

begin "unrelated entries survive"
add_skill alpha
mkdir -p "$dest/orchestrate" "$config/elsewhere"
ln -s "$config/elsewhere" "$dest/other-working"
ln -s "$config/gone" "$dest/other-broken"
run_install
check "exits 0" exits 0
check "real skill kept" real_dir "$dest/orchestrate"
check "working link kept" links_to "$dest/other-working" "$config/elsewhere"
check "broken link kept" links_to "$dest/other-broken" "$config/gone"

begin "no skills yet"
run_install
check "exits 0" exits 0
check "says so" says "No skills"

begin "folder without SKILL.md is skipped"
add_skill alpha
mkdir "$repo/skills/draft"
run_install
check "exits 0" exits 0
check "draft not linked" missing "$dest/draft"
check "draft never mentioned" test "${output/draft/}" = "$output"

begin "defaults to ~/.claude/skills"
add_skill alpha
fake_home="$ROOT/case $case_no/home"
mkdir -p "$fake_home"
output="$(cd / && env -u CLAUDE_CONFIG_DIR HOME="$fake_home" bash "$repo/install.sh" 2>&1)"
status=$?
check "exits 0" exits 0
check "linked under HOME" links_to "$fake_home/.claude/skills/alpha" "$repo/skills/alpha"

printf '\n%d passed, %d failed\n' "$passed" "$failed"
[ "$failed" -eq 0 ]
